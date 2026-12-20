-- save_cinematic.lua — 门将精彩扑救的电影化回放（SP Football Life 2026）
--
-- 原理（实机实验已验证，见 D:/WorkBuddyOut/fl26_save_replay/实验判读_实机数据_1113.md）：
--   * 扑救后游戏自动生成单遍回放（标准 replay player，状态 5），扑救瞬间在回放起点附近；
--   * replay player +0x14 播放头可写：往回拨后 22 人+球的坐标随播放头回退（mean 0.003~0.34 m）；
--   * 进球回放走 goalreplay.lua（out-of-play reason == 3），与本模块互不干扰。
-- 一个扑救回放的演出（0.3：侧向跟球版）：
--   检测（精彩扑救=球速>=80 km/h，或 球速>=60 且门将 0.45 s 鱼跃>=2.5 m；且球距门将<2.2 m
--   且未越门线）→ 倒带回射门释放帧前 10 帧（相机同时硬切侧向机位遮住跳变）→
--   助跑全速，触球瞬间硬切 0.18 倍慢放：侧向机位跟球平移飞向门线（fov 40→30 推近），
--   球速卡随球出现 → 过扑救帧刹停（0.35 s）：镜头推向门将 → 定格 1.5 s：门将卡+楔形+
--   数据表 → 0.8 s 回升+相机融出，交还游戏。
--
-- 复用（不新建任何 hook）：
--   * 速度 cave（offside.lua / goalreplay.lua 共用，谁先加载谁建）: data+0 mode 字节
--     (0=游戏速度 / 2=强制 data+4 的 float，记录帧每拍)
--   * 相机 cave（同上共用）: data+0 weight, +4 look-at, +0x3c eye, +0x48 fov, +0x6c near
--   * GoalReplay.fx 的 128 float overlay 协议 + goalreplay_names_local.tsv + 字库图集
--   * goalreplay_players.cache 球员库缓存（livecpk_read 也会自己抓）
-- 必须在 goalreplay.lua 之后加载（sider.ini 顺序保证）；找不到共享 cave 时只记日志不生效。

local m = { version = "save-cinematic 1.2.1" }
local hex = memory.hex

-- 可调参数（改后重启游戏）
local S = {}
S.REC_FPS          = 60      -- 记录帧率（goalreplay 同款口径）
S.MIN_SAVE_SPEED   = 80      -- km/h：精彩门槛 A——快速射门被扑出
S.DIVE_MIN_SPEED   = 60      -- km/h：精彩门槛 B 的球速下限
S.DIVE_MIN         = 2.5     -- m：精彩门槛 B——0.45 s 内门将位移（鱼跃扑救）
S.GK_NEAR          = 2.2     -- m：球距任一门将小于此距离才算扑救瞬间
-- 每场演出次数不设上限（2026-11-14 用户要求取消原 6 次配额）；MIN_INTERVAL / GOAL_QUIET 仍做自然节流
S.MIN_INTERVAL     = 4       -- s：两次演出最小间隔（演出本身 10~12 s，实际间隔=演出时长+此值）
S.GOAL_QUIET       = 8       -- s：见到 reason=3（进球）后这段时间不演出（让位 goalreplay 两遍；2026-11-15 由 25 缩到 8，赛后回放里紧挨进球段落的扑救段不再被挡）
S.WATCH_WINDOW     = 30      -- s：每段回放片段开始后这么久内检测（赛后回放按片段重新计时）
S.FREEZE           = 0.006   -- 定格速度（goalreplay 同款）
S.PRE              = 10      -- 记录帧：倒带回到射门释放帧（球速峰值帧）前这么多帧（吃到摆腿）
S.TRACK_K          = 0.18    -- 跟球段慢放倍率（触球瞬间硬切入，转播超级慢动作）
S.TRACK_MAX        = 7.0     -- s：跟球段超时保险
S.FREEZE_RESERVE   = 40      -- 记录帧：倒带预算——给 stop/hold/up 冻结期留的回放余量（冻结期共消耗约 27 帧）
S.TRACK_RESERVE    = 35      -- 记录帧：track 保险——回放剩余低于此值立即提前定格收尾
S.STOP             = 0.35    -- s：慢放刹停到定格的时长
S.HOLD             = 1.5     -- s：扑救接触瞬间的定格时长
S.UP               = 0.8     -- s：回升时长
S.BLEND            = 0.6     -- s：回升期相机融出时长
S.DIVE_PAD         = 3       -- 记录帧：过了扑救帧再多走几帧才刹停（吃到扑救动作）
S.LEAD             = 26      -- 记录帧：扑救帧前这么多帧接管
S.LEAD_MIN         = 10      -- 记录帧：最少倒带量
S.FADE             = 0.3     -- s：卡片淡入
S.CARD_SWEEP       = 0.4     -- s：卡片扫入
S.TABLE_DELAY      = 0.35    -- s：数据表在定格开始后多久扫入
S.BALL_CARD_DELAY  = 1.2     -- s：球速卡在跟球段出现的时间
S.CARD_Y           = 1.75    -- m：卡片中心在头顶高度
S.CARD_SIDE        = 0.35    -- m：卡片起点在头右侧
S.CAM_NEAR         = 0.8     -- m：近裁剪
S.SIDE_DIST        = 13      -- m：侧向跟球镜头离球横向距离
S.SIDE_H           = 2.1     -- m：侧向镜头高度
S.SIDE_F0, S.SIDE_F1 = 40, 30 -- 度：跟球段 fov 起→讫（接近扑救时推近）
S.DIVE_DIST        = 6.5     -- m：定格期推向门将的横向距离
S.DIVE_H           = 1.6     -- m：定格期镜头高度
S.DIVE_F           = 26      -- 度：定格期 fov
-- ---- 机位池（v1.1）：1=侧向滑轨 2=门后高机位 3=贴地低角度 ----
S.CAM_RANDOM       = 0.30    -- 额外随机换机位的概率（否则按扑救类型分派）
S.CAM_BEHIND_ON    = true    -- 门后机位开关（嫌球网挡视线就改 false）
S.CAM_LOW_ON       = true    -- 贴地机位开关（嫌遮挡/太晕就改 false）
S.BEHIND_DIVE      = 2.8     -- m：鱼跃 ≥ 此值优先「门后高机位」
S.LOW_FLIGHT       = 0.42    -- s：反应时间 ≤ 此值优先「贴地低角度」
S.LOW_DIST_MAX     = 9       -- m：射门距离 ≤ 此值优先「贴地低角度」
S.BEHIND_DIST      = 9.0     -- m：门后机位离门线的距离
S.BEHIND_H         = 5.5     -- m：门后机位高度
S.BEHIND_Z         = 2.2     -- m：门后机位横向偏移（避开中柱与网柱）
S.BEHIND_F, S.BEHIND_F1 = 30, 26 -- 度：门后机位 fov 起→定格
S.LOW_H            = 0.45    -- m：贴地机位高度
S.LOW_DIST         = 6.5     -- m：贴地机位离球飞行线的横向距离
S.LOW_F0, S.LOW_F1 = 38, 32  -- 度：贴地机位 fov 起→讫
S.LOW_ROLL         = 8       -- 度：贴地机位荷兰角（绕视线倾斜）
S.LOW_FROZEN_DIST  = 3.2     -- m：定格期贴地机位推近到离门将的横向距离
S.NAME_MAX         = 20      -- 名字最大字形数
-- 卡片第二行的难度标签。拉丁字母/数字/ - . ' & / ( ) 全支持；
-- 中文需要在图集 goalreplay_names.png 有对应字形（"扑救难度"四字已登记在 192..195 槽），
-- 没登记的汉字会被自动丢弃，不会显示成方块。
S.DIFF_LABEL       = "扑救难度"  -- 也可改回 "SAVE" / "DIFFICULTY" 等英文
S.DIFF_MAX         = 14      -- 标签最大字形数（超出会被截断，防止顶出卡片）
S.GOAL_X, S.POST_Z, S.BAR_Y = 52.5, 3.66, 2.44

local MATCH_GLOBAL    = "\x83\x79\x2c\x05\x4c\x8b\xfa\x48\x8b\x05"
local CAM_PREFIX      = "\x48\x8b\x0b\x48\x89\x4b\x08\x48\x8b\x01"
local REPLAY_HUMAN_VT = 0x142bf7d58
local RH_LIST, RH_POS, RH_PLAYER_ID = 0x128, 0x1d8, 0x54
local NEAR_CLIP = 0.5

-- ---------- 内存辅助（与 goalreplay.lua 同款，FFI 名称独立） ----------
local function addr(p)
    if type(p) == "cdata" then return tonumber(ffi.cast("uint64_t", p)) end
    return tonumber(p)
end
local function u64at(a) return addr(memory.unpack("u64", memory.read(a, 8))) end
local function u32at(a) return memory.unpack("u32", memory.read(a, 4)) end
local function u16at(a) return memory.unpack("u16", memory.read(a, 2)) end
local function u8at(a)  return memory.unpack("u8",  memory.read(a, 1)) end
local function fat(a)   return memory.unpack("f",   memory.read(a, 4)) end
local function valid_ptr(p) return p and p > 0x10000 and p < 0x7fffffffffff end

local mbi, MBI_SIZE
if not ffi.__savecin_vq_cdef then
    ffi.cdef[[
    typedef struct {
        void* BaseAddress; void* AllocationBase; uint32_t AllocationProtect; uint16_t PartitionId;
        size_t RegionSize; uint32_t State; uint32_t Protect; uint32_t Type;
    } savecin_MBI;
    size_t savecin_VirtualQuery(const void* p, savecin_MBI* mbi, size_t len) __asm__("VirtualQuery");
    ]]
    ffi.__savecin_vq_cdef = true
end
mbi = ffi.new("savecin_MBI")
MBI_SIZE = ffi.sizeof(mbi)

local function readable(p, n)
    if not valid_ptr(p) then return false end
    if ffi.C.savecin_VirtualQuery(ffi.cast("void*", p), mbi, MBI_SIZE) == 0 then return false end
    if mbi.State ~= 0x1000 or bit.band(mbi.Protect, 0x101) ~= 0 or bit.band(mbi.Protect, 0xEE) == 0 then
        return false
    end
    return p + n <= addr(mbi.BaseAddress) + tonumber(mbi.RegionSize)
end
local function jmp_abs(target)
    return "\xff\x25\x00\x00\x00\x00" .. memory.pack("u64", target)
end
local match_global, cam_out, cam_data, speed_data

-- ---------- 共享 cave：只查找复用，绝不安装 ----------
-- 相机 cave 字节（goalreplay.lua 从 offside.lua 抄的，此处再抄一份用于比对校验）
local CAM_CODE_MAX, CAM_DATA_SIZE = 0x200, 0x70
local function build_cam_cave(out, flag, data, ret)
    local blend = {}
    for _, f in ipairs({ { 0x00, 0x04 }, { 0x04, 0x08 }, { 0x08, 0x0c },
                         { 0x0c, 0x3c }, { 0x10, 0x40 }, { 0x14, 0x44 },
                         { 0x18, 0x60 }, { 0x1c, 0x64 }, { 0x20, 0x68 },
                         { 0x30, 0x48 }, { 0x34, 0x6c } }) do
        blend[#blend + 1] = "\xf3\x0f\x10\x49" .. string.char(f[1]) ..
            "\xf3\x0f\x10\x50" .. string.char(f[2]) ..
            "\xf3\x0f\x5c\xd1" .. "\xf3\x0f\x59\xd0" .. "\xf3\x0f\x58\xca" ..
            "\xf3\x0f\x11\x49" .. string.char(f[1])
    end
    blend = table.concat(blend)
    return "\x48\xba" .. memory.pack("u64", out) ..
        "\xff\x50\x20" ..
        "\x48\xb8" .. memory.pack("u64", data) ..
        "\xff\x40\x10" ..
        "\x48\xb9" .. memory.pack("u64", out) ..
        "\x0f\x10\x09" .. "\x0f\x11\x48\x14" .. "\x0f\x10\x49\x10" .. "\x0f\x11\x48\x24" ..
        "\xf3\x0f\x10\x49\x30" .. "\xf3\x0f\x11\x48\x34" ..
        "\x48\x8b\x13" .. "\x48\x89\x50\x50" .. "\x48\x8b\x12" .. "\x48\x89\x50\x58" ..
        "\xf3\x0f\x10\x40\x00" .. "\x0f\x57\xc9" .. "\x0f\x2f\xc1" ..
        "\x0f\x86" .. memory.pack("i32", #blend) ..
        blend ..
        "\x48\xb8" .. memory.pack("u64", flag) ..
        "\x0f\xb6\x10" ..
        jmp_abs(ret)
end

local function find_cam_cave()
    local site = addr(memory.search_process(CAM_PREFIX .. "\xff\x25\x00\x00\x00\x00"))
    local cave = site and u64at(site + #CAM_PREFIX + 6)
    if cave and memory.read(cave, 2) == "\x48\xba" then
        cam_out = u64at(cave + 2)
        local n = #build_cam_cave(0, 0, 0, 0)
        local data = memory.read(cave + 0xd, 2) == "\x48\xb8" and u64at(cave + 0xf)
        local flag, ret = u64at(cave + n - 25), u64at(cave + n - 8)
        if data and memory.read(cave, n) == build_cam_cave(cam_out, flag, data, ret) then
            cam_data = data
            if fat(cam_data + 0x64) ~= 1 then   -- up 目标没写过的旧 cave：补齐（goalreplay 同款）
                memory.write(cam_data + 0x60, memory.pack("f", 0) .. memory.pack("f", 1) .. memory.pack("f", 0) ..
                    memory.pack("f", NEAR_CLIP))
            end
            return "shared, data " .. hex(cam_data)
        end
    end
    return "NOT FOUND (load goalreplay.lua / offside.lua first)"
end

local SPEED_ENTRY = "\x48\x83\xec\x38\x83\x39\x05\x0f\x28\xe9\x4c\x8b\xc1\xc7\x41\x18\x00\x00\x00\x00"
local SPEED_AFTER = "\x0f\x85\x68\x01\x00\x00\x44\x0f\x29\x04\x24"
local SPEED_DATA = 0x60
local function find_speed_cave()
    local after = memory.search_process(string.rep("\x90", #SPEED_ENTRY - 14) .. SPEED_AFTER)
    local cave = after and u64at(addr(after) - 8)
    if cave and memory.read(cave, 2) == "\x48\xb8" and u64at(cave + 2) == cave + SPEED_DATA
        and memory.read(cave + 10, 14) == "\x48\x89\x48\x08\x80\x38\x00\x74\x0f\x80\x38\x02\x74\x05" then
        speed_data = u64at(cave + 2)
        return "shared, data " .. hex(speed_data)
    end
    return "NOT FOUND (load goalreplay.lua / offside.lua first)"
end

local cam_retried = false   -- 事件触发前允许补找一次相机 cave（防加载顺序问题）
local function init()
    local mg = memory.search_process(MATCH_GLOBAL)
    if mg then match_global = addr(mg) + 14 + memory.unpack("i32", memory.read(mg + 10, 4)) end
    -- 0.1 的 bug：cam_out 只有 find_cam_cave() 内部才会赋值，写成
    -- "cam_out and find_cam_cave() or NOT FOUND" 会短路 → 相机从未接管。无条件调用。
    log(string.format("save_cinematic %s: match global %s, camera cave %s, replay hook %s",
        m.version, match_global and hex(match_global) or "NOT FOUND",
        find_cam_cave(), find_speed_cave()))
end

local function out_of_play_reason()
    local g = match_global and u64at(match_global)
    if not valid_ptr(g) or not readable(g + 0x270, 8) then return nil end
    local mi = u64at(g + 0x270)
    if not readable(mi, 0x1580) then return nil end
    return u8at(mi + 0x1574)
end

local function replay_player()
    local p = speed_data and u64at(speed_data + 8)
    if not readable(p, 0x244) then return nil end
    if u32at(p) ~= 5 then return nil end
    local h = u64at(p + RH_LIST)
    if valid_ptr(h) and readable(h, 8) and u64at(h) == REPLAY_HUMAN_VT then return p end
    return nil
end

-- ---------- overlay 状态（goalreplay_overlay.addon64，FFI 名称独立） ----------
-- v0.4 guard: ReShade may unload & reload the add-on mid-session (device re-creation
-- frees the old state buffer). A pointer cached forever would then write into freed
-- heap (use-after-free). Re-verify every 0.5 s: gone -> drop, moved -> re-resolve.
local state, state_p, state_tried, state_cap = nil, nil, -100, 64
if not ffi.__savecin_state_cdef then
    ffi.cdef[[
    typedef struct { uint32_t seq; uint32_t count; float v[64]; } savecin_state;
    void* savecin_GetModuleHandleA(const char* name) __asm__("GetModuleHandleA");
    void* savecin_GetProcAddress(void* module, const char* name) __asm__("GetProcAddress");
    ]]
    ffi.__savecin_state_cdef = true
end
if not ffi.__savecin_state128_cdef then
    ffi.cdef[[ typedef struct { uint32_t seq; uint32_t count; float v[128]; } savecin_state128; ]]
    ffi.__savecin_state128_cdef = true
end
local function find_state(now)
    if now - state_tried < 0.5 then return state end
    state_tried = now
    local h = ffi.C.savecin_GetModuleHandleA("goalreplay_overlay.addon64")
    local p = h ~= nil and ffi.C.savecin_GetProcAddress(h, "goalreplay_overlay_state")
    if p and p ~= nil then
        if state and p == state_p then return state end
        local cap = ffi.C.savecin_GetProcAddress(h, "goalreplay_overlay_capacity")
        state_cap = (cap ~= nil) and tonumber(ffi.cast("uint32_t*", cap)[0]) or 64
        state = ffi.cast(state_cap >= 128 and "savecin_state128*" or "savecin_state*", p)
        if state_p == nil then
            log(string.format("save_cinematic: overlay add-on found (%d values)", state_cap))
        else
            log("save_cinematic: overlay add-on reloaded - state pointer re-resolved")
        end
        state_p = p
    else
        if state then
            log("save_cinematic: overlay add-on gone (ReShade reload?) - pointer dropped")
            state, state_p = nil, nil
        elseif not m.warned then
            m.warned = true
            log("save_cinematic: goalreplay_overlay.addon64 not loaded - cards off (slow-down and camera still work)")
        end
    end
    return state
end
local shown = false
local function write_state(v)
    if not state then return end
    local n = math.min(state_cap, 128)
    for i = 0, n - 1 do state.v[i] = v[i + 1] or 0 end
    state.count = n
    state.seq = state.seq + 1
end
local function hide()
    if shown then write_state({}) shown = false end
end

-- ---------- 速度与相机写入 ----------
local speed_forced, last_speed_v
local function set_speed(v)
    if not speed_data then return end
    v = math.max(0.002, v)
    memory.write(speed_data + 4, memory.pack("f", v))
    memory.write(speed_data, "\2")
    speed_forced, last_speed_v = true, v
end
local function release_speed()
    if speed_forced and speed_data then memory.write(speed_data, "\0") end
    speed_forced, last_speed_v = false, nil
end
-- 别人（goalreplay 特写 / offside VAR）接管了速度？
local function foreign_speed()
    if not speed_data then return false end
    if memory.read(speed_data, 1) ~= "\2" then return false end
    if not speed_forced then return true end
    local v = fat(speed_data + 4)
    return last_speed_v and math.abs(v - last_speed_v) > 1e-3
end

local cam_w = 0
local function shot_camera(lx, ly, lz, ex, ey, ez, fov, w, roll)
    if not cam_data then return end
    local f = function(v) return memory.pack("f", v) end
    memory.write(cam_data + 0x04, f(lx) .. f(ly) .. f(lz))
    memory.write(cam_data + 0x3c, f(ex) .. f(ey) .. f(ez))
    memory.write(cam_data + 0x48, f(fov))
    memory.write(cam_data + 0x6c, f(S.CAM_NEAR))
    memory.write(cam_data, f(w))
    -- up 向量（cam_data+0x60/64/68）：默认 (0,1,0)；roll≠0 时绕视线倾斜 = 荷兰角
    local fx, fz = lx - ex, lz - ez
    local rl = math.sqrt(fx * fx + fz * fz)
    local s = 0
    if roll and math.abs(roll) > 1e-5 and rl > 1e-5 then s = math.sin(roll) end
    local c = math.sqrt(math.max(0, 1 - s * s))
    local ux, uz = 0, 0
    if rl > 1e-5 then ux, uz = -fz / rl * s, fx / rl * s end
    memory.write(cam_data + 0x60, f(ux) .. f(c) .. f(uz))
    cam_w = w
end
local function shot_camera_off()
    if cam_w ~= 0 and cam_data then
        memory.write(cam_data, memory.pack("f", 0))
        memory.write(cam_data + 0x6c, memory.pack("f", NEAR_CLIP))
    end
    cam_w = 0
end

-- ---------- 相机投影（从 cam_out 直接读：定格期 weight=1，cam_out 就是我们的机位） ----------
local cam = {}
local function set_camera_from_out()
    if not cam_out or not readable(cam_out, 0x3c) then return false end
    local s = {}
    for i, off in ipairs({ 0xc, 0x10, 0x14, 0, 4, 8, 0x18, 0x1c, 0x20, 0x30, 0x34, 0x38 }) do
        s[3 + i] = fat(cam_out + off)
    end
    local ex, ey, ez = s[4], s[5], s[6]
    local fx, fy, fz = s[7] - ex, s[8] - ey, s[9] - ez
    local n = math.sqrt(fx * fx + fy * fy + fz * fz)
    local fov = s[13]
    if n < 1e-4 or not (fov > 0.001 and fov < 3) then return false end
    fx, fy, fz = fx / n, fy / n, fz / n
    local ux, uy, uz = s[10], s[11], s[12]
    if not (ux * ux + uy * uy + uz * uz > 0.25) then ux, uy, uz = 0, 1, 0 end
    local rx, ry, rz = fy * uz - fz * uy, fz * ux - fx * uz, fx * uy - fy * ux
    n = math.sqrt(rx * rx + ry * ry + rz * rz)
    if n < 1e-4 then return false end
    rx, ry, rz = rx / n, ry / n, rz / n
    cam.e = { ex, ey, ez }
    cam.f = { fx, fy, fz }
    cam.u = { ry * fz - rz * fy, rz * fx - rx * fz, rx * fy - ry * fx }
    cam.r = { rx, ry, rz }
    cam.k = 1 / math.tan(fov / 2)
    return true
end
local function project(x, y, z)
    local dx, dy, dz = x - cam.e[1], y - cam.e[2], z - cam.e[3]
    local d = dx * cam.f[1] + dy * cam.f[2] + dz * cam.f[3]
    if d < 0.3 then return nil end
    local s = cam.k / d
    return (dx * cam.r[1] + dy * cam.r[2] + dz * cam.r[3]) * s,
           (dx * cam.u[1] + dy * cam.u[2] + dz * cam.u[3]) * s, d
end
local function project_from(ax, ay, az, x, y, z)
    local sx, sy = project(x, y, z)
    if sx then return sx, sy end
    local da = (ax - cam.e[1]) * cam.f[1] + (ay - cam.e[2]) * cam.f[2] + (az - cam.e[3]) * cam.f[3]
    local dc = (x - cam.e[1]) * cam.f[1] + (y - cam.e[2]) * cam.f[2] + (z - cam.e[3]) * cam.f[3]
    if da <= 0.35 or da - dc < 1e-6 then return nil end
    local t = (da - 0.35) / (da - dc)
    return project(ax + (x - ax) * t, ay + (y - ay) * t, az + (z - az) * t)
end

-- ---------- 球员库 / 中文名（goalreplay.lua 同款机制） ----------
local NAME_GLYPH = {
    [32] = 0, [65] = 1, [97] = 1, [66] = 2, [98] = 2, [67] = 3, [99] = 3, [68] = 4, [100] = 4, [69] = 5,
    [101] = 5, [70] = 6, [102] = 6, [71] = 7, [103] = 7, [72] = 8, [104] = 8, [73] = 9, [105] = 9, [74] = 10,
    [106] = 10, [75] = 11, [107] = 11, [76] = 12, [108] = 12, [77] = 13, [109] = 13, [78] = 14, [110] = 14, [79] = 15,
    [111] = 15, [80] = 16, [112] = 16, [81] = 17, [113] = 17, [82] = 18, [114] = 18, [83] = 19, [115] = 19, [84] = 20,
    [116] = 20, [85] = 21, [117] = 21, [86] = 22, [118] = 22, [87] = 23, [119] = 23, [88] = 24, [120] = 24, [89] = 25,
    [121] = 25, [90] = 26, [122] = 26, [48] = 27, [49] = 28, [50] = 29, [51] = 30, [52] = 31, [53] = 32, [54] = 33,
    [55] = 34, [56] = 35, [57] = 36, [45] = 37, [46] = 38, [39] = 39, [38] = 40, [47] = 41, [40] = 42, [41] = 43,
    [192] = 44, [224] = 44, [193] = 45, [225] = 45, [194] = 46, [226] = 46, [195] = 47, [227] = 47, [196] = 48, [228] = 48,
    [197] = 49, [229] = 49, [198] = 50, [230] = 50, [199] = 51, [231] = 51, [200] = 52, [232] = 52, [201] = 53, [233] = 53,
    [202] = 54, [234] = 54, [203] = 55, [235] = 55, [204] = 56, [236] = 56, [205] = 57, [237] = 57, [206] = 58, [238] = 58,
    [207] = 59, [239] = 59, [208] = 60, [240] = 60, [209] = 61, [241] = 61, [210] = 62, [242] = 62, [211] = 63, [243] = 63,
    [212] = 64, [244] = 64, [213] = 65, [245] = 65, [214] = 66, [246] = 66, [216] = 67, [248] = 67, [217] = 68, [249] = 68,
    [218] = 69, [250] = 69, [219] = 70, [251] = 70, [220] = 71, [252] = 71, [221] = 72, [253] = 72, [222] = 73, [254] = 73,
    [260] = 74, [261] = 74, [262] = 75, [263] = 75, [268] = 76, [269] = 76, [270] = 77, [271] = 77, [280] = 78, [281] = 78,
    [282] = 79, [283] = 79, [286] = 80, [287] = 80, [304] = 81, [321] = 82, [322] = 82, [323] = 83, [324] = 83, [327] = 84,
    [328] = 84, [336] = 85, [337] = 85, [338] = 86, [339] = 86, [344] = 87, [345] = 87, [346] = 88, [347] = 88, [350] = 89,
    [351] = 89, [352] = 90, [353] = 90, [356] = 91, [357] = 91, [366] = 92, [367] = 92, [368] = 93, [369] = 93, [376] = 94,
    [255] = 94, [377] = 95, [378] = 95, [379] = 96, [380] = 96, [381] = 97, [382] = 97, [223] = 19,
    [38376] = 98, [23558] = 99, [20013] = 100, [21355] = 101, [24038] = 102, [21491] = 103, [21518] = 104,
    [33136] = 105, [21069] = 106, [36793] = 107, [24433] = 108, [38155] = 109, [22330] = 110,
    [19968] = 144, [20110] = 136, [20113] = 126, [20255] = 138, [20339] = 143, [20426] = 154,
    [21306] = 147, [21326] = 167, [21556] = 128, [21746] = 155, [22530] = 113, [22799] = 120,
    [22869] = 115, [23002] = 119, [23385] = 150, [23431] = 160, [23439] = 135, [23487] = 139,
    [23591] = 133, [24352] = 165, [24429] = 175, [24464] = 125, [24535] = 122, [24681] = 166,
    [24800] = 112, [25215] = 129, [26126] = 159, [26216] = 164, [26354] = 161, [26446] = 111,
    [26460] = 178, [26472] = 163, [26681] = 137, [26704] = 174, [26970] = 148, [27426] = 172,
    [27589] = 123, [27743] = 145, [27874] = 162, [27941] = 146, [28023] = 152, [28982] = 169,
    [29614] = 124, [29787] = 130, [31041] = 134, [31185] = 179, [32487] = 151, [32676] = 118,
    [32724] = 177, [32903] = 153, [33275] = 141, [33391] = 149, [33538] = 140, [33539] = 121,
    [35946] = 170, [36154] = 168, [36213] = 171, [36920] = 176, [37011] = 114, [37045] = 142,
    [38081] = 131, [38632] = 173, [38660] = 156, [39134] = 116, [39532] = 158, [39640] = 132,
    [39759] = 117, [40527] = 157, [40857] = 127,
    -- 扑救难度（图集空槽 192..195，2026-11-14 追加，勿改现有索引）
    [25169] = 192, [25937] = 193, [38590] = 194, [24230] = 195,
}
local NAME_ADV = { 0.1979, 0.4896, 0.4792, 0.4688, 0.4896, 0.4479, 0.4167, 0.4896, 0.5104, 0.2083, 0.3750, 0.4792, 0.4271, 0.5833, 0.5208, 0.4792, 0.4688, 0.4896, 0.4896, 0.4583, 0.3646, 0.4896, 0.4375, 0.6354, 0.4271, 0.3750, 0.4062, 0.4167, 0.2500, 0.3854, 0.3958, 0.4271, 0.4062, 0.3854, 0.3750, 0.4271, 0.3854, 0.3646, 0.1667, 0.1354, 0.4896, 0.2812, 0.2500, 0.2500, 0.4896, 0.4896, 0.4896, 0.4896, 0.4896, 0.4896, 0.7292, 0.4688, 0.4479, 0.4479, 0.4479, 0.4479, 0.2083, 0.2083, 0.2083, 0.2083, 0.5104, 0.5208, 0.4792, 0.4792, 0.4792, 0.4792, 0.4792, 0.4792, 0.4896, 0.4896, 0.4896, 0.4896, 0.3750, 0.4688, 0.4896, 0.4688, 0.4688, 0.4896, 0.4479, 0.4479, 0.4896, 0.2083, 0.4583, 0.5208, 0.5208, 0.4792, 0.7500, 0.4896, 0.4583, 0.4583, 0.4583, 0.3646, 0.4896, 0.4896, 0.3750, 0.4062, 0.4062, 0.4062, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400, 0.6400 }
local NAME_CELL_W = 0.6667
local POSITIONS = { [0] = "门将", "中卫", "左卫", "右卫", "后腰", "中场", "左前", "右前", "前腰", "左边", "右边", "影锋", "中锋" }

local db = { players = nil, numbers = nil }
local db_parts = {}
local function cache_path(ctx) return ctx.sider_dir .. "goalreplay_players.cache" end
local function cstr(s) return (s:match("^[^%z]*")) end
local function unwesys(data)
    if #data >= 16 and data:sub(4, 8) == "WESYS" then
        return zlib.uncompress(data:sub(17), memory.unpack("u32", data:sub(13, 16)))
    end
    return data
end
local local_names_note = false
local function apply_local_names(ctx)
    if not db.players then return end
    local f = io.open(ctx.sider_dir .. "modules\\goalreplay_names_local.tsv", "r")
    if not f then
        if not local_names_note then
            log("save_cinematic: no local name overrides")
            local_names_note = true
        end
        return
    end
    local n = 0
    for line in f:lines() do
        local id, name, short = line:match("^(%-?%d+)\t([^\t]+)\t?([^\t]*)")
        if id then
            local k = tonumber(id)
            local keys = { k }
            if k < 0 then keys[#keys + 1] = k + 4294967296
            elseif k > 2147483647 then keys[#keys + 1] = k - 4294967296 end
            local found = false
            for _, key in ipairs(keys) do
                local pl = db.players[key]
                if pl then
                    pl[1] = name
                    pl[2] = (short and short ~= "" and short) or name
                    found = true
                    n = n + 1
                end
            end
            if not found then
                local pl = { name, (short and short ~= "" and short) or name, 0 }
                for _, key in ipairs(keys) do db.players[key] = pl end
                n = n + 1
            end
        end
    end
    f:close()
    log(string.format("save_cinematic: %d local name overrides applied", n))
end
local function db_load(ctx)
    local f = io.open(cache_path(ctx), "rb")
    if not f then return end
    local players, numbers, n = {}, {}, 0
    for line in f:lines() do
        local kind, a, b, c, d = line:match("^(%a)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t?([^\t]*)")
        if kind == "P" then
            players[tonumber(a)] = { c, d, tonumber(b) }
            n = n + 1
        elseif kind == "A" then
            local team = tonumber(a)
            numbers[team] = numbers[team] or {}
            numbers[team][tonumber(b)] = tonumber(c)
        end
    end
    f:close()
    if n > 0 then
        db.players, db.numbers = players, numbers
        log(string.format("save_cinematic: player database from the cache (%d players)", n))
        apply_local_names(ctx)
    end
end
local function db_take(ctx, which, data)
    data = unwesys(data)
    if not data then return end
    if which == "Player" then
        local players = {}
        for o = 0, #data - 312, 312 do
            local id = memory.unpack("u32", data:sub(o + 9, o + 12))
            if id ~= 0 then
                local pos = bit.band(bit.rshift(data:byte(o + 55), 2), 15)
                players[id] = { cstr(data:sub(o + 69, o + 129)), cstr(data:sub(o + 191, o + 251)), pos }
            end
        end
        db.players = players
    else
        local numbers = {}
        for o = 0, #data - 16, 16 do
            local id = memory.unpack("u32", data:sub(o + 5, o + 8))
            local team = memory.unpack("u32", data:sub(o + 9, o + 12))
            numbers[team] = numbers[team] or {}
            numbers[team][id] = bit.band(memory.unpack("u32", data:sub(o + 13, o + 16)), 0x3ff) + 1
        end
        db.numbers = numbers
    end
    log("save_cinematic: player database: " .. which .. ".bin taken from the game")
    apply_local_names(ctx)
end
function m.livecpk_read(ctx, filename, addr2, len, total_size, offset)
    local which = filename:match("[/\\]pesdb[/\\](Player)%.bin$") or filename:match("[/\\]pesdb[/\\](PlayerAssignment)%.bin$")
    if not which then return end
    if offset == 0 then db_parts[which] = {} end
    local parts = db_parts[which]
    if not parts then return end
    parts[#parts + 1] = memory.read(addr2, len)
    if offset + len >= total_size then
        db_parts[which] = nil
        db_take(ctx, which, table.concat(parts))
    end
end

local function utf8_codes(s)
    local t, i = {}, 1
    while i <= #s do
        local c = s:byte(i)
        local n = c < 0x80 and 1 or c < 0xE0 and 2 or c < 0xF0 and 3 or 4
        local cp = n == 1 and c or bit.band(c, n == 2 and 0x1F or n == 3 and 0x0F or 0x07)
        for k = 1, n - 1 do cp = cp * 64 + bit.band(s:byte(i + k) or 0x80, 0x3F) end
        t[#t + 1] = cp
        i = i + n
    end
    return t
end
local function glyphs(s)
    local codes, out, pen = utf8_codes(s), {}, 0
    for k, cp in ipairs(codes) do
        if k > S.NAME_MAX then break end
        local g = NAME_GLYPH[cp] or NAME_GLYPH[32]
        local a = NAME_ADV[g + 1]
        out[#out + 1] = g * 65536 + math.floor((pen + a / 2 - NAME_CELL_W / 2 + 1) * 1000 + 0.5)
        pen = pen + a
    end
    return out, pen
end
-- 回放中第 i 号球员的信息（门将/射手卡片用）
local function player_info(ev, p, i)
    ev.info = ev.info or {}
    if ev.info[i] ~= nil then return ev.info[i] or nil end
    local h = u64at(p + RH_LIST + i * 8)
    local id = readable(h, RH_PLAYER_ID + 4) and u32at(h + RH_PLAYER_ID)
    local pl = id and db.players and db.players[id]
    if not pl then
        ev.info[i] = false
        return nil
    end
    local name = pl[1]
    if #utf8_codes(name) > S.NAME_MAX and pl[2] ~= "" then name = pl[2] end
    local g, w = glyphs(name)
    local sg, sw = g, w
    if pl[2] ~= "" then sg, sw = glyphs(pl[2]) end
    local pg = glyphs(POSITIONS[pl[3]] or "")
    ev.info[i] = { g = g, w = w, sg = sg, sw = sw, num = 0, pos = pg, name = pl[1] }
    return ev.info[i]
end
-- 数据表下方那一行：显示扑救难度。标签可以是英文或已登记进图集的汉字，
-- 其他字符（字库里没有的）会被丢弃，不会渲染成乱码方块
local function encode_utf8(cp)
    if cp < 128 then return string.char(cp) end
    if cp < 2048 then
        return string.char(192 + math.floor(cp / 64), 128 + cp % 64)
    end
    return string.char(224 + math.floor(cp / 4096), 128 + math.floor(cp / 64) % 64, 128 + cp % 64)
end
local function filter_label(s)
    local out, n = {}, 0
    for _, cp in ipairs(utf8_codes(s)) do
        if NAME_GLYPH[cp] or (cp >= 32 and cp <= 126) then
            n = n + 1
            if n <= (S.DIFF_MAX or 14) then out[#out + 1] = encode_utf8(cp) end
        end
    end
    return table.concat(out)
end
local function diff_info(n)
    local lbl = filter_label(S.DIFF_LABEL or "SAVE")
    if lbl == "" then lbl = "SAVE" end
    local g, w = glyphs(string.format("%s %d", lbl, n or 0))
    return { g = g, w = w, num = 0, pos = {} }
end

local function put_info(v, k, kp, kw, info, short)
    if not info then return end
    local g, w = info.g, info.w
    if short then g, w = info.sg, info.sw end
    v[k], v[k + 1], v[k + 2], v[k + 3] = #g, w, info.num, #info.pos
    for j = 1, #g do v[k + 3 + j] = g[j] end
    local pw = 0
    for j = 1, math.min(4, #info.pos) do
        v[kp + j - 1] = info.pos[j]
        pw = pw + NAME_ADV[math.floor(info.pos[j] / 65536) + 1]
    end
    v[kw] = pw
end

-- ---------- 工具 ----------
local function smooth(t) t = math.max(0, math.min(1, t)) return t * t * (3 - 2 * t) end
local function toward(x, target, rate, dt) return x + math.max(-rate * dt, math.min(rate * dt, target - x)) end
local atan2 = math.atan2 or math.atan

-- 事件状态
local ev            -- 当前事件（含 watch 与 act）
local events_done = 0
local last_event_end = -100
local last_goal_seen = -100
local done_p, done_at = nil, -100   -- 已演出过的 replay player + 片段：同一片段不重复触发
local done_a, done_b = nil, nil     -- 已演出片段的 clip 起讫帧
local clip_logged = -100            -- 片段切换日志防抖
local goal_gate_logged = -100       -- 进球门控诊断日志防抖
local last_look

local function stamp() return os.date("%H:%M:%S") end

local function end_event(now, why)
    release_speed()
    shot_camera_off()
    if ev and ev.act then
        events_done = events_done + 1
        last_event_end = now
        done_p, done_at, done_a, done_b = ev.p, now, ev.clip_a, ev.clip_b
        log(string.format("save_cinematic: %s 扑救演出 END %s (%.1f s)", stamp(), why or "", now - ev.t0))
    end
    hide()
    ev = nil
end

-- 采样：球 + 两个门将 + 离球最近的非门将
local function sample(p)
    local b = u64at(p + 0x120)
    if not readable(b, 0x2c) then return nil end
    local bx, by, bz = fat(b + 0x20), fat(b + 0x24), fat(b + 0x28)
    local g = {}
    for i = 0, 21 do
        local h = u64at(p + RH_LIST + i * 8)
        local ok = readable(h, RH_POS + 12)
        local x, y, z = fat(h + RH_POS), fat(h + RH_POS + 4), fat(h + RH_POS + 8)
        g[i] = { x = x, y = y, z = z, ok = ok and math.abs(x) < 70 and math.abs(z) < 50 }
    end
    if not (g[0].ok and g[11].ok) then return nil end
    local best, bd = nil, math.huge
    for i = 0, 21 do
        if i ~= 0 and i ~= 11 and g[i].ok then
            local d = (g[i].x - bx) ^ 2 + (g[i].z - bz) ^ 2
            if d < bd then best, bd = i, d end
        end
    end
    return { bx = bx, by = by, bz = bz, g = g, near = best }
end

-- 通用缓动落位：机位缓动、视线紧跟，dt=0 时直接落位（硬切用）
local function camera_ease(ev, ex, ey, ez, lx, ly, lz, fov, roll, w, dt)
    local E = ev.eye
    if not E then
        E = { ex = ex, ey = ey, ez = ez, lx = lx, ly = ly, lz = lz }
        ev.eye = E
    end
    local k1 = 1 - math.exp(-dt * 2.2)   -- 机位缓动
    local k2 = 1 - math.exp(-dt * 8)     -- 视线紧跟
    E.ex, E.ey, E.ez = E.ex + (ex - E.ex) * k1, E.ey + (ey - E.ey) * k1, E.ez + (ez - E.ez) * k1
    E.lx, E.ly, E.lz = E.lx + (lx - E.lx) * k2, E.ly + (ly - E.ly) * k2, E.lz + (lz - E.lz) * k2
    ev.last_eye = { E.ex, E.ey, E.ez, E.lx, E.ly, E.lz, fov, roll or 0 }
    shot_camera(E.lx, E.ly, E.lz, E.ex, E.ey, E.ez, fov, w, roll or 0)
end

-- 机位 1｜侧向滑轨：镜头在球飞行方向的侧面（横向 SIDE_DIST、高 SIDE_H），
-- 视线跟着球平移（转播侧向滑轨的味道）
local function side_camera(ev, bx, by, bz, fov, w, dt)
    local ex, ez = bx + ev.pex * S.SIDE_DIST, bz + ev.pez * S.SIDE_DIST
    camera_ease(ev, ex, S.SIDE_H, ez, bx, by + 0.25, bz, fov, 0, w, dt)
end

-- 机位 2｜门后高机位：镜头在球门后方 9 m、高 5.5 m，偏到球所在一侧避开中柱，
-- 俯看门将飞身与整条球门线（反向角度，最像电视转播的扑救镜头）
local function behind_camera(ev, bx, by, bz, prog, w, dt)
    local g = ev.shot.goal
    local sg = g >= 0 and 1 or -1
    local ex = g + sg * S.BEHIND_DIST
    local ez = ev.behind_z or 0
    local fov = math.rad(S.BEHIND_F + (S.BEHIND_F1 - S.BEHIND_F) * prog)
    camera_ease(ev, ex, S.BEHIND_H, ez, bx, by + 0.3, bz, fov, 0, w, dt)
end

-- 机位 3｜贴地低角度：镜头离地 0.45 m、离飞行线 6.5 m，带 8° 荷兰角，
-- 草皮做前景，球从头顶飞过——近距离反应扑救最有冲击力
local function low_camera(ev, bx, by, bz, prog, w, dt)
    local ex, ez = bx + ev.pex * S.LOW_DIST, bz + ev.pez * S.LOW_DIST
    local fov = math.rad(S.LOW_F0 + (S.LOW_F1 - S.LOW_F0) * prog)
    local roll = math.rad(S.LOW_ROLL) * (ev.low_roll or 1)
    camera_ease(ev, ex, S.LOW_H, ez, bx, by + 0.12, bz, fov, roll, w, dt)
end

-- 跟球段按机位风格分派
local function track_camera(ev, bx, by, bz, prog, w, dt)
    local style = ev.cam_style or 1
    if style == 2 then
        behind_camera(ev, bx, by, bz, prog, w, dt)
    elseif style == 3 then
        low_camera(ev, bx, by, bz, prog, w, dt)
    else
        local fov = math.rad(S.SIDE_F0 + (S.SIDE_F1 - S.SIDE_F0) * prog)
        side_camera(ev, bx, by, bz, fov, w, dt)
    end
end

-- 按下述规则分派机位：普通 → 侧向；大范围鱼跃 → 门后；近距离反应 → 贴地；
-- 另有 CAM_RANDOM 概率随机换一个，避免同类扑救永远同一个角度。
-- 门后/贴地可单独关掉（CAM_BEHIND_ON / CAM_LOW_ON = false），关掉后自动回到侧向。
local function pick_style(shot)
    local want = 1
    if shot.dive >= S.BEHIND_DIVE and S.CAM_BEHIND_ON ~= false then
        want = 2
    elseif (shot.flight <= S.LOW_FLIGHT or shot.dist <= S.LOW_DIST_MAX) and S.CAM_LOW_ON ~= false then
        want = 3
    end
    if math.random() < S.CAM_RANDOM then
        local pool = { 1 }
        if S.CAM_BEHIND_ON ~= false then pool[#pool + 1] = 2 end
        if S.CAM_LOW_ON ~= false then pool[#pool + 1] = 3 end
        want = pool[math.random(1, #pool)]
    end
    return want
end
local STYLE_NAME = { "侧向", "门后", "贴地" }

-- 定格机位：从当前镜头缓动推向扑救后的门将（k 0→1）。last_eye = {ex,ey,ez,lx,ly,lz,fov}
local function dive_camera(ev, gx, gz, bx, bz, k, w)
    local L = ev.last_eye or { bx + ev.pex * S.SIDE_DIST, S.SIDE_H, bz + ev.pez * S.SIDE_DIST,
        bx, 1.0, bz, math.rad(S.SIDE_F1) }
    local ex, ez = gx + ev.pex * S.DIVE_DIST, gz + ev.pez * S.DIVE_DIST
    local lx, lz = gx * 0.85 + bx * 0.15, gz * 0.85 + bz * 0.15
    local e = smooth(math.min(1, k))
    local L2 = {
        L[1] + (ex - L[1]) * e, L[2] + (S.DIVE_H - L[2]) * e, L[3] + (ez - L[3]) * e,
        L[4] + (lx - L[4]) * e, L[5] + (1.15 - L[5]) * e, L[6] + (lz - L[6]) * e,
        L[7] + (math.rad(S.DIVE_F) - L[7]) * e,
    }
    ev.last_eye = L2
    shot_camera(L2[4], L2[5], L2[6], L2[1], L2[2], L2[3], L2[7], w, L2[8])
end

-- 从当前镜头线性缓动到目标机位（目标 = {ex,ey,ez,lx,ly,lz,fov,roll}）
local function ease_last(ev, t, e, w)
    local L = ev.last_eye or t
    local L2 = {}
    for i = 1, 8 do
        local a = L[i] or t[i] or 0
        L2[i] = a + ((t[i] or 0) - a) * e
    end
    ev.last_eye = L2
    shot_camera(L2[4], L2[5], L2[6], L2[1], L2[2], L2[3], L2[7], w, L2[8])
end

-- 定格机位按风格分派：侧向→推向门将；门后→压低俯冲到门线；贴地→抬升推近门将
local function freeze_camera(ev, gx, gz, bx, bz, k, w)
    local style = ev.cam_style or 1
    local e = smooth(math.min(1, k))
    if style == 2 then
        local g = ev.shot.goal
        local sg = g >= 0 and 1 or -1
        ease_last(ev, {
            g + sg * S.BEHIND_DIST * 0.55, S.BEHIND_H * 0.58,
            (ev.behind_z or 0) * 0.45,
            gx * 0.9 + bx * 0.1, 1.25, gz * 0.9 + bz * 0.1,
            math.rad(S.BEHIND_F1), 0 }, e, w)
    elseif style == 3 then
        ease_last(ev, {
            gx + ev.pex * S.LOW_FROZEN_DIST, 1.05, gz + ev.pez * S.LOW_FROZEN_DIST,
            gx, 1.05, gz, math.rad(S.DIVE_F), math.rad(S.LOW_ROLL) * 0.35 * (ev.low_roll or 1) }, e, w)
    else
        dive_camera(ev, gx, gz, bx, bz, k, w)
    end
end

function m.frame(ctx)
    local now = os.clock()
    find_state(now)
    if out_of_play_reason() == 3 then last_goal_seen = now end
    local p = replay_player()

    -- 回放结束 / 换了 replay player：收尾
    if not p or (ev and p ~= ev.p) then
        if ev then end_event(now, not p and "replay ended" or "new replay player") end
        if not p then return end
    end
    -- 进球回放归 goalreplay 管
    if out_of_play_reason() == 3 then
        if ev then end_event(now, "goal replay") end
        -- 诊断（2026-11-15）：赛后回放若全是进球片段，reason 会一直是 3，
        -- 本模块整段不介入。每 60 s 记一行，便于判断「赛后没特写」是哪一类
        if now - goal_gate_logged > 60 then
            goal_gate_logged = now
            log(string.format("save_cinematic: 进球片段（reason=3）交给 goalreplay，本模块不介入 clip %d..%d",
                u16at(p + 0x23c), u16at(p + 0x240)))
        end
        return
    end

    local pos, ring = fat(p + 0x14), u16at(p + 0x23a)
    local clip_a, clip_b = u16at(p + 0x23c), u16at(p + 0x240)

    -- 赛后回放是「多段片段复用同一个 replay player」连续播放：片段一变就重开一个 pass，
    -- 否则整串回放只有第一段的前 WATCH_WINDOW 秒有机会检测（用户观感：不会一直出特写）
    if ev and not ev.act then
        local djump = pos - ev.pos
        if djump < -ring / 2 then djump = djump + ring end
        if ev.clip_a ~= clip_a or ev.clip_b ~= clip_b then
            if now - clip_logged > 3 then   -- 防抖：clip 字段短暂抖动时不刷日志
                clip_logged = now
                log(string.format("save_cinematic: 新回放片段 clip %d..%d，重开检测窗口", clip_a, clip_b))
            end
            ev = nil
        elseif djump < -3 then
            ev = nil
        end
    end

    -- ============ watch 阶段：找扑救 ============
    if not ev then
        ev = { p = p, t0 = now, t = now, hist = {}, rate = 0, pos = pos, act = nil, info = {},
            clip_a = clip_a, clip_b = clip_b,
            done_pass = (p == done_p and clip_a == done_a and clip_b == done_b
                and now - done_at < 40) }
    end
    local dt = math.min(0.1, now - ev.t)
    ev.t = now
    if ring <= 0 then return end

    if not ev.act then
        -- 别人正在演出（goalreplay 特写 / offside VAR）→ 本 pass 放弃
        if foreign_speed() then
            if not ev.yielded then ev.yielded = true; log("save_cinematic: another mod is driving the replay - yielding") end
            return
        end
        local s = sample(p)
        if not s then return end
        -- 速率测量（记录帧 / 显示帧，goalreplay ev.rate 同款）
        local d = pos - ev.pos
        if d < -ring / 2 then d = d + ring end
        if d > 0 and d < 60 then ev.rate = ev.rate > 0 and ev.rate + (d - ev.rate) * 0.3 or d end
        ev.pos = pos
        -- 历史：{f, bx, by, bz, gk0x, gk0z, gk11x, gk11z, near}
        ev.hist[#ev.hist + 1] = { math.floor(pos), s.bx, s.by, s.bz,
            s.g[0].x, s.g[0].z, s.g[11].x, s.g[11].z, s.near }
        if #ev.hist > 240 then table.remove(ev.hist, 1) end
        -- 球速：对 6 个记录帧前的样本
        local vb = 0
        local h2 = ev.hist
        local f0, f1 = h2[#h2], nil
        for i = #h2 - 1, 1, -1 do
            if f0[1] - h2[i][1] >= 6 then f1 = h2[i] break end
        end
        if f1 then
            local df = f0[1] - f1[1]
            if df > 0 then
                local dist = math.sqrt((f0[2] - f1[2]) ^ 2 + (f0[3] - f1[3]) ^ 2 + (f0[4] - f1[4]) ^ 2)
                vb = dist / (df / S.REC_FPS) * 3.6
            end
        end
        ev.vb = vb
        if vb > (ev.top_vb or 0) then ev.top_vb, ev.top_f = vb, math.floor(pos) end
        -- 门将距离 & 是否越门线
        local d0 = math.sqrt((s.g[0].x - s.bx) ^ 2 + (s.g[0].z - s.bz) ^ 2)
        local d11 = math.sqrt((s.g[11].x - s.bx) ^ 2 + (s.g[11].z - s.bz) ^ 2)
        local in_goal = math.abs(s.bx) > S.GOAL_X and math.abs(s.bz) < S.POST_Z and s.by < S.BAR_Y
        local gk = d0 < d11 and 0 or 11
        local mind = math.min(d0, d11)
        ev.gk, ev.mind = gk, mind
        -- 鱼跃幅度：门将 0.45 s（27 帧）内的位移
        local dive_now = 0
        local gk_prev = nil
        for i = #ev.hist - 1, 1, -1 do
            if ev.hist[#ev.hist][1] - ev.hist[i][1] >= 27 then gk_prev = ev.hist[i] break end
        end
        if gk_prev then
            local px, pz = (gk == 0) and gk_prev[5] or gk_prev[7], (gk == 0) and gk_prev[6] or gk_prev[8]
            dive_now = math.sqrt((px - s.bx) ^ 2 + (pz - s.bz) ^ 2)
        end
        -- 精彩扑救：快速射门被扑出（A），或中速球+大鱼跃（B）；普通扑救不演出
        local can = mind < S.GK_NEAR and not in_goal
            and (vb >= S.MIN_SAVE_SPEED or (vb >= S.DIVE_MIN_SPEED and dive_now >= S.DIVE_MIN))
            and now - ev.t0 < S.WATCH_WINDOW
            and not (ev.skip_pos and (pos - ev.skip_pos) % ring < 45)
            and now - last_event_end > S.MIN_INTERVAL and now - last_goal_seen > S.GOAL_QUIET
            and not ev.done_pass
        if can then
            -- ===== 触发：建事件 =====
            local save_f = math.floor(pos)
            local clip_a = u16at(p + 0x23c)
            local clip_end = u16at(p + 0x240)
            -- 倒带目标：优先回到射门释放帧（球速峰值帧 ev.top_f）前 PRE 帧，完整摆腿+飞行都在画面里；
            -- 不行（离 clip 起点太近）退回扑救帧前 LEAD；再不行原地接管
            local shot_f = ev.top_f
            local target = nil
            if shot_f and shot_f - S.PRE >= clip_a + 2 and shot_f - S.PRE >= 0 then
                target = shot_f - S.PRE
            end
            if not target then
                local lead = S.LEAD
                local back = (pos - clip_a) % ring
                if back < lead + 2 then lead = math.max(S.LEAD_MIN, math.floor(back) - 2) end
                if back >= lead + 1 then
                    target = save_f - lead
                    if target < 0 then target = target + ring end
                else
                    log("save_cinematic: 扑救帧离 clip 起点太近，不倒带，原地接管")
                end
            end
            -- ⭐ 剩余回放时长预检（v1.0）：回放在播放头到达 clip_end 时必然结束，
            -- 慢放只是推迟被掐的时间。倒带后可用的记录帧必须 ≥ 慢放段 + 冻结收尾余量，
            -- 装不下就压缩倒带量；连压缩都装不下就放弃本次演出（不演好过演一半）。
            local remain = (clip_end - (target or save_f)) % ring
            if target and remain < (save_f + S.DIVE_PAD - target) % ring + 30 then
                local budget = remain - S.FREEZE_RESERVE
                if budget >= S.LEAD_MIN + S.DIVE_PAD + 5 then
                    target = save_f - budget
                    if target < 0 then target = target + ring end
                    log(string.format("save_cinematic: 剩余回放仅 %d 帧，倒带压缩至 %d 帧（通常 %d）",
                        remain, budget, S.LEAD))
                else
                    log(string.format("save_cinematic: 剩余回放仅 %d 帧，装不下完整演出，放弃本次", remain))
                    ev.skip_pos = save_f
                    return
                end
            elseif not target and remain < 30 then
                log(string.format("save_cinematic: 原地接管剩余回放仅 %d 帧，放弃本次", remain))
                ev.skip_pos = save_f
                return
            end
            if target then
                memory.write(p + 0x14, memory.pack("f", target))
                log(string.format("save_cinematic: REWIND clip %.1f -> %d (readback %.1f)",
                    pos, target, fat(p + 0x14)))
            end
            -- 射手 = 球速峰值帧附近离球最近的非门将
            local top = nil
            for i = #ev.hist, 1, -1 do
                if ev.hist[i][1] <= (ev.top_f or math.floor(pos)) then top = ev.hist[i] break end
            end
            top = top or ev.hist[#ev.hist]
            local shooter = top[9]
            if shooter == nil or shooter == 0 or shooter == 11 then shooter = s.near end
            -- 射门数据
            local shot = { shooter = shooter, top = ev.top_vb or vb }
            shot.x, shot.z = top[2], top[4]
            local gkx = (gk == 0) and s.g[0].x or s.g[11].x
            shot.goal = (gkx >= 0) and S.GOAL_X or -S.GOAL_X
            local ddx, ddz = shot.goal - shot.x, -shot.z
            shot.dist = math.sqrt(ddx * ddx + ddz * ddz)
            local xx, yy = math.abs(shot.goal - shot.x), shot.z
            local ang = atan2(2 * S.POST_Z * xx, xx * xx + yy * yy - S.POST_Z * S.POST_Z)
            if ang < 0 then ang = ang + math.pi end
            shot.angle = math.deg(ang)
            -- 扑救反应距离：直接用 watch 阶段算好的鱼跃幅度
            shot.dive = dive_now
            shot.flight = (ev.hist[#ev.hist][1] - (top[1] or 0)) / S.REC_FPS
            -- 扑救难度 0-99：球速 45% + 鱼跃幅度 30% + 反应时间 25%（转播式评分，45 起步）
            local fs = math.max(0, math.min(1, (shot.top - 60) / 70))
            local fd = math.max(0, math.min(1, shot.dive / 3.5))
            local fr = math.max(0, math.min(1, (0.65 - shot.flight) / 0.55))
            shot.diff = math.max(40, math.min(99,
                math.floor(45 + 54 * (0.45 * fs + 0.30 * fd + 0.25 * fr) + 0.5)))
            ev.shot = shot
            ev.gk = gk
            -- 随机外观（每球一次，存进 ev.look，逐帧只读不重掷）
            repeat ev.look_lay = math.random(0, 3) until ev.look_lay ~= (last_look or -1)
            last_look = ev.look_lay
            ev.look = { ev.look_lay, math.random() < 0.5 and -1 or 1, 0, 0,
                math.random(0, 4), math.random(0, 7) }
            -- 侧向跟球参数：飞行方向（射门点→球门中心）与其垂直方向；side 随机选边
            local fdx, fdz = shot.goal - shot.x, -shot.z
            local fn = math.sqrt(fdx * fdx + fdz * fdz)
            if fn < 1e-4 then fdx, fdz = 1, 0 else fdx, fdz = fdx / fn, fdz / fn end
            ev.side = math.random() < 0.5 and 1 or -1
            ev.pex, ev.pez = fdz * ev.side, -fdx * ev.side
            -- 机位风格（v1.1）：按扑救类型分派 + 随机变化；门后机位偏到球所在半侧
            ev.cam_style = pick_style(shot)
            ev.behind_side = (shot.z or 0) < 0 and -1 or 1
            -- 门后机位横向位置：跟着球在门框内的投影走，最多到近柱附近（±3.0 m）
            ev.behind_z = math.max(-3.0, math.min(3.0, (shot.z or 0) * 0.5))
            ev.low_roll = ev.side
            ev.alpha = 0
            ev.a1, ev.a2, ev.aw, ev.at = 0, 0, 0, 0
            local start_f = fat(p + 0x14)
            local sf = shot_f or (start_f + (pos - start_f) * 0.6)   -- 无峰值帧时按 60% 飞行处近似释放
            ev.act = { t0 = now, phase = "track", start_f = start_f, save_f = pos, shot_f = sf,
                flight = (pos - sf) % ring, t_shot = nil, t1 = nil, t2 = nil, t3 = nil,
                clip_end = clip_end }
            -- 相机 cave 迟到保险：触发瞬间若还没有 cam_data，补找一次（只找不装）
            if not cam_data and not cam_retried then
                cam_retried = true
                local r = find_cam_cave()
                log("save_cinematic: camera cave late retry: " .. r)
            end
            -- 立即硬切到选定机位遮住倒带跳变：起点球位取倒带目标附近的历史帧
            local ibx, iby, ibz = s.bx, s.by, s.bz
            local bd = math.huge
            for i = #ev.hist, 1, -1 do
                local h = ev.hist[i]
                local d = math.abs(h[1] - ev.act.start_f)
                if d < bd then bd, ibx, iby, ibz = d, h[2], h[3], h[4] end
            end
            track_camera(ev, ibx, iby, ibz, 0, 1, 0)
            if not cam_data then
                log("save_cinematic: no camera cave - 慢放照常，但相机仍是游戏镜头（跳变不会被遮挡）")
            end
            log(string.format("save_cinematic: %s 扑救演出 START #%d 门将%d 球速 %.0f km/h 扑救距离 %.2f m 射门距离 %.1f m 难度 %d 机位%s",
                stamp(), events_done + 1, gk, shot.top, shot.dive, shot.dist, shot.diff,
                STYLE_NAME[ev.cam_style] or "?"))
        end
        return
    end

    -- ============ act 阶段：演出（track 跟球 → stop 刹停 → hold 定格 → up 回升） ============
    if foreign_speed() then
        end_event(now, "foreign speed takeover")
        return
    end
    local s = sample(p)
    if not s then return end
    local act = ev.act
    local t = now - act.t0
    local gk = ev.gk or 0
    local gx, gz = s.g[gk].x, s.g[gk].z

    -- 相位推进：track 按播放头位置决定（环上取模判定：小值=刚过该帧，大值=还没到）
    if act.phase == "track" then
        local d_shot = (pos - act.shot_f) % ring
        local d_save = (pos - act.save_f) % ring
        if not act.t_shot and d_shot < ring / 2 then act.t_shot = now end   -- 到达射门释放帧
        -- ⭐ track 保险（v1.0）：回放剩余帧逼近冻结期消耗（约 27 帧）→ 立即提前定格收尾，
        -- 宁可定格在扑救前一点，也不让回放把演出掐断
        local remain_now = act.clip_end and (act.clip_end - pos) % ring
        if (remain_now and remain_now < S.TRACK_RESERVE)
            or (act.t_shot and d_save < ring / 2 and d_save >= S.DIVE_PAD) or t > S.TRACK_MAX then
            if remain_now and remain_now < S.TRACK_RESERVE then
                log(string.format("save_cinematic: 回放剩余仅 %d 帧，提前定格收尾", remain_now))
            end
            act.phase, act.t1 = "stop", now
        end
    elseif act.phase == "stop" and now - (act.t1 or now) >= S.STOP then
        act.phase, act.t2 = "hold", now
    elseif act.phase == "hold" and now - (act.t2 or now) >= S.HOLD then
        act.phase, act.t3 = "up", now
    elseif act.phase == "up" and now - (act.t3 or now) >= S.UP then
        end_event(now, "done")
        return
    end

    -- 速度曲线：助跑全速 → 触球瞬间硬切慢放（转播超级慢动作）→ 刹停定格 → 回升
    local k
    if act.phase == "track" then
        k = act.t_shot and S.TRACK_K or 1
    elseif act.phase == "stop" then
        k = S.TRACK_K + (S.FREEZE - S.TRACK_K) * smooth(math.min(1, (now - act.t1) / S.STOP))
    elseif act.phase == "hold" then
        k = S.FREEZE
    else
        k = S.FREEZE + (1 - S.FREEZE) * smooth(math.min(1, (now - act.t3) / S.UP))
    end
    set_speed((ev.rate > 0 and ev.rate or 1) * k)

    -- 相机：track 侧向跟球（fov 随飞行进度收窄）；stop→hold 推向门将；up 静止融出
    local hold_t = act.phase == "hold" and (now - act.t2) or nil
    local after = act.phase == "up"
    if act.phase == "track" then
        local prog = math.min(1, ((pos - act.shot_f) % ring) / math.max(1, act.flight + S.DIVE_PAD))
        track_camera(ev, s.bx, s.by, s.bz, prog, 1, dt)
    elseif act.phase == "stop" then
        freeze_camera(ev, gx, gz, s.bx, s.bz, (now - act.t1) / S.STOP, 1)
    elseif act.phase == "hold" then
        freeze_camera(ev, gx, gz, s.bx, s.bz, 1, 1)
    else
        local w = 1 - smooth(math.min(1, (now - act.t3) / S.BLEND))
        local L = ev.last_eye
        if L then shot_camera(L[4], L[5], L[6], L[1], L[2], L[3], L[7], w, L[8]) end
    end

    -- 卡片淡入/淡出：球速卡在跟球段随球出现；门将卡/楔形/数据表在定格段
    ev.alpha = math.min(1, (ev.alpha or 0) + dt / S.FADE)
    if after then ev.alpha = math.max(0, ev.alpha - dt / 0.4) end
    local want1 = act.phase == "stop" or act.phase == "hold"
    if want1 and not ev.c1_t then ev.c1_t = now end
    local ball_card = (act.phase == "track" and t > S.BALL_CARD_DELAY) or want1
    if ball_card and not ev.c2_t then ev.c2_t = now end
    ev.a1 = toward(ev.a1, want1 and 1 or 0, 1 / 0.3, dt)
    ev.a2 = toward(ev.a2, ball_card and 1 or 0, 1 / 0.3, dt)
    ev.aw = toward(ev.aw, hold_t and 1 or 0, hold_t and 1 / 0.25 or 1 / 0.4, dt)
    if hold_t and hold_t > S.TABLE_DELAY and not ev.table_t0 then ev.table_t0 = now end
    ev.at = toward(ev.at or 0, (ev.table_t0 and act.phase == "hold") and 1 or 0, 1 / 0.3, dt)

    -- 投影与 overlay
    if state and set_camera_from_out() then
        local sh = ev.shot
        local ax, ay = project(gx + cam.r[1] * S.CARD_SIDE, S.CARD_Y + cam.r[2] * S.CARD_SIDE,
            gz + cam.r[3] * S.CARD_SIDE)
        local bcx, bcy = project(s.bx, s.by + 0.45, s.bz)
        local wx, wy = project(s.bx, s.by, s.bz)
        local g = sh.goal
        local c0x, c0y = project_from(s.bx, s.by, s.bz, g, 0, -S.POST_Z)
        local c1x, c1y = project_from(s.bx, s.by, s.bz, g, S.BAR_Y, -S.POST_Z)
        local c2x, c2y = project_from(s.bx, s.by, s.bz, g, S.BAR_Y, S.POST_Z)
        local c3x, c3y = project_from(s.bx, s.by, s.bz, g, 0, S.POST_Z)
        local wedge_ok = wx and c0x and c1x and c2x and c3x
        local reveal = function(t0) return t0 and math.min(1, (now - t0) / S.CARD_SWEEP) or 1 end
        -- 数据表第 4 行：本场扑救次数（演出即扑救，开球清零；events_done 在演出结束时才 +1，
        -- 所以演出期间显示 events_done + 1，与 START 日志的 #N 口径一致）
        local rows_v = { sh.dist, sh.angle, sh.dive, events_done + 1 }
        local rows_k = { 2, 4, 2, 8 }   -- kind 8 = 扑救次数（GoalReplay.fx 专属新行）
        local v = {
            ev.alpha, 0, 0, 0,
            ax or 0, ay or 0, sh.dive, ax and 1 or 0,
            reveal(ev.c1_t), reveal(ev.c2_t), ev.table_t0 and (now - ev.table_t0) or -1, ev.at,
            0, 0, 0, 0,  0, 0, 0, 0,  0, 0, 0, 0,
            bcx or 0, bcy or 0, sh.top, (bcx and sh) and 3 or 0,
            ev.a1, ev.a2, wedge_ok and ev.aw or 0, 0,
            wx or 0, wy or 0, 0, 0,
            c0x or 0, c0y or 0, c1x or 0, c1y or 0,
            c2x or 0, c2y or 0, c3x or 0, c3y or 0,
            rows_v[1], rows_v[2], rows_v[3], rows_v[4],
            rows_k[1], rows_k[2], rows_k[3], rows_k[4],
            0, 0, 0, 0,  0, 0, 0, 0,  0, 0, 0, 0,
        }
        for kk = 65, 128 do v[kk] = 0 end
        if state_cap >= 128 then
            put_info(v, 65, 117, 121, player_info(ev, p, gk))
            put_info(v, 89, 113, 122, diff_info(sh.diff))
            if ev.look then
                v[123], v[124], v[125], v[126], v[127], v[128] =
                    ev.look[1], ev.look[2], ev.look[3], ev.look[4], ev.look[5], ev.look[6]
            end
        end
        write_state(v)
        shown = true
    end
end

-- 新比赛开球：重置计数与跨场状态（sider 在每场 set_teams 时广播）
function m.set_teams(ctx, team, info)
    events_done = 0
    last_event_end = -100
    last_goal_seen = -100
    done_p, done_at, done_a, done_b = nil, -100, nil, nil
    log("save_cinematic: 新比赛开始，扑救计数已清零（次数不设上限）")
end

function m.init(ctx)
    math.randomseed(os.time())
    init()
    db_load(ctx)
    ctx.register("livecpk_read", m.livecpk_read)
    ctx.register("set_teams", m.set_teams)
    -- 重载时还原可能残留的强制状态（goalreplay.lua 同款处理）
    if speed_data and memory.read(speed_data, 1) == "\2" then memory.write(speed_data, "\0") end
    if cam_data and fat(cam_data) ~= 0 then memory.write(cam_data, memory.pack("f", 0)) end
    m.display_frame = m.frame
    ctx.register("display_frame", m.display_frame)
end

return m
