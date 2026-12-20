-- Tournament Anthems for SP21
-- Original Author: Predator002

local m = {}

local pretunnel_anthem
local tunnel_anthem
local lineup_anthem
local format_anthem
local halftime_anthem
local fulltime_anthem
local celebr_anthem
local delay_anthem
local rdm
local past_kickoff

local function get_ids(ctx)
    rdm = math.random (1,7)
end

local function stop_pretunnelanthem()
    if pretunnel_anthem then
        log(string.format("pretunnel anthem finishing: %s", pretunnel_anthem:get_filename()))
        pretunnel_anthem:fade_to(0, 3)
        pretunnel_anthem:finish()
        pretunnel_anthem = nil
    end
end

local function stop_tunnelanthem()
    if tunnel_anthem then
        log(string.format("tunnel anthem finishing: %s", tunnel_anthem:get_filename()))
        tunnel_anthem:fade_to(0, 3)
        tunnel_anthem:finish()
        tunnel_anthem = nil
    end
end

local function stop_tunnelanthem_quiet()
    if tunnel_anthem then
        log(string.format("tunnel anthem fading: %s", tunnel_anthem:get_filename()))
        tunnel_anthem:fade_to(0, 3)
    end
end

local function stop_lineupanthem()
    if lineup_anthem then
        log(string.format("lineup anthem finishing: %s", lineup_anthem:get_filename()))
        lineup_anthem:fade_to(0, 3)
        lineup_anthem:finish()
        lineup_anthem = nil
    end
end

local function stop_formatanthem()
    if format_anthem then
        log(string.format("formation anthem finishing: %s", format_anthem:get_filename()))
        format_anthem:fade_to(0, 3)
        format_anthem:finish()
        format_anthem = nil
    end
end

local function stop_halftimeanthem()
    if halftime_anthem then
        log(string.format("halftime anthem finishing: %s", halftime_anthem:get_filename()))
        halftime_anthem:fade_to(0, 3)
        halftime_anthem:finish()
        halftime_anthem = nil
    end
end

local function stop_fulltimeanthem()
    if fulltime_anthem then
        log(string.format("fulltime anthem finishing: %s", fulltime_anthem:get_filename()))
        fulltime_anthem:fade_to(0, 3)
        fulltime_anthem:finish()
        fulltime_anthem = nil
    end
end

local function stop_celebranthem()
    if celebr_anthem then
        log(string.format("celebration anthem finishing: %s", celebr_anthem:get_filename()))
        celebr_anthem:fade_to(0, 3)
        celebr_anthem:finish()
        celebr_anthem = nil
    end
end

local function stop_delayanthem()
    if delay_anthem then
        log(string.format("celebration anthem finishing: %s", delay_anthem:get_filename()))
        delay_anthem:fade_to(0, 1)
        delay_anthem:finish()
        delay_anthem = nil
    end
end

local function teams_selected(ctx, home_team_id, away_team_id)
    past_kickoff = false
end

function m.data_ready(ctx, filename)
tid = ctx.tournament_id
teamid = ctx.home_team
awayid = ctx.away_team
daynightid = ctx.timeofday
cuproundid = ctx.match_info
stadiumid = ctx.stadium

 -- END ANTHEMS AT KICKOFF OR WHEN PAUSED
    if string.match(filename, "common\\demo\\fixdemo\\goal\\cut_data\\goal_hug_run_aim.*") or string.match(filename, "common\\demo\\fixdemo\\goal\\cut_data\\goal_.*") or string.match(filename, "common\\demo\\fixdemo\\goal\\cut_data\\goal.*") or filename == "common\\script\\flow\\Match\\MatchPrePause.json" then
	--log("game loaded: " .. filename)
        stop_pretunnelanthem()
	stop_tunnelanthem()
	stop_lineupanthem()
        stop_formatanthem()
	stop_halftimeanthem()
        past_kickoff = true
        
 -- END ANTHEMS AT END OF MATCH
    elseif filename == "common\\script\\flow\\Match\\MatchEnd.json" then
	--log("game loaded: " .. filename)
        stop_halftimeanthem()
	stop_fulltimeanthem()
	stop_celebranthem()
	stop_delayanthem()

-- INTRO ANTHEM 1 - STADIUM TUNNEL ANTHEM LEADING TO STADIUM ANTHEM (NATIONAL TEAMS)
    elseif string.match(filename, "common\\demo\\fixdemoobj\\passage\\passage_%d+\\#Win\\light_config%.fpkd") or string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_007_st%d+_cmn_cam.*%.fdc") then
	if pretunnel_anthem then
	else
                if past_kickoff == false then
			if (tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35) then
                	        --log("game loaded: " .. filename)
	        		pretunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\FIFA\\World_Cup_2018\\tunnel_anthem.mp3")
				log(string.format("pretunnel anthem starting: %s", pretunnel_anthem:get_filename()))
	        		pretunnel_anthem:set_volume(0.7)
	        		pretunnel_anthem:play()
			elseif (tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42) then
                	        --log("game loaded: " .. filename)
	        		pretunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Euro\\tunnel_anthem.mp3")
				log(string.format("pretunnel anthem starting: %s", pretunnel_anthem:get_filename()))
	        		pretunnel_anthem:set_volume(0.7)
	        		pretunnel_anthem:play()
			end
		end
        end

 -- INTRO ANTHEM 2 - STADIUM TUNNEL ANTHEM LEADING TO STADIUM ANTHEM (CLUB TEAMS
    elseif string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_%d+_st%d+_cmn_cam.*%.fdc") then
	if tunnel_anthem then
	else
			--log("game loaded: " .. filename)
		
		     -- TEAM ANTHEMS -- ATTEMPT TO PLAY THESE FIRST
			if teamid == 1247 and (tid == 65535 or tid == 29) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Brazil\\Corinthians.mp3")
			elseif teamid == 1248 and (tid == 65535 or tid == 29) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Brazil\\Flamengo_intro.mp3")
			elseif teamid == 137 and (tid == 65535 or tid == 29) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Brazil\\Palmeiras.mp3")
			elseif teamid == 1255 and (tid == 65535 or tid == 29) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Brazil\\Sao_Paulo.mp3")
			elseif teamid == 136 and (tid == 65535 or tid == 29) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Brazil\\Vasco_da_Gama.mp3")
			elseif teamid == 2192 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\AudaxItaliano_intro.mp3")
			elseif teamid == 2553 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\Cobresal_intro.mp3")
			elseif teamid == 1256 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\ColoColo_intro.mp3")
			elseif teamid == 2707 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\CoquimboUnido_intro.mp3")
			elseif teamid == 2708 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\CuricoUnido_intro.mp3")
			elseif teamid == 2547 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\DepAntofagasta_intro.mp3")
			elseif teamid == 2543 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\DepIquique_intro.mp3")
			elseif teamid == 2544 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\DepLaSerena_intro.mp3")
			elseif teamid == 2208 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\EvertonVinaDelMar_intro.mp3")
			elseif teamid == 2545 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\Huachipato_intro.mp3")
			elseif teamid == 2541 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\OHiggins_intro.mp3")
			elseif teamid == 2548 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\Palestino_intro.mp3")
			elseif teamid == 2714 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\SanLuis_intro.mp3")
			elseif teamid == 2542 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\SantiagoWanderers_intro.mp3")
			elseif teamid == 2360 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\UnionEspanola_intro.mp3")
			elseif teamid == 2546 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\UnionLaCalera_intro.mp3")
			elseif teamid == 2191 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\UnivCatolica_intro.mp3")
			elseif teamid == 2209 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\UnivChile_intro.mp3")
			elseif teamid == 2551 and (tid == 65535 or tid == 67) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Chile\\UnivConcepcion_intro.mp3")
			elseif teamid == 5207 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\AlianzaPetrolera_intro.mp3")
			elseif teamid == 1257 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\AmericaDeCali_intro.mp3")
			elseif teamid == 2648 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\AtleticoHuila_intro.mp3")
			elseif teamid == 2193 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\AtleticoNacional_intro.mp3")
			elseif teamid == 2195 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\BoyacaChico_intro.mp3")
			elseif teamid == 5208 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Bucaramanga_intro.mp3")
			elseif teamid == 2194 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\CucutaDeportivo_intro.mp3")
			elseif teamid == 2650 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\DeportivoCali_intro.mp3")
			elseif teamid == 2651 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\DeportivoPasto_intro.mp3")
			elseif teamid == 5370 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\DeportivoPereira_intro.mp3")
			elseif teamid == 2652 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Envigado_intro.mp3")
			elseif teamid == 5210 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Jaguares_intro.mp3")
			elseif teamid == 2285 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Junior_intro.mp3")
			elseif teamid == 2654 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\LaEquidad_intro.mp3")
			elseif teamid == 2210 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Medellin_intro.mp3")
			elseif teamid == 1258 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Millonarios_intro.mp3")
			elseif teamid == 2284 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\OnceCaldas_intro.mp3")
			elseif teamid == 2655 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Patriotas_intro.mp3")
			elseif teamid == 2653 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\RionegroAguilas_intro.mp3")
			elseif teamid == 2657 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\SantaFe_intro.mp3")
			elseif teamid == 2361 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\Tolima_intro.mp3")
			elseif teamid == 5376 and (tid == 65535 or tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Colombia\\UnionMagdalena_intro.mp3")
			elseif teamid == 101 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Arsenal_intro.mp3")
			elseif teamid == 107 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\AstonVilla_intro.mp3")
			elseif teamid == 1588 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Barnsley_intro.mp3")
			elseif teamid == 201 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Birmingham_intro.mp3")
			elseif teamid == 176 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Blackburn_intro.mp3")
			elseif teamid == 4071 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Bournemouth_intro.mp3")
			elseif teamid == 4180 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Brentford_intro.mp3")
			elseif teamid == 377 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Brighton_intro.mp3")
			elseif teamid == 1760 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\BristolCity_intro.mp3")
			elseif teamid == 378 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Burnley_intro.mp3")
			elseif teamid == 379 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Cardiff_intro.mp3")
			elseif teamid == 203 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Charlton_intro.mp3")
			elseif teamid == 102 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Chelsea_intro.mp3")
			elseif teamid == 4183 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Coventry_intro.mp3")
			elseif teamid == 382 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\CrystalPalace_intro.mp3")
			elseif teamid == 383 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Derby_intro.mp3")
			elseif teamid == 177 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Everton_intro.mp3")
			elseif teamid == 178 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		       	 	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Fulham_intro.mp3")
			elseif teamid == 2610 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Huddersfield_intro.mp3")
			elseif teamid == 1589 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Hull_intro.mp3")
			elseif teamid == 104 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Leeds_intro.mp3")
			elseif teamid == 204 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Leicester_intro.mp3")
			elseif teamid == 103 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Liverpool_intro.mp3")
			elseif teamid == 4363 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Luton_intro.mp3")
			elseif teamid == 173 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\ManchesterCity_intro.mp3")
			elseif teamid == 100 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\ManchesterUnited1_intro.mp3")
			elseif teamid == 100 and (tid == 58 or tid == 103 or tid == 108) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\ManchesterUnited2_intro.mp3")
			elseif teamid == 205 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Middlesbrough_intro.mp3")
			elseif teamid == 387 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Millwall_intro.mp3")
			elseif teamid == 106 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Newcastle_intro.mp3")
			elseif teamid == 388 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Norwich_intro.mp3")
			elseif teamid == 389 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\NottsForest_intro.mp3")
			elseif teamid == 4192 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\PrestonNorthEnd_intro.mp3")
			elseif teamid == 1327 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\QPR_intro.mp3")
			elseif teamid == 391 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Reading_intro.mp3")
			elseif teamid == 4193 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Rotherham_intro.mp3")
			elseif teamid == 4194 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\SheffieldUnited_intro.mp3")
			elseif teamid == 394 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\SheffieldWednesday_intro.mp3")
			elseif teamid == 207 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Southampton_intro.mp3")
			elseif teamid == 395 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Stoke_intro.mp3")
			elseif teamid == 396 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Sunderland_intro.mp3")
			elseif teamid == 1909 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Swansea_intro.mp3")
			elseif teamid == 179 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Tottenham_intro.mp3")
			elseif teamid == 398 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Watford_intro.mp3")
			elseif teamid == 399 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\WestBrom_intro.mp3")
			elseif teamid == 105 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\WestHam_intro.mp3")
			elseif teamid == 400 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wigan_intro.mp3")
			elseif teamid == 208 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wolves_intro.mp3")
			elseif teamid == 5096 and (tid == 65535 or tid == 17 or tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wycombe_intro.mp3")
			elseif teamid == 127 and (tid == 65535 or tid == 50) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Germany\\Bayern_Munich.mp3")
			elseif teamid == 126 and (tid == 65535 or tid == 50) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Germany\\Borussia_Dortmund.mp3")
			elseif teamid == 2293 and (tid == 65535 or tid == 50) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Germany\\Borussia_Dortmund.mp3")
			elseif teamid == 121 and (tid == 65535 or tid == 18) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Italy\\AC_Milan_intro.mp3")
			elseif teamid == 243 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\ADODenHaag_intro.mp3")
			elseif teamid == 116 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Ajax_intro.mp3")
			elseif teamid == 242 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\AZAlkmaar_intro.mp3")
			elseif teamid == 339 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\DeGraafschap_intro.mp3")
			elseif teamid == 342 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Emmen_intro.mp3")
			elseif teamid == 344 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Excelsior_intro.mp3")
			elseif teamid == 117 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Feyenoord_intro.mp3")
			elseif teamid == 345 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\FortunaSittard_intro.mp3")
			elseif teamid == 244 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Groningen_intro.mp3")
			elseif teamid == 245 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Heerenveen_intro.mp3")
			elseif teamid == 349 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Heracles_intro.mp3")
			elseif teamid == 246 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\NACBreda_intro.mp3")
			elseif teamid == 256 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\PECZwolle_intro.mp3")
			elseif teamid == 118 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\PSV_intro.mp3")
			elseif teamid == 254 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\RKCWaalwijk_intro.mp3")
			elseif teamid == 351 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\SpartaRotterdam_intro.mp3")
			elseif teamid == 250 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Twente_intro.mp3")
			elseif teamid == 251 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Utrecht_intro.mp3")
			elseif teamid == 252 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\Vitesse_intro.mp3")
			elseif teamid == 355 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\VVVVenlo_intro.mp3")
			elseif teamid == 255 and (tid == 65535 or tid == 21) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Netherlands\\WillemII_intro.mp3")
			elseif teamid == 1219 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Aberdeen_intro.mp3")
			elseif teamid == 131 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Celtic_intro.mp3")
			elseif teamid == 2621 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Dundee_intro.mp3")
			elseif teamid == 1220 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\DundeeUnited_intro.mp3")
			elseif teamid == 5312 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Hamilton_intro.mp3")
			elseif teamid == 1221 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Hearts_intro.mp3")
			elseif teamid == 1222 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Hibernian_intro.mp3")
			elseif teamid == 1985 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Kilmarnock_intro.mp3")
			elseif teamid == 5319 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Livingston_intro.mp3")
			elseif teamid == 1986 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Motherwell_intro.mp3")
			elseif teamid == 5313 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\PartickThistle_intro.mp3")
			elseif teamid == 132 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Rangers_intro.mp3")
			elseif teamid == 2622 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\RossCounty_intro.mp3")
			elseif teamid == 2365 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\StJohnstone_intro.mp3")
			elseif teamid == 1987 and (tid == 65535 or tid == 133 or tid == 134 or tid == 135 or tid == 136) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\StMirren_intro.mp3")
			elseif teamid == 108 and (tid == 65535 or tid == 19) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Spain\\Barcelona.mp3")

		     -- TOURNAMENT ANTHEMS -- ATTEMPT TO PLAY THESE IF NO TEAM ANTHEMS EXIST
		    	elseif (tid == 58 or tid == 103) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_Testimonial\\tunnel_anthem.mp3")
		    	elseif tid == 108 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_World_Selection\\tunnel_anthem.mp3")
			elseif tid == 59 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Copa_Argentina\\tunnel_anthem.mp3")
			elseif tid == 30 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Superliga\\tunnel_anthem.mp3")
			elseif tid == 122 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Croky_Cup\\tunnel_anthem.mp3")
			elseif (tid == 115 or tid == 155 or tid == 156 or tid == 157 or tid == 158 or tid == 159) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Jupilar_Pro_League\\tunnel_anthem.mp3")
			elseif tid == 67 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Chile\\Primera_Division\\tunnel_anthem.mp3")
			elseif (tid == 8 or tid == 6153 or tid == 1032 or tid == 2056 or tid == 3080 or tid == 4104 or tid == 9 or tid == 1033 or tid == 2057 or tid == 3081 or tid == 4105 or tid == 5129 or tid == 7177 or tid == 8201 or tid == 10) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\CONMEBOL\\Copa_Libertadores\\tunnel_anthem.mp3")
			elseif (tid == 141 or tid == 147 or tid == 148 or tid == 149 or tid == 150 or tid == 151) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Denmark\\Superliga\\tunnel_anthem.mp3")
			elseif tid == 86 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\Community_Shield\\tunnel_anthem.mp3")
			elseif (tid == 79 or tid == 83) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EFL\\tunnel_anthem.mp3")
			elseif tid == 17 then
 			       	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EPL\\tunnel_anthem.mp3")
			elseif tid == 23 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\FA_Cup\\tunnel_anthem.mp3")
			elseif tid == 26 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Coupe_De_La_Ligue\\tunnel_anthem.mp3")
			elseif tid == 20 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_1\\tunnel_anthem.mp3")
			elseif tid == 81 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_2\\tunnel_anthem.mp3")
			elseif tid == 50 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\Bundesliga\\tunnel_anthem.mp3")
			elseif tid == 53 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFB_Pokal\\tunnel_anthem.mp3")
			elseif tid == 95 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFL_SuperCup\\tunnel_anthem.mp3")
			elseif tid == 107 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\Asia\\tunnel_anthem.mp3")
			elseif tid == 105 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\North_America\\tunnel_anthem.mp3")
			elseif tid == 106 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\South_America\\tunnel_anthem.mp3")
			elseif tid == 24 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Coppa_Italia\\tunnel_anthem.mp3")
			elseif tid == 18 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_A\\tunnel_anthem.mp3")
			elseif (tid == 82 or tid == 85) then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_B\\tunnel_anthem.mp3")
			elseif tid == 89 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Supercoppa_Italiana\\tunnel_anthem.mp3")
			elseif tid == 21 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\Eredevisie\\tunnel_anthem.mp3")
			elseif tid == 22 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Portugal\\Liga_NOS\\tunnel_anthem.mp3")
			elseif tid == 116 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Russia\\Premier_League\\tunnel_anthem.mp3")
			elseif tid == 25 then
 			       	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\Copa_Del_Rey\\tunnel_anthem.mp3")
			elseif tid == 19 then
 			       	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\LaLiga\\tunnel_anthem.mp3")
			elseif tid == 87 then
 			       	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\SuperCopa\\tunnel_anthem.mp3")
			elseif tid == 117 then
 			       	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Switzerland\\Raiffeisen_Super_League\\tunnel_anthem.mp3")
			elseif tid == 118 then
		        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Turkey\\SuperLig\\tunnel_anthem.mp3")
	       		elseif (tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194) then
	                        if (stadiumid == 2 or stadiumid == 7 or stadiumid == 22 or stadiumid == 63) then
	                        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\tunnel_anthem_delay.mp3")
	                        else
	                        	tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\tunnel_anthem.mp3")
	                        end
	                elseif (tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4) then
				if cuproundid == 53 then
					if rdm == 1 then
		        			tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2009.mp3")
					elseif rdm == 2 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2010.mp3")
					elseif rdm == 3 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2011.mp3")
					elseif rdm == 4 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2013.mp3")
					elseif rdm == 5 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2018.mp3")
					elseif rdm == 6 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2019.mp3")
					elseif rdm == 7 then
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_pes2018.mp3")
					else
						tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\tunnel_anthem_2009.mp3")
					end
				else
	       	                 	if (stadiumid == 2 or stadiumid == 7 or stadiumid == 22 or stadiumid == 63) then
	                        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\tunnel_anthem_delay.mp3")
        	                	else
                	        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\tunnel_anthem.mp3")
                        		end
				end
			elseif (tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245  or tid == 11269 or tid == 12293 or tid == 6) then
                        	if (stadiumid == 2 or stadiumid == 7 or stadiumid == 22 or stadiumid == 63) then
                        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\tunnel_anthem_delay.mp3")
                        	else
                        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\tunnel_anthem.mp3")
                        	end
			elseif tid == 7 then
	        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Super_Cup\\tunnel_anthem.mp3")
			else
	        		tunnel_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\tunnel_anthem.mp3")
			end
			log(string.format("tunnel anthem starting: %s", tunnel_anthem:get_filename()))
	        	tunnel_anthem:set_volume(0.7)
	        	tunnel_anthem:play()
	end

 -- INTRO ANTHEM 3 - STADIUM TOURNAMENT ANTHEM DURING  STATIC  PLAYER LINEUP
    elseif string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_018_cmn_all_pl.fdc") or string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_009_st%d+_south.*%.fdc") then
	if lineup_anthem then
	else
                if (tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194) then
			--log("game loaded: " .. filename)
			stop_tunnelanthem_quiet()
			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\lineup_anthem.mp3")
			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
			lineup_anthem:set_volume(0.7)
			lineup_anthem:play()
		elseif (tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4) then
			if cuproundid == 53 then
			else
				if (teamid == 234 or teamid == 124 or teamid == 120 or teamid == 327 or teamid == 1919 or teamid == 186 or teamid == 323 or teamid == 122 or teamid == 123 or teamid == 4923 or teamid == 187 or teamid == 336 or teamid == 4237 or teamid == 125 or teamid == 333 or teamid == 320 or teamid == 119 or teamid == 121 or teamid == 240 or teamid == 190 or teamid == 317 or teamid == 4928 or teamid == 4234 or teamid == 328 or teamid == 1600 or teamid == 4232 or teamid == 4220 or teamid == 2517 or teamid == 4241 or teamid == 4077 or teamid == 188 or teamid == 1363 or teamid == 325 or teamid == 4915 or teamid == 4229 or teamid == 1920 or teamid == 235 or teamid == 4240 or teamid == 4244 or teamid == 4230) then
					--log("game loaded: " .. filename)
					stop_tunnelanthem_quiet()
					lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\lineup_anthem_scream.mp3")
					log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
					lineup_anthem:set_volume(0.7)
					lineup_anthem:play()
				elseif (teamid == 108 or teamid == 173) then
					--log("game loaded: " .. filename)
					stop_tunnelanthem_quiet()
					lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\lineup_anthem_whistle.mp3")
					log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
					lineup_anthem:set_volume(0.7)
					lineup_anthem:play()
				else
					--log("game loaded: " .. filename)
					stop_tunnelanthem_quiet()
					lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\lineup_anthem.mp3")
					log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
					lineup_anthem:set_volume(0.7)
					lineup_anthem:play()
				end
			end
        	elseif (tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245  or tid == 11269 or tid == 12293 or tid == 6) then
			if (teamid == 108 or teamid == 173) then
            			--log("game loaded: " .. filename)
            			stop_tunnelanthem_quiet()
            			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\lineup_anthem_whistle.mp3")
            			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            			lineup_anthem:set_volume(0.7)
            			lineup_anthem:play()
			else
            			--log("game loaded: " .. filename)
            			stop_tunnelanthem_quiet()
            			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\lineup_anthem.mp3")
            			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            			lineup_anthem:set_volume(0.7)
            			lineup_anthem:play()
			end
		elseif (tid == 8 or tid == 6153 or tid == 1032 or tid == 2056 or tid == 3080 or tid == 4104 or tid == 9 or tid == 1033 or tid == 2057 or tid == 3081 or tid == 4105 or tid == 5129 or tid == 7177 or tid == 8201 or tid == 10) then
			--log("game loaded: " .. filename)
			stop_tunnelanthem_quiet()
			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\CONMEBOL\\Copa_Libertadores\\lineup_anthem.mp3")
			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
			lineup_anthem:set_volume(0.7)
			lineup_anthem:play()
        	elseif (tid == 18) then
            		--log("game loaded: " .. filename)
            		stop_tunnelanthem_quiet()
            		lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_A\\lineup_anthem.mp3")
            		log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            		lineup_anthem:set_volume(0.7)
            		lineup_anthem:play()
        	elseif (tid == 24) then
            		if cuproundid == 53 then
            			--log("game loaded: " .. filename)
            			stop_tunnelanthem_quiet()
            			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Coppa_Italia\\lineup_anthem_final.mp3")
            			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            			lineup_anthem:set_volume(0.7)
            			lineup_anthem:play()
            		else
            			--log("game loaded: " .. filename)
            			stop_tunnelanthem_quiet()
            			lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Coppa_Italia\\lineup_anthem.mp3")
            			log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            			lineup_anthem:set_volume(0.7)
            			lineup_anthem:play()
            		end
        	elseif (tid == 89) then
            		--log("game loaded: " .. filename)
            		stop_tunnelanthem_quiet()
            		lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Supercoppa_Italiana\\lineup_anthem.mp3")
            		log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            		lineup_anthem:set_volume(0.7)
            		lineup_anthem:play()
        	elseif (tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42) then
            		--log("game loaded: " .. filename)
                        stop_pretunnelanthem()
            		stop_tunnelanthem_quiet()
        	elseif (tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35) then
            		--log("game loaded: " .. filename)
                        stop_pretunnelanthem()
            		stop_tunnelanthem_quiet()
		end
	end

 -- INTRO ANTHEM 4 - STADIUM TOURNAMENT ANTHEM DURING  WARMUP  PLAYER LINEUP
    elseif string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_016_.*") then
        if lineup_anthem then
	else
		if (tid == 17) then
            		--log("game loaded: " .. filename)
            		stop_tunnelanthem_quiet()
            		lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EPL\\lineup_anthem.mp3")
            		log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            		lineup_anthem:set_volume(0.7)
            		lineup_anthem:play()
        	elseif (tid == 115 or tid == 155 or tid == 156 or tid == 157 or tid == 158 or tid == 159) then
            		--log("game loaded: " .. filename)
            		stop_tunnelanthem_quiet()
            		lineup_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Jupilar_Pro_League\\lineup_anthem.mp3")
            		log(string.format("lineup anthem starting: %s", lineup_anthem:get_filename()))
            		lineup_anthem:set_volume(0.7)
            		lineup_anthem:play()
        	elseif (tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42) then
            		--log("game loaded: " .. filename)
                        stop_pretunnelanthem()
            		stop_tunnelanthem_quiet()
        	elseif (tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35) then
            		--log("game loaded: " .. filename)
                        stop_pretunnelanthem()
            		stop_tunnelanthem_quiet()
		end
	end

 -- INTRO ANTHEM 5 - STADIUM MUSIC DURING FORMATION SCREENS
    elseif string.match(filename, "common\\demo\\fixdemo\\ent\\cut_data\\ent_020_.*") then
	if format_anthem then
	else
		--log("game loaded: " .. filename)
		if (tid == 17) then
			if teamid == 101 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Arsenal_format.mp3")
			elseif teamid == 107 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\AstonVilla_format.mp3")
			elseif teamid == 1588 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Barnsley_format.mp3")
			elseif teamid == 201 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Birmingham_format.mp3")
			elseif teamid == 176 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Blackburn_format.mp3")
			elseif teamid == 4071 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Bournemouth_format.mp3")
			elseif teamid == 4180 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Brentford_format.mp3")
			elseif teamid == 377 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Brighton_format.mp3")
			elseif teamid == 1760 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\BristolCity_format.mp3")
			elseif teamid == 378 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Burnley_format.mp3")
			elseif teamid == 379 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Cardiff_format.mp3")
			elseif teamid == 203 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Charlton_format.mp3")
			elseif teamid == 102 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Chelsea_format.mp3")
			elseif teamid == 4183 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Coventry_format.mp3")
			elseif teamid == 382 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\CrystalPalace_format.mp3")
			elseif teamid == 383 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Derby_format.mp3")
			elseif teamid == 177 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Everton_format.mp3")
			elseif teamid == 178 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Fulham_format.mp3")
			elseif teamid == 2610 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Huddersfield_format.mp3")
			elseif teamid == 1589 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Hull_format.mp3")
			elseif teamid == 104 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Leeds_format.mp3")
			elseif teamid == 204 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Leicester_format.mp3")
			elseif teamid == 103 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Liverpool_format.mp3")
			elseif teamid == 4363 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Luton_format.mp3")
			elseif teamid == 173 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\ManchesterCity_format.mp3")
			elseif teamid == 100 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\ManchesterUnited1_format.mp3")
			elseif teamid == 205 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Middlesbrough_format.mp3")
			elseif teamid == 387 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Millwall_format.mp3")
			elseif teamid == 106 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Newcastle_format.mp3")
			elseif teamid == 388 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Norwich_format.mp3")
			elseif teamid == 389 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\NottsForest_format.mp3")
			elseif teamid == 4192 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\PrestonNorthEnd_format.mp3")
			elseif teamid == 1327 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\QPR_format.mp3")
			elseif teamid == 391 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Reading_format.mp3")
			elseif teamid == 4193 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Rotherham_format.mp3")
			elseif teamid == 4194 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\SheffieldUnited_format.mp3")
			elseif teamid == 394 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\SheffieldWednesday_format.mp3")
			elseif teamid == 207 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Southampton_format.mp3")
			elseif teamid == 395 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Stoke_format.mp3")
			elseif teamid == 396 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Sunderland_format.mp3")
			elseif teamid == 1909 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Swansea_format.mp3")
			elseif teamid == 179 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Tottenham_format.mp3")
			elseif teamid == 398 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Watford_format.mp3")
			elseif teamid == 399 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\WestBrom_format.mp3")
			elseif teamid == 105 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\WestHam_format.mp3")
			elseif teamid == 400 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wigan_format.mp3")
			elseif teamid == 208 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wolves_format.mp3")
			elseif teamid == 5096 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Wycombe_format.mp3")
			end
		elseif (tid == 18) then
			if teamid == 121 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Italy\\AC_Milan_format.mp3")
			end
		elseif (tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194 or tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4) then
			if teamid == 102 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Chelsea_format.mp3")
			elseif teamid == 103 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Liverpool_format.mp3")
			elseif teamid == 131 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Celtic_format.mp3")
			end
		elseif (tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245  or tid == 11269 or tid == 12293 or tid == 6) then
			if teamid == 102 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Chelsea_format.mp3")
			elseif teamid == 103 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\England\\Liverpool_format.mp3")
			elseif teamid == 131 then
            			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Teams\\Scotland\\Celtic_format.mp3")
			end
        	elseif (tid == 107) then
            		format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\Asia\\format_anthem.mp3")
        	elseif (tid == 105) then
            		format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\North_America\\format_anthem.mp3")
        	elseif (tid == 106) then
            		format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\South_America\\format_anthem.mp3")
		else
			format_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\format_anthem.mp3")
		end
            		log(string.format("formation anthem starting: %s", format_anthem:get_filename()))
            		format_anthem:set_volume(0.7)
            		format_anthem:play()
	end

 -- ANTHEM 6 - HALF TIME WALK OFF TOURNAMENT TV ANTHEM
    elseif string.match(filename, "common\\demo\\fixdemo\\timeup\\cut_data\\tu_half_cmn_02_.*") then
	if halftime_anthem then
	else
		--log("game loaded: " .. filename)
	    	if (tid == 58 or tid == 103) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_Testimonial\\intro_anthem.mp3")
	    	elseif tid == 108 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_World_Selection\\intro_anthem.mp3")
		elseif tid == 59 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Copa_Argentina\\intro_anthem.mp3")
		elseif tid == 92 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Supercopa_Argentina\\intro_anthem.mp3")
		elseif tid == 30 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Superliga\\intro_anthem.mp3")
		elseif tid == 122 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Croky_Cup\\intro_anthem.mp3")
		elseif (tid == 115 or tid == 155 or tid == 156 or tid == 157 or tid == 158 or tid == 159) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Jupilar_Pro_League\\intro_anthem.mp3")
		elseif tid == 31 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Copa_do_Brasil\\intro_anthem.mp3")
		elseif tid == 29 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Serie_A\\intro_anthem.mp3")
		elseif tid == 163 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Serie_B\\intro_anthem.mp3")
		elseif tid == 68 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Chile\\Copa_Chile\\intro_anthem.mp3")
		elseif tid == 67 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Chile\\Primera_Division\\intro_anthem.mp3")
		elseif tid == 126 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Copa_Colombia\\intro_anthem.mp3")
		elseif (tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Primera_A\\intro_anthem.mp3")
		elseif tid == 131 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Superliga_Colombiana\\intro_anthem.mp3")
		elseif (tid == 8 or tid == 6153 or tid == 1032 or tid == 2056 or tid == 3080 or tid == 4104 or tid == 9 or tid == 1033 or tid == 2057 or tid == 3081 or tid == 4105 or tid == 5129 or tid == 7177 or tid == 8201 or tid == 10) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\CONMEBOL\\Copa_Libertadores\\intro_anthem.mp3")
		elseif (tid == 141 or tid == 147 or tid == 148 or tid == 149 or tid == 150 or tid == 151) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Denmark\\Superliga\\intro_anthem.mp3")
		elseif tid == 86 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\Community_Shield\\intro_anthem.mp3")
		elseif (tid == 79 or tid == 83) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EFL\\intro_anthem.mp3")
		elseif tid == 17 then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EPL\\intro_anthem.mp3")
		elseif tid == 23 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\FA_Cup\\intro_anthem.mp3")
		elseif (tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\FIFA\\World_Cup_2018\\intro_anthem.mp3")
		elseif tid == 26 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Coupe_De_La_Ligue\\intro_anthem.mp3")
		elseif tid == 20 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_1\\intro_anthem.mp3")
		elseif tid == 81 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_2\\intro_anthem.mp3")
		elseif tid == 50 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\Bundesliga\\intro_anthem.mp3")
		elseif tid == 53 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFB_Pokal\\intro_anthem.mp3")
		elseif tid == 95 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFL_SuperCup\\intro_anthem.mp3")
		elseif tid == 107 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\Asia\\intro_anthem.mp3")
		elseif tid == 105 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\North_America\\intro_anthem.mp3")
		elseif tid == 106 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\South_America\\intro_anthem.mp3")
		elseif tid == 24 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Coppa_Italia\\intro_anthem.mp3")
		elseif tid == 18 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_A\\intro_anthem.mp3")
		elseif (tid == 82 or tid == 85) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_B\\intro_anthem.mp3")
		elseif tid == 89 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Supercoppa_Italiana\\intro_anthem.mp3")
		elseif tid == 21 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\Eredevisie\\intro_anthem.mp3")
		elseif tid == 90 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\Johan_Cruyff_Shield\\intro_anthem.mp3")
		elseif tid == 27 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\KNVB_Cup\\intro_anthem.mp3")
		elseif tid == 22 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Portugal\\Liga_NOS\\intro_anthem.mp3")
		elseif tid == 116 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Russia\\Premier_League\\intro_anthem.mp3")
		elseif (tid == 137) then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Scotland\\Scottish_Cup\\intro_anthem.mp3")
		elseif (tid == 133 or tid == 134 or tid == 135 or tid == 136) then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Scotland\\SPFL\\intro_anthem.mp3")
		elseif tid == 25 then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\Copa_Del_Rey\\intro_anthem.mp3")
		elseif tid == 19 then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\LaLiga\\intro_anthem.mp3")
		elseif tid == 87 then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\SuperCopa\\intro_anthem.mp3")
		elseif tid == 117 then
 		       	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Switzerland\\Raiffeisen_Super_League\\intro_anthem.mp3")
		elseif tid == 118 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Turkey\\SuperLig\\intro_anthem.mp3")
		elseif (tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Euro\\intro_anthem.mp3")
                elseif (tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194) then
                        halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\intro_anthem.mp3")
		elseif (tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4) then
			if cuproundid == 53 then 
	        		halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\intro_anthem.mp3")
			else
	        		halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\intro_anthem.mp3")
			end
		elseif (tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245  or tid == 11269 or tid == 12293 or tid == 6) then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\intro_anthem.mp3")
		elseif tid == 7 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Super_Cup\\intro_anthem.mp3")
		elseif tid == 65535 then
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Generic\\intro_anthem.mp3")
		else
	        	halftime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\intro_anthem.mp3")
		end

		log(string.format("halftime anthem starting: %s", halftime_anthem:get_filename()))
                stop_tunnelanthem()
	        halftime_anthem:set_volume(0.5)
	        halftime_anthem:play()
            	halftime_anthem:when_done(function(ctx)
                halftime_anthem = nil
            	end)
	end

 -- ANTHEM 7 - FULL TIME WALK OFF TOURNAMENT TV ANTHEM
    elseif string.match(filename, "common\\demo\\fixdemo\\timeup\\cut_data\\tu_full_01_.*") or string.match(filename, "common\\demo\\fixdemo\\timeup\\cut_data\\tu_full_01.*") or string.match(filename, "common\\demo\\fixdemo\\timeup\\cut_data\\tu_full_cut_*") then
	if fulltime_anthem then
	else
		--log("game loaded: " .. filename)
	    	if (tid == 58 or tid == 103) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_Testimonial\\intro_anthem.mp3")
	    	elseif tid == 108 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\ML_World_Selection\\intro_anthem.mp3")
		elseif tid == 59 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Copa_Argentina\\intro_anthem.mp3")
		elseif tid == 92 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Supercopa_Argentina\\intro_anthem.mp3")
		elseif tid == 30 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Argentina\\Superliga\\intro_anthem.mp3")
		elseif tid == 122 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Croky_Cup\\intro_anthem.mp3")
		elseif (tid == 115 or tid == 155 or tid == 156 or tid == 157 or tid == 158 or tid == 159) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Belgium\\Jupilar_Pro_League\\intro_anthem.mp3")
		elseif tid == 31 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Copa_do_Brasil\\intro_anthem.mp3")
		elseif tid == 29 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Serie_A\\intro_anthem.mp3")
		elseif tid == 163 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Brazil\\Serie_B\\intro_anthem.mp3")
		elseif tid == 68 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Chile\\Copa_Chile\\intro_anthem.mp3")
		elseif tid == 67 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Chile\\Primera_Division\\intro_anthem.mp3")
		elseif tid == 126 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Copa_Colombia\\intro_anthem.mp3")
		elseif (tid == 119 or tid == 160 or tid == 161 or tid == 168 or tid == 169) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Primera_A\\intro_anthem.mp3")
		elseif tid == 131 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Colombia\\Superliga_Colombiana\\intro_anthem.mp3")
		elseif (tid == 8 or tid == 6153 or tid == 1032 or tid == 2056 or tid == 3080 or tid == 4104 or tid == 9 or tid == 1033 or tid == 2057 or tid == 3081 or tid == 4105 or tid == 5129 or tid == 7177 or tid == 8201 or tid == 10) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\CONMEBOL\\Copa_Libertadores\\intro_anthem.mp3")
		elseif (tid == 141 or tid == 147 or tid == 148 or tid == 149 or tid == 150 or tid == 151) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Denmark\\Superliga\\intro_anthem.mp3")
		elseif tid == 86 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\Community_Shield\\intro_anthem.mp3")
		elseif (tid == 79 or tid == 83) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EFL\\intro_anthem.mp3")
		elseif tid == 17 then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\EPL\\intro_anthem.mp3")
		elseif tid == 23 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\England\\FA_Cup\\intro_anthem.mp3")
		elseif (tid == 34 or tid == 1058 or tid == 2082 or tid == 3106 or tid == 4130 or tid == 5154 or tid == 6178 or tid == 7202 or tid == 8226 or tid == 35) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\FIFA\\World_Cup_2018\\intro_anthem.mp3")
		elseif tid == 26 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Coupe_De_La_Ligue\\intro_anthem.mp3")
		elseif tid == 20 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_1\\intro_anthem.mp3")
		elseif tid == 81 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\France\\Ligue_2\\intro_anthem.mp3")
		elseif tid == 50 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\Bundesliga\\intro_anthem.mp3")
		elseif tid == 53 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFB_Pokal\\intro_anthem.mp3")
		elseif tid == 95 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Germany\\DFL_SuperCup\\intro_anthem.mp3")
		elseif tid == 107 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\Asia\\intro_anthem.mp3")
		elseif tid == 105 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\North_America\\intro_anthem.mp3")
		elseif tid == 106 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\ICC\\South_America\\intro_anthem.mp3")
		elseif tid == 24 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Coppa_Italia\\intro_anthem.mp3")
		elseif tid == 18 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_A\\intro_anthem.mp3")
		elseif (tid == 82 or tid == 85) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Serie_B\\intro_anthem.mp3")
		elseif tid == 89 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Italy\\Supercoppa_Italiana\\intro_anthem.mp3")
		elseif tid == 21 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\Eredevisie\\intro_anthem.mp3")
		elseif tid == 90 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\Johan_Cruyff_Shield\\intro_anthem.mp3")
		elseif tid == 27 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Netherlands\\KNVB_Cup\\intro_anthem.mp3")
		elseif tid == 22 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Portugal\\Liga_NOS\\intro_anthem.mp3")
		elseif tid == 116 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Russia\\Premier_League\\intro_anthem.mp3")
		elseif (tid == 137) then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Scotland\\Scottish_Cup\\intro_anthem.mp3")
		elseif (tid == 133 or tid == 134 or tid == 135 or tid == 136) then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Scotland\\SPFL\\intro_anthem.mp3")
		elseif tid == 25 then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\Copa_Del_Rey\\intro_anthem.mp3")
		elseif tid == 19 then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\LaLiga\\intro_anthem.mp3")
		elseif tid == 87 then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Spain\\SuperCopa\\intro_anthem.mp3")
		elseif tid == 117 then
 		       	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Switzerland\\Raiffeisen_Super_League\\intro_anthem.mp3")
		elseif tid == 118 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Turkey\\SuperLig\\intro_anthem.mp3")
		elseif (tid == 41 or tid == 1065 or tid == 2089 or tid == 3113 or tid == 4137 or tid == 5161 or tid == 6185 or tid == 42) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Euro\\intro_anthem.mp3")
                elseif (tid == 2 or tid == 1026 or tid == 2050 or tid == 3074 or tid == 4098 or tid == 5122 or tid == 6146 or tid == 7170 or tid == 8194) then
                        fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\intro_anthem.mp3")
		elseif (tid == 3 or tid == 1027  or tid == 2051 or tid == 3075 or tid == 4099 or tid == 5123 or tid == 6147 or tid == 7171 or tid == 8195 or tid == 4) then
			if cuproundid == 53 then 
	        		fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\intro_anthem.mp3")
			else
	        		fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League\\intro_anthem.mp3")
			end
		elseif (tid == 5 or tid == 1029 or tid == 2053 or tid == 3077 or tid == 4101 or tid == 5125 or tid == 6149 or tid == 7173 or tid == 8197 or tid == 9221 or tid == 10245  or tid == 11269 or tid == 12293 or tid == 6) then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\intro_anthem.mp3")
		elseif tid == 7 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Super_Cup\\intro_anthem.mp3")
		elseif tid == 65535 then
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Generic\\intro_anthem.mp3")
		else
	        	fulltime_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\intro_anthem.mp3")
		end

                stop_tunnelanthem()
                delay_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\delay3_anthem.mp3")

		log(string.format("fulltime anthem(1) starting: %s", delay_anthem:get_filename()))
	        delay_anthem:set_volume(0.5)
	        delay_anthem:play()
            	delay_anthem:when_done(function(ctx)
                delay_anthem = nil
		log(string.format("fulltime anthem(2) starting: %s", fulltime_anthem:get_filename()))
	        fulltime_anthem:set_volume(0.5)
	        fulltime_anthem:play()
            	fulltime_anthem:when_done(function(ctx)
                fulltime_anthem = nil
            	end)
                end)
	end

 -- ANTHEM 8 - TROPHY WINNING CELEBRATION STADIUM ANTHEM
    elseif string.match(filename, "common\\demo\\fixdemo\\end\\cut_data\\end_timeup.*") or string.match(filename, "common\\demo\\fixdemo\\end\\cut_data\\end_pk_win_.*") then
	if celebr_anthem then
	else
		--log("game loaded: " .. filename)
		if (tid == 1 or tid == 10 or tid == 23 or tid == 24 or tid == 25  or tid == 26 or tid == 27 or tid == 28 or tid == 31 or tid == 35 or tid == 43 or tid == 45 or tid == 46 or tid == 48 or tid == 53 or tid == 54 or tid == 55 or tid == 59 or tid == 68 or tid == 83 or tid == 84 or tid == 85 or tid == 86 or tid == 87 or tid == 88 or tid == 89 or tid == 90 or tid == 91 or tid == 92 or tid == 95 or tid == 97 or tid == 105 or tid == 106 or tid == 107 or tid == 122 or tid == 123 or tid == 124 or tid == 125 or tid == 126 or tid == 127 or tid == 128 or tid == 129 or tid == 130 or tid == 131 or tid == 132 or tid == 137 or tid == 142 or tid == 151 or tid == 159 or tid == 160 or tid == 161 or tid == 162 or tid == 164 or tid == 165) then
			if cuproundid == 53 then
	            		celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Generic\\celebration_anthem.mp3")
			end
		elseif (tid == 17 or tid == 18 or tid == 19 or tid == 20 or tid == 21 or tid == 22 or tid == 29 or tid == 30 or tid == 50 or tid == 51 or tid == 52 or tid == 67 or tid == 80 or tid == 81 or tid == 82 or tid == 99 or tid == 116 or tid == 117 or tid == 118 or tid == 120 or tid == 162 or tid == 163) then
	            	celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Generic\\celebration_anthem.mp3")
		elseif (tid == 4) then
			if cuproundid == 53 then
				if teamid == 103 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem_liverpool.mp3")
				elseif teamid == 173 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem_mancity.mp3")
				elseif teamid == 131 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem_celtic.mp3")
				elseif teamid == 132 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem_rangers.mp3")
				elseif teamid == 108 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem_barcelona.mp3")
				else
	            			celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Champions_League_Final\\celebration_anthem.mp3")
				end
			end
		elseif (tid == 6) then
			if cuproundid == 53 then
				if teamid == 103 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem_liverpool.mp3")
				elseif teamid == 173 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem_mancity.mp3")
				elseif teamid == 131 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem_celtic.mp3")
				elseif teamid == 132 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem_rangers.mp3")
				elseif teamid == 108 then
            				celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem_barcelona.mp3")
				else
	            			celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Europa_League\\celebration_anthem.mp3")
				end
			end
		elseif (tid == 7) then
			if cuproundid == 53 then
	            		celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Generic\\celebration_anthem.mp3")
			end
		elseif (tid == 42) then
			if cuproundid == 53 then
	            		celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\UEFA\\UEFA_Euro\\celebration_anthem.mp3")
			end
		else
			celebr_anthem = audio.new(ctx.sider_dir .. "content\\sound-server\\Other\\Unused\\celebration_anthem.mp3")
		end

		log(string.format("celebration anthem starting: %s", celebr_anthem:get_filename()))
            	celebr_anthem:set_volume(0.7)
            	celebr_anthem:play()
	end
    end
end

function m.init(ctx)
    ctx.register("set_teams", teams_selected)
    ctx.register("after_set_conditions", get_ids)
    ctx.register("livecpk_data_ready", m.data_ready)
end

return m
