-- NeutralPause：中立观战时暂停比赛，并提供只读的双队比赛计划。
-- 保留队伍控制权与选择站位功能。预期错误通过状态值返回；
-- 直接调用不会捕获意外异常。
local SPEC = {
    ["site"] = 33349556,
    ["original"] = "80b82c010000000f846e010000",
    ["hooks"] = {
        {
            ["name"] = "input",
            ["rva"] = 33349556,
            ["original"] = "80b82c010000000f846e010000",
            ["offset"] = 4096,
        },
        {
            ["name"] = "native_pause_dispatch",
            ["rva"] = 33349865,
            ["original"] = "41b812000501498bd6488bcfe82667feff",
            ["offset"] = 4608,
        },
        {
            ["name"] = "readonly_plan_back",
            ["rva"] = 9307305,
            ["original"] = "e8421600004885c0746f488bcf",
            ["offset"] = 5120,
        },
    },
    ["code_offset"] = 4096,
    ["template_hex"] = "5880b82c010000000f852b0100009c515248b900000000020000008039010f850401000080bfd7000000000f84f700000083bf10010000000f85ea00000048b9105e704301000000488b094885c90f84d4000000488b49504885c90f84c7000000488d9135f3030048833a000f85b600000048837a08000f85ab00000048837a10000f85a00000005a599d49bb8023b5410100000041ffd38be833db0fa3dd0f836a000000895c2460488d4c246049bbc024b5410100000041ffd3488bf04885c00f8448000000488b10488bc8ff521884c00f84370000004c8b06ba1b000000488bce41ff504084c00f842000000049bb000000000200000041ff431041895b14ff25000000001be0fc4101000000ffc383fb180f8282ffffffff25000000002fe1fc41010000005a599dff25000000002fe1fc4101000000ff2500000000c1dffc410100000090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090905848b8384e704301000000488b004885c00f84b900000080b82c010000000f85ac0000004d85f60f848800000049837e08000f847d0000004883ec20498b4e08488b01ba30000000ff50204883c4204885c00f845d00000048b9040005011000000048890831c94889480848b912000501200000004889481031c9488948180fb64d088948208958248b4d0c8948288b4d1489482c49bb000000000200000041ff431849897b50ff2500000000fae0fc410100000049bb4034e5410100000041ffd3ff2500000000fae0fc410100000041b812000501498bd6488bcf49bb2048fb410100000041ffd3ff2500000000fae0fc4101000000909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090905849bbf01a8e400100000041ffd34885c00f84d70100005049bb0000000002000000458b531c41c7431c0000000049c743380000000041c7434000000000837808020f8449000000837808040f846800000041803b010f8580010000837808010f877601000048b9f0477f4301000000488b094885c90f8460010000837910180f835601000041b901000000e94d00000041807b01010f854001000048b9d09767420100000048390f0f852d01000041b902000000e92400000041807b01010f851701000048b9f88261420100000048390f0f850401000041b90300000048b9105e704301000000488b094885c90f84e8000000488b49504885c90f84db000000488d9135f3030048833a000f85ca00000048837a08000f85bf00000048837a10000f85b4000000488b8f900000004885c90f84a400000083b994000000ff0f8597000000488b8f980000004885c90f848700000083b994000000ff0f857a00000041ff433049897b3845894b404183fa010f856400000041ff433445894b4449c743380000000041c74340000000004883ec28488bcfb2014183f9020f840f00000049b80081614201000000e90a00000049b82c8061420100000049bb602ee4400100000041ffd34883c42858ff250000000022058e400100000058488bcfff2500000000b6048e4001000000ff250000000022058e4001000000",
    ["relocations"] = {
        { ["offset"] = 19, ["kind"] = "block", ["add"] = 0 },
        { ["offset"] = 64, ["kind"] = "base", ["add"] = 57695760 },
        { ["offset"] = 141, ["kind"] = "base", ["add"] = 28648320 },
        { ["offset"] = 176, ["kind"] = "base", ["add"] = 28648640 },
        { ["offset"] = 241, ["kind"] = "block", ["add"] = 0 },
        { ["offset"] = 263, ["kind"] = "base", ["add"] = 33349659 },
        { ["offset"] = 288, ["kind"] = "base", ["add"] = 33349935 },
        { ["offset"] = 305, ["kind"] = "base", ["add"] = 33349935 },
        { ["offset"] = 319, ["kind"] = "base", ["add"] = 33349569 },
        { ["offset"] = 515, ["kind"] = "base", ["add"] = 57691704 },
        { ["offset"] = 663, ["kind"] = "block", ["add"] = 0 },
        { ["offset"] = 685, ["kind"] = "base", ["add"] = 33349882 },
        { ["offset"] = 695, ["kind"] = "base", ["add"] = 31798336 },
        { ["offset"] = 712, ["kind"] = "base", ["add"] = 33349882 },
        { ["offset"] = 734, ["kind"] = "base", ["add"] = 33245216 },
        { ["offset"] = 751, ["kind"] = "base", ["add"] = 33349882 },
        { ["offset"] = 1027, ["kind"] = "base", ["add"] = 9313008 },
        { ["offset"] = 1050, ["kind"] = "block", ["add"] = 0 },
        { ["offset"] = 1128, ["kind"] = "base", ["add"] = 58673136 },
        { ["offset"] = 1182, ["kind"] = "base", ["add"] = 40343504 },
        { ["offset"] = 1223, ["kind"] = "base", ["add"] = 39944952 },
        { ["offset"] = 1248, ["kind"] = "base", ["add"] = 57695760 },
        { ["offset"] = 1445, ["kind"] = "base", ["add"] = 39944448 },
        { ["offset"] = 1460, ["kind"] = "base", ["add"] = 39944236 },
        { ["offset"] = 1470, ["kind"] = "base", ["add"] = 14954080 },
        { ["offset"] = 1492, ["kind"] = "base", ["add"] = 9307426 },
        { ["offset"] = 1510, ["kind"] = "base", ["add"] = 9307318 },
        { ["offset"] = 1524, ["kind"] = "base", ["add"] = 9307426 },
    },
    ["guards"] = {
        {
            ["rva"] = 33349504,
            ["hex"] = "40565741564883ec4048c7442420feffffff48895c246848896c24704c8bf2488bf980b9d9000000000f8480010000e8bcc44cff80b82c010000000f846e010000e8ba43b8ff33db0fa3d8720cffc383fb087cf4bb08000000895c2460488d4c2460e8d944b8ff488bf04885c00f843c010000488b10488bc8ff521884c00f842b0100004c8b06ba1b000000488bce41ff504084c00f8414010000807f2b000f850a010000e8c679f4ff488bc8ba01000000e8c979f4ff83f8017417e8af79f4ff488bc8ba01000000e8b279f4ff83f8027530488d8fd0ad0100e851d644fe8b88681100004883bfe8ad010000740b48c787e8ad01000000000083f9020f85ac000000488d05bec65c004889442428488db7d0ad01004889742430488bcee80dd644fe90488b87e8ad01008b886811000085c9746b83f90a746648833d2e67820100755ce8f752e8ff488b2d206782014885ed744b33d2488bcde8e14d91fe895d10c745140100000041b812000501498bd6488bcfe82667feff488b8fc08e01004885c9740733d2e803550f00488b87c88e01004885c07407c6807e0200000148837e1800740848c7461800000000488b5c2468488b6c24704883c440415e5f5ec3",
        },
        {
            ["rva"] = 33347680,
            ["hex"] = "40574883ec5048c7442430feffffff48895c246048896c24684889742470488bf2488bf9e8e7cb4cff488be8488b1dad544d014885c00f847c0100004885db0f84730100008b8f1001000083e9010f844901000083e9010f845b01000083e9010f848300000083e901741983f9020f8444010000488bd6488bcfe8a1060000e934010000e83753ecff488bc833d2e8bd6aecff84c00f841d010000e82053ecff488bc8e888daebff488bd6488bcf80bd2c010000007418c7442420000000004533c941b815000501e8634848feeb0b41b814000501e8e66efeffc7871001000006000000e9cf000000488b03488bcbff908800000084c00f8494000000488b03488bcbff90e002000084c07515e8de1d1900488bc8e8461e190084c00f8496000000e8b9ff8efe4885c0740c4c8b0033d2488bc841ff5040488d8fa8ad0100e80c5545fe488be84885c07439488d0575cd5c004889442438488d9ff0a8010048895c2440488bcbe884c2a7fe904533c0488bd3488bcde82586a8fe90488bcbe80caba7fe90488d8fa8ad0100e8ff3e45fec7871001000004000000eb1b41b812000501488bd6488bcfe8126efeffc7871001000002000000488b5c2460488b6c2468488b7424704883c4505fc3",
        },
        { ["rva"] = 28648640, ["hex"] = "488bd1488b0d8ee5c9014885c9750333c0c3488b0148ff6018" },
        { ["rva"] = 28648320, ["hex"] = "488b0dd1e6c9014885c9750333c0c3488b0148ff6068" },
        { ["rva"] = 21719648, ["hex"] = "488b05a9f32402c3" },
        {
            ["rva"] = 13003056,
            ["hex"] = "4053574883ec288b4204488bfa4889742450488bd933f64c897424583902448bc64c897c2420410f94c0448901e8fe00850041bf010000004c8b705044897b0440387708740c8b47043907752e897304eb290fb6073c1873220fb6c0420fb68c3035f30300413acf7505897304eb0c80f9027507c7430402000000e8c03a8300",
        },
        {
            ["rva"] = 9380432,
            ["hex"] = "ba020000004080fe18720432c0eb0c400fb6c60fb6842835f303000fb6c883e901740983f90175068bd1eb0233d2413b9698000000",
        },
        {
            ["rva"] = 4530576,
            ["hex"] = "4883ec38458bd04885d27425488b4a084885c9741c8b4424604533c04889442428418bd24c894c24204533c9e89f936f014883c438c3",
        },
        {
            ["rva"] = 28620128,
            ["hex"] = "48895c240848896c2410488974241848897c242041564883ec20488b6c2458448bf2488b01418bf1418bd8488d7d134883e7fc488bd7ff50204885c07428488b5424508d4f0381e1fcff000044893089480423de488d48108958084c8bc589700ce84261a5ff488b5c2430488b6c2438488b742440488b7c24484883c420415ec3",
        },
        {
            ["rva"] = 9307296,
            ["hex"] = "40574883ec20488bf9e8421600004885c0746f488bcfe8d5d255004885c07444488bcfe8c8d25500488bc8488d15fe7bd301e8f9b4560084c0742948895c2430e80b160000488bc8e8139b18008bd8e8fc150000488bc88d5301e89103e100488b5c2430e8679fbb00488bc8e83ff1bb0084c0740d488bcf4883c4205fe93ef2ffff4883c4205fc3",
        },
        { ["rva"] = 9313008, ["hex"] = "488b05a91de102c3" },
        { ["rva"] = 9349072, ["hex"] = "83e901740f83f901740332c0c383fa010f94c0c385d20f94c0c3" },
        {
            ["rva"] = 14954080,
            ["hex"] = "40574883ec6048c7442428feffffff48899c2488000000488b05c2846c024833c44889442450498bc00fb6da488bf94d85c0751be877a4ffff4885c07511488b0543f4670284db480f450541f4670248c74424480f0000004533c04c89442440448844243044380074104983c8ff669049ffc042803c000075f6488bd0488d4c2430e889f45bff90488bcfe880941c00488bc84c8d4424300fb6d3e840f215019048837c2448107218c744242002000000488b542430488d4c2420e890865bff90488bcfe817e7150184c07432488b9f88000000488bcfe834941c00488bc8e80ca21c00488d8bb0030000483bc8740f4983c9ff4533c0488bd0e8e1f25bff488b4c24504833cce874c47500488b9c24880000004883c4605fc3",
        },
        { ["rva"] = 39944448, ["hex"] = "70726f6365656400" },
        {
            ["rva"] = 33349968,
            ["hex"] = "405556574154415541564157488dac2440ffffff4881ecc001000048c78580000000feffffff48899c2418020000488b05bbd153014833c4488985b8000000498bf048895588488bd948894d8080b9d7000000000f84ee080000458b60184489a108010000458b6814418b401c89442450e89a884eff4c8bf04889442478e89dc24cff4c8bf848894590488b3d5f4b4d014d85f60f84ae0800004885c00f84a50800004885ff0f849c080000488bc8e84c144dff84c0740de863c51700488bc8e80bc71700450fb6b72c0100004584f67526488b8bc08e01004885c9740733d2e8db530f00488b83c88e01004885c07407c6807e0200000133d2488bcbe80e46feff488b07488bcfff90880000000fb6d8488b17488bcfff92e00200000fb6f884db740984c0740541b701eb034532ff33c9e8a94148fe488b053a5b7201488b88d8030000e8f6c850ff488bc8e8ee85abfe8bd0488b4d90e873354dffe83e2f91fe4084ff7509488b4d80e83050feff4584f6757ae8f650e8ff488b1d1f6582014885db7469418bd4488bcbe8df4b91fe44896b108b4424508943140fb646108843084c8b6d80498d8dd0ad0100e8add344fe488bf04885c07420488bc8e80ddda6fe88431c8b866811000083c0f883f8017707c743180100000033f64939b5e8ad0100740f4989b5e8ad0100eb0633f64c8b6d804d8da5d0ad01004c8965a0498bcce8c84b45fe4885c0740a33d2488bc8e809e8a6fe498bcce891f045fe498d8df8ad0100e865a6feff488bd84885c07430488bc8e825e0fcff84c074244533c933d2458d4108488bcbe8e094a9fe4533c9418d5101458d4108488bcbe8cd94a9fe498d8df8ad0100e871f6feff41c685dc00000000bb020000004584f6742241899d10010000897424204533c941b813000501488b5588498bcde89f3d48feeb0b41c785100100000100000041c685e800000001",
        },
        {
            ["rva"] = 4531248,
            ["hex"] = "4883ec2884c9743b488b0d01090503488b01ff908800000084c0743d488b0ded080503488b01ff90b000000084c07429e80b80040133d2488bc84883c428e9cdf30401e8f87f0401ba02000000488bc84883c428e9b7f304014883c428c3",
        },
        { ["rva"] = 21633088, ["hex"] = "3991a4000000740d8991a4000000c681aa00000001c3" },
        {
            ["rva"] = 28619408,
            ["hex"] = "488b4110488bd14885c07501c38378040075198b0885c9741a83f9017515488b4010488942108378040074e78b480448014a10c3",
        },
        {
            ["rva"] = 4353232,
            ["hex"] = "40534883ec20418b014c8bd2488bd93d04000501773e0f84b50000008bc881e901000501742283e901741183f901753b834b100233c04883c4205bc3836310fe33c04883c4205bc3834b100133c04883c4205bc38bc881e95d000501747381e9a7fff900745f83f901744e33d283e807743783e801741083f80275358853098bc24883c4205bc3498b4810498bd2448b430c488b01ff5040ba01000000c64308008bc24883c4205bc3410fb64910884b088bc24883c4205bc3834b100433c04883c4205bc3836310fb33c04883c4205bc3836310fd33c04883c4205bc3",
        },
        { ["rva"] = 4353040, ["hex"] = "0fb605ab9d2c03c3" },
        { ["rva"] = 4353056, ["hex"] = "8b411083e0073c037509807908007403b001c332c0c3" },
        {
            ["rva"] = 4353120,
            ["hex"] = "40534883ec20488bd9c605529d2c0301488b0dd9c00703488b01ff501884c0754038053b9d2c03743f488b0db0c007034533c0b201488b01ff90b800000084c0751f38051a9d2c03741e8b431083e0073c03750d807b0800c605039d2c03017507c605fa9c2c03004883c4205bc3",
        },
        {
            ["rva"] = 31798064,
            ["hex"] = "33c0c7011200050189410c8b44242889411c488bc148c74104200000004488491044894114895118c3",
        },
        {
            ["rva"] = 4530704,
            ["hex"] = "40534883ec30488bdae85282040180b82c01000000752a4885db7425488b4b084885c9741c33c04533c948894424284533c0ba040005014889442420e80f936f014883c4305bc3",
        },
        {
            ["rva"] = 11347168,
            ["hex"] = "40574883ec3048c7442420feffffff48895c244048897424480fb6fa488bf1c7442450130000004533c0bad0000000488d4c2450e8f78e92ff488bd848894424584885c07429440fb6c7488bd6488bc8e87bcde0ff488d059472ba01488903488d05e274ba0148894370488bc3eb0233c0488b5c2440488b7424484883c4305fc3",
        },
        {
            ["rva"] = 9307810,
            ["hex"] = "e8491400008b500883ea02743683fa0174094c8d05457ad301eb2fe8ae9dbb00488bc8e886efbb0033d2488bcf84c074094c8d05067ad301eb154c8d050d7ad301eb0c4c8d054079d301b201488bcfe86a275600",
        },
        { ["rva"] = 39944236, ["hex"] = "72657475726e00" },
        { ["rva"] = 5101823, ["hex"] = "e8ec414000488be833f6c7400804000000488db8a8040000c6400c00" },
        { ["rva"] = 9302815, ["hex"] = "488d05d28fd301488906488d052092d30148894670" },
    },
}
local m = { version = "1.0", status = "等待初始化" }
-- 内部钩子布局标识，用于校验重载时的归属。
local MAGIC = "ZenNeutralPause5"
local BLOCK_SIZE = 8192
local function integer(v, a, b)
    return type(v) == "number" and v == v and v == math.floor(v) and v >= a and v <= b
end
local function address(v)
    return integer(v, 65536, 140737488355327)
end
local function u32(s, p)
    if type(s) ~= "string" or not integer(p, 1, #s - 3) then
        return nil
    end
    local a, b, c, d = s:byte(p, p + 3)
    return a + b * 256 + c * 65536 + d * 16777216
end
local function u64(s, p)
    local a, b = u32(s, p), u32(s, p + 4)
    if a and b then
        return a + b * 4294967296
    end
end
local function pack32(n)
    local t = {}
    for i = 1, 4 do
        t[i] = string.char(n % 256)
        n = math.floor(n / 256)
    end
    return table.concat(t)
end
local function pack64(n)
    return pack32(n % 4294967296) .. pack32(math.floor(n / 4294967296))
end
local function unhex(s)
    return (s:gsub("..", function(h)
        return string.char(tonumber(h, 16))
    end))
end
local function code_for(base, block)
    local s = unhex(SPEC.template_hex)
    for _, r in ipairs(SPEC.relocations) do
        local value = (r.kind == "base" and base or block) + r.add
        s = s:sub(1, r.offset) .. pack64(value) .. s:sub(r.offset + 9)
    end
    return s
end
local function gateway(block, h)
    h = h or SPEC.hooks[1]
    local value = "\x50\x48\xb8" .. pack64(block + h.offset) .. "\xff\xe0"
    return value .. string.rep("\x90", #unhex(h.original) - 13)
end
local function emit(s)
    log("NeutralPause: " .. s)
end

-- 返回备用键使用物理输入；暂停沿用游戏原生操作。
local BUTTONS = {
    A = 0x1000,
    B = 0x2000,
    X = 0x4000,
    Y = 0x8000,
    LB = 0x0100,
    RB = 0x0200,
    LS = 0x0040,
    RS = 0x0080,
    START = 0x0010,
    BACK = 0x0020,
    DPAD_UP = 0x0001,
    DPAD_DOWN = 0x0002,
    DPAD_LEFT = 0x0004,
    DPAD_RIGHT = 0x0008,
}
local KEYS = {
    ESC = 0x1b,
    ENTER = 0x0d,
    SPACE = 0x20,
    TAB = 0x09,
    BACKSPACE = 0x08,
    DELETE = 0x2e,
    INSERT = 0x2d,
    HOME = 0x24,
    END = 0x23,
    PAGEUP = 0x21,
    PAGEDOWN = 0x22,
    UP = 0x26,
    DOWN = 0x28,
    LEFT = 0x25,
    RIGHT = 0x27,
}
local function default_bindings()
    return {
        back_key = "ESC",
        back_button = "B",
        back_controller = "any",
        vk = 0x1b,
        mask = 0x2000,
        port = -1,
        directinput_device = "any",
        directinput_button = "NONE",
        di_button = 0,
    }
end
local function keyboard_binding(value)
    if value == "NONE" then
        return 0
    end
    if KEYS[value] then
        return KEYS[value]
    end
    if value:match("^[A-Z0-9]$") then
        return value:byte()
    end
    local f = tonumber(value:match("^F(%d+)$"))
    if integer(f, 1, 24) then
        return 0x6f + f
    end
    local hex = value:match("^0X(%x%x)$")
    local n = hex and tonumber(hex, 16)
    if integer(n, 8, 254) then
        return n
    end
    return nil
end
local function controller_binding(value)
    if value == "NONE" then
        return 0
    end
    if
        value == ""
        or value:sub(1, 1) == "+"
        or value:sub(-1) == "+"
        or value:find("++", 1, true)
    then
        return nil
    end
    local mask, used = 0, {}
    for name in value:gmatch("[^+]+") do
        local button = BUTTONS[name]
        if not button or used[name] then
            return nil
        end
        used[name] = true
        mask = mask + button
    end
    return mask
end

function m.parse_bindings(text)
    local config, warnings, seen = default_bindings(), {}, {}
    if type(text) ~= "string" or #text > 16384 or text:find("\0", 1, true) then
        return config, { "bindings.ini 无效；使用默认值" }
    end
    if text:sub(1, 3) == "\xef\xbb\xbf" then
        text = text:sub(4)
    end
    local section, line_number = "input", 0
    for line in (text .. "\n"):gmatch("([^\n]*)\n") do
        line_number = line_number + 1
        line = line:gsub("[;#].*$", ""):match("^%s*(.-)%s*$")
        if line ~= "" then
            local header = line:match("^%[([%w_]+)%]$")
            local name, value = line:match("^([%w_]+)%s*=%s*(.-)%s*$")
            if header then
                section = header
                if section ~= "input" then
                    warnings[#warnings + 1] = "未知配置节，行号：" .. tostring(line_number)
                end
            elseif section == "input" then
                local valid = false
                if name and not seen[name] then
                    value = value:upper()
                    if name == "back_key" then
                        local vk = keyboard_binding(value)
                        if vk ~= nil then
                            config.back_key, config.vk, valid = value, vk, true
                        end
                    elseif name == "back_button" then
                        value = value:gsub("%s+", "")
                        local mask = controller_binding(value)
                        if mask ~= nil then
                            config.back_button, config.mask, valid = value, mask, true
                        end
                    elseif name == "back_controller" then
                        if value == "ANY" then
                            config.back_controller, config.port, valid = "any", -1, true
                        elseif value:match("^[0-3]$") then
                            config.back_controller, config.port, valid =
                                value, tonumber(value), true
                        end
                    elseif name == "directinput_button" then
                        local n = value:match("^%d%d?%d?$") and tonumber(value)
                        if value == "NONE" then
                            config.directinput_button, config.di_button, valid = "NONE", 0, true
                        elseif integer(n, 1, 128) then
                            config.directinput_button, config.di_button, valid =
                                tostring(n), n, true
                        end
                    elseif name == "directinput_device" then
                        if
                            value == "ANY"
                            or (
                                #value == 36
                                and value:match(
                                    "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"
                                )
                            )
                        then
                            config.directinput_device, valid = value:lower(), true
                        end
                    end
                    if valid then
                        seen[name] = true
                    end
                end
                if not valid then
                    warnings[#warnings + 1] = "设置无效或重复，行号："
                        .. tostring(line_number)
                end
            end
        end
    end
    if config.vk == 0 and config.mask == 0 and config.di_button == 0 then
        config = default_bindings()
        warnings[#warnings + 1] = "所有返回输入均被禁用；已恢复默认值"
    end
    return config, warnings
end

-- 文件与接口状态检查处理预期失败，不捕获抛出的异常。
function m.load_bindings(ctx)
    if
        type(ctx) ~= "table"
        or type(ctx.sider_dir) ~= "string"
        or ctx.sider_dir == ""
        or type(io) ~= "table"
        or type(io.open) ~= "function"
    then
        return default_bindings(), { "配置路径或文件接口不可用；使用默认值" }
    end
    local root = ctx.sider_dir
    if not root:match("[\\/]$") then
        root = root .. "\\"
    end
    local path = root .. "modules\\NeutralPause\\bindings.ini"
    local file = io.open(path, "rb")
    if not file then
        return default_bindings(), { "bindings.ini 缺失或无法读取；使用默认值" }
    end
    local text = file:read(16385)
    local closed = file:close()
    if not closed or type(text) ~= "string" then
        return default_bindings(), { "无法读取或关闭 bindings.ini；使用默认值" }
    end
    return m.parse_bindings(text)
end

-- 原生钩子在返回前重新检查中立控制权和当前界面。
function m.poll_back(p, config)
    config = config or default_bindings()
    if type(p) ~= "table" or type(p.game_foreground) ~= "function" then
        return nil, "返回输入接口不可用"
    end
    local active, why = p.game_foreground()
    if active == nil then
        return nil, why
    end
    if not active then
        return false
    end
    local pressed = false
    if config.vk ~= 0 then
        if type(p.keyboard_down) ~= "function" then
            return nil, "键盘输入不可用"
        end
        local down, reason = p.keyboard_down(config.vk)
        if down == nil then
            return nil, reason
        end
        pressed = down
    end
    if
        config.mask ~= 0
        and p.controller_back_capability
        and type(p.controller_buttons) == "function"
    then
        local first, last = 0, 3
        if config.port ~= -1 then
            first, last = config.port, config.port
        end
        for port = first, last do
            local buttons = p.controller_buttons(port)
            if integer(buttons, 0, 65535) and bit.band(buttons, config.mask) == config.mask then
                pressed = true
            end
            -- 设备断开或接口报错不视为按键输入。
        end
    end
    if config.di_button ~= 0 and type(p.directinput_down) == "function" then
        local down = p.directinput_down()
        if down == true then
            pressed = true
        end
    end
    return pressed
end

function m.binding_summary()
    local c = m.bindings or default_bindings()
    return "暂停：游戏键位 | 比赛计划返回："
        .. c.back_key
        .. " / "
        .. c.back_button
        .. " | XInput 控制器："
        .. c.back_controller
        .. "\nDirectInput 按钮："
        .. c.directinput_button
        .. " | 设备："
        .. c.directinput_device
end

-- 使用独立的非独占 DirectInput 对象，不获取或修改游戏的对象。
function m.make_directinput(create, instance, window, selected, button, notice)
    if type(create) ~= "cdata" or window == nil or not integer(button, 1, 128) then
        return nil, "DirectInput 初始化参数不可用"
    end
    local function method(object, slot, kind)
        return ffi.cast(kind, ffi.cast("void***", object)[0][slot])
    end
    local function release(object)
        method(object, 2, "unsigned long(__stdcall*)(void*)")(object)
    end
    local function own(object)
        return ffi.gc(ffi.cast("void*", object), release)
    end
    local function guid_text(raw)
        local b = { raw:byte(1, 16) }
        return string.format(
            "%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
            b[4],
            b[3],
            b[2],
            b[1],
            b[6],
            b[5],
            b[8],
            b[7],
            b[9],
            b[10],
            b[11],
            b[12],
            b[13],
            b[14],
            b[15],
            b[16]
        )
    end
    local iid = ffi.new("uint32_t[4]", { 0xbf798031, 0x4da2483a, 0x645d99aa, 0x009736ed })
    local out = ffi.new("void*[1]")
    local result = tonumber(create(instance, 0x800, ffi.cast("const void*", iid), out, nil))
    if result < 0 or out[0] == nil then
        return nil, "创建 DirectInput 失败：" .. tostring(result)
    end
    local api = own(out[0])
    local devices, candidates = {}, {}
    local callback = ffi.cast("int(__stdcall*)(const void*,void*)", function(raw)
        if raw ~= nil and tonumber(ffi.cast("const uint32_t*", raw)[0]) >= 36 then
            local guid = ffi.string(ffi.cast("const uint8_t*", raw) + 4, 16)
            local name = guid_text(guid)
            if selected == "any" or selected == name then
                candidates[#candidates + 1] = { guid = guid, name = name }
            end
        end
        return #candidates < 16 and 1 or 0
    end)
    result = tonumber(
        method(api, 4, "long(__stdcall*)(void*,unsigned long,void*,void*,unsigned long)")(
            api,
            4,
            callback,
            nil,
            1
        )
    )
    callback:free()
    if result < 0 then
        ffi.gc(api, nil)
        release(api)
        return nil, "枚举 DirectInput 失败：" .. tostring(result)
    end
    local Object =
        ffi.typeof("struct { const void *guid; uint32_t offset; uint32_t kind; uint32_t flags; }")
    local Format = ffi.typeof(
        "struct { uint32_t size; uint32_t object_size; uint32_t flags; uint32_t data_size; uint32_t count; void *objects; }"
    )
    for _, candidate in ipairs(candidates) do
        if notice then
            notice("检测到 DirectInput 设备：" .. candidate.name)
        end
        local guid = ffi.new("uint8_t[16]")
        ffi.copy(guid, candidate.guid, 16)
        out[0] = nil
        result = tonumber(
            method(api, 3, "long(__stdcall*)(void*,const void*,void**,void*)")(api, guid, out, nil)
        )
        if result >= 0 and out[0] ~= nil then
            local device, objects = own(out[0]), {}
            local enum = ffi.cast("int(__stdcall*)(const void*,void*)", function(raw)
                if raw ~= nil and tonumber(ffi.cast("const uint32_t*", raw)[0]) >= 32 then
                    local kind = tonumber(ffi.cast("const uint32_t*", raw)[6])
                    local index = bit.band(bit.rshift(kind, 8), 0xffff)
                    if index < 128 then
                        objects[#objects + 1] = {
                            kind = kind,
                            index = index,
                            guid = ffi.string(ffi.cast("const uint8_t*", raw) + 4, 16),
                        }
                    end
                end
                return #objects < 128 and 1 or 0
            end)
            result = tonumber(
                method(device, 4, "long(__stdcall*)(void*,void*,void*,unsigned long)")(
                    device,
                    enum,
                    nil,
                    12
                )
            )
            enum:free()
            local array = ffi.new(ffi.typeof("$[?]", Object), math.max(1, #objects))
            local guids, available = {}, false
            for i, object in ipairs(objects) do
                guids[i] = ffi.new("uint8_t[16]")
                ffi.copy(guids[i], object.guid, 16)
                array[i - 1].guid, array[i - 1].offset, array[i - 1].kind =
                    guids[i], object.index, object.kind
                if object.index == button - 1 then
                    available = true
                end
            end
            if result >= 0 and available then
                local format = ffi.new(ffi.typeof("$[1]", Format))
                format[0].size, format[0].object_size, format[0].flags, format[0].data_size, format[0].count, format[0].objects =
                    ffi.sizeof(Format), ffi.sizeof(Object), 1, 128, #objects, array
                result = tonumber(
                    method(device, 11, "long(__stdcall*)(void*,const void*)")(device, format)
                )
                if result >= 0 then
                    result = tonumber(
                        method(device, 13, "long(__stdcall*)(void*,void*,unsigned long)")(
                            device,
                            window,
                            6
                        )
                    )
                end
                if result >= 0 then
                    devices[#devices + 1] = {
                        object = device,
                        state = ffi.new("uint8_t[128]"),
                        name = candidate.name,
                        format = format,
                        objects = array,
                        guids = guids,
                    }
                    if notice then
                        notice(
                            "DirectInput 设备已就绪："
                                .. candidate.name
                                .. " | 按钮 "
                                .. tostring(button)
                        )
                    end
                end
            end
            if result < 0 and notice then
                notice("DirectInput 设备设置失败：" .. tostring(result))
            end
            if #devices == 0 or devices[#devices].object ~= device then
                ffi.gc(device, nil)
                release(device)
            end
        elseif notice then
            notice("创建 DirectInput 设备失败：" .. tostring(result))
        end
    end
    ffi.gc(api, nil)
    release(api)
    if #devices == 0 then
        return nil, "没有可访问的 DirectInput 设备包含所选按钮"
    end
    local reader = {}
    function reader.down()
        local pressed, failure = false, nil
        for _, d in ipairs(devices) do
            local device = d.object
            local poll = method(device, 25, "long(__stdcall*)(void*)")
            local get = method(device, 9, "long(__stdcall*)(void*,unsigned long,void*)")
            local status = tonumber(poll(device))
            if status >= 0 then
                status = tonumber(get(device, 128, d.state))
            end
            if status < 0 then
                status = tonumber(method(device, 7, "long(__stdcall*)(void*)")(device))
                if status >= 0 then
                    status = tonumber(poll(device))
                end
                if status >= 0 then
                    status = tonumber(get(device, 128, d.state))
                end
            end
            if status >= 0 then
                if bit.band(tonumber(d.state[button - 1]), 0x80) ~= 0 then
                    pressed = true
                end
            else
                failure = "DirectInput 读取失败：" .. tostring(status)
            end
        end
        return pressed, failure
    end
    function reader.close()
        for _, d in ipairs(devices) do
            local status = tonumber(method(d.object, 8, "long(__stdcall*)(void*)")(d.object))
            if status < 0 and notice then
                notice("DirectInput 释放状态：" .. tostring(status))
            end
            ffi.gc(d.object, nil)
            release(d.object)
        end
        devices = {}
    end
    return reader
end

function m.make_platform(config)
    if not ffi or not bit then
        return nil, "需要启用 LuaJIT 扩展"
    end
    ffi.cdef([[void* GetModuleHandleA(const char*); void* GetProcAddress(void*,const char*);]])
    local kernel = ffi.C.GetModuleHandleA("kernel32.dll")
    if kernel == nil then
        return nil, "无法访问 Windows API 模块"
    end
    local function api(name, kind)
        local ptr = ffi.C.GetProcAddress(kernel, name)
        if ptr == nil then
            return nil
        end
        return ffi.cast(kind, ptr)
    end
    local K = {
        read = api("ReadProcessMemory", "int(__stdcall*)(void*,const void*,void*,size_t,size_t*)"),
        write = api(
            "WriteProcessMemory",
            "int(__stdcall*)(void*,void*,const void*,size_t,size_t*)"
        ),
        query = api("VirtualQuery", "size_t(__stdcall*)(const void*,void*,size_t)"),
        protect = api(
            "VirtualProtect",
            "int(__stdcall*)(void*,size_t,unsigned long,unsigned long*)"
        ),
        allocate = api(
            "VirtualAlloc",
            "void*(__stdcall*)(void*,size_t,unsigned long,unsigned long)"
        ),
        free = api("VirtualFree", "int(__stdcall*)(void*,size_t,unsigned long)"),
        flush = api("FlushInstructionCache", "int(__stdcall*)(void*,const void*,size_t)"),
        load_library = api("LoadLibraryExA", "void*(__stdcall*)(const char*,void*,unsigned long)"),
        pid = api("GetCurrentProcessId", "unsigned long(__stdcall*)()"),
    }
    for _, name in ipairs({ "read", "write", "query", "protect", "allocate", "free", "flush" }) do
        if not K[name] then
            return nil, "Windows API 不可用：" .. name
        end
    end
    local process = ffi.cast("void*", -1)
    local region = ffi.new("uint64_t[6]")
    local buffer = ffi.new("uint8_t[65536]")
    local got = ffi.new("size_t[1]")
    local old = ffi.new("unsigned long[1]")
    local discard = ffi.new("unsigned long[1]")
    local p = { base = tonumber(ffi.cast("uintptr_t", ffi.C.GetModuleHandleA(nil))) }
    local function ptr(v)
        return ffi.cast("void*", ffi.cast("uintptr_t", v))
    end
    local function readable(at, count)
        if not address(at) or not integer(count, 1, 65536) or not address(at + count - 1) then
            return false
        end
        local cursor = at
        while cursor < at + count do
            if tonumber(K.query(ptr(cursor), ffi.cast("void*", region), 48)) ~= 48 then
                return false
            end
            local raw = ffi.string(region, 48)
            local start, size = u64(raw, 1), u64(raw, 25)
            local state, protection = u32(raw, 33), u32(raw, 37)
            if
                not address(start)
                or not integer(size, 1, 140737488355327)
                or cursor < start
                or cursor >= start + size
                or state ~= 4096
                or bit.band(protection, 0x101) ~= 0
                or bit.band(protection, 0xEE) == 0
            then
                return false
            end
            cursor = math.min(start + size, at + count)
        end
        return true
    end
    function p.read(at, count)
        if not readable(at, count) then
            return nil, "无法读取内存"
        end
        got[0] = 0
        if K.read(process, ptr(at), buffer, count, got) == 0 or tonumber(got[0]) ~= count then
            return nil, "内存读取不完整"
        end
        return ffi.string(buffer, count)
    end
    function p.write(at, bytes)
        if
            type(bytes) ~= "string"
            or #bytes < 1
            or #bytes > 4096
            or not readable(at, #bytes)
            or math.floor(at / 4096) ~= math.floor((at + #bytes - 1) / 4096)
        then
            return false, "写入范围无效"
        end
        old[0] = 0
        if K.protect(ptr(at), #bytes, 0x40, old) == 0 then
            return false, "修改内存保护失败"
        end
        local previous = tonumber(old[0])
        got[0] = 0
        local ok = K.write(process, ptr(at), bytes, #bytes, got) ~= 0 and tonumber(got[0]) == #bytes
        local restored = K.protect(ptr(at), #bytes, previous, discard) ~= 0
        local flushed = K.flush(process, ptr(at), #bytes) ~= 0
        if not restored then
            return false, "恢复内存保护失败"
        end
        if not ok then
            return false, "内存写入不完整"
        end
        if not flushed then
            return false, "刷新指令缓存失败"
        end
        return true
    end
    function p.allocate()
        local value = K.allocate(nil, BLOCK_SIZE, 0x3000, 4)
        if value == nil then
            return nil, "分配专用内存失败"
        end
        return tonumber(ffi.cast("uintptr_t", value))
    end
    function p.executable(at)
        if not address(at) or at % 4096 ~= 0 then
            return false, "代码页无效"
        end
        if K.protect(ptr(at), 4096, 0x20, old) == 0 then
            return false, "启用代码页失败"
        end
        if K.flush(process, ptr(at), 4096) == 0 then
            return false, "刷新代码缓存失败"
        end
        return true
    end
    function p.free(at)
        if not address(at) then
            return false, "内存分配地址无效"
        end
        if K.free(ptr(at), 0, 0x8000) == 0 then
            return false, "释放内存失败"
        end
        return true
    end
    -- 仅在游戏位于前台时读取配置的返回输入。
    -- 由原生界面线程处理返回请求。
    local function module_api(mod, name, kind)
        if mod == nil then
            return nil
        end
        local f = ffi.C.GetProcAddress(mod, name)
        if f == nil then
            return nil
        end
        return ffi.cast(kind, f)
    end
    local user = ffi.C.GetModuleHandleA("user32.dll")
    if user == nil and K.load_library then
        user = K.load_library("user32.dll", nil, 0x800)
    end
    local foreground = module_api(user, "GetForegroundWindow", "void*(__stdcall*)()")
    local window_pid = module_api(
        user,
        "GetWindowThreadProcessId",
        "unsigned long(__stdcall*)(void*,unsigned long*)"
    )
    local key = module_api(user, "GetAsyncKeyState", "short(__stdcall*)(int)")
    local xinput = ffi.C.GetModuleHandleA("XInput1_4.dll")
    if xinput == nil and K.load_library then
        xinput = K.load_library("XInput1_4.dll", nil, 0x800)
    end -- 仅从 Windows 系统目录加载
    local gamepad =
        module_api(xinput, "XInputGetState", "unsigned long(__stdcall*)(unsigned long,void*)")
    local window_owner = ffi.new("unsigned long[1]")
    local pad = ffi.new("uint64_t[2]")
    p.back_capability = foreground ~= nil and window_pid ~= nil and key ~= nil and K.pid ~= nil
    p.controller_back_capability = gamepad ~= nil
    function p.controller_buttons(port)
        if not integer(port, 0, 3) then
            return nil, "XInput 控制器编号无效"
        end
        if not gamepad then
            return nil, "XInput 不可用"
        end
        local status = tonumber(gamepad(port, ffi.cast("void*", pad)))
        if status ~= 0 then
            return nil, "XInput 状态码：" .. tostring(status)
        end
        local bytes = ffi.string(pad, 16)
        local a, b = bytes:byte(5, 6)
        return a + b * 256
    end
    function p.keyboard_down(vk)
        if not integer(vk, 8, 254) then
            return nil, "键盘虚拟键码无效"
        end
        if not key then
            return nil, "键盘输入不可用"
        end
        return bit.band(tonumber(key(vk)), 0x8000) ~= 0
    end
    function p.game_foreground()
        if not p.back_capability then
            return nil, "返回输入接口不可用"
        end
        local window = foreground()
        if window == nil then
            return false
        end
        window_owner[0] = 0
        if
            window_pid(window, window_owner) == 0
            or tonumber(window_owner[0]) ~= tonumber(K.pid())
        then
            return false
        end
        return true
    end
    function p.cancel_down()
        return m.poll_back(p, config)
    end
    local di, di_attempted, last_di_notice
    local function di_notice(message)
        p.directinput_status = message
        if message ~= last_di_notice then
            emit(message)
            last_di_notice = message
        end
    end
    function p.directinput_down()
        if not config or config.di_button == 0 then
            return false
        end
        if not p.game_foreground() then
            return false
        end
        if not di_attempted then
            di_attempted = true
            local dll = ffi.C.GetModuleHandleA("dinput8.dll")
            if dll == nil and K.load_library then
                dll = K.load_library("dinput8.dll", nil, 0x800)
            end
            local create = module_api(
                dll,
                "DirectInput8Create",
                "long(__stdcall*)(void*,unsigned long,const void*,void**,void*)"
            )
            local why
            di, why = m.make_directinput(
                create,
                ffi.C.GetModuleHandleA(nil),
                foreground(),
                config.directinput_device,
                config.di_button,
                di_notice
            )
            if not di then
                di_notice(why or "DirectInput 不可用；请使用键盘返回")
            end
        end
        if not di then
            return false
        end
        local down, why = di.down()
        if why then
            di_notice(why)
        end
        return down
    end
    function p.close_inputs()
        if di then
            di.close()
            di = nil
        end
        di_attempted = false
    end
    return p
end

local function write_checked(p, at, value)
    local ok, why = p.write(at, value)
    local observed = p.read(at, #value)
    if not ok or observed ~= value then
        return false, why or "写入后的读取校验不一致"
    end
    return true
end
local function compatible(p, owned)
    if type(p) ~= "table" or not address(p.base) then
        return false, "模块基址无效"
    end
    for _, name in ipairs({ "read", "write", "allocate", "executable", "free" }) do
        if type(p[name]) ~= "function" then
            return false, "缺少内存访问功能：" .. name
        end
    end
    local header = p.read(p.base, 256)
    if not header or header:sub(1, 2) ~= "MZ" then
        return false, "不支持此可执行文件头"
    end
    local nt = u32(header, 61)
    if not integer(nt, 64, 4096) then
        return false, "PE 文件头偏移无效"
    end
    local pe = p.read(p.base + nt, 88)
    if
        not pe
        or pe:sub(1, 4) ~= "PE\0\0"
        or pe:sub(5, 6) ~= "\x64\x86"
        or pe:sub(25, 26) ~= "\x0b\x02"
    then
        return false, "不支持此可执行文件架构"
    end
    local size = u32(pe, 81)
    if not size or size <= 0x3705E18 then
        return false, "可执行文件内存布局不匹配"
    end
    for _, g in ipairs(SPEC.guards) do
        local want = unhex(g.hex)
        if owned then
            for _, h in ipairs(SPEC.hooks) do
                local n = #unhex(h.original)
                if g.rva <= h.rva and g.rva + #want >= h.rva + n then
                    local at = h.rva - g.rva
                    want = want:sub(1, at) .. gateway(owned, h) .. want:sub(at + n + 1)
                end
            end
        end
        local got = p.read(p.base + g.rva, #want)
        if got ~= want then
            return false, string.format("RVA %X 处的兼容性检查失败", g.rva)
        end
    end
    if p.read(p.base + 0x26797D0 + 39 * 8, 8) ~= pack64(p.base + 0x8E04A0) then
        return false, "赛前比赛计划更新函数不兼容"
    end
    if p.read(p.base + 0x26182F8 + 39 * 8, 8) ~= pack64(p.base + 0x8E04A0) then
        return false, "重赛比赛计划更新函数不兼容"
    end
    return true
end

-- 初始化时安装经过校验的跳转钩子，不修改控制器分配或阵容数据。
function m.install(p)
    local site = type(p) == "table" and address(p.base) and p.base + SPEC.site or nil
    if not site or type(p.read) ~= "function" then
        return nil, "内存访问不可用"
    end
    local bytes = p.read(site, 13)
    local block, adopted
    if bytes and bytes:sub(1, 3) == "\x50\x48\xb8" and bytes:sub(12, 13) == "\xff\xe0" then
        local entry = u64(bytes, 4)
        block = entry and entry - SPEC.code_offset
        if
            not address(block)
            or block % 4096 ~= 0
            or p.read(block + 32, #MAGIC) ~= MAGIC
            or p.read(entry, #unhex(SPEC.template_hex)) ~= code_for(p.base, block)
        then
            return nil, "暂停钩子已被其他修改占用"
        end
        adopted = true
    elseif bytes ~= unhex(SPEC.original) then
        return nil, "暂停输入代码不兼容"
    end
    local ok, why = compatible(p, block)
    if not ok then
        return nil, why
    end
    if not block then
        block, why = p.allocate()
        if not address(block) then
            return nil, why or "无法分配专用内存"
        end
        local header = string.rep("\0", 32) .. MAGIC
        ok, why = write_checked(p, block, header)
        if ok then
            ok, why = write_checked(p, block + SPEC.code_offset, code_for(p.base, block))
        end
        if ok then
            ok, why = p.executable(block + SPEC.code_offset)
        end
        if not ok then
            local released, reason = p.free(block)
            return nil,
                (why or "初始化失败")
                    .. (released and "" or "; " .. (reason or "已保留内存分配"))
        end
        -- 若目标在首次兼容性检查后改变，则停止安装。
        if p.read(site, 13) ~= unhex(SPEC.original) then
            local released, reason = p.free(block)
            return nil,
                "初始化期间暂停钩子发生变化"
                    .. (released and "" or "; " .. (reason or "已保留内存分配"))
        end
        local touched = {}
        for _, h in ipairs(SPEC.hooks) do
            local at = p.base + h.rva
            local original = unhex(h.original)
            local patch = gateway(block, h)
            if p.read(at, #original) ~= original then
                ok = false
                why = "初始化期间钩子发生变化"
                break
            end
            touched[#touched + 1] = h
            ok, why = write_checked(p, at, patch)
            if not ok then
                break
            end
        end
        if not ok then
            local restored = true
            for i = #touched, 1, -1 do
                local h = touched[i]
                local original = unhex(h.original)
                local patch = gateway(block, h)
                local now = p.read(p.base + h.rva, #original)
                local attributable = type(now) == "string" and #now == #original
                if attributable then
                    for k = 1, #original do
                        if now:byte(k) ~= original:byte(k) and now:byte(k) ~= patch:byte(k) then
                            attributable = false
                        end
                    end
                end
                if not attributable or not write_checked(p, p.base + h.rva, original) then
                    restored = false
                end
            end
            if restored then
                local released, reason = p.free(block)
                return nil,
                    (why or "安装钩子失败")
                        .. (
                            released and "；已恢复原始代码"
                            or "; " .. (reason or "已保留内存分配")
                        )
            end
            return nil,
                (why or "安装钩子失败") .. "；钩子状态未确定，已保留专用内存"
        end
    end
    local previous = p.read(block + 8, 4)
    if not previous then
        return nil, "无法读取钩子归属状态"
    end
    local generation = (u32(previous, 1) % 2147483646) + 1
    ok, why = write_checked(p, block, "\0\0")
    if not ok then
        return nil, why
    end
    ok, why = write_checked(p, block + 28, pack32(0))
    if not ok then
        return nil, why
    end
    ok, why = write_checked(p, block + 56, string.rep("\0", 16))
    if not ok then
        return nil, why
    end
    ok, why = write_checked(p, block + 8, pack32(generation))
    if not ok then
        return nil, why
    end
    -- 预览返回会校验原生界面，无需等待比赛开始。
    ok, why = write_checked(p, block + 1, "\1")
    if not ok then
        return nil, why
    end
    return {
        platform = p,
        block = block,
        generation = generation,
        adopted = adopted,
        enabled = false,
        viewer_enabled = true,
    }
end

local function owned(s)
    if not s or s.platform.read(s.block + 8, 4) ~= pack32(s.generation) then
        return false
    end
    for _, h in ipairs(SPEC.hooks) do
        if s.platform.read(s.platform.base + h.rva, #unhex(h.original)) ~= gateway(s.block, h) then
            return false
        end
    end
    return true
end
local function disable(why)
    local s = m.state
    if s and owned(s) then
        local ok, reason = write_checked(s.platform, s.block, "\0")
        if not ok then
            m.status = reason or "停用失败"
            emit(m.status)
            m.state = nil
            return
        end
        s.enabled = false
        ok, reason = write_checked(s.platform, s.block + 28, pack32(0))
        if not ok then
            m.status = reason or "清理返回请求失败"
            emit(m.status)
            m.state = nil
            return
        end
    end
    m.status = why
    m.fixture = nil
    m.pending_back = 0
    m.back_down = false
    m.request_ttl = 0
end
function m.fixture_valid(ctx)
    return type(ctx) == "table"
        and integer(ctx.home_team, 1, 1048575)
        and integer(ctx.away_team, 1, 1048575)
        and ctx.home_team ~= ctx.away_team
        and integer(ctx.tournament_id, 0, 65535)
end
function m.after_conditions(ctx)
    local s = m.state
    if not s or not owned(s) then
        return
    end
    if not m.fixture_valid(ctx) then
        disable("等待有效的比赛设置")
        return
    end
    local ok, why = write_checked(s.platform, s.block + 28, pack32(0))
    if ok then
        ok, why = write_checked(s.platform, s.block, "\1")
    end
    if not ok then
        disable(why or "启用失败")
        return
    end
    m.request_ttl = 0
    s.enabled = true
    m.fixture = { ctx.home_team, ctx.away_team, ctx.tournament_id }
    m.status = "已就绪：原生暂停键位与自定义比赛计划返回键"
    emit("比赛设置已就绪；每次请求均检查中立站位")
end
function m.set_teams(ctx)
    local f = m.fixture
    if
        f
        and m.fixture_valid(ctx)
        and ctx.home_team == f[1]
        and ctx.away_team == f[2]
        and ctx.tournament_id == f[3]
    then
        return
    end
    disable("等待比赛条件")
end
function m.context_reset(ctx)
    disable("等待新比赛")
end
function m.frame(ctx)
    local s = m.state
    if not s then
        return
    end
    if not owned(s) then
        if s.platform.read(s.block + 8, 4) == pack32(s.generation) then
            local ok, why = write_checked(s.platform, s.block, "\0\0")
            if not ok then
                emit(why or "停用专用控制开关失败")
            end
        end
        if type(s.platform.close_inputs) == "function" then
            s.platform.close_inputs()
        end
        m.status = "钩子归属已改变；请重启游戏"
        m.state = nil
        m.fixture = nil
        return
    end
    if s.enabled then
        local f = m.fixture
        if
            not m.fixture_valid(ctx)
            or not f
            or ctx.home_team ~= f[1]
            or ctx.away_team ~= f[2]
            or ctx.tournament_id ~= f[3]
        then
            disable("比赛上下文已改变；等待设置")
            return
        end
    end
    local record = s.platform.read(s.block + 16, 8)
    if record then
        local count, port = u32(record, 1), u32(record, 5)
        if count ~= m.last_count then
            m.last_count = count
            if count > 0 then
                emit(
                    "检测到原生暂停输入，控制器编号："
                        .. tostring(port)
                        .. "；输入次数："
                        .. tostring(count)
                )
            end
        end
    end
    local details = s.platform.read(s.block + 24, 48)
    if details then
        local dispatched = u32(details, 1)
        local seen = u32(details, 25)
        local returned = u32(details, 29)
        local manager = u64(details, 33)
        local view_kind = u32(details, 41)
        local last_back_kind = u32(details, 45)
        if u32(details, 5) == 0 then
            m.request_ttl = 0
        elseif (m.request_ttl or 0) > 0 then
            m.request_ttl = m.request_ttl - 1
            if m.request_ttl == 0 then
                local ok, why = write_checked(s.platform, s.block + 28, pack32(0))
                if not ok then
                    disable(why or "清理过期返回请求失败")
                    return
                end
            end
        end
        if dispatched ~= m.dispatch_count then
            m.dispatch_count = dispatched
            if dispatched > 0 then
                emit(
                    "已提交原生停止更新与暂停菜单事件对：" .. tostring(dispatched)
                )
            end
        end
        if returned ~= m.return_count then
            m.return_count = returned
            if returned > 0 then
                emit(
                    "只读比赛计划返回请求次数："
                        .. tostring(returned)
                        .. (
                            last_back_kind == 2 and "（赛前）"
                            or last_back_kind == 3 and "（重赛）"
                            or "（比赛暂停时）"
                        )
                )
            end
        end
        local down, reason
        if type(s.platform.cancel_down) == "function" then
            down, reason = s.platform.cancel_down()
        end
        if down == nil then
            if not m.input_warning then
                emit(reason or "返回输入不可用")
                m.input_warning = true
            end
            m.pending_back = 0
        else
            if down and not m.back_down then
                m.pending_back = 3
            end
            m.back_down = down
            if
                (s.enabled or (s.viewer_enabled and (view_kind == 2 or view_kind == 3)))
                and address(manager)
                and seen ~= m.view_seen
                and (m.pending_back or 0) > 0
            then
                local ok, why = write_checked(s.platform, s.block + 28, pack32(1))
                if not ok then
                    disable(why or "返回请求失败")
                    return
                end
                m.pending_back = 0
                m.request_ttl = 3
            elseif (m.pending_back or 0) > 0 then
                m.pending_back = m.pending_back - 1
            end
        end
        m.view_seen = seen
    end
    if s.enabled and (m.dispatch_count or 0) > 0 then
        local gate = s.platform.read(s.platform.base + 0x36f09c2, 1)
        if gate and gate:byte() <= 1 and gate ~= m.simulation_gate then
            m.simulation_gate = gate
            emit("原生比赛更新开关：" .. tostring(gate:byte()))
        end
        local ref = s.platform.read(s.block + 80, 8)
        local scene = ref and u64(ref, 1)
        if address(scene) then
            local state = s.platform.read(scene + 0x110, 4)
            local flag = s.platform.read(scene + 0xe8, 1)
            local value = state and u32(state, 1)
            if value and value <= 6 and flag and flag:byte() <= 1 then
                local key = tostring(value) .. "/" .. tostring(flag:byte())
                if key ~= m.lifecycle then
                    m.lifecycle = key
                    emit("原生菜单状态/标志：" .. key)
                end
            end
        end
    end
end
function m.data_ready(ctx, filename)
    if type(filename) ~= "string" then
        return
    end
    local f = filename:lower()
    if f == "common\\script\\flow\\match\\matchprepause.json" then
        emit("检测到进入原生暂停菜单")
    elseif f == "common\\script\\flow\\match\\matchpostpause.json" then
        emit("检测到退出原生暂停菜单")
        m.pending_back = 0
        m.request_ttl = 0
        local s = m.state
        if s and owned(s) then
            local ok, why = write_checked(s.platform, s.block + 28, pack32(0))
            if not ok then
                disable(why or "清理返回请求失败")
            end
        end
    elseif f == "common\\script\\flow\\match\\matchpauseplan.json" then
        emit("检测到进入原生双队比赛计划")
    elseif f == "common\\script\\flow\\matchmenusub\\matchmenusubgameplan.json" then
        emit("检测到进入赛前比赛计划")
    elseif f == "common\\script\\flow\\match\\matchrematchplan.json" then
        emit("检测到进入重赛比赛计划")
    end
end
function m.overlay_on(ctx)
    return "NeutralPause 1.0\n"
        .. m.status
        .. "\n"
        .. m.binding_summary()
        .. ((m.state and m.state.platform.directinput_status) and "\n" .. m.state.platform.directinput_status or "")
        .. ((m.binding_warnings and #m.binding_warnings > 0) and "\n输入配置有警告；请查看 sider.log" or "")
        .. "\n中立比赛计划只读显示双方阵容。自定义返回键用于赛前、比赛暂停及重赛预览。\n选择站位与主队/客队编辑保持原生行为。关闭游戏后编辑 bindings.ini，完整重启游戏生效。"
end
-- 仅恢复本模块拥有的钩子；可执行内存保留至进程退出。
function m.restore()
    local s = m.state
    if not owned(s) then
        return false, "无法确认钩子归属"
    end
    local ok, why = write_checked(s.platform, s.block, "\0\0")
    if not ok then
        return false, why
    end
    for i = #SPEC.hooks, 1, -1 do
        local h = SPEC.hooks[i]
        ok, why = write_checked(s.platform, s.platform.base + h.rva, unhex(h.original))
        if not ok then
            return false, why
        end
    end
    m.state = nil
    m.fixture = nil
    if type(s.platform.close_inputs) == "function" then
        s.platform.close_inputs()
    end
    m.status = "已恢复原生暂停路径；请重启游戏"
    return true
end
function m.init(ctx)
    if type(ctx) ~= "table" or type(ctx.register) ~= "function" then
        m.status = "Sider 上下文不可用"
        return
    end
    m.bindings, m.binding_warnings = m.load_bindings(ctx)
    for _, warning in ipairs(m.binding_warnings) do
        emit(warning)
    end
    emit(m.binding_summary())
    local p, why = m.make_platform(m.bindings)
    if not p then
        m.status = why or "原生访问接口不可用"
        emit(m.status)
        return
    end
    if m.fixture_valid(ctx) and p.read(p.base + SPEC.site, 13) == unhex(SPEC.original) then
        m.status = "请重启游戏以安全安装暂停钩子"
        emit(m.status)
        return
    end
    m.state, why = m.install(p)
    if not m.state then
        m.status = why or "设置失败"
        emit(m.status)
        return
    end
    m.status = "中立预览返回功能已就绪；等待比赛设置"
    m.last_count = nil
    ctx.register("set_teams", m.set_teams)
    ctx.register("after_set_conditions", m.after_conditions)
    ctx.register("context_reset", m.context_reset)
    ctx.register("display_frame", m.frame)
    ctx.register("livecpk_data_ready", m.data_ready)
    ctx.register("overlay_on", m.overlay_on)
    emit(
        "版本 1.0：停止更新、暂停及只读返回钩子已安装并校验；预览返回功能已就绪"
    )
    if m.bindings.mask ~= 0 and not p.controller_back_capability then
        local warning = m.bindings.vk == 0
                and "XInput 返回不可用；请在 bindings.ini 中启用 back_key"
            or "XInput 返回不可用；请使用配置的键盘按键"
        m.binding_warnings[#m.binding_warnings + 1] = warning
        emit(warning)
    end
end
return m
