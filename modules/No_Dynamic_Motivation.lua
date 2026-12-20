-- No_Dynamic_Motivation.lua by Twiggy
-- Experiment. Not yet released.

local m = { version = "0.1" }

local AOB = '\xCD\xCC\x6C\x3F\x33\x33\x83\x3F\x0A\xD7\x63\x3F\xEC\x51\x78\x3F\x66\x66\x66'

local addr = memory.search_process(AOB)

local function write_mem()
	for i = 0,44,4 do
		local was1 = memory.unpack("f", memory.read(addr+i, 4))
		log( "Motivation is : " .. was1 )
		memory.write(addr+i, memory.pack("f", 1))
	end
end

local function overlay_on(ctx)
	local text = string.format("\nActive")
	return text
end

function m.init(ctx)
	write_mem()
	ctx.register("overlay_on", overlay_on)
end

return m