-- Formation freedom for the locally inspected PES2021 executable.
-- Runtime-only changes. No EXE or save-file edits.
-- Keeps native GK slot/coordinate handling and the eleven-player roster.
-- Exact instruction guards reject incompatible builds and conflicting patches.
local m = { version = "0.4" }
local kernel, base
local active = false
local ready = false
local status = "未初始化"
local TOGGLE_KEY = 0x76 -- F7, while this module is selected in Sider overlay.
local PATCHES = {
    { name = "DF max", rva = 0x8ee0d4, before = "05", after = "0a" },
    { name = "MF max", rva = 0x8ee0fa, before = "06", after = "0a" },
    { name = "FW max", rva = 0x8ee11c, before = "05", after = "0a" },
    { name = "DF min", rva = 0x8ee184, before = "02", after = "00" },
    { name = "MF min", rva = 0x8ee1aa, before = "01", after = "00" },
    { name = "FW min", rva = 0x8ee1cc, before = "01", after = "00" },
    { name = "Fullback availability", rva = 0x8ec015, before = "7e6e", after = "9090" },
    { name = "Two CF cap", rva = 0x8ec07a, before = "7212", after = "eb12" },
    { name = "Native DF min", rva = 0x1fc1b61, before = "02", after = "00" },
    { name = "Native DF max", rva = 0x1fc1bd3, before = "05", after = "0a" },
    { name = "Native MF min", rva = 0x1fc1ca1, before = "01", after = "00" },
    { name = "Native MF max", rva = 0x1fc1d41, before = "06", after = "0a" },
    { name = "Native FW min", rva = 0x1fc1e11, before = "01", after = "00" },
    { name = "Native FW max", rva = 0x1fc1ebf, before = "05", after = "0a" },
}
local GUARDS = {
    { rva = 0x8ec428, bytes = "87c38e0087c38e008bc38e008bc38e0087c38e0087c38e008bc38e008bc38e0087c38e008bc38e008bc38e0087c38e0087c38e00" },
    { rva = 0x8ee0d2, bytes = "83f80575148d47ff83f802760c8d43ff83f8027704b001eb46448b" },
    { rva = 0x8ee0f8, bytes = "83f80675108d47fc83f80476088d43fc83f80476da" },
    { rva = 0x8ee11a, bytes = "83f80575108d47f783f80376088d43f783f80376b8" },
    { rva = 0x8ee182, bytes = "83f80275148d47ff83f802770c8d43ff83f8027604b001eb46" },
    { rva = 0x8ee1a8, bytes = "83f80175108d47fc83f80477088d43fc83f80477da" },
    { rva = 0x8ee1ca, bytes = "83f80175108d47f783f80377088d43f783f80377b8" },
    { rva = 0x8ec36c, bytes = "83ff0c771a488d15883c71ff488bc78b8cba28c48e004803caffe1" },
    { rva = 0x8ec006, bytes = "8b460483f8020f8c7c00000083f8037e6e83f80c7572" },
    { rva = 0x8ec061, bytes = "83f80c750a0fb6c3413bc77402ffc7fec380fb0b72d983ff027212c746" },
    { rva = 0x8ebf28, bytes = "458bf9e86003000084c07410893e33c0c746040d000000e95d0100" },
    { rva = 0x901b67, bytes = "8b8f98000000e8bec4feff84c07542" },
    { rva = 0x905201, bytes = "8b8f98000000e8248efeff84c07404" },
    { rva = 0x1fc1b5f, bytes = "83ff02736d418bfc418bdc66" },
    { rva = 0x1fc1bd1, bytes = "83ff05766c418bfc418bdc0f" },
    { rva = 0x1fc1c9f, bytes = "83ff010f8397000000458bf4" },
    { rva = 0x1fc1d3f, bytes = "83ff06766f418bfc418bdc66" },
    { rva = 0x1fc1e0f, bytes = "83ff010f83a5000000458bfc" },
    { rva = 0x1fc1ebd, bytes = "83ff057671418bfc418bdc0f" },
    { rva = 0x1fc1a9f, bytes = "83ff017464418bdc66" },
    { rva = 0x1fc1af2, bytes = "44896c24208bd7498bcfe88f4390feffc383fb" },
    { rva = 0x1fc1cfd, bytes = "74294183fe017323418bd744896c24204c8b7c2470448bce498bcf41b805000000e86d4190fe41" },
    { rva = 0x1fc2bb7, bytes = "448bcb458bc7418bd5498bcee8482790fe440fb6ce488d4de0448bc0410fb6d4e8743a50ff" },
}
local function unhex(s)
    return (s:gsub("%x%x", function(c) return string.char(tonumber(c, 16)) end))
end
local function read(rva, size)
    local buf = ffi.new("uint8_t[?]", size)
    local got = ffi.new("size_t[1]")
    if kernel.ReadProcessMemory(kernel.GetCurrentProcess(),
        ffi.cast("void*", base + rva), buf, size, got) == 0 or tonumber(got[0]) ~= size then
        return nil
    end
    return ffi.string(buf, size)
end
local function stop(reason)
    ready = false
    status = "已停止：" .. reason .. "；请重启游戏"
    log("FormationFreedom: " .. status)
end
local function write(rva, bytes)
    local at = ffi.cast("void*", base + rva)
    local old = ffi.new("uint32_t[1]")
    if not kernel.VirtualProtect(at, #bytes, 0x40, old) then return false end
    local got = ffi.new("size_t[1]")
    local ok = kernel.WriteProcessMemory(kernel.GetCurrentProcess(), at, bytes, #bytes, got) ~= 0
        and tonumber(got[0]) == #bytes
    local scratch = ffi.new("uint32_t[1]")
    local protected = kernel.VirtualProtect(at, #bytes, old[0], scratch)
    local flushed = kernel.FlushInstructionCache(kernel.GetCurrentProcess(), at, #bytes) ~= 0
    return ok and protected and flushed and read(rva, #bytes) == bytes
end
local function set_enabled(wanted)
    if not ready or active == wanted then return end
    local from = active and "after" or "before"
    local to = wanted and "after" or "before"
    -- Validate every site before writing any of them.
    for _, p in ipairs(PATCHES) do
        if read(p.rva, #p[from]) ~= p[from] then
            stop("补丁位置发生变化：" .. p.name); return
        end
    end
    for i, p in ipairs(PATCHES) do
        if not write(p.rva, p[to]) then
            local restored = true
            for j = i, 1, -1 do
                local q = PATCHES[j]
                if not write(q.rva, q[from]) then restored = false end
            end
            stop(restored and "写入失败，已回退" or "写入失败，回退未完成"); return
        end
    end
    active = wanted
    status = wanted and "已开启：中路人数解锁，边路各一人，各条线允许 0–10 人" or "已关闭：恢复原版检查"
    log("FormationFreedom: " .. status)
end
function m.key_down(ctx, vkey)
    if vkey == TOGGLE_KEY then set_enabled(not active) end
end
function m.overlay_on(ctx)
    return "阵型自由 " .. m.version .. "\n" .. status ..
        "\n保留原生门将槽位和 11 人阵容。\nF7：开启／关闭（退出拖动或位置选择后操作）" ..
        "\n边路限制：LB/RB、LMF/RMF、LWF/RWF 各一人。"
end
function m.init(ctx)
    ctx.register("overlay_on", m.overlay_on)
    if not ffi or ffi.sizeof("void*") ~= 8 then
        stop("需要开启 luajit.ext.enabled 的 Windows x64 Sider"); return
    end
    ffi.cdef[[
        void* __stdcall GetModuleHandleA(const char*);
        void* __stdcall GetCurrentProcess(void);
        int __stdcall ReadProcessMemory(void*,const void*,void*,size_t,size_t*);
        int __stdcall WriteProcessMemory(void*,void*,const void*,size_t,size_t*);
        bool VirtualProtect(void*,size_t,uint32_t,uint32_t*);
        int __stdcall FlushInstructionCache(void*,const void*,size_t);
    ]]
    kernel = ffi.load("kernel32")
    base = tonumber(ffi.cast("uintptr_t", kernel.GetModuleHandleA(nil)))
    if not base or base == 0 then stop("无法取得游戏基址"); return end
    for _, g in ipairs(GUARDS) do
        g.bytes = unhex(g.bytes)
        if read(g.rva, #g.bytes) ~= g.bytes then
            stop(string.format("游戏代码不匹配 RVA 0x%x", g.rva)); return
        end
    end
    for _, p in ipairs(PATCHES) do
        p.before, p.after = unhex(p.before), unhex(p.after)
        if read(p.rva, #p.before) ~= p.before then
            stop("原始字节不匹配：" .. p.name); return
        end
    end
    ready = true
    ctx.register("key_down", m.key_down)
    set_enabled(true)
end
return m
