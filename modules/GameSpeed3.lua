-- GameSpeed3.lua: Clean standalone Game Speed controller for PES 2021 (1.07.01)
-- Only modifies the native engine Game Speed tick timer: 1000000 / (54 + speed * 3)
-- Does NOT touch ball physics, passing, trapping, AI, or any other gameplay parameters.
-- Default: speed = +0.0 (1000000 / 54 = 18518.52 us/tick, 1.00x vanilla 0)
-- Overlay hotkeys (when selected in Sider overlay): [F5] -1.0 | [F6] +1.0 | [F7] reset +0.0

local m = { version = "1.1.0" }

local target_speed = 0.0
local object_addr = nil
local nop_addr = nil
local applied_once = false
local last_write_clock = 0

local function tick_from_speed(spd)
    return 1000000.0 / (54.0 + spd * 3.0)
end

local function get_speed_addr()
    if not object_addr then return nil end
    local raw1 = memory.read(object_addr, 8)
    if not raw1 or #raw1 < 8 then return nil end
    local p1 = memory.unpack("i64", raw1)
    if not p1 or p1 == 0 then return nil end
    local raw2 = memory.read(p1 + 0x50, 8)
    if not raw2 or #raw2 < 8 then return nil end
    local p2 = memory.unpack("i64", raw2)
    if not p2 or p2 == 0 then return nil end
    return p2 + 0x38
end

local function apply_speed(force_log)
    local addr = get_speed_addr()
    if not addr then return false end
    local val = tick_from_speed(target_speed)
    memory.write(addr, memory.pack("d", val))
    if force_log or not applied_once then
        applied_once = true
        local rb_raw = memory.read(addr, 8)
        local rb = rb_raw and memory.unpack("d", rb_raw) or -1
        log(string.format("[GameSpeed3] applied speed=%+.1f (tick=%.2f us, readback=%.2f us @ %s)",
            target_speed, val, rb, memory.hex(addr)))
    end
    return true
end

function m.set_teams(ctx, home, away)
    apply_speed(true)
end

function m.after_set_conditions(ctx)
    apply_speed(true)
end

function m.display_frame(ctx)
    local now = os.clock()
    if now - last_write_clock >= 2.0 then
        last_write_clock = now
        apply_speed(false)
    end
end

function m.overlay_on(ctx)
    local addr = get_speed_addr()
    local rb = -1
    if addr then
        local raw = memory.read(addr, 8)
        if raw and #raw == 8 then rb = memory.unpack("d", raw) end
    end
    local ratio = (54.0 + target_speed * 3.0) / 54.0
    return string.format(
        "GameSpeed3 v%s | 目标速度: %+.1f (%.2fx, %.1f us) | 当前内存值: %.1f us\n[F5] -1.0  |  [F6] +1.0 (上限+20)  |  [F7] 重置 +0.0",
        m.version, target_speed, ratio, tick_from_speed(target_speed), rb
    )
end

function m.key_down(ctx, vkey)
    if vkey == 0x74 then -- F5
        target_speed = math.max(-2.0, target_speed - 1.0)
        apply_speed(true)
    elseif vkey == 0x75 then -- F6
        target_speed = math.min(20.0, target_speed + 1.0)
        apply_speed(true)
    elseif vkey == 0x76 then -- F7
        target_speed = 0.0
        apply_speed(true)
    end
end

function m.init(ctx)
    -- Pattern 1: mov rcx, [rip+rel32]; divsd xmm1, xmm6; mov rax, [rcx]; call [rax+30h]
    local pat1 = "\xf2\x0f\x5e\xce\x48\x8b\x01\xff\x50\x30"
    local loc1 = memory.search_process(pat1)
    if loc1 then
        local rel = memory.unpack("i32", memory.read(loc1 - 4, 4))
        object_addr = loc1 + rel
    end

    -- Pattern 2: movaps xmm1, xmm9; divsd xmm1, xmm0; movsd [rsi+38h], xmm1 (NOP 5B write)
    local pat2 = "\x41\x0f\x28\xc9\xf2\x0f\x5e\xc8\xf2\x0f\x11\x4e\x38"
    local loc2 = memory.search_process(pat2)
    if loc2 then
        nop_addr = loc2 + 8
        memory.write(nop_addr, "\x90\x90\x90\x90\x90")
    end

    log(string.format("[GameSpeed3] init: object_addr=%s nop_addr=%s target=%+.1f",
        object_addr and memory.hex(object_addr) or "NOT_FOUND",
        nop_addr and memory.hex(nop_addr) or "NOT_FOUND",
        target_speed))

    ctx.register("set_teams", m.set_teams)
    ctx.register("after_set_conditions", m.after_set_conditions)
    ctx.register("display_frame", m.display_frame)
    ctx.register("overlay_on", m.overlay_on)
    ctx.register("key_down", m.key_down)
end

return m
