-- SP21 Cinematic

local fileroot = ".\\content\\trophy-server v3"
local entry
local tid

local function set_random(ctx)
	rdm = math.random (1,4)
	tid = ctx.tournament_id
	home = ctx.home_team
	away = ctx.away_team
end

function make_key(ctx, filename)
	if tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194 then
		entry = 16
		Entrance = "UEFA Champions League"

	elseif tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4 then
		entry = 16
	if ctx.match_info == 53 then
		Entrance = "UEFA Champions League F"
	else
		Entrance = "UEFA Champions League"
	end

	elseif tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245 or tid == 11269 or tid == 12293 or tid == 6 then
		entry = 16
	if ctx.match_info == 53 then
		Entrance = "UEFA Europa League F"
	else
		Entrance = "UEFA Europa League"
	end

	elseif tid == 7 then
		entry = 16
		Entrance = "UEFA Super Cup"

	elseif tid == 17 then
		entry = 16
		Entrance = "Premier League"

	elseif tid == 47 or tid == 48 or tid == 1071 or tid == 2095 or tid == 3119 or tid == 4143 or tid == 5167 or tid == 6191 or tid == 7215 or tid == 8239 or tid == 99 then
		entry = 16
		Entrance = "Premier League"

	elseif tid == 20 then
		entry = 16
		Entrance = "Ligue 1"

	elseif tid == 81 then
		entry = 16
		Entrance = "Ligue 2"

	elseif tid == 26 then
		entry = 16
		Entrance = "Coupe De France"

	elseif tid == 118 then
		entry = 16
		Entrance = "Super Lig"

	elseif tid == 23 then
		entry = 16
		Entrance = "FA Cup"

	elseif tid == 18 then
		entry = 16
		Entrance = "Serie A"

	elseif tid == 82 or tid == 85 then
		entry = 16
		Entrance = "Serie B"

	elseif tid == 115 or tid == 155 or tid == 156 or tid == 157 or tid == 158 or tid == 159 then
		entry = 16
		 Entrance = "Jupiler Pro League"

	elseif tid == 50 then
		entry = 16
		Entrance = "Bundesliga"

	elseif tid == 53 then
		entry = 16
		Entrance = "DFB Pokal"

	elseif tid == 95 then
		entry = 16
		Entrance = "DFL Supercup"

	elseif tid == 59 then
		entry = 16
		Entrance = "Copa Argentina"

	elseif tid == 30 then
		entry = 16
		Entrance = "Liga Profesional"

	elseif tid == 8 or tid == 1032 or tid == 2056 or tid == 3080 or tid == 4104 or tid == 9 or tid == 1033 or tid == 2057 or tid == 3081 or tid == 4105 or tid == 5129  or tid == 6153 or tid == 7177 or tid == 8201 or tid == 10 then
		entry = 10
		Entrance = "Copa Libertadores"

	elseif tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35 then
		entry = 42
		Entrance = "FIFA World Cup"

	elseif tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42 then
		entry = 42
		Entrance = "UEFA Euro"

	elseif tid == 43 then
		entry = 42
		Entrance = "Copa America"

	elseif tid == 46 then
		entry = 46
		Entrance = "Africa Cup of Nations"

	elseif tid == 1 then
		entry = 16
		Entrance = "FIFA Club World Cup"

	elseif tid == 79 then
		entry = 16
		Entrance = "EFL"

	elseif tid == 83 then
		entry = 16
		Entrance = "EFL"

	elseif tid == 86 then
		entry = 16
		Entrance = "Community Shield"
        elseif tid == 19 then
		entry = 16
		Entrance = "LaLiga"

	elseif tid == 80 or tid == 84 then
		entry = 16
		Entrance = "LaLiga2"

	elseif tid == 25 then
		entry = 16
		Entrance = "Copa del Rey"

	elseif tid == 87 then
		entry = 16
		Entrance = "Supercopa de Espana"

	elseif tid == 88 then
		entry = 16
		Entrance = "Trophee des Champions"

	elseif tid == 24 then
		entry = 16
		Entrance = "Coppa Italia"

	elseif tid == 89 then
		entry = 16
		Entrance = "Supercoppa Italiana"

	elseif tid == 116 then
		entry = 16
		Entrance = "RPL"

	elseif tid == 67 or tid == 13400 or tid == 13401 then
		entry = 16
		Entrance = "Campeonato Planvital"

	elseif tid == 68 then
		entry = 16
		Entrance = "Copa Chile"

	elseif tid == 92 then
		entry = 16
		Entrance = "Supercopa Argentina"

	elseif tid == 29 then
		entry = 16
		Entrance = "Brasileiro"
	else
		entry = nil
	end

	if tid then
       return string.format("%s:%s", Entrance, filename)
    end
end

function trophy_rewrite(ctx, tournament_id)
   if entry ~= nil then
      local tid = entry
      if tid then
	     Entrance = string.gsub(Entrance, "\\Final", "")
	     Entrance = string.gsub(Entrance, "\\Group_Knockout", "")
	     log("---- " .. Entrance)
    	 return tid
      end
   else
	  log("---- Default")
   end
end

local function get_filepath(ctx, filename, key)
    if key then
        return string.format("%s\\%s\\%s", fileroot, Entrance, filename)
    end
end

function init(ctx)
    if fileroot:sub(1,1)=='.' then
        fileroot = ctx.sider_dir .. fileroot
    end
	math.randomseed(os.time())
    ctx.register("set_teams", set_random)
    ctx.register("trophy_rewrite", trophy_rewrite)
    ctx.register("livecpk_make_key", make_key)
    ctx.register("livecpk_get_filepath", get_filepath)
end

return { init = init }
