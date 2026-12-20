local mVersion = "2.0"
--[[ by FerJo75
===================================================================================================================
Mod to set by default 2 players "old-style" kickoff for a team.
You can download it for free here: https://evoweb.uk/threads/old-school-feeling-mods.98048/

If you plan to include this mod somewhere or somehow in a version with any kind of paying/subscription,
feel free to do it, but don't take away my recognition... a mention would be enough. Thanks an enjoy!

Special thanks to Adrian_mono, from #PESCLÁSICO team (a fantastic season 92/93 patch),
for his patience and help during the Steam version beta-testing... ¡gracias pibe!

Change History:
13 May 2024 - v1.0 (FerJo75)
            - v1.1 : Corrected silly bug that crashed game when playing 2 matches in a row.
14 May 2024 - v1.2 : Optimization. Substituying set_teams by get_ball_name (starting point).
15 May 2024 - v1.3 : Huge optimization. Deleting: table of entry points & get_ball_name as start point.
            - v1.4 : First possible entry point for allowing mod when rematch option! (solved great bug).
16 May 2024 - v1.5 : Map teams for 2P kickoff (no mapped teams would use 1P. If there is no map, or no teams, all 2P!).
                     Mod checked working in FL23, FL24, Vanilla PES2021 and also in PES2020!
 3 Jun 2024 - v1.6 : Solved bug preventing mod to work properly when repeating kickoff in-game address.
10 Jun 2024 - v1.7 : Moved control event from get_filepath to rewrite, trying to avoid random crashes in Steam version.
                     Optimized code: a pair of minor fixes done.
13 Jun 2024 - v1.8 : After confirmed collision with Entrance/Tunnel mods... and constant crashes in Steam version,
                     rewritten version with auto-searching/patching codecaves.
18 Jun 2024 - v1.9 : Removing codecave part... not needed anymore, perfect code/spot found for moding on memory!
20 Jun 2024 - v2.0 : Final version/release after stable conditions where it before failed... It's perfect now!
=================================================================================================================== ]]

local teams_map -- = {}
local addHko, addAko = 0, 0
local map1P = true -- if true, mapped teams would do a 1P kickoff; if false, mapped teams will do 2P kickoff.

----------------------------------------------- TABLE ----------------------------------------------

local function table_size( t ) -- return number of total elements in a table

  local n = 0
  if t then
    for _ in pairs( t ) do n = n + 1 end -- count elements!
  end
  return n
end

---------------------------------------------- STRING ----------------------------------------------

local function trim( s )  -- replace double or more spaces with just one & LR-trim the string

  return ( s:gsub( "%s+", " " ) ):gsub( "^%s*(.-)%s*$", "%1" )
end

----------------------------------------------- DATA -----------------------------------------------

local function file_exists( path ) -- check if file exists

  local f = io.open( path, "r" )
  if f then
    io.close( f )
    return true
  end
end

local function load_map_txt( mapName ) -- load values from a txt mapfile

  local id, t, fields = nil, {}, {}
  local f1pat, inSplitPattern = "0*(%d+)", "," -- remove leading 0s for field1
  local theCommentStart

  for line in assert( io.lines( mapName ) ) do

    theCommentStart = line:find( "#" )
    if theCommentStart then line = line:sub( 1, theCommentStart - 1 ) end -- remove commentary

    line = trim( line )
    id = line:match( f1pat )
    if id and id ~= "" then
      if not t[ id ] then t[ tonumber( id ) ] = 1 end
    end

  end

  local n = table_size( t )
  if n == 0 then
    log( "Empty map... 2P kickoff by default for all teams!" )
    return nil
  end

  log( string.format( "OK loading map: %s teams", n ) )
  return t
end

local function get_value( t, id ) -- return value for a id in a table (or nil if not found)

  if id then
    if map1P then
      return not t[ id ]
    else return t[ id ]
    end
  end
end

------------------------------------------ SIDER functions -----------------------------------------

local function st_KickOff( ctx, home, away ) -- [ set_teams ] => get teams ID

  local koH, koA

  for k, v in pairs( { home, away } ) do -- mapped teams => 2P kickoff, else 1P kickoff

    if get_value( teams_map, v ) then -- team mapped => 2P kickoff!
      if k == 1 then
        koH = "\x01"
        log( string.format( "Home team (%s) found in map => 2P kickoff", v ) )

      else
        koA = "\x01"
        log( string.format( "Away team (%s) found in map => 2P kickoff", v ) )
      end

    else -- unmapped team => 1P kickoff!
      if k == 1 then
        koH = "\x00"
        log( string.format( "Home team (%s) not found in map => 1P kickoff", v ) )

      else
        koA = "\x00"
        log( string.format( "Away team (%s) not found in map => 1P kickoff", v ) )
      end
    end

  end

  memory.write( addHko, koH ) -- home team kickoff byte
  memory.write( addAko, koA ) -- away team kickoff byte
end

local function init( ctx )

  local content_root = "content\\kickoff2\\"
  local mapFile = "kickoff2.txt" -- teams in this file will always be 2P kickoff: If mapFile is found, the teams NOT LISTED in the file will have 1P kickoff... If there isn't mapFile, then ALL teams would have 2P kickoff.

  --[[Procedure called just before writing in [FL_2024.exe+36f3f88] the address of the ingame pointer created just before match starts:
        FL_2024.exe.trace+A64190 - 33 C0                 - xor eax,eax
        FL_2024.exe.trace+A64192 - C6 01 00              - mov byte ptr [rcx],00
        FL_2024.exe.trace+A64195 - 89 41 04              - mov [rcx+04],eax
        FL_2024.exe.trace+A64198 - 48 C7 41 08 02000000  - mov qword ptr [rcx+08],00000002
        FL_2024.exe.trace+A641A0 - C3     		           - ret
      The created pointer, has at offset 2afc & 2b00 the kickoff types (one,00, or two,01, players) for both user-player 1 & 2...
      So, once known, this procedure is called with the pointer stored in RSI... just adding the 01 (2P kickoff) for both user-players before the returning does the trick always!
        FL_2024.exe.trace+A641A0 - C6 86 FC2A0000 01     - mov byte ptr [rsi+2AFC] , 1
        FL_2024.exe.trace+A641A7 - C6 86 002B0000 01     - mov byte ptr [rsi+2B00] , 1
        FL_2024.exe.trace+A641AE - C3                    - ret
      This procedure has also a tail of 15 bytes (CC) after it, so it's perfect to add the 2 lines (7+7 bytes) without touching anything else!
  ]]
  local koAoB = "\xC6\x86\xFC\x2A\x00\x00\x01\xC6\x86\x00\x2B\x00\x00\x01\xC3" -- AoB for inserting the 2 lines before the return

  local koAdd = memory.search_process( "\x33\xC0\xC6\x01\x00\x89\x41\x04\x48\xC7\x41\x08\x02\x00\x00\x00\xC3" .. string.rep( "\xCC", 15 ) ) -- procedure original code + tail of 15 CC's
  if not koAdd then error( "** Procedure to be modified not found...") end

  log( "* Found procedure to be modified at " .. memory.hex( koAdd ) )
  koAdd = koAdd + 16 -- the address of the original returning point (C3) that has to be overwritten

  local content_root = ctx.sider_dir .. "content\\kickoff2\\" -- MOD content path
  local mapFile = content_root .. "kickoff2.txt"

  if file_exists( mapFile ) then  -- map! Wait for set_teams to patch!

    teams_map = load_map_txt( mapFile )
    if teams_map then -- if no teams mapped, no need to do anything!

      addHko = koAdd  + 6 -- address of home byte for kickoff
      addAko = addHko + 7 -- address of away byte for kickoff
      ctx.register( "set_teams", st_KickOff )
    end

  else log( "No map found... 2P kickoff by default for all teams!" ) -- no map => the mod applies permanently without doing anything else! (no need for events checking)
  end

  memory.write( koAdd, koAoB )
  log( "* Procedure successfully altered: 2 lines inserted for auto-kickoff2 at " .. memory.hex( koAdd ) )
end

return { init = init }