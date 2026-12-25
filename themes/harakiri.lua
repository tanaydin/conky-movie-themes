-- Harakiri (1962): beyaz çakıl avlu, minder, boş zırh; keskin siyah beyaz
local _ENV = F.env()
local ink, bone, blood = hex('121212'), hex('E4E2DC'), hex('8E1B1B')
theme {
    font = 'Noto Serif CJK JP', data = 'Noto Serif', radius = 0,
    text = bone, dim = hex('9A9892'), label = bone, accent = hex('FFFFFF'), warn = hex('E0A060'), crit = hex('F0645A'),
    bars = { bone, hex('B4B2AC'), hex('94928C'), hex('74726C'), hex('C65048') }, net = { bone, hex('C65048') },
    names = { system = '切腹  The Iyi Clan', net = '文  Clan Records', io = '竹  Bamboo Blade', proc = '浪人  Ronin at the Gate', weather = '庭  Courtyard' },
    title_h = 27, title = function(y, name, note) rect(PAD, y + 3, 4, 17, blood) text(name, PAD + 11, y + 17, 14.5, bone, 'l', true) if note then text(note, W - PAD, y + 17, 10.5, hex('9A9892'), 'r', false, 'Noto Serif') end end,
    graph = area_graph,
    -- boğumlu bambu
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h / 2 - 0.4, w, 0.8, hex('55534E')) local s = w / math.max(3, w // 22)
        local function cane(l, a) for i = 0, w // s do local a0 = i * s if a0 < l then local e = math.min(l, a0 + s - 1.5) rrect(x + a0, y + 2, math.max(1, e - a0), h - 4, 1.5, c, a) rect(x + a0, y + 1, 1.6, h - 2, c, a) end end end
        if ghost > pct then cane(w * ghost / 100, 0.35) end if pct > 0 then cane(w * pct / 100, 1) end
    end,
    clip = true, header_h = 196,
    header = function()
        rect(0, 0, W, 196, hex('0C0C0C')) rect(0, 84, W, 112, hex('CFCDC6'))
        for i = 0, 9 do F.flow({ -10, 96 + i * 11, 80, 92 + i * 11, 200, 98 + i * 11, 320, 93 + i * 11, 430, 97 + i * 11 }, hex('A3A19A'), 0.8) end
        rect(180, 0, 240, 14, hex('2A2A29')) for i = 0, 5 do rect(186 + i * 40, 14, 36, 64, hex('B9B7B0')) for k = 1, 3 do rect(186 + i * 40, 14 + k * 16, 36, 1, hex('55534E')) end rect(203 + i * 40, 14, 1, 64, hex('55534E')) end rect(180, 78, 240, 7, hex('2A2A29'))
        -- zırh
        F.blob({ 354, 62, 340, 40, 352, 34, 366, 34, 378, 40, 364, 62 }, ink) dot(359, 27, 8, ink) F.flow({ 346, 14, 351, 24, 359, 21, 367, 24, 372, 14 }, ink, 2.4) rect(351, 26, 16, 2, bone)
        poly({ 226, 160, 344, 160, 362, 180, 208, 180 }, hex('F6F5F0')) poly({ 248, 164, 322, 164, 330, 174, 240, 174 }, hex('3A3A38'))
        F.blob({ 250, 172, 246, 158, 266, 150, 270, 124, 286, 116, 302, 124, 305, 150, 324, 158, 322, 172 }, ink) dot(286, 108, 8, hex('2A2624')) F.blob({ 279, 106, 281, 97, 291, 96, 295, 104, 288, 101 }, ink) dot(284, 95, 3, ink) line({ 300, 157, 340, 146 }, ink, 2.4)
        poly({ 330, 180, 420, 196, 300, 196 }, ink, 0.18)
        text(clock(), PAD - 2, 64, 52, bone, 'l', true) text(date('%A'), PAD, 114, 17, blood, 'l', true) text(date('%d %B %Y'), PAD, 134, 13, ink, 'l', true, 'Noto Serif') text(up(), PAD, 151, 11.5, ink, 'l', false, 'Noto Serif')
    end,
    paper = function(h) rect(0, 0, W, h, hex('161615')) for x = 0, W, 3 do rect(x, 196, 0.6, h, hex('FFFFFF'), 0.02) end end,
}
