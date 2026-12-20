-- SP Football Life goal-replay overlay (FIFA "Hypermotion" style). During goal replays:
--   * a card with the live speed of the player on the ball floats above him, a glowing ring under his
--     feet (hidden behind his legs by the depth buffer)
--   * the shot: the replay slows to an almost-freeze; the shooter's card shows DISTANCE TO GOAL and a
--     see-through wedge runs from the ball to the goal frame; then the replay speeds up again and a
--     TOP BALL SPEED card follows the ball. In the first pass the shot is seen as the ball leaves his
--     foot (the slow-down starts there); later passes of the same goal know its frame and ease into it.
-- Drawn by ReShade: goalreplay_overlay.addon64 (game folder) + reshade-shaders\Shaders\GoalReplay.fx
-- + reshade-shaders\Textures\goalreplay_font.png (sources in content\goal-replay). This module finds
-- the add-on's goalreplay_overlay_state and writes it each frame: positions are projected here from
-- the game camera, so the shader only draws.
--
-- What it reads:
--   goal replay   = the replay player plays (state 5, its humans are ReplayHumans) and the out-of-play
--                   reason [[match global]+0x270]+0x1574 was 3 (goal) at some point of that replay
--   players       = match::ReplayHuman [replay player + 0x128 + i*8], i 0-21, position +0x1d8
--   ball          = match::ReplayBall [replay player + 0x120], position +0x20
--   replay time   = the clip position (replay player +0x14, recorded frames; ring length +0x23a)
--   camera        = the game's camera output (+0 look-at, +0xc eye, +0x18 up, +0x30 vertical fov)
-- Works without offside.lua: the one hook (the replay player's entry) is shared with it in either
-- load order.
-- Speeds are real speeds: distance over RECORDED frames (REC_FPS), whatever the replay's slow motion.

local m = { version = "1.0-rc" }
local hex = memory.hex

-- settings (one table: Sider's LuaJIT allows a function 60 outside variables, frame() uses many)
local S = {}
S.REC_FPS = 60          -- recorded frames a second (the replay ring holds 660 = 11 s)
S.SPEED_FRAMES = 12     -- the player speed is measured over this many recorded frames
S.HOLD_DIST = 1.0       -- m: a player this close to the ball (on the ground) has it
S.BALL_LOW = 1.5        -- m: the ball counts as at his feet below this height
S.CARD_Y = 1.75         -- m above the GROUND: his head (the card is centred on it; the replayed y is his hips)
S.CARD_SIDE = 0.35      -- m to the right of his head (as the camera sees it): where the card starts
S.PASS_SPEED, S.PASS_AWAY = 20, 2.5   -- km/h, m: the ball this fast and this far from him: passed, his card goes
S.FADE = 0.3            -- s: fade in
S.FLIP_X = false        -- true if the overlay comes out mirrored left/right
-- the shot (learnt in the first pass when the ball goes in, shown in the later passes)
S.TOUCH_DIST = 1.0      -- m: the ball this near a player (and below 2.6 m: headers too) is with him
S.CAM_END = { 5, 22 }   -- degrees off straight behind the shooter where every shot camera orbit ends
S.CAM_FLY_FROM = 18     -- m: the game's camera within this of the shooter (in front, a clear view): flown from
S.WIPE = 0.4            -- s: else a wipe over the screen, the camera cutting halfway (when it covers it)
S.CAM_FLY = 1.6       -- s: the shot camera's way in, from the game's camera round to the orbit
S.CAM_NEAR = 1.2        -- m: the shot camera's near clip: a player it passes this close is cut away, not
                        -- seen from inside (the shooter stays 3 m or more from it)
S.MIN_SHOT_SPEED = 0    -- km/h: only a goal whose shot was at least this fast gets the cinematic replay
                        -- (cards, slow-down, camera); 0 = every goal. The default: with nesalib it is
                        -- set in Sider's overlay (modules\goalreplay.ini)
S.TRAIL_LIFE = 0.5     -- s: the ball's trail after the hold: each bit of it fades over this (a comet tail)
S.TRAIL_AFTER = 0.3     -- s after the ball is in: the trail stops growing (and fades away)
S.FREEZE = 0.006        -- replay speed while held (part of the speed before the slow-down)
S.DOWN_PRE = 0.7        -- s: slowing down before the kick
S.LEAD_FRAMES = 20      -- recorded frames before the kick where later passes start slowing
S.HOLD = 5.0            -- s: held (almost frozen): the panorama round him, the cards, the wedge
S.UP = 0.8              -- s: back up to speed (and back to the game's camera)
S.BALL_CARD_DELAY = 1.6 -- s into the hold: the top ball speed card appears (until the hold ends)
S.TABLE_DELAY = 0.35     -- s into the hold: the shot data table starts sweeping in
S.CARD_SWEEP = 0.4       -- s: a card's sweep in
S.CAM_IN = 0.45          -- s: the shot camera glides in (1st pass; later passes glide in while slowing down)
S.FOLLOW_FOV = 50        -- degrees: after the hold the camera stays and follows the ball, widening to this
S.FOLLOW_AFTER_GOAL = 2.0   -- s after the ball is in: the kept camera blends back to the game's (0.5 s)
-- (the shot data table's place, size and perspective: GoalReplay.fx's Panel settings, in ReShade)
S.GOAL_X, S.POST_Z, S.BAR_Y = 52.5, 3.66, 2.44
S.TRACE_AT, S.TRACE_FOR = 0, 0   -- s: log every frame from TRACE_AT for TRACE_FOR (0 = off)
S.PROBE_PLAYERS = false -- RE: log player-link data once per replay (see probe_players)
S.PROBE_FOV = false     -- RE: once a pass, 1 s into the hold, find the game's projection (a 1-3 s pause)
S.SOUND = true          -- the cinematic's sounds (content/goal-replay/sounds: wind, card mechanics)
S.SOUND_VOL = 0.8       -- their volume (0..1)
S.DUCK = 0.0            -- the game's sound (all but the menus) during the cinematic (part of its level; 1 = no fade)
S.DUCK_OUT, S.DUCK_IN = 0.6, 3.0   -- s: fading it out (as the slow-down starts), back in (S.DUCK_HOLD after the goal)
S.KICK_LEAD = 0.5       -- recorded frames: the kick's sound this much before his kick in the replay
S.DUCK_HOLD = 7.0       -- s after the ball is in (our crowd's roar): the game's sound fades back in
S.TRACE_JUMPS = false   -- log what jumps on the screen during the shot slow-down (debugging the cards)
S.LOG_STATUS = false   -- log the replay's state every second (debugging; the events are always logged)
S.NAME_MAX = 20        -- glyphs of a name on the cards (longer: the shirt name)

local MATCH_GLOBAL = "\x83\x79\x2c\x05\x4c\x8b\xfa\x48\x8b\x05"   -- same code BroadCastCam/offside use
local CAM_PREFIX = "\x48\x8b\x0b\x48\x89\x4b\x08\x48\x8b\x01"       -- offside's camera hook site
local REPLAY_HUMAN_VT = 0x142bf7d58
local RH_LIST, RH_ID, RH_POS = 0x128, 0x28, 0x1d8

local function addr(p)
    if type(p) == "cdata" then return tonumber(ffi.cast("uint64_t", p)) end
    return tonumber(p)
end
local function u64at(a) return addr(memory.unpack("u64", memory.read(a, 8))) end
local function u32at(a) return memory.unpack("u32", memory.read(a, 4)) end
local function u16at(a) return memory.unpack("u16", memory.read(a, 2)) end
local function u8at(a) return memory.unpack("u8", memory.read(a, 1)) end
local function fat(a) return memory.unpack("f", memory.read(a, 4)) end
local function valid_ptr(p) return p and p > 0x10000 and p < 0x7fffffffffff end

-- memory check (VirtualQuery); own FFI names, never shared with other modules
local mbi, MBI_SIZE
if not ffi.__goalreplay_vq_cdef then
    ffi.cdef[[
    typedef struct {
        void* BaseAddress; void* AllocationBase; uint32_t AllocationProtect; uint16_t PartitionId;
        size_t RegionSize; uint32_t State; uint32_t Protect; uint32_t Type;
    } goalreplay_MBI;
    size_t goalreplay_VirtualQuery(const void* p, goalreplay_MBI* mbi, size_t len) __asm__("VirtualQuery");
    ]]
    ffi.__goalreplay_vq_cdef = true
end
mbi = ffi.new("goalreplay_MBI")
MBI_SIZE = ffi.sizeof(mbi)

local function readable(p, n)
    if not valid_ptr(p) then return false end
    if ffi.C.goalreplay_VirtualQuery(ffi.cast("void*", p), mbi, MBI_SIZE) == 0 then return false end
    if mbi.State ~= 0x1000 or bit.band(mbi.Protect, 0x101) ~= 0 or bit.band(mbi.Protect, 0xEE) == 0 then
        return false
    end
    return p + n <= addr(mbi.BaseAddress) + tonumber(mbi.RegionSize)
end

-- class name of an object's vtable from MSVC RTTI (vtable[-1] = complete object locator), cached
local rtti_cache = {}
local function rtti(vt)
    if not valid_ptr(vt) then return nil end
    local c = rtti_cache[vt]
    if c ~= nil then return c or nil end
    c = false
    if readable(vt - 8, 8) then
        local col = u64at(vt - 8)
        if readable(col, 0x18) and u32at(col) == 1 then
            local base = col - u32at(col + 0x14)
            local td = base + u32at(col + 0xc)
            if readable(td + 0x10, 64) then
                local s = memory.read(td + 0x10, 64)
                s = s:match("^%.%?AV([^%z]-)@@") or s:match("^%.%?AU([^%z]-)@@")
                if s then c = s end
            end
        end
    end
    rtti_cache[vt] = c
    return c or nil
end
local function class_of(obj)
    if not readable(obj, 8) then return nil end
    return rtti(u64at(obj))
end

local match_global, cam_out, cam_data, speed_data

local function jmp_abs(target)  -- jmp qword ptr [rip+0]; dq target
    return "\xff\x25\x00\x00\x00\x00" .. memory.pack("u64", target)
end

-- The camera: the game writes the active camera into one output struct every frame (+0 look-at,
-- +0xc eye, +0x30 fov), read straight from Lua - no hook. Its address is in the camera system's
-- lea rdx,[out]; if offside.lua has patched that spot, its cave holds it (mov rdx,out) and its data
-- the active camera's vtable (+0x58), used for the class name when there.
-- The camera hook, SHARED with offside.lua like the replay player hook: this is offside.lua's camera
-- cave byte for byte (build_cam_cave below is copied from it), so whichever module loads first
-- installs it and the other reuses it. Every frame the cave saves the game's camera and blends the
-- output toward a target by a weight: cave data +0 weight, +4 look-at target xyz, +0x3c eye target xyz,
-- +0x48 fov target, +0x60 up target xyz, +0x6c near clip target (+0x58 = the active camera's vtable).
-- offside.lua only writes the weight during its own offside events (and back to 0 once after them).
local NEAR_CLIP = 0.5
local CAM_CODE_MAX, CAM_DATA_SIZE = 0x200, 0x70   -- the data follows the code (versions before 3.2: at +0x180)
local function build_cam_cave(out, flag, data, ret)
    local blend = {}
    for _, f in ipairs({ { 0x00, 0x04 }, { 0x04, 0x08 }, { 0x08, 0x0c },     -- look-at
                         { 0x0c, 0x3c }, { 0x10, 0x40 }, { 0x14, 0x44 },     -- eye
                         { 0x18, 0x60 }, { 0x1c, 0x64 }, { 0x20, 0x68 },     -- up
                         { 0x30, 0x48 }, { 0x34, 0x6c } }) do                -- fov, near clip
        blend[#blend + 1] = "\xf3\x0f\x10\x49" .. string.char(f[1]) ..   -- movss xmm1,[rcx+k]  game value
            "\xf3\x0f\x10\x50" .. string.char(f[2]) ..                   -- movss xmm2,[rax+t]  target
            "\xf3\x0f\x5c\xd1" ..                                        -- subss xmm2,xmm1
            "\xf3\x0f\x59\xd0" ..                                        -- mulss xmm2,xmm0
            "\xf3\x0f\x58\xca" ..                                        -- addss xmm1,xmm2
            "\xf3\x0f\x11\x49" .. string.char(f[1])                      -- movss [rcx+k],xmm1
    end
    blend = table.concat(blend)
    return "\x48\xba" .. memory.pack("u64", out) ..   -- mov rdx,out           (replaced lea)
        "\xff\x50\x20" ..                              -- call [rax+20]         camera update (replaced)
        "\x48\xb8" .. memory.pack("u64", data) ..      -- mov rax,data
        "\xff\x40\x10" ..                              -- inc dword [rax+10]
        "\x48\xb9" .. memory.pack("u64", out) ..       -- mov rcx,out
        "\x0f\x10\x09" ..                              -- movups xmm1,[rcx]     game look-at, eye.x
        "\x0f\x11\x48\x14" ..                          -- movups [rax+14],xmm1
        "\x0f\x10\x49\x10" ..                          -- movups xmm1,[rcx+10]  eye.y, eye.z
        "\x0f\x11\x48\x24" ..                          -- movups [rax+24],xmm1
        "\xf3\x0f\x10\x49\x30" ..                      -- movss xmm1,[rcx+30]   fov
        "\xf3\x0f\x11\x48\x34" ..                      -- movss [rax+34],xmm1
        "\x48\x8b\x13" ..                              -- mov rdx,[rbx]         active camera
        "\x48\x89\x50\x50" ..                          -- mov [rax+50],rdx
        "\x48\x8b\x12" ..                              -- mov rdx,[rdx]         its vtable
        "\x48\x89\x50\x58" ..                          -- mov [rax+58],rdx
        "\xf3\x0f\x10\x40\x00" ..                      -- movss xmm0,[rax]      weight
        "\x0f\x57\xc9" ..                              -- xorps xmm1,xmm1
        "\x0f\x2f\xc1" ..                              -- comiss xmm0,xmm1
        "\x0f\x86" .. memory.pack("i32", #blend) ..    -- jbe done
        blend ..
        -- done:
        "\x48\xb8" .. memory.pack("u64", flag) ..      -- mov rax,flag
        "\x0f\xb6\x10" ..                              -- movzx edx,byte [rax]  (replaced)
        jmp_abs(ret)
end

local function init_camera()
    -- (Sider hands search results as pointers: made numbers, like every address here)
    local site = addr(memory.search_process(CAM_PREFIX .. "\x48\x8d\x15"))
    if site then
        local hook = site + #CAM_PREFIX
        local out = hook + 7 + memory.unpack("i32", memory.read(hook + 3, 4))
        cam_out = out
        local flag = hook + 17 + memory.unpack("i32", memory.read(hook + 13, 4))
        if memory.read(hook + 7, 6) ~= "\xff\x50\x20\x0f\xb6\x15" then
            return "camera update code differs - no shot camera"
        end
        if match_global and valid_ptr(u64at(match_global)) then
            return "not installed: loaded during a match (restart the game for the shot camera)"
        end
        local cave = addr(memory.allocate_codecave(CAM_CODE_MAX + CAM_DATA_SIZE))
        cam_data = cave + CAM_CODE_MAX
        memory.write(cam_data, string.rep("\0", CAM_DATA_SIZE))
        memory.write(cave, build_cam_cave(out, flag, cam_data, hook + 17))
        memory.write(cam_data + 0x60, memory.pack("f", 0) .. memory.pack("f", 1) .. memory.pack("f", 0) ..
            memory.pack("f", NEAR_CLIP))
        memory.write(hook, jmp_abs(cave) .. "\x90\x90\x90")   -- over lea (7) + call (3) + movzx (7)
        return "installed at " .. hex(hook)
    end
    site = addr(memory.search_process(CAM_PREFIX .. "\xff\x25\x00\x00\x00\x00"))
    local cave = site and u64at(site + #CAM_PREFIX + 6)
    if cave and memory.read(cave, 2) == "\x48\xba" then
        cam_out = u64at(cave + 2)
        -- only offside's cave, byte for byte (its flag and return read from it): another mod's patch
        -- here is left alone (no shot camera; the overlay still reads the camera output)
        local n = #build_cam_cave(0, 0, 0, 0)
        local data = memory.read(cave + 0xd, 2) == "\x48\xb8" and u64at(cave + 0xf)
        local flag, ret = u64at(cave + n - 25), u64at(cave + n - 8)
        if data and memory.read(cave, n) == build_cam_cave(cam_out, flag, data, ret) then
            cam_data = data
            if fat(cam_data + 0x64) ~= 1 then   -- the up target not set yet (an old cave): level
                memory.write(cam_data + 0x60, memory.pack("f", 0) .. memory.pack("f", 1) .. memory.pack("f", 0) ..
                    memory.pack("f", NEAR_CLIP))
            end
            return "already in place (shared)"
        end
    end
    return cam_out and "unknown patch - no shot camera" or "NOT FOUND"
end

-- The replay player (FL_2027.exe 0x1421738e0, rcx = the player): a hook at its entry saves rcx.
-- SHARED with offside.lua: the cave is byte for byte offside's (it also holds the speed mode offside
-- uses to freeze the replay; mode 0 = the game's speed), data at cave+0x60, so whichever module loads
-- first installs it and the other reuses it, in either order.
local SPEED_ENTRY = "\x48\x83\xec\x38\x83\x39\x05\x0f\x28\xe9\x4c\x8b\xc1\xc7\x41\x18\x00\x00\x00\x00"
local SPEED_AFTER = "\x0f\x85\x68\x01\x00\x00\x44\x0f\x29\x04\x24"
local SPEED_DATA = 0x60
local function init_replay_hook()
    local entry = memory.search_process(SPEED_ENTRY .. SPEED_AFTER)
    if entry then
        entry = addr(entry)
        if match_global and valid_ptr(u64at(match_global)) then
            return "not installed: reloaded during a match (restart the game)"
        end
        local cave = addr(memory.allocate_codecave(128))
        local data = cave + SPEED_DATA
        memory.write(data, string.rep("\0", 0x10))
        memory.write(cave, "\x48\xb8" .. memory.pack("u64", data) ..   -- mov rax,data
            "\x48\x89\x48\x08" ..                                    -- mov [rax+8],rcx  the player
            "\x80\x38\x00" ..                                        -- cmp byte [rax],0
            "\x74\x0f" ..                                            -- je normal
            "\x80\x38\x02" ..                                        -- cmp byte [rax],2
            "\x74\x05" ..                                            -- je force
            "\x0f\x57\xc9" ..                                        -- xorps xmm1,xmm1  speed 0
            "\xeb\x05" ..                                            -- jmp normal
            "\xf3\x0f\x10\x48\x04" ..                                -- force: movss xmm1,[rax+4]
            SPEED_ENTRY ..                                           -- normal: moved prologue
            jmp_abs(entry + #SPEED_ENTRY))
        memory.write(entry, jmp_abs(cave) .. string.rep("\x90", #SPEED_ENTRY - 14))
        speed_data = data
        return "installed at " .. hex(entry)
    end
    local after = memory.search_process(string.rep("\x90", #SPEED_ENTRY - 14) .. SPEED_AFTER)
    local cave = after and u64at(addr(after) - 8)
    -- only offside's cave (3.5+: data at +0x60, the speed modes): another mod's patch is left alone
    if cave and memory.read(cave, 2) == "\x48\xb8" and u64at(cave + 2) == cave + SPEED_DATA
        and memory.read(cave + 10, 14) == "\x48\x89\x48\x08\x80\x38\x00\x74\x0f\x80\x38\x02\x74\x05" then
        speed_data = u64at(cave + 2)
        return "already in place (shared), data " .. hex(speed_data)
    end
    return after and "patched by another mod - goal replays left alone" or "NOT FOUND"
end

local function init()
    local mg = memory.search_process(MATCH_GLOBAL)
    if mg then match_global = addr(mg) + 14 + memory.unpack("i32", memory.read(mg + 10, 4)) end
    local camhook = init_camera()
    local hook = init_replay_hook()
    log(string.format("goalreplay %s: match global %s, camera output %s, camera hook %s, replay player hook %s",
        m.version, match_global and hex(match_global) or "NOT FOUND", cam_out and hex(cam_out) or "NOT FOUND",
        camhook, hook))
end

local function stamp() return os.date("%H:%M:%S") end

-- the out-of-play reason (3 = goal, 4 ball out, 5 foul), nil when it does not read (it flickers)
local function out_of_play_reason()
    local g = match_global and u64at(match_global)
    if not valid_ptr(g) or not readable(g + 0x270, 8) then return nil end
    local mi = u64at(g + 0x270)
    if not readable(mi, 0x1580) then return nil end
    return u8at(mi + 0x1574)
end

-- (nil and why not, for the log)
local function replay_player()
    local p = speed_data and u64at(speed_data + 8)
    if not readable(p, 0x244) then return nil, "no replay player" end
    if u32at(p) ~= 5 then return nil, string.format("replay player %s state %d", hex(p), u32at(p)) end
    local h = u64at(p + RH_LIST)
    if valid_ptr(h) and readable(h, 8) and u64at(h) == REPLAY_HUMAN_VT then return p end
    return nil, string.format("replay player %s: human 0 %s, class %s", hex(p), hex(h or 0),
        valid_ptr(h) and readable(h, 8) and hex(u64at(h)) or "?")
end

-- the overlay state in the add-on (found by name; retried every 2 s until ReShade has loaded it)
local state, state_tried, state_cap = nil, -100, 64
if not ffi.__goalreplay_state_cdef then
    ffi.cdef[[
    typedef struct { uint32_t seq; uint32_t count; float v[64]; } goalreplay_state;
    void* goalreplay_GetModuleHandleA(const char* name) __asm__("GetModuleHandleA");
    void* goalreplay_GetProcAddress(void* module, const char* name) __asm__("GetProcAddress");
    ]]
    ffi.__goalreplay_state_cdef = true
end
-- the add-on since v1.9 holds 128 floats and says so (goalreplay_overlay_capacity); an older one 64
if not ffi.__goalreplay_state128_cdef then
    ffi.cdef[[ typedef struct { uint32_t seq; uint32_t count; float v[128]; } goalreplay_state128; ]]
    ffi.__goalreplay_state128_cdef = true
end
local function find_state(now)
    if state or now - state_tried < 2 then return state end
    state_tried = now
    local h = ffi.C.goalreplay_GetModuleHandleA("goalreplay_overlay.addon64")
    local p = h ~= nil and ffi.C.goalreplay_GetProcAddress(h, "goalreplay_overlay_state")
    if p and p ~= nil then
        local cap = ffi.C.goalreplay_GetProcAddress(h, "goalreplay_overlay_capacity")
        state_cap = (cap ~= nil) and tonumber(ffi.cast("uint32_t*", cap)[0]) or 64
        state = ffi.cast(state_cap >= 128 and "goalreplay_state128*" or "goalreplay_state*", p)
        log(string.format("goalreplay: overlay add-on found (%d values%s)", state_cap,
            state_cap < 128 and ": an old add-on, no player names - restart the game" or ""))
    elseif not m.warned then
        m.warned = true
        log("goalreplay: goalreplay_overlay.addon64 not loaded (ReShade add-on in the game folder?) - nothing drawn")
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

-- The game updates players and camera at its own tick rate (about 60 a second, seen in the v1.1
-- trace), the display can run faster (75 fps there: every 4th frame repeated the last values), and
-- the game draws between its ticks. So each frame is a "sample" (player position + camera); a changed
-- sample starts a new tick, and what is drawn is interpolated between the last two ticks by the time
-- since the newest one, like the game's own drawing: smooth at any frame rate.
-- sample: { x, y, z (player), eye x y z, look x y z, up x y z, fov, near, far, ball x y z }
local SAMPLE_N = 18
local function camera_sample(h, bx, by, bz)
    if not cam_out or not readable(cam_out, 0x3c) then return nil end
    local s = { h[1], h[2], h[3] }
    for i, off in ipairs({ 0xc, 0x10, 0x14, 0, 4, 8, 0x18, 0x1c, 0x20, 0x30, 0x34, 0x38 }) do
        s[3 + i] = fat(cam_out + off)
    end
    s[16], s[17], s[18] = bx, by, bz
    return s
end
local function changed(a, b)
    for i = 1, SAMPLE_N do if a[i] ~= b[i] then return true end end
    return false
end
-- a cut (camera jump, new player followed): no interpolation across it
local function is_cut(a, b)
    local dx, dy, dz = a[4] - b[4], a[5] - b[5], a[6] - b[6]
    local px, pz = a[1] - b[1], a[3] - b[3]
    return dx * dx + dy * dy + dz * dz > 25 or px * px + pz * pz > 1 or math.abs(a[13] - b[13]) > 0.3 * b[13]
end
local function lerp_sample(a, b, k)
    local out = {}
    for i = 1, SAMPLE_N do out[i] = a[i] + (b[i] - a[i]) * k end
    return out
end
-- Each tick gets a time on a steady clock: one tick period (dt, the average gap between new samples)
-- after the last, pulled slowly toward when it was seen (never later: it had happened by then). Seen
-- times alone land on display frames (13 ms steps at 75 fps) and would bring the steps back. Drawn
-- one tick period (+ a little) in the past, between the two ticks around that time.
local function tick(t, s, now)
    if not t.list then t.list, t.dt = {}, 1 / 60 end
    local L = t.list
    local last = L[#L]
    -- A jump (is_cut) is only taken when the next new sample agrees with it: the game sometimes
    -- writes another camera there for a single frame (one behind the goal, while the shot camera
    -- holds), which is never on the screen. (A cut we make ourselves, t.cut, is taken at once.)
    if last and not t.cut and changed(s, last.s) and is_cut(s, last.s) then
        -- (agreeing: a new sample close to it, or the same one still there after 0.08 s)
        local p = t.pending
        if not (p and not changed(s, p)) then t.pending, t.pending_at = s, now end
        if not (p and ((changed(s, p) and not is_cut(s, p)) or (not changed(s, p) and now - t.pending_at > 0.08))) then
            s = last.s
        end
    end
    if not last or changed(s, last.s) then
        t.pending = nil
        local tt = now
        if last then
            local d = now - last.at
            if d > 0.004 and d < 0.05 then t.dt = t.dt + (d - t.dt) * 0.05 end
            local pred = last.t + t.dt
            tt = math.max(last.t + 0.002, math.min(now, pred + (now - pred) * 0.1))
        end
        if t.cut or (last and is_cut(s, last.s)) then
            t.resets = (t.resets or 0) + 1
            L = {}
            t.list, t.cut = L, nil
        end
        L[#L + 1] = { t = tt, at = now, s = s }
        if #L > 4 then table.remove(L, 1) end
    end
    local r = now - t.dt - 0.004
    if r <= L[1].t then return L[1].s end
    for i = #L, 2, -1 do
        local a, b = L[i - 1], L[i]
        if a.t <= r then
            return lerp_sample(a.s, b.s, math.min(1, (r - a.t) / (b.t - a.t)))
        end
    end
    return L[#L].s
end

-- camera projection to "raw" screen units (y -1..1 bottom to top, x the same scale, 0 = centre)
local cam = {}
local function set_camera(s)
    local ex, ey, ez = s[4], s[5], s[6]
    local fx, fy, fz = s[7] - ex, s[8] - ey, s[9] - ez
    local n = math.sqrt(fx * fx + fy * fy + fz * fz)
    local fov = s[13]
    if n < 1e-4 or not (fov > 0.001 and fov < 3) then return false end
    fx, fy, fz = fx / n, fy / n, fz / n
    local ux, uy, uz = s[10], s[11], s[12]
    if not (ux * ux + uy * uy + uz * uz > 0.25) then ux, uy, uz = 0, 1, 0 end
    -- right = f x up, true up = right x f
    local rx, ry, rz = fy * uz - fz * uy, fz * ux - fx * uz, fx * uy - fy * ux
    n = math.sqrt(rx * rx + ry * ry + rz * rz)
    if n < 1e-4 then return false end
    rx, ry, rz = rx / n, ry / n, rz / n
    cam.e = { ex, ey, ez }
    cam.f = { fx, fy, fz }
    cam.u = { ry * fz - rz * fy, rz * fx - rx * fz, rx * fy - ry * fx }
    cam.r = S.FLIP_X and { -rx, -ry, -rz } or { rx, ry, rz }
    cam.k = 1 / math.tan(fov / 2)
    cam.near, cam.far = s[14], s[15]
    return true
end
local function project(x, y, z)
    local dx, dy, dz = x - cam.e[1], y - cam.e[2], z - cam.e[3]
    local d = dx * cam.f[1] + dy * cam.f[2] + dz * cam.f[3]
    if d < 0.3 then return nil end
    local s = cam.k / d
    return (dx * cam.r[1] + dy * cam.r[2] + dz * cam.r[3]) * s, (dx * cam.u[1] + dy * cam.u[2] + dz * cam.u[3]) * s, d
end
-- x y z projected, or when it is behind the camera the point where the line from a (in front) to it
-- leaves the picture (the shot wedge's goal corners while the camera does not face the goal)
local function project_from(ax, ay, az, x, y, z)
    local sx, sy = project(x, y, z)
    if sx then return sx, sy end
    local da = (ax - cam.e[1]) * cam.f[1] + (ay - cam.e[2]) * cam.f[2] + (az - cam.e[3]) * cam.f[3]
    local dc = (x - cam.e[1]) * cam.f[1] + (y - cam.e[2]) * cam.f[2] + (z - cam.e[3]) * cam.f[3]
    if da <= 0.35 or da - dc < 1e-6 then return nil end
    local t = (da - 0.35) / (da - dc)
    return project(ax + (x - ax) * t, ay + (y - ay) * t, az + (z - az) * t)
end

-- the 22 replayed players' positions, nil while not filled (all zero on a replay's first frames)
local function humans(p)
    local t, any = {}, false
    for i = 0, 21 do
        local h = u64at(p + RH_LIST + i * 8)
        -- an empty slot (a player sent off, or a short team) is off the pitch like one far away
        local ok = readable(h, RH_POS + 12)
        local x, y, z = 1e4, 0, 1e4
        if ok then x, y, z = fat(h + RH_POS), fat(h + RH_POS + 4), fat(h + RH_POS + 8) end
        if ok and x == x and z == z and math.abs(x) < 70 and math.abs(z) < 50 then
            if x ~= 0 or z ~= 0 then any = true end
            t[i] = { x, y, z }
        else
            -- off the pitch (sent off, substituted?): kept out of the way, never the nearest
            t[i] = { 1e4, 0, 1e4, off = true }
        end
    end
    if not any then return nil, "replayed humans not filled yet (all 0)" end
    return t
end
-- why a frame stopped early (logged once each time it changes)
local function why(ev, now, text)
    if ev.why ~= text then
        ev.why = text
        log(string.format("goalreplay:   %.1f s: %s", now - ev.t0, text or "drawing"))
    end
end

-- PROBE (S.PROBE_FOV): does the game draw with the fov we project with? Once a pass, held: the camera
-- output's fields, then every projection matrix in memory (row 0 = k/aspect 0 0 0, row 1 = 0 k 0 0, a
-- +-1 in the w column/row), each with its k against ours (1.000 = right; above = drawn narrower).
local function probe_fov(k, fov)
    local o = {}
    for off = 0x24, 0x5c, 4 do o[#o + 1] = string.format("%x:%.4g", off, fat(cam_out + off)) end
    log(string.format("goalreplay: PROBE fov: ours %.3f deg (k %.4f); camera output %s",
        math.deg(fov), k, table.concat(o, " ")))
    local t0, hits, seen = os.clock(), 0, {}
    local fl = ffi.new("float[16]")
    local u = ffi.cast("uint32_t*", fl)
    local a = 0x10000
    while a < 0x7fffffff0000 and hits < 40 do
        if ffi.C.goalreplay_VirtualQuery(ffi.cast("void*", a), mbi, MBI_SIZE) == 0 then break end
        local base, size = addr(mbi.BaseAddress), tonumber(mbi.RegionSize)
        if mbi.State == 0x1000 and mbi.Protect == 0x04 and mbi.Type == 0x20000 and size < 0x40000000 then
            local q = ffi.cast("const uint32_t*", base)
            local qf = ffi.cast("const float*", base)
            for i = 0, size / 4 - 16 do
                if q[i + 1] == 0 and q[i + 2] == 0 and q[i + 3] == 0 and q[i + 4] == 0 and q[i + 6] == 0
                    and q[i + 7] == 0 and q[i] ~= 0 then
                    local m0, m5 = qf[i], qf[i + 5]
                    if m0 > 0.2 and m0 < 8 and m5 > 0.2 and m5 < 8 and m5 / m0 > 0.9 and m5 / m0 < 3.5
                        and (math.abs(math.abs(qf[i + 11]) - 1) < 1e-4 or math.abs(math.abs(qf[i + 14]) - 1) < 1e-4) then
                        local key = string.format("%.4f %.4f", m0, m5)
                        if not seen[key] then
                            seen[key] = true
                            hits = hits + 1
                            log(string.format("goalreplay: PROBE   %s: m00 %.4f m11 %.4f (aspect %.4f) m22 %.4g m23 %.4g m32 %.4g -> k / ours %.4f",
                                hex(base + i * 4), m0, m5, m5 > 0 and m5 / m0 or 0, qf[i + 10], qf[i + 11], qf[i + 14], m5 / k))
                            if hits >= 40 then break end
                        end
                    end
                end
            end
        end
        a = base + size
    end
    log(string.format("goalreplay: PROBE fov: %d projection matrices (%.1f s)", hits, os.clock() - t0))
end

-- PROBE (player info RE, S.PROBE_PLAYERS): once per replay player, logs what could tie a replayed
-- human to the game's player: the team ids, whether the raw player database (pesdb Player.bin,
-- 312-byte records, id at +8, name at +68) sits in memory, and for each replayed human the
-- id-sized numbers and the classes of the objects it points to (one level deeper for human 0).
local probed = {}
local DB_SIG = "\x00\x00\x00\x00\x00\x00\x00\x00\x5b\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x50" ..
    "\x00\x00\x00\x00\x00\x00\x00\x51\x00\x20\x88\x92\x2b\x15\x60\x53\xa8\x09\x90\x2a"
local function hexdump(a, n)
    local s, t = memory.read(a, n), {}
    for i = 1, #s do t[i] = string.format("%02x", s:byte(i)) end
    return table.concat(t)
end
local function id_values(a, n)
    local t = {}
    for off = 0, n - 4, 4 do
        local v = u32at(a + off)
        if v >= 1000 and v <= 400000 then t[#t + 1] = string.format("+%x=%d", off, v) end
    end
    return table.concat(t, " ")
end
local function links_of(a, n)
    local t = {}
    for off = 0, n - 8, 8 do
        local q = u64at(a + off)
        if valid_ptr(q) and q ~= a then
            local c = class_of(q)
            if c then t[#t + 1] = { off = off, q = q, c = c } end
        end
    end
    return t
end
local function probe_players(ctx, p)
    if probed[p] then return end
    probed[p] = true
    log(string.format("goalreplay: PROBE teams: home %s, away %s", tostring(ctx.home_team), tostring(ctx.away_team)))
    local db = memory.search_process(DB_SIG)
    log("goalreplay: PROBE raw player database in memory: " .. (db and hex(addr(db)) or "not found"))
    local nm = memory.search_process("Lionel Messi\0")
    if nm then
        nm = addr(nm)
        log(string.format("goalreplay: PROBE 'Lionel Messi' at %s: the 72 bytes before it %s", hex(nm),
            readable(nm - 72, 72) and hexdump(nm - 72, 72) or "unreadable"))
    end
    for i = 0, 21 do
        local h = u64at(p + RH_LIST + i * 8)
        if readable(h, 0x600) then
            log(string.format("goalreplay: PROBE human %d %s (%s) ids: %s", i, hex(h), class_of(h) or "?", id_values(h, 0x600)))
            if i == 0 or i == 11 then
                local l = links_of(h, 0x600)
                local t = {}
                for _, x in ipairs(l) do t[#t + 1] = string.format("+%x %s", x.off, x.c) end
                log(string.format("goalreplay: PROBE human %d links: %s", i, table.concat(t, ", ")))
                for _, x in ipairs(l) do
                    if readable(x.q, 0x400) then
                        log(string.format("goalreplay: PROBE   human %d +%x %s %s ids: %s", i, x.off, x.c, hex(x.q), id_values(x.q, 0x400)))
                    end
                end
            end
        end
    end
end

-- speed (km/h) over a history of { f = recorded frame, x, z }
local function speed_of(hist, span)
    local a, b = hist[1], hist[#hist]
    if not a or b.f - a.f < (span or 2) then return nil end
    local dx, dz = b.x - a.x, b.z - a.z
    return math.sqrt(dx * dx + dz * dz) / ((b.f - a.f) / S.REC_FPS) * 3.6
end
local function push(hist, f, x, z, frames)
    local last = hist[#hist]
    if last and last.f >= f then return end
    hist[#hist + 1] = { f = f, x = x, z = z }
    while hist[1].f < f - frames do table.remove(hist, 1) end
end

-- The game's own volumes (floats 0..1; the chain SoundServer.lua uses, same code in FL26 and FL27):
-- [[[[0x143aa1178] + 0x88] + 0x498] + 0x7c0] + 0x730 = music, +0x40 stadium music, +0x50 commentary,
-- +0xa0 crowd, +0xf0 announcer, +0x190 the field (ball, players; -0x50 the menus, left alone). The
-- cinematic fades them down (S.DUCK) and back; the values it started from are kept in ffi (survives a
-- reload), so a reload mid-fade puts them back.
local VOL_ROOT, VOL_CHAIN, DUCKED = 0x143aa1178, { 0x88, 0x498, 0x7c0 }, { 0, 0x40, 0x50, 0xa0, 0xf0, 0x190 }
local duck   -- { at, orig = {...}, k = level now (1 = the game's), to, rate, t }
local function volume_base()
    local a = VOL_ROOT
    for _, off in ipairs(VOL_CHAIN) do
        if not readable(a, 8) or not valid_ptr(u64at(a)) then return nil end
        a = u64at(a) + off
    end
    if not readable(a, 8) or not valid_ptr(u64at(a)) then return nil end
    a = u64at(a) + 0x730
    return readable(a, 0x194) and a or nil
end
-- (a value that is not the one we wrote last was set by someone else - SoundServer.lua's page, the
-- game's options: it becomes the level to come back to, so their change is kept)
local function duck_write(k)
    duck.last = duck.last or {}
    for i, off in ipairs(DUCKED) do
        local now_v = fat(duck.at + off)
        if duck.last[i] and math.abs(now_v - duck.last[i]) > 1e-4 and now_v >= 0 and now_v <= 4 then
            duck.orig[i] = now_v
        end
        duck.last[i] = duck.orig[i] * k
        memory.write(duck.at + off, memory.pack("f", duck.last[i]))
    end
end
-- fade the music and the crowd to `to` (0..1 of the game's levels) over `secs`
local function duck_to(to, secs)
    if not duck then
        if to >= 1 then return end
        local at = volume_base()
        if not at then return end
        local orig = {}
        for i, off in ipairs(DUCKED) do
            orig[i] = fat(at + off)
            if not (orig[i] >= 0 and orig[i] <= 4) then return end   -- not volumes: leave it
        end
        duck = { at = at, orig = orig, k = 1, t = os.clock() }
        ffi.__goalreplay_duck = { at = at, orig = orig }
        log(string.format("goalreplay:   the game's sound fades out (music %.2f, stadium %.2f, commentary %.2f, crowd %.2f, announcer %.2f, field %.2f)",
            orig[1], orig[2], orig[3], orig[4], orig[5], orig[6]))
    end
    duck.to, duck.rate = to, 1 / math.max(secs, 0.001)
end
local function duck_step()
    if not duck then return end
    local now = os.clock()
    local dt = math.min(now - duck.t, 0.1)
    duck.t = now
    duck.k = duck.k + math.max(-duck.rate * dt, math.min(duck.rate * dt, duck.to - duck.k))
    duck_write(duck.k)
    if duck.k >= 1 and duck.to >= 1 then duck, ffi.__goalreplay_duck = nil, nil end
end
local function duck_off()   -- back at once
    if duck then duck.to, duck.k = 1, 1 duck_write(1) duck, ffi.__goalreplay_duck = nil, nil end
end

-- a sound from content/goal-replay/sounds (Sider's audio: a new object a play, kept until long done)
local playing = {}
local function sound(ctx, name, vol)
    if not (S.SOUND and audio) then return end
    local snd = audio.new(ctx.sider_dir .. "content\\goal-replay\\sounds\\" .. name .. ".wav")
    if not snd then return end
    snd:set_volume((vol or 1) * S.SOUND_VOL)
    snd:play()
    playing[#playing + 1] = snd
    if #playing > 8 then table.remove(playing, 1) end
end

local function smooth(t) t = math.max(0, math.min(1, t)) return t * t * (3 - 2 * t) end

-- The replay speed, through the replay player hook shared with offside.lua (mode byte at data+0:
-- 0 the game's, 2 forced to the float at data+4, in recorded frames a call).
local speed_forced = false
local function set_speed(v)
    if not speed_data then return end
    memory.write(speed_data + 4, memory.pack("f", math.max(0.002, v)))
    memory.write(speed_data, "\2")
    speed_forced = true
end
-- the shot camera's target and weight (cave data, see init_camera); the weight is written back to 0
-- once when it ends (offside.lua does the same for its own events)
local cam_w = 0
local cam_recent, cam_seen_n, cam_foreign_t = {}, nil, nil   -- (see camera_taken)
local function shot_camera(lx, ly, lz, ex, ey, ez, fov, w)
    local f = function(v) return memory.pack("f", v) end
    memory.write(cam_data + 0x04, f(lx) .. f(ly) .. f(lz))
    memory.write(cam_data + 0x3c, f(ex) .. f(ey) .. f(ez))
    memory.write(cam_data + 0x48, f(fov))
    memory.write(cam_data + 0x6c, f(S.CAM_NEAR))
    memory.write(cam_data, f(w))
    cam_w = w
    cam_recent[#cam_recent + 1] = { ex, ey, ez, w }
    if #cam_recent > 8 then table.remove(cam_recent, 1) end
end
local function shot_camera_off()
    if cam_w ~= 0 and cam_data then
        memory.write(cam_data, memory.pack("f", 0))
        memory.write(cam_data + 0x6c, memory.pack("f", NEAR_CLIP))   -- the shared default (offside's)
    end
    cam_w = 0
    cam_recent, cam_foreign_t = {}, nil
end
-- Another camera mod writing the camera output after us (a later hook, a mod's own cave): at full
-- weight, every camera update (the cave's count, data +0x10) leaves one of the eyes we wrote lately in
-- the output. When it holds another eye for 0.3 s, that mod has the camera: ours goes for the pass.
local function camera_taken(now)
    if #cam_recent < 8 or not readable(cam_out, 0x18) then return false end
    for _, e in ipairs(cam_recent) do if e[4] < 1 then cam_foreign_t = nil return false end end
    local n = u32at(cam_data + 0x10)
    if n == cam_seen_n then return false end   -- no camera update since the last look
    cam_seen_n = n
    local x, y, z = fat(cam_out + 0xc), fat(cam_out + 0x10), fat(cam_out + 0x14)
    for _, e in ipairs(cam_recent) do
        if (e[1] - x) ^ 2 + (e[2] - y) ^ 2 + (e[3] - z) ^ 2 < 1e-4 then cam_foreign_t = nil return false end
    end
    cam_foreign_t = cam_foreign_t or now
    return now - cam_foreign_t > 0.3
end

-- FreeCam (3.x) replaces the camera where the game copies it on to the picture, after the camera
-- output: while it is on, the screen shows its camera, not ours nor the one we project with. Its
-- copy hook: the game's camera copy (FL_2027.exe 0x141eaed30: 48 3b ca 74 10, then this - the first
-- 140 bytes after, the shortest run found once in the exe; the start alone is in 70 copy functions)
-- starts with a jmp to its cave, which begins: mov rax,<camera block>; cmp rcx,rax; jne +7;
-- mov [rip+x],rdx; cmp dword [rip+flag],0.
local FREECAM_COPY = ("8b0289018b42048941048b42088941084c8d420c4c8d490c4d3bc87416418b00418901418b400441894104" ..
    "418b4008418941084c8d42184c8d49184d3bc87416418b00418901418b400441894104418b4008418941084c8d4224" ..
    "4c8d49244d3bc87416418b00418901418b400441894104418b4008418941088b42308941308b42348941348b42388941388b")
    :gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end)
local freecam_flag, freecam_looked, freecam_again
local function find_freecam()
    freecam_looked = true
    local site = addr(memory.search_process(FREECAM_COPY))
    if not (site and memory.read(site - 5, 1) == "\xe9") then return end
    local cave = site + memory.unpack("i32", memory.read(site - 4, 4))
    if readable(cave, 29) and memory.read(cave, 2) == "\x48\xb8" and u64at(cave + 2) == cam_out
        and memory.read(cave + 10, 8) == "\x48\x39\xc1\x75\x07\x48\x89\x15"
        and memory.read(cave + 22, 2) == "\x83\x3d" and memory.read(cave + 28, 1) == "\0" then
        local flag = cave + 29 + memory.unpack("i32", memory.read(cave + 24, 4))
        if readable(flag, 4) then
            freecam_flag = flag
            log(string.format("goalreplay: FreeCam found (on/off at %s): goal replays left to it while it is on", hex(flag)))
        end
    end
end
local function freecam_on()
    if not freecam_looked then find_freecam() end
    return freecam_flag and u32at(freecam_flag) ~= 0
end
local function release_speed()
    if speed_forced and speed_data then memory.write(speed_data, "\0") end
    speed_forced = false
end

-- The shot camera styles: each shot picks one (never the last one again) and random values in its
-- ranges, so no two shots look the same. a = degrees round the shooter where it starts (0 = behind
-- him, the goal ahead; 180 = in front of him, facing him), pan = degrees it orbits him while held
-- (a panorama: slow start, fast middle, slow end),
-- back = m from him, push = m it moves in, h = eye height m, fov = degrees, zoom = degrees it narrows,
-- ahead = m the aim leads him toward the goal (it always pivots on him: aimed at his chest, at most a
-- step or so ahead, so he stays framed while it orbits). One side or the other at random.
-- Whatever the start, every orbit ends behind him with the goal ahead (S.CAM_END off straight
-- behind, over his shoulder on the side it came round).
local CAM_STYLES = {
    { name = "sweeping round from his side", a = { 80, 115 }, back = { 4.5, 5.5 }, push = { 1.2, 2.0 },
      h = { 1.0, 1.5 }, fov = { 40, 48 }, zoom = { 6, 12 }, ahead = 1.2 },
    { name = "low, side-on", a = { 60, 90 }, back = { 4.0, 5.0 }, push = { 0.5, 1.2 },
      h = { 0.6, 1.0 }, fov = { 36, 44 }, zoom = { 6, 12 }, ahead = 0.6 },
    { name = "raised, round to behind", a = { 45, 75 }, back = { 6.5, 8.0 }, push = { 1.5, 2.5 },
      h = { 1.9, 2.5 }, fov = { 34, 40 }, zoom = { 4, 10 }, ahead = 1.5 },
    { name = "from in front, round to behind", a = { 145, 170 }, back = { 3.5, 4.5 }, push = { 0.3, 0.8 },
      h = { 0.9, 1.3 }, fov = { 38, 46 }, zoom = { 6, 12 }, ahead = 0.6 },
    { name = "wide orbit", a = { 110, 150 }, back = { 5.0, 6.0 }, push = { 0.3, 0.8 },
      h = { 1.2, 1.7 }, fov = { 44, 50 }, zoom = { 2, 6 }, ahead = 0.6 },
}
local last_style
local last_look   -- the last goal's random card layout (never twice in a row)

-- Sider's overlay (through nesalib, when it is there): settings kept in modules\goalreplay.ini
local helper
local OVERLAY = {
    { ui = "Cinematic only for shots from: %d km/h  [0 = every goal]", prop = "min_shot_speed",
      prevf = function(v) return math.max(v - 5, 0) end, nextf = function(v) return math.min(v + 5, 200) end },
    { ui = "Wipe over the cut into the cinematic: %d  [1 = on, 0 = a plain cut]", prop = "wipe",
      prevf = function(v) return 0 end, nextf = function(v) return 1 end },
}
local GAME_INFO = {   -- settings only (nothing in memory)
    min_shot_speed = { base = "none", offs = 0, format = "f", len = 4, def = S.MIN_SHOT_SPEED, save_as = "%d" },
    wipe = { base = "none", offs = 0, format = "f", len = 4, def = 0, save_as = "%d" },
}
-- The teams' colours, as the scoreboard (common\scoreboards.lua) keeps them: its
-- content\scoreboards\team_colors.ini, "team id = colour name". Each name as a colour for the
-- cards' accent (black, a poor accent on the dark cards, as silver).
local TEAM_RGB = {
    red = { 225, 25, 35 }, red2 = { 190, 15, 30 }, brightred = { 255, 45, 45 }, claret = { 150, 30, 65 },
    orange = { 255, 125, 20 }, yellow = { 255, 215, 30 }, yellow2 = { 240, 190, 0 }, green = { 30, 170, 80 },
    blue = { 30, 80, 220 }, navyblue = { 35, 55, 130 }, skyblue = { 110, 190, 255 },
    white = { 240, 240, 240 }, white2 = { 230, 228, 215 }, black = { 200, 200, 210 },
}
local team_colors = {}
local function load_team_colors(ctx)
    local f = io.open(ctx.sider_dir .. "content\\scoreboards\\team_colors.ini", "r")
    if not f then return end
    local n = 0
    for line in f:lines() do
        local id, name = line:match("^(%d+)%s*=%s*([%w_]+)")
        if id then
            team_colors[tonumber(id)] = name:lower()
            n = n + 1
        end
    end
    f:close()
    log(string.format("goalreplay: %d team colours from the scoreboard's team_colors.ini", n))
end
-- a team's colour packed for the shader (r * 65536 + g * 256 + b), or nil
local function team_rgb(team)
    local c = team and TEAM_RGB[team_colors[team] or ""]
    return c and c[1] * 65536 + c[2] * 256 + c[3]
end
-- The scoring team's colour, packed, and where it came from: the shirt of the kit it wears in this
-- match (Sider's kits: its first colour not near black, else its second, else the kit's own colour),
-- else the scoreboard's team colour; or nil
local function hex_rgb(s)
    if type(s) == "string" and s:match("^#%x%x%x%x%x%x$") then
        return tonumber(s:sub(2, 3), 16), tonumber(s:sub(4, 5), 16), tonumber(s:sub(6, 7), 16)
    end
end
local function scoring_rgb(ctx, home)
    local team, k = home and ctx.home_team or ctx.away_team, ctx.kits
    if team and k and k.get_current_kit_id and k.get then
        local kid = k.get_current_kit_id(home and 0 or 1)
        local cfg = type(kid) == "number" and k.get(team, kid)
        if type(cfg) == "table" then
            local any
            for _, name in ipairs({ "ShirtColor1", "ShirtColor2", "UniColor_Color1" }) do
                local r, g, b = hex_rgb(cfg[name])
                any = any or r
                if r and r + g + b > 180 then return r * 65536 + g * 256 + b, "the kit's " .. name end
            end
            -- a dark kit (black would not show on the dark cards): silver
            if any then return 200 * 65536 + 200 * 256 + 210, "the kit (dark: silver)" end
        end
    end
    local c = team_rgb(team)
    return c, c and "the scoreboard's team_colors.ini" or "none (the fixed accent)"
end

local function min_shot_speed()
    local st = helper and helper.get_settings()
    return st and tonumber(st.min_shot_speed) or S.MIN_SHOT_SPEED
end
local function wipe_on()
    local st = helper and helper.get_settings()
    return st ~= nil and tonumber(st.wipe) == 1   -- (off by default: a plain cut)
end
local function rnd(r) return r[1] + (r[2] - r[1]) * math.random() end
local function pick_style()
    local i
    repeat i = math.random(#CAM_STYLES) until i ~= last_style
    last_style = i
    local st, side = CAM_STYLES[i], math.random() < 0.5 and -1 or 1
    local c = { name = st.name, a0 = rnd(st.a) * side, b0 = rnd(st.back), h = rnd(st.h), f0 = rnd(st.fov), ahead = st.ahead }
    c.a1 = rnd(S.CAM_END) * side
    c.b1 = c.b0 - rnd(st.push)
    c.f1 = c.f0 - rnd(st.zoom)
    log(string.format("goalreplay:   shot camera: %s (%.0f -> %.0f deg, %.1f -> %.1f m, %.1f m high, fov %.0f -> %.0f)",
        c.name, c.a0, c.a1, c.b0, c.b1, c.h, c.f0, c.f1))
    return c
end

-- the shot's numbers: the angle the goal mouth opens from where it was taken (degrees) and expected
-- goals (our own simple model from that angle and the distance; not the game's)
local atan2 = math.atan2 or math.atan
local function shot_numbers(shot)
    local x, y = math.abs(shot.goal - shot.x), shot.z
    local a = atan2(2 * S.POST_Z * x, x * x + y * y - S.POST_Z * S.POST_Z)
    if a < 0 then a = a + math.pi end
    shot.angle = math.deg(a)
    shot.xg = 1 / (1 + math.exp(-(-0.6 - 0.10 * shot.dist + 1.5 * a)))
    return shot
end

-- NAME FONT (generated by content/goal-replay/make_names_font.py: do not edit by hand)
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
}
local NAME_ADV = { 0.1979, 0.4896, 0.4792, 0.4688, 0.4896, 0.4479, 0.4167, 0.4896, 0.5104, 0.2083, 0.3750, 0.4792, 0.4271, 0.5833, 0.5208, 0.4792, 0.4688, 0.4896, 0.4896, 0.4583, 0.3646, 0.4896, 0.4375, 0.6354, 0.4271, 0.3750, 0.4062, 0.4167, 0.2500, 0.3854, 0.3958, 0.4271, 0.4062, 0.3854, 0.3750, 0.4271, 0.3854, 0.3646, 0.1667, 0.1354, 0.4896, 0.2812, 0.2500, 0.2500, 0.4896, 0.4896, 0.4896, 0.4896, 0.4896, 0.4896, 0.7292, 0.4688, 0.4479, 0.4479, 0.4479, 0.4479, 0.2083, 0.2083, 0.2083, 0.2083, 0.5104, 0.5208, 0.4792, 0.4792, 0.4792, 0.4792, 0.4792, 0.4792, 0.4896, 0.4896, 0.4896, 0.4896, 0.3750, 0.4688, 0.4896, 0.4688, 0.4688, 0.4896, 0.4479, 0.4479, 0.4896, 0.2083, 0.4583, 0.5208, 0.5208, 0.4792, 0.7500, 0.4896, 0.4583, 0.4583, 0.4583, 0.3646, 0.4896, 0.4896, 0.3750, 0.4062, 0.4062, 0.4062 }   -- by glyph index + 1
local NAME_CELL_W = 0.6667   -- a cell's width, part of its height
-- END NAME FONT

-- PLAYERS. The game's own database (download/data_s2627.cpk common/etc/pesdb): taken as the game
-- loads it (livecpk_read, at its start) and kept in a cache file next to sider.dll, so a reload
-- (Shift+R) or the next session has it at once.
--   Player.bin: 312-byte records: +8 player id, +68 name (61 bytes, UTF-8), +190 print name,
--     registered position = bits 434..437 of the record (byte 54, from bit 2): 0 GK .. 12 CF
--   PlayerAssignment.bin: 16-byte records (entry, player id, team id, packed): shirt number =
--     (packed & 0x3ff) + 1
-- A replayed human holds its player's id at +0x54 (match::ReplayHuman); the team is Sider's
-- ctx.home_team (humans 0-10) or ctx.away_team (11-21).
local POSITIONS = { [0] = "GK", "CB", "LB", "RB", "DMF", "CMF", "LMF", "RMF", "AMF", "LWF", "RWF", "SS", "CF" }
local RH_PLAYER_ID = 0x54
local db = { players = nil, numbers = nil }   -- players[id] = { name, print name, position }; numbers[team][id]
local db_parts = {}
local function cache_path(ctx) return ctx.sider_dir .. "goalreplay_players.cache" end
local function unwesys(data)
    if #data >= 16 and data:sub(4, 8) == "WESYS" then
        return zlib.uncompress(data:sub(17), memory.unpack("u32", data:sub(13, 16)))
    end
    return data
end
local function db_save(ctx)
    if not (db.players and db.numbers) then return end
    local f = io.open(cache_path(ctx), "wb")
    if not f then return end
    local t = {}
    for id, pl in pairs(db.players) do t[#t + 1] = string.format("P\t%d\t%d\t%s\t%s\n", id, pl[3], pl[1], pl[2]) end
    for team, ns in pairs(db.numbers) do
        for id, n in pairs(ns) do t[#t + 1] = string.format("A\t%d\t%d\t%d\n", team, id, n) end
    end
    f:write(table.concat(t))
    f:close()
    log(string.format("goalreplay: player database cached (%d lines)", #t))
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
        log(string.format("goalreplay: player database from the cache (%d players)", n))
    end
end
local function cstr(s) return (s:match("^[^%z]*")) end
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
    log("goalreplay: player database: " .. which .. ".bin taken from the game")
    db_save(ctx)
end
-- livecpk_read: the game reading a file (possibly in several parts)
function m.livecpk_read(ctx, filename, addr, len, total_size, offset)
    local which = filename:match("[/\\]pesdb[/\\](Player)%.bin$") or filename:match("[/\\]pesdb[/\\](PlayerAssignment)%.bin$")
    if not which then return end
    if offset == 0 then db_parts[which] = {} end
    local parts = db_parts[which]
    if not parts then return end
    parts[#parts + 1] = memory.read(addr, len)
    if offset + len >= total_size then
        db_parts[which] = nil
        db_take(ctx, which, table.concat(parts))
    end
end

-- a name as glyphs of the name font: each a float = glyph * 65536 + (its cell's left + 1) * 1000
-- (in cell heights); returns the floats and the name's width (cell heights)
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
-- replayed human i's player: { name glyphs, width, shirt number, position code } (cached per event)
local function player_info(ctx, ev, p, i)
    ev.info = ev.info or {}
    if ev.info[i] ~= nil then return ev.info[i] or nil end
    local h = u64at(p + RH_LIST + i * 8)
    local id = readable(h, RH_PLAYER_ID + 4) and u32at(h + RH_PLAYER_ID)
    local pl = id and db.players and db.players[id]
    if not pl then
        ev.info[i] = false
        return nil
    end
    local team = i < 11 and ctx.home_team or ctx.away_team
    local num = db.numbers and team and db.numbers[team] and db.numbers[team][id]
    local name = pl[1]
    if #utf8_codes(name) > S.NAME_MAX and pl[2] ~= "" then name = pl[2] end
    local g, w = glyphs(name)
    local sg, sw = g, w   -- the shirt name (the table's player line): short, so it stays big
    if pl[2] ~= "" then sg, sw = glyphs(pl[2]) end
    local pg = glyphs(POSITIONS[pl[3]] or "")
    ev.info[i] = { g = g, w = w, sg = sg, sw = sw, num = num or 0, pos = pg, name = pl[1] }
    return ev.info[i]
end
-- a player's info into the state: at k (1-based) its glyph count, name width, shirt number, position
-- glyph count, then its name glyphs; its position glyphs at kp, the position's width at kw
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

-- the shot of the goal being replayed, kept for its later passes (same replay player, within a few s)
-- (kept in ffi, so a Shift+R between the passes does not lose it)
local last_shot = ffi.__goalreplay_last_shot

-- one event per replay pass (the replay player stops and starts again between passes)
local ev
local function end_event(now)
    release_speed()
    shot_camera_off()
    duck_to(1, S.DUCK_IN)   -- (if still down: back in)
    if ev and ev.goal then
        log(string.format("goalreplay: %s goal replay END after %.1f s: top player speed %.1f km/h (#%s), top ball speed %.1f km/h%s",
            stamp(), now - ev.t0, ev.top_player, tostring(ev.top_player_i), ev.top_ball,
            ev.shot and string.format(", shot by #%d from %.1f m at %.1f km/h", ev.shot.shooter, ev.shot.dist, ev.shot.top)
                or ", no shot seen"))
        if last_shot and last_shot.p == ev.p then last_shot.t_end = now end
    end
    ev = nil
end

-- the slow-down: a = { t0, down (s) }; returns the replay speed factor and the phase (nil when over)
local function shot_phase(a, now)
    local t = now - a.t0
    if t < a.down then return 1 + (S.FREEZE - 1) * smooth(t / a.down), "down" end
    t = t - a.down
    if t < S.HOLD then return S.FREEZE, "hold" end
    t = t - S.HOLD
    if t < S.UP then return S.FREEZE + (1 - S.FREEZE) * smooth(t / S.UP), "up" end
    return nil, "after"
end

local function toward(x, target, rate, dt) return x + math.max(-rate * dt, math.min(rate * dt, target - x)) end

-- The goal's scorer as the game keeps it (from the goal on): his player data copied at
-- [match global + 0x1a8] + 0x958: a marker (0xfffd a home player, 0xfffe an away one), then his
-- player id (then his height in cm, ...). Any of the 22 (an own goal: the other team's). Returns the
-- replayed human with that id (or nil), the id, and the marker's side.
local SCORER_PTR, SCORER_ID = 0x1a8, 0x95c
local function game_scorer(p)
    local o = match_global and readable(match_global + SCORER_PTR, 8) and u64at(match_global + SCORER_PTR)
    local mark = o and readable(o + SCORER_ID - 4, 8) and u32at(o + SCORER_ID - 4)
    if mark ~= 0xfffd and mark ~= 0xfffe then return nil end
    local id = u32at(o + SCORER_ID)
    for i = 0, 21 do
        local h = u64at(p + RH_LIST + i * 8)
        if readable(h, RH_PLAYER_ID + 4) and u32at(h + RH_PLAYER_ID) == id then return i, id end
    end
    return nil, id
end

local function frame(ctx)
    local now = os.clock()
    find_state(now)
    local p = replay_player()
    if not ev or p ~= ev.p then
        end_event(now)
        if p then
            ev = { p = p, t0 = now, t = now, alpha = 0, disp = 0, hist = {}, ball = {}, 
                   top_player = 0, top_ball = 0, rate = 0, a1 = 0, a2 = 0, aw = 0 }
        end
    end
    if not ev then hide() return end
    local dt = math.min(0.1, now - ev.t)
    ev.t = now
    if not ev.goal then
        -- a later pass of the same goal: the same replay player, the pass before it ended under 20 s
        -- ago (the next goal is a kick-off and a whole attack later). It is a goal replay without the
        -- out-of-play reason, which the game only sets again a few seconds into this pass.
        local again = last_shot and last_shot.p == p and last_shot.t_end and ev.t0 - last_shot.t_end < 20
        if not again and out_of_play_reason() ~= 3 then hide() return end
        ev.goal = true
        -- its shot is known
        local slow
        if again then
            -- (a shot slower than the overlay's minimum: this pass stays plain, like the first)
            if (last_shot.top or 0) >= min_shot_speed() then ev.known = last_shot else slow = last_shot.top or 0 end
        end
        if ev.known then
            -- this goal's look, used when GoalReplay.fx's settings say random: a layout (never the
            -- last one again), a style, the panel's side, a little more or less perspective and turn
            local lay
            repeat lay = math.random(0, 3) until lay ~= last_look
            last_look = lay
            ev.look = { lay, math.random() < 0.5 and -1 or 1, math.random() * 2 - 1, math.random() * 2 - 1, math.random(0, 4),
                math.random(0, 7) }   -- (and an accent colour)
        end
        -- (FreeCam may have hooked after our first look: looked for once more, at the first replay)
        if not freecam_flag and not freecam_again then freecam_looked, freecam_again = nil, true end
        log(string.format("goalreplay: %s goal replay START (replay player %s)%s", stamp(), hex(p),
            ev.known and string.format(", shot known at clip %.1f (look: layout %d, side %d, style %d, accent %d)", ev.known.clip,
                ev.look[1], ev.look[2], ev.look[5], ev.look[6])
            or slow and string.format(", shot at %.0f km/h under the minimum (%d): a plain replay", slow, min_shot_speed()) or ""))
    end

    -- recorded time: the clip position, unwrapped over the ring; the replay rate (frames a tick) while
    -- the game drives it
    local pos, ring = fat(p + 0x14), u16at(p + 0x23a)
    if ev.pos then
        local d = pos - ev.pos
        if ring > 0 and d < -ring / 2 then d = d + ring end
        if d > 0 and d < 60 then
            ev.f = ev.f + d
            if not ev.act then ev.rate = ev.rate > 0 and ev.rate + (d - ev.rate) * 0.3 or d end
        end
    else
        ev.f = 0
    end
    ev.pos = pos

    local hs, hwhy = humans(p)
    local b = u64at(p + 0x120)
    if not hs then why(ev, now, hwhy) hide() return end
    if S.PROBE_PLAYERS then probe_players(ctx, p) end
    if not readable(b, 0x2c) then why(ev, now, "replayed ball unreadable at " .. hex(b or 0)) hide() return end
    local bx, by, bz = fat(b + 0x20), fat(b + 0x24), fat(b + 0x28)

    -- the player on the ball: the nearest one within S.HOLD_DIST with the ball low; until someone has
    -- had it, the nearest one. Kept on the shooter while the shot slow-down runs.
    if not ev.act then
        local best, bd = nil, math.huge
        for i = 0, 21 do
            local dx, dz = hs[i][1] - bx, hs[i][3] - bz
            local d = dx * dx + dz * dz
            if d < bd then best, bd = i, d end
        end
        if best ~= ev.holder and (not ev.holder or (bd < S.HOLD_DIST * S.HOLD_DIST and by < S.BALL_LOW)) then
            if ev.holder then
                log(string.format("goalreplay:   %.1f s: ball to #%d (%s %d) at (%.1f, %.1f)", now - ev.t0, best,
                    best < 11 and "home" or "away", best % 11, hs[best][1], hs[best][3]))
            end
            ev.holder, ev.hist = best, {}
            ev.c1_t = now
            if ev.tk then ev.tk.cut = true end
        end
    end
    local h = hs[ev.holder]

    -- Only the scoring team's player on the ball gets the card and the ring. Which goal each team
    -- attacks: from the two keepers (0 home, 11 away), each nearer the goal he defends. Which goal
    -- was scored: the shot's (known in later passes, seen in the first); before the shot, the goal
    -- nearer the ball.
    if not hs[0].off and not hs[11].off then
        ev.home_attack = hs[0][1] < hs[11][1] and 1 or -1   -- the sign of the goal x home attacks
    end
    local home_attack = ev.home_attack or 1
    local goal = ev.known and ev.known.goal or (ev.shot and ev.shot.goal) or (bx >= 0 and S.GOAL_X or -S.GOAL_X)
    local scoring_home = (goal > 0 and 1 or -1) == home_attack
    local ours = (ev.holder < 11) == scoring_home
    if scoring_home ~= ev.scoring_home then
        ev.scoring_home = scoring_home
        log(string.format("goalreplay:   %.1f s: scoring team %s (goal at x %.1f%s)", now - ev.t0,
            scoring_home and "home" or "away", goal, (ev.known or ev.shot) and ", from the shot" or ", guessed from the ball"))
    end
    push(ev.hist, ev.f, h[1], h[3], S.SPEED_FRAMES)
    push(ev.ball, ev.f, bx, bz, 3)
    ev.ball6 = ev.ball6 or {}
    push(ev.ball6, ev.f, bx, bz, 6)
    local v = speed_of(ev.hist)
    if v and v < 50 and not ev.shot then
        ev.disp = ev.disp + (v - ev.disp) * math.min(1, dt * 6)
        if v > ev.top_player then ev.top_player, ev.top_player_i = v, ev.holder end
        ev.top_by = ev.top_by or {}
        if v > (ev.top_by[ev.holder] or 0) then ev.top_by[ev.holder] = v end
    end
    local vb = speed_of(ev.ball, 1.5)
    if vb and vb < 250 then
        if vb > ev.top_ball then ev.top_ball = vb end
    end

    -- The shot, learnt in the first pass: the scorer is the game's (game_scorer, read when the ball
    -- goes in); the shot is the moment the ball left him for the last time. So each player's last
    -- frame with the ball (within S.TOUCH_DIST, at his feet or up to his head) is kept.
    ev.touch, ev.reach = ev.touch or {}, ev.reach or {}
    if not ev.crossed and by < 2.6 then
        for i = 0, 21 do
            local q = hs[i]
            local d2 = q.off and 1e9 or (q[1] - bx) ^ 2 + (q[3] - bz) ^ 2
            if d2 < S.TOUCH_DIST * S.TOUCH_DIST then
                ev.touch[i] = { i = i, f = ev.f, clip = pos, x = q[1], z = q[3] }
            end
            if d2 < 4 then ev.reach[i] = { i = i, f = ev.f, clip = pos, x = q[1], z = q[3] } end
        end
    end

    -- a later pass: start slowing S.LEAD_FRAMES before the known kick
    local ks = ev.known
    if ks and not ev.shot and ring > 0 then
        local ahead = (ks.clip - pos) % ring
        if ahead > 0 and ahead <= S.LEAD_FRAMES + 1 then
            ev.shot = ks
            ev.act = { t0 = now, down = S.DOWN_PRE, cam = pick_style() }
            sound(ctx, "wind_slow", 0.9)   -- the slow-motion
            duck_to(S.DUCK, S.DUCK_OUT)     -- the music and the crowd fade out
            if ev.holder ~= ev.shot.shooter then   -- the card and the ring go to the shooter
                ev.holder, ev.hist = ev.shot.shooter, {}
                if ev.tk then ev.tk.cut = true end
            end
            log(string.format("goalreplay:   %.1f s: easing into the known shot (%.1f frames ahead)", now - ev.t0, ahead))
        end
    end
    -- the top speed shortly after a kick (first pass), measured over 4+ recorded frames (steady)
    local vb6 = speed_of(ev.ball6, 4)
    local function measure(k, upto)
        if k and vb6 and ev.f >= k.f + 3 and ev.f <= k.f + upto and (not k.top6 or vb6 > k.top6) then
            k.top6 = math.min(vb6, 200)
            k.top = k.top6
        end
    end
    for i = 0, 21 do measure(ev.touch[i], 15) end

    -- the ball in the goal: the shot (the game's scorer, the ball's last moment with him). Only once
    -- this pass has seen the ball on the pitch: a pass's first frames can still hold the last pass's
    -- end, the ball in the net.
    if math.abs(bx) < S.GOAL_X - 1 then ev.ball_in_play = true end
    if not ev.crossed and ev.ball_in_play and math.abs(bx) > S.GOAL_X and math.abs(bz) < S.POST_Z + 0.3 and by < S.BAR_Y + 0.3 then
        ev.crossed = now
        if ev.known then sound(ctx, "goal_crowd") end   -- the cinematic's goal: the crowd's roar
        local g = bx > 0 and S.GOAL_X or -S.GOAL_X
        local si, sid = game_scorer(p)
        -- the record still holding the last goal's scorer (it is not always rewritten): not trusted
        -- (each goal's record kept in ffi with its replay player, survives a reload)
        local pg = ffi.__goalreplay_prev_goal
        local ref = (pg and pg.p == p) and pg.prev or pg
        local stale = sid and ref and ref.sid == sid
        if not pg or pg.p ~= p then ffi.__goalreplay_prev_goal = { p = p, sid = sid, prev = pg and { p = pg.p, sid = pg.sid } } end
        -- his last touch; or, when he never had it within S.TOUCH_DIST since (a stretch, a deflection
        -- off his body), his last approach within 2 m
        local t, r = si and ev.touch[si], si and ev.reach[si]
        local k = (r and (not t or r.f > t.f + 15)) and r or t
        -- The record is not always this goal's (it can still hold the last goal's scorer): it is
        -- taken when he was with the ball (within 2 m) in the last 3 s before it went in; else the
        -- scorer is the scoring team's last player with it (within S.TOUCH_DIST)
        local note = ""
        if stale or not (k and ev.f - k.f < 3 * S.REC_FPS) then
            local home_scores = (g > 0 and 1 or -1) == home_attack
            k = nil
            for i = home_scores and 0 or 11, home_scores and 10 or 21 do
                if ev.touch[i] and (not k or ev.touch[i].f > k.f) then k = ev.touch[i] end
            end
            note = string.format(" - %s: the scoring team's last touch, #%s, instead",
                stale and "the last goal's scorer still (stale)" or "not with the ball lately", k and k.i or "-")
        elseif (si < 11) ~= ((g > 0 and 1 or -1) == home_attack) then
            note = " (an own goal)"
        end
        if not ev.known then
            log(string.format("goalreplay:   the game's scorer record: %s%s", si and ("#" .. si) or
                (sid and string.format("id %d (not in this replay)", sid) or "none"), note))
        end
        if k then
            local shot = shot_numbers({ p = p, clip = k.clip, goal = g, shooter = k.i, top = k.top or ev.top_ball, f = k.f,
                dist = math.sqrt((g - k.x) ^ 2 + k.z * k.z), x = k.x, z = k.z,
                flight = ring > 0 and ((pos - k.clip) % ring) / S.REC_FPS or nil })   -- s from his foot to the line
            log(string.format("goalreplay:   %.1f s: GOAL by #%d (%s %d), the ball left him %.1f m out at %.1f km/h (clip %.1f)%s",
                now - ev.t0, k.i, k.i < 11 and "home" or "away", k.i % 11, shot.dist, shot.top, k.clip,
                ev.known and ", this pass knew a shot" or ((ev.shot and ev.shot.shooter == k.i) and ", as seen" or ", for the next pass")))
            if not ev.known then last_shot = shot ffi.__goalreplay_last_shot = shot end
        else
            log(string.format("goalreplay:   %.1f s: GOAL - nobody of the scoring team seen with the ball: no cinematic replay",
                now - ev.t0))
        end
    end

    -- The first pass shows nothing: it only learns the shot (above, when the ball goes in). Everything
    -- (the cards, the slow-down, the cinematic camera) is on the later passes, which know it.
    if not ev.known then hide() return end
    if ev.crossed and now - ev.crossed > S.DUCK_HOLD then duck_to(1, S.DUCK_IN) end   -- the game's sound back

    -- speed control and what shows
    local phase = "none"
    if ev.act then
        local k
        k, phase = shot_phase(ev.act, now)
        -- the kick's sound as the replay reaches his kick (the recorded frame he last had the ball; the
        -- hold stops just before it), S.KICK_LEAD recorded frames early
        local kick_in = ring > 0 and (ev.shot.clip - pos) % ring
        if not ev.snd_up and kick_in and (kick_in <= S.KICK_LEAD or kick_in > ring / 2) then
            ev.snd_up = true
            sound(ctx, "wind_shot")
        end
        if k then
            set_speed((ev.rate > 0 and ev.rate or 1) * k)
        else
            release_speed()
            ev.act, ev.shot_done = nil, true
        end
    end
    local held = phase == "hold" or (phase == "down" and ev.act.down > 0.3)
    local after = ev.shot_done or phase == "up"
    -- the ball passed away from him (no shot slow-down running): his card goes; the next player of
    -- the scoring team to take it gets it (it sweeps in on him)
    local d2 = (h[1] - bx) ^ 2 + (h[3] - bz) ^ 2
    if not ev.act and vb and vb > S.PASS_SPEED and d2 > S.PASS_AWAY * S.PASS_AWAY then
        ev.passed_by = ev.holder
    elseif ev.passed_by ~= ev.holder or d2 < S.TOUCH_DIST * S.TOUCH_DIST or ev.act then
        ev.passed_by = nil                 -- someone else has it, or it is back at his feet
    end
    ours = ours and ev.passed_by ~= ev.holder
    -- (the player speed card goes as the top ball speed card comes, ev.c2_t: below)
    ev.a1 = toward(ev.a1, (after or not ours or ev.c2_t) and 0 or 1, 1 / 0.3, dt)
    ev.aw = toward(ev.aw, held and 1 or 0, held and 1 / 0.25 or 1 / 0.4, dt)
    -- the cards sweep in: card 1 when it shows (a new player on the ball, and again as the hold
    -- starts), card 2 (the top ball speed) from S.BALL_CARD_DELAY into the hold; the shot data table
    -- from S.TABLE_DELAY into the hold. All only while held, then they fade.
    local hold_t = phase == "hold" and now - ev.act.t0 - ev.act.down or nil
    local want1 = not after and ours
    if want1 and not ev.c1_on then ev.c1_t = now end
    ev.c1_on = want1
    if hold_t and not ev.c1_hold then ev.c1_hold, ev.c1_t = true, now sound(ctx, "mech_card", 0.7) end
    local ball_card = hold_t and hold_t > S.BALL_CARD_DELAY
    if ball_card and not ev.c2_t then ev.c2_t = now sound(ctx, "mech_ball", 0.7) end
    ev.a2 = toward(ev.a2, ball_card and 1 or 0, 1 / 0.3, dt)
    if hold_t and hold_t > S.TABLE_DELAY and not ev.table_t0 then
        ev.table_t0 = now
        sound(ctx, "mech_panel", 0.7)
    end
    ev.at = toward(ev.at or 0, (ev.table_t0 and phase == "hold") and 1 or 0, 1 / 0.3, dt)

    -- the shot camera (the camera hook shared with offside.lua): from the slow-down on it glides in
    -- round the shooter (the picked style), pushing in and panning while held. After the hold it does
    -- not go back to the game's camera: it stays where it ended and turns to follow the ball, the
    -- scene carrying on from there until this replay pass ends.
    local q = ev.shot and hs[ev.shot.shooter]
    local t = ev.act and now - ev.act.t0 or math.huge
    local hold_end = ev.act and ev.act.down + S.HOLD or 0
    if cam_data and ev.shot and ev.act and t < hold_end and not ev.cam_foreign then
        local w = smooth(t / (ev.act.down > 0.3 and ev.act.down or S.CAM_IN))
        if not q.off then
            -- his position moves on the game's ticks (60 a second, the screen more often): the camera
            -- pivots on it interpolated between them (see tick), or it would step while the replay runs
            ev.qtk = ev.qtk or {}
            q = tick(ev.qtk, { q[1], q[2], q[3], 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, bx, by, bz }, now)   -- (and the ball)
            local dx, dz = ev.shot.goal - q[1], -q[3]
            local n = math.sqrt(dx * dx + dz * dz)
            if n > 0.5 then
                dx, dz = dx / n, dz / n
                local c = ev.act.cam
                local u = smooth(t / hold_end)
                local o = math.max(0, math.min(1, t / hold_end))
                o = o * o * o * (o * (o * 6 - 15) + 10)            -- smootherstep: the orbit's speed eases
                local a = math.rad(c.a0 + (c.a1 - c.a0) * o)
                local back = c.b0 + (c.b1 - c.b0) * u
                local rx, rz = -dx * math.cos(a) + dz * math.sin(a), -dx * math.sin(a) - dz * math.cos(a)
                -- inside the pitch (never in the goal's net or the boards)
                local ex = math.max(-S.GOAL_X + 0.5, math.min(S.GOAL_X - 0.5, q[1] + rx * back))
                local ez = math.max(-33.5, math.min(33.5, q[3] + rz * back))
                local eh = c.h
                -- the ball, as far as framing goes: where it is, but never further than 3 m from him (a
                -- cross still on its way does not pull the camera out)
                local bdx, bdy, bdz = q[16] - q[1], q[17] - 1.1, q[18] - q[3]
                local bd = math.sqrt(bdx * bdx + bdy * bdy + bdz * bdz)
                local bk = bd > 3 and 3 / bd or 1
                local fbx, fby, fbz = q[1] + bdx * bk, 1.1 + bdy * bk, q[3] + bdz * bk
                -- the pivot: his chest, led a little toward the goal (he stays framed while it orbits),
                -- rising toward a high ball (a header: up to halfway to it)
                local up = math.max(0, math.min(1, (fby - 1.6) / 1.0)) * 0.5
                local lx, ly, lz = q[1] + dx * c.ahead, 1.1, q[3] + dz * c.ahead
                lx, ly, lz = lx + (fbx - lx) * up, ly + (fby - ly) * up, lz + (fbz - lz) * up
                -- the zoom never tighter than his whole body and the ball: his feet, his head and the
                -- ball seen from this eye, inside the picture with a margin (a 16:9 picture assumed)
                local fx, fy, fz = lx - ex, ly - eh, lz - ez
                local fn = math.sqrt(fx * fx + fy * fy + fz * fz)
                fx, fy, fz = fx / fn, fy / fn, fz / fn
                local rxn, rzn = -fz, fx                                  -- right = f x up (level)
                local rn = math.max(math.sqrt(rxn * rxn + rzn * rzn), 1e-4)
                rxn, rzn = rxn / rn, rzn / rn
                local ux, uy, uz = -rzn * fy, rzn * fx - rxn * fz, rxn * fy   -- up = right x f
                local need = 0
                for _, pt in ipairs({ { q[1], 0, q[3] }, { q[1], 1.95, q[3] }, { fbx, fby + 0.15, fbz } }) do
                    local px, py, pz = pt[1] - ex, pt[2] - eh, pt[3] - ez
                    local d = math.max(px * fx + py * fy + pz * fz, 0.3)
                    need = math.max(need, math.abs(px * ux + py * uy + pz * uz) / d,
                        math.abs(px * rxn + pz * rzn) / d / (16 / 9))
                end
                local fov = math.max(math.rad(c.f0 + (c.f1 - c.f0) * u), 2 * math.atan(need * 1.15))
                -- The way in. A good start (the game's camera within S.CAM_FLY_FROM m of him, in front
                -- of the goal line, nobody between it and him): taken over at once (no jump), then
                -- flown round him into the orbit over S.CAM_FLY: the angle round him, the distance (as a
                -- ratio: a dolly) and the height eased together, the aim and the zoom with them.
                -- Anything else (across the pitch, behind the goal, him hidden): a wipe sweeps over the
                -- screen and the camera cuts to the orbit while it covers it (S.WIPE).
                if ev.fly == nil then
                    ev.fly = false
                    local g = cam_out and readable(cam_out, 0x34) and { fat(cam_out), fat(cam_out + 4), fat(cam_out + 8),
                        fat(cam_out + 0xc), fat(cam_out + 0x10), fat(cam_out + 0x14), fat(cam_out + 0x30) }
                    local why_not
                    if not (g and g[7] > 0.01 and g[7] < 3 and g[1] == g[1] and g[4] == g[4]) then
                        why_not = "unreadable"
                    else
                        local gx, gz = g[4] - q[1], g[6] - q[3]
                        local dist = math.sqrt(gx * gx + gz * gz)
                        if dist > S.CAM_FLY_FROM then
                            why_not = string.format("%.0f m away", dist)
                        elseif math.abs(g[4]) > S.GOAL_X - 0.5 then
                            why_not = "behind the goal line"
                        else
                            for j = 0, 21 do
                                local o = hs[j]
                                if j ~= ev.shot.shooter and not o.off then
                                    local ox, oz = o[1] - q[1], o[3] - q[3]
                                    local along = (ox * gx + oz * gz) / math.max(dist * dist, 1e-6)
                                    local side = math.abs(ox * gz - oz * gx) / math.max(dist, 1e-6)
                                    if along > 0.08 and along < 0.92 and side < 0.6 then why_not = "him hidden" end
                                end
                            end
                        end
                    end
                    if why_not then
                        -- (the wipe off, in Sider's overlay: a plain cut)
                        if wipe_on() then ev.wipe_t0 = now else ev.cut = true end
                        log("goalreplay:   the game's camera no start for a flight (" .. why_not .. "): " ..
                            (ev.cut and "a cut" or "a wipe and a cut"))
                    else
                        ev.fly = g
                    end
                end
                -- the wipe: the game's camera until it covers the screen, then ours (the orbit)
                if ev.wipe_t0 and now - ev.wipe_t0 < S.WIPE / 2 then w = 0 elseif ev.wipe_t0 or ev.cut then w = 1 end
                local g = ev.fly
                if g then
                    w = 1
                    local k = math.max(0, math.min(1, t / S.CAM_FLY))
                    k = k * k * k * (k * (k * 6 - 15) + 10)
                    if k < 1 then
                        local gx, gz, tx, tz = g[4] - q[1], g[6] - q[3], ex - q[1], ez - q[3]
                        local ag = atan2(gz, gx)
                        local da = (atan2(tz, tx) - ag + math.pi) % (2 * math.pi) - math.pi
                        local dg = math.max(math.sqrt(gx * gx + gz * gz), 0.5)
                        local dd = dg * (math.max(math.sqrt(tx * tx + tz * tz), 0.5) / dg) ^ k
                        ex, ez = q[1] + math.cos(ag + da * k) * dd, q[3] + math.sin(ag + da * k) * dd
                        eh = g[5] + (eh - g[5]) * k
                        lx, ly, lz = g[1] + (lx - g[1]) * k, g[2] + (ly - g[2]) * k, g[3] + (lz - g[3]) * k
                        fov = g[7] + (fov - g[7]) * k
                    end
                end
                shot_camera(lx, ly, lz, ex, eh, ez, fov, w)
                ev.cam_last = { lx, ly, lz, ex, eh, ez, fov }
            end
        end
    elseif cam_data and ev.cam_last and not ev.cam_foreign then
        -- kept until: the game cuts to another camera (handed back at once), or S.FOLLOW_AFTER_GOAL
        -- after the ball is in (blended back), before the replay's end empties the pitch
        local vt = u64at(cam_data + 0x58)
        if not ev.cam_keep then ev.cam_keep, ev.cam_vt = true, vt end
        local w = 1
        if ev.crossed then w = 1 - smooth((now - ev.crossed - S.FOLLOW_AFTER_GOAL) / 0.5) end
        if vt ~= ev.cam_vt or w <= 0 then
            if vt ~= ev.cam_vt then log("goalreplay:   the game cut to another camera: shot camera off") end
            ev.cam_last, ev.cam_keep = nil, nil
            shot_camera_off()
        else
            local L = ev.cam_last
            local k = 1 - math.exp(-dt * 3)
            L[1], L[2], L[3] = L[1] + (bx - L[1]) * k, L[2] + (math.max(by, 0.4) - L[2]) * k, L[3] + (bz - L[3]) * k
            if L[7] < math.rad(S.FOLLOW_FOV) then
                L[7] = L[7] + (math.rad(S.FOLLOW_FOV) - L[7]) * (1 - math.exp(-dt * 0.8))
            end
            shot_camera(L[1], L[2], L[3], L[4], L[5], L[6], L[7], w)
            ev.cam_frame = now
        end
    else
        shot_camera_off()
    end

    -- project and draw (interpolated between the game's ticks, see camera_sample)
    if not state then why(ev, now, "no overlay add-on") return end
    local sample = camera_sample(h, bx, by, bz)
    if not sample then why(ev, now, "camera unreadable") return end
    ev.tk = ev.tk or {}
    local s = tick(ev.tk, sample, now)
    if not set_camera(s) then why(ev, now, string.format("camera not usable (fov %.3f)", s[13])) return end
    why(ev, now, nil)
    if S.PROBE_FOV and hold_t and hold_t > 1 and not ev.probed_fov then
        ev.probed_fov = true
        probe_fov(cam.k, s[13])
    end
    local hx, hy, hz = s[1], s[2], s[3]
    local sbx, sby, sbz = s[16], s[17], s[18]
    local ax, ay = project(hx + cam.r[1] * S.CARD_SIDE, S.CARD_Y + cam.r[2] * S.CARD_SIDE, hz + cam.r[3] * S.CARD_SIDE)
    local bcx, bcy = project(sbx, sby + 0.45, sbz)
    local wx, wy = project(sbx, sby, sbz)
    local g = ev.shot and ev.shot.goal or S.GOAL_X
    local c0x, c0y = project_from(sbx, sby, sbz, g, 0, -S.POST_Z)
    local c1x, c1y = project_from(sbx, sby, sbz, g, S.BAR_Y, -S.POST_Z)
    local c2x, c2y = project_from(sbx, sby, sbz, g, S.BAR_Y, S.POST_Z)
    local c3x, c3y = project_from(sbx, sby, sbz, g, 0, S.POST_Z)
    local wedge_ok = wx and c0x and c1x and c2x and c3x and ev.aw > 0
    ev.alpha = math.min(1, ev.alpha + dt / S.FADE)
    local sh = ev.shot
    local rows_v, rows_k = { 0, 0, 0, 0 }, { 0, 0, 0, 0 }
    if sh and sh.angle then
        -- distance, angle, time to goal (the replay's own frames: exact; expected goals, our own
        -- rough model, only when that is not known), the shooter's top speed
        rows_v = { sh.dist, sh.angle, sh.flight or sh.xg, (ev.top_by and ev.top_by[sh.shooter]) or ev.disp }
        rows_k = { 2, 4, sh.flight and 7 or 5, 6 }
    end
    local function reveal(t0) return t0 and math.min(1, (now - t0) / S.CARD_SWEEP) or 1 end
    local wipe = ev.wipe_t0 and (now - ev.wipe_t0) / S.WIPE
    if ev.team_col == nil then   -- the scoring team's colour, once a pass
        local c, from = scoring_rgb(ctx, scoring_home)
        ev.team_col = c or false
        log(string.format("goalreplay:   the scoring team's colour: %s from %s", c and string.format("#%06X", c) or "-", from))
    end
    local v = {
        ev.alpha, (wipe and wipe < 1) and math.max(wipe, 0.001) or 0,
        ev.team_col or 0, ev.team_col and 1 or 0,   -- the scoring team's colour (GR[0].zw)
        ax or 0, ay or 0, ev.disp, ax and 1 or 0,
        reveal(ev.c1_t), reveal(ev.c2_t), ev.table_t0 and (now - ev.table_t0) or -1, ev.at,
        0, 0, 0, 0,
        0, 0, 0, 0,
        0, 0, 0, 0,
        bcx or 0, bcy or 0, sh and sh.top or 0, (bcx and sh) and 3 or 0,
        ev.a1, ev.a2, wedge_ok and ev.aw or 0, 0,
        wx or 0, wy or 0, 0, 0,
        c0x or 0, c0y or 0, c1x or 0, c1y or 0,
        c2x or 0, c2y or 0, c3x or 0, c3y or 0,
        rows_v[1], rows_v[2], rows_v[3], rows_v[4],
        rows_k[1], rows_k[2], rows_k[3], rows_k[4],
        0, 0, 0, 0,
        0, 0, 0, 0,
        0, 0, 0, 0,
    }
    -- the players (GR[16..30]): card 1's at 65.., the shooter's (the panel) at 89..
    for k = 65, 128 do v[k] = 0 end
    -- the trail: once the hold is over and the ball flies, where it was over the last S.TRAIL_LIFE s
    -- (the newest at the ball), until shortly after it is in; the shader fades it behind the ball
    if sh and (phase == "up" or ev.shot_done) and not (ev.crossed and now - ev.crossed > S.TRAIL_AFTER) then
        local tr = ev.trail or {}
        ev.trail = tr
        local l = tr[#tr]
        if not l or (sbx - l[1]) ^ 2 + (sby - l[2]) ^ 2 + (sbz - l[3]) ^ 2 > 0.0025 then
            tr[#tr + 1] = { sbx, sby, sbz, now }
        end
    end
    local tr = ev.trail
    if tr then
        while tr[1] and now - tr[1][4] > S.TRAIL_LIFE do table.remove(tr, 1) end
        -- up to 12 points, evenly through it, the oldest first; the last one the ball as drawn
        local m = math.min(#tr, 12)
        local n = 0
        for i = 1, m do
            local q = tr[m == 1 and #tr or 1 + math.floor((i - 1) * (#tr - 1) / (m - 1) + 0.5)]
            local x, y = project_from(sbx, sby, sbz, q[1], q[2], q[3])
            if i == m and wx then x, y = wx, wy end
            if x then
                n = n + 1
                local k = n <= 6 and 13 + (n - 1) * 2 or 53 + (n - 7) * 2
                v[k], v[k + 1] = x, y
            end
        end
        v[32] = 1
        v[35], v[36] = n >= 2 and 1 or 0, n
    end
    if state_cap >= 128 then
        put_info(v, 65, 117, 121, ev.holder and player_info(ctx, ev, p, ev.holder))
        put_info(v, 89, 113, 122, sh and player_info(ctx, ev, p, sh.shooter), true)
        if ev.look then   -- GR[30].zw, GR[31].xyz: this goal's random look (see above)
            v[123], v[124], v[125], v[126], v[127], v[128] = ev.look[1], ev.look[2], ev.look[3], ev.look[4], ev.look[5], ev.look[6]
        end
    end
    write_state(v)
    shown = true
    local tt = now - ev.t0
    -- S.TRACE_JUMPS: while the shot slow-down runs, a line for each frame where something drawn jumps
    -- (a card's anchor moved over 0.04 screen units, a card or the panel lost or found, the smoothing
    -- of the ticks started over), at most 60 a pass
    if S.TRACE_JUMPS and ev.act then
        local cur = { ax or 1e9, ay or 1e9, bcx or 1e9, bcy or 1e9, 0, ev.tk.resets or 0,
            ev.qtk and ev.qtk.resets or 0, wedge_ok and 1 or 0, wx or 1e9, wy or 1e9 }
        local pv = ev.jprev
        if pv and (ev.jlogged or 0) < 60 then
            local what = {}
            if math.abs(cur[1] - pv[1]) > 0.04 or math.abs(cur[2] - pv[2]) > 0.04 then what[#what + 1] = "card 1" end
            if math.abs(cur[3] - pv[3]) > 0.04 or math.abs(cur[4] - pv[4]) > 0.04 then what[#what + 1] = "card 2" end
            if cur[6] ~= pv[6] then what[#what + 1] = "overlay ticks restarted" end
            if cur[7] ~= pv[7] then what[#what + 1] = "camera pivot ticks restarted" end
            if cur[8] ~= pv[8] then what[#what + 1] = "wedge " .. (wedge_ok and "on" or "off") end
            if math.abs(cur[9] - pv[9]) > 0.04 or math.abs(cur[10] - pv[10]) > 0.04 then what[#what + 1] = "wedge apex" end
            if #what > 0 then
                ev.jlogged = (ev.jlogged or 0) + 1
                log(string.format("goalreplay:   JUMP %.3f s (%s, frame %.1f ms): %s; card 1 %.3f %.3f (was %.3f %.3f), card 2 %.3f %.3f, a %.2f %.2f %.2f, tick %.1f ms, holder #%d, eye %.2f %.2f %.2f",
                    tt, phase, dt * 1000, table.concat(what, ", "), cur[1], cur[2], pv[1], pv[2], cur[3], cur[4],
                    ev.a1, ev.a2, ev.at or 0, ev.tk.dt * 1000, ev.holder, cam.e[1], cam.e[2], cam.e[3]))
            end
        end
        ev.jprev = cur
    end
    if tt >= S.TRACE_AT and tt < S.TRACE_AT + S.TRACE_FOR then
        if not ev.traced then
            ev.traced = true
            log("goalreplay: trace (each frame): t, frame dt ms, clip pos, player x z, card x y, eye x y z, look x z")
        end
        log(string.format("goalreplay: trace %.4f %.2f %.3f %.4f %.4f %.4f %.4f %.3f %.3f %.3f %.3f %.3f", tt, dt * 1000,
            pos, hx, hz, ax or -9, ay or -9, cam.e[1], cam.e[2], cam.e[3], s[7], s[9]))
    end
    if S.LOG_STATUS and (now - (ev.t_log or 0) >= 1 or phase ~= ev.last_phase) then
        ev.t_log, ev.last_phase = now, phase
        local vt = cam_data and u64at(cam_data + 0x58)
        log(string.format("goalreplay:   %.1f s: #%d %.1f km/h, ball (%.1f, %.1f, %.1f) %.0f km/h, shot phase %s, rate %.2f, clip %.1f, camera %s, near %.2f far %.0f, tick %.1f ms",
            tt, ev.holder, ev.disp, bx, by, bz, vb or -1, phase, ev.rate, pos, vt and (rtti(vt) or hex(vt)) or "?",
            cam.near, cam.far, ev.tk.dt * 1000))
    end
end

-- (Sider's Lua has no pcall: errors are logged by Sider and the next frame runs again. The speed is
-- forced only while a shot slow-down runs and handed back as soon as none does, and on every load.)
function m.frame(ctx)
    duck_step()
    -- FreeCam on: the replay is all its own (no slow-down, camera or overlay: we would draw on a
    -- camera that is not on the screen); this pass ends, the next one starts as FreeCam goes off
    if freecam_on() then
        if ev then
            log("goalreplay:   FreeCam is on: this replay left to it")
            end_event(os.clock())
        end
        hide()
        return
    end
    frame(ctx)
    if not (ev and ev.act) and speed_forced then release_speed() end
    -- another mod writing the camera after us: ours off for the rest of the pass
    if ev and not ev.cam_foreign and cam_w >= 1 and camera_taken(os.clock()) then
        ev.cam_foreign = true
        log("goalreplay:   another camera mod has the camera: the shot camera off for this replay")
    end
    -- the kept camera only while this frame updated it (a frame that stopped early - the players
    -- gone at the replay's end - hands the camera back at once)
    if ev and ev.cam_keep and ev.cam_frame ~= ev.t then
        ev.cam_last, ev.cam_keep = nil, nil
    end
    if not (ev and (ev.act or ev.cam_keep)) then shot_camera_off() end
end

function m.init(ctx)
    math.randomseed(os.time())
    init()
    db_load(ctx)
    load_team_colors(ctx)
    ctx.register("livecpk_read", m.livecpk_read)
    -- a reload in the middle of a fade: the game's volumes back as they were
    local d = ffi.__goalreplay_duck
    if d then
        duck = { at = d.at, orig = d.orig }
        if readable(d.at, 0x194) then duck_write(1) end
        duck, ffi.__goalreplay_duck = nil, nil
    end
    -- a reload in the middle of a slow-down: hand the replay speed back to the game
    if speed_data and memory.read(speed_data, 1) == "\2" then memory.write(speed_data, "\0") end
    -- and the camera, if a shot camera was on
    if cam_data and speed_data and fat(cam_data) ~= 0 then memory.write(cam_data, memory.pack("f", 0)) end
    -- every handler lives in m (Sider does not anchor registered functions)
    m.display_frame = m.frame
    ctx.register("display_frame", m.display_frame)
    if ctx.nesalib then
        helper = ctx.nesalib.helper(m.version, "modules\\goalreplay.ini", OVERLAY, GAME_INFO)
        helper.load_ini(ctx)
        helper.set_ini_comment("Goal replay settings")
        m.overlay_on, m.key_down, m.gamepad_input = helper.overlay_on, helper.key_down, helper.gamepad_input
        ctx.register("overlay_on", m.overlay_on)
        ctx.register("key_down", m.key_down)
        ctx.register("gamepad_input", m.gamepad_input)
    else
        log("goalreplay: no nesalib - the minimum shot speed is S.MIN_SHOT_SPEED in goalreplay.lua")
    end
end

return m
