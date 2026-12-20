local m = {}
m.version = "1.0"
local seen = {}
local function on_make_key(ctx, filename)
    if type(filename) == "string" then
        local f = string.lower(filename)
        if not seen[f] and (string.find(f, "hand", 1, true) or string.find(f, "face\\real", 1, true) or string.find(f, "common_package", 1, true)) then
            seen[f] = true
            log("[plog] " .. filename)
        end
    end
    return nil
end
function m.init(ctx) ctx.register("livecpk_make_key", on_make_key) end
return m