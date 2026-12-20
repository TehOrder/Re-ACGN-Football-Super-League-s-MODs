--[[

	memory.write / memory.read fix  -  Sider module (load it FIRST: put its lua.module line above all others)

	1. Sider's memory.write makes every page it writes to PAGE_EXECUTE_READWRITE and never sets it back. In the game's
	heap that splits a block into pieces with different protection; when the game later gives that block back to
	Windows (leaving a match, going to the top menu) its release loop stops half-way and the game crashes
	(FL_2027.exe + 0x3fe2cd). Any mod that writes game data with memory.write can cause it.
	This replaces memory.write (for every module) with one that does the same, then puts read-write pages back to
	read-write. Code and read-only pages are left writable as before, so code patches keep working unchanged.

	2. (1.0.1) Sider's memory.read crashes the game when the memory is gone (c000041d in sider.dll: a mod read an
	address the game had just freed - leaving a match, a goal, a card scene; a check before the read can't close
	the gap: the game frees on its own threads). memory.read (for every module) now reads through
	ReadProcessMemory: memory that is gone gives zeros (a null pointer / 0 to the caller) instead of a crash, and
	the first bad reads are logged with the module and line that made them.

	Version: 1.0.2
	1.0.2: memory.read(addr) without a length goes to Sider's own read (BroadCastCam init failed on it)

]]--

local m = { version = "1.0.2" }

local ffi = ffi          -- (Sider gives modules ffi as a global; there is no require)
local C = ffi.C
local PAGE, RW, RWX = 0x1000, 0x04, 0x40
local old = ffi.new("uint32_t[1]")

local function write(a, s)
    local p = ffi.cast("char*", a)
    local x = tonumber(ffi.cast("uint64_t", p))
    local e = x + #s
    local back = {}
    while x < e do                                    -- page by page: each page's own protection
        local nx = math.min(e, (math.floor(x / PAGE) + 1) * PAGE)
        if not C.VirtualProtect(ffi.cast("void*", x), nx - x, RWX, old) then
            return error(string.format("VirtualProtect failed for 0x%x - 0x%x memory range (error code: 0x%x)",
                x, nx - 1, C.GetLastError()))
        end
        if old[0] == RW then back[#back + 1] = x; back[#back + 1] = nx - x end
        x = nx
    end
    ffi.copy(p, s, #s)
    for i = 1, #back, 2 do C.VirtualProtect(ffi.cast("void*", back[i]), back[i + 1], RW, old) end
end

if memory and memory.write ~= write then
    memory.write = write
    memory.__write_fix = m.version
end

-- ---------------------------------------------------------------- memory.read
if not ffi.__mwfix_read_cdef then
    ffi.cdef[[
    int mwfix_ReadProcessMemory(void* process, const void* address, void* buffer, size_t size, size_t* done) __asm__("ReadProcessMemory");
    void* mwfix_GetCurrentProcess() __asm__("GetCurrentProcess");
    ]]
    ffi.__mwfix_read_cdef = true
end
-- (a reload must wrap Sider's own read again, not our previous wrapper)
local raw_read = memory and (memory.__raw_read or memory.read)
local proc = C.mwfix_GetCurrentProcess()
local BUF = 4096
local buf = ffi.new("uint8_t[?]", BUF)
local done = ffi.new("size_t[1]")
-- calls / bad reads, logged now and then (rate: is the guard's cost worth watching?)
local S = { calls = 0, bad = 0, logged = 0, t0 = os.clock(), next = os.clock() + 60 }

local function report()
    local now = os.clock()
    log(string.format("memory.read guard: %.0f reads/s over the last %.0f s, %d bad reads stopped so far",
        S.calls / math.max(1, now - S.t0), now - S.t0, S.bad))
    S.calls, S.t0, S.next = 0, now, now + 600
end

local function read(a, n)
    if type(n) ~= "number" then return raw_read(a, n) end   -- (1.0.2) no/odd length: Sider's own read, as before
    S.calls = S.calls + 1
    if S.calls % 4096 == 0 and os.clock() >= S.next then report() end
    local b = n <= BUF and buf or ffi.new("uint8_t[?]", n)
    if C.mwfix_ReadProcessMemory(proc, ffi.cast("const void*", a), b, n, done) ~= 0 then
        return ffi.string(b, n)
    end
    S.bad = S.bad + 1
    if S.logged < 5 then
        S.logged = S.logged + 1
        local where = debug and debug.traceback and debug.traceback("", 2) or "(no traceback)"
        where = where:gsub("^%s*stack traceback:%s*", ""):gsub("\n%s*", " | "):sub(1, 400)
        log(string.format("memory.read guard: BAD READ of %d bytes at %s (memory gone) - zeros returned instead of a crash. By: %s",
            n, tostring(ffi.cast("void*", a)), where))
    end
    return string.rep("\0", n)
end

if memory and raw_read then
    memory.__raw_read = raw_read
    memory.read = read
    memory.__read_fix = m.version
end

function m.init(ctx)
    log(string.format("memory.write fix %s %s", m.version,
        memory.write == write and "active (read-write pages are set back after a write)" or "NOT active"))
    log(string.format("memory.read guard %s", memory.read == read and "active (memory that is gone reads as zeros, no crash)" or "NOT active"))
end

return m
