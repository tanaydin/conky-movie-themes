-- Your Name (2016): ikiye ayrılan kuyruklu yıldız, alacakaranlık göl, kırmızı örgü kordon
local _ENV = F.env()
local pink, cyan, red, deep = hex('FFB0C8'), hex('8FE4FF'), hex('F0405A'), hex('1C2A6A')
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 12,
    text = hex('F6F4FF'), dim = hex('AEB6E4'), label = pink, accent = cyan, warn = hex('FFC07A'), crit = hex('FF7A8A'),
    bars = { cyan, pink, hex('FFD28A'), hex('B49AF5'), red }, net = { cyan, pink },
    names = { system = '君の名は  Your Name', net = '糸  Threads', io = '日記  The Diary', proc = '夢  Who Are You?', weather = '黄昏  Twilight' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 14.5, hex('FFFFFF'), 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('AEB6E4'), 'r', false, 'Lato') end local p, q = {}, {} for i = 0, 38 do p[#p + 1], p[#p + 2] = PAD + i * 10, y + 22.6 + math.sin(i * 1.3) * 1.7 q[#q + 1], q[#q + 2] = PAD + i * 10, y + 22.6 - math.sin(i * 1.3) * 1.7 end F.flow(p, red, 1.6) F.flow(q, hex('FF9AA8'), 1.1) end, graph = area_graph,
    -- kuyruklu yıldız
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, l = y + h / 2, w * pct / 100 rect(x, cy - 0.4, w, 0.8, hex('AEB6E4'), 0.3) if ghost > pct then rect(x, cy - 1, w * ghost / 100, 2, c, 0.35) end if l < 2 then return end
        grad(x, cy - 0.6, l, 1.2, { { 0, c, 0 }, { 1, c } }, true) grad(x + l * 0.35, cy - 1.8, l * 0.65, 3.6, { { 0, c, 0 }, { 1, c, 0.8 } }, true) glow(x + l, cy, 10, c, 0.9) dot(x + l, cy, 3, hex('FFFFFF'))
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('16205E') }, { 0.45, hex('5A5AB8') }, { 0.75, hex('F29AB0') }, { 1, hex('FFD6A0') } }) F.stars(37, 90, 0, 0, W, 110, hex('FFFFFF'), 1.4)
        for k = 0, 9 do curve(420, -10 + k * 0.6, 360, 12 + k, 300, 40 + k * 1.2, 232, 96 + k * 0.4, k < 5 and cyan or pink, 5 - k * 0.42, 0.13) end curve(420, -8, 360, 14, 300, 44, 232, 98, hex('FFFFFF'), 1.6, 0.95) glow(232, 98, 26, cyan, 1) dot(232, 98, 4, hex('FFFFFF'))      -- ana gövde ve kopan parça
        for k = 0, 5 do curve(330, 26, 312, 52, 300, 78, 296, 118, k < 3 and hex('FF8AA0') or hex('FFC0A0'), 5 - k * 0.7, 0.14) end curve(330, 26, 312, 52, 300, 78, 296, 118, hex('FFF0F0'), 1.2) glow(296, 118, 18, hex('FF8AA0'), 1) dot(296, 118, 2.8, hex('FFFFFF')) for i = 0, 6 do local r = random(i + 3) dot(300 + r(-14, 14), 96 + r(-20, 26), r(0.7, 1.6), hex('FFE0D0')) end
        F.hills(35, 154, 13, 200, hex('3A3A86'), 1, 60, true) oval(270, 180, 130, 15, hex('F6B0BC')) oval(270, 180, 122, 12, hex('FFD6B8')) line({ 232, 176, 232, 184 }, hex('FFFFFF'), 2, 0.7) F.hills(36, 192, 5, 200, hex('17184A'), 1, 50, true)
        at(0, 0, 0, 1, 1, function() F.blob({ 130, 210, 170, 176, 230, 190, 250, 210 }, hex('17184A')) F.blob({ 330, 210, 370, 172, 430, 178, 440, 210 }, hex('17184A')) F.man(178, 182, 0.95, hex('10113A')) F.man(376, 178, 0.92, hex('10113A'), { dress = true }) F.flow({ 184, 158, 230, 172, 290, 148, 340, 166, 371, 154 }, red, 1.5) end)
        F.stamp(PAD - 2, 72, { size = 54, c = hex('FFFFFF'), c2 = pink, c3 = hex('E8ECFF'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, deep }, { 1, hex('0E1238') } }) F.stars(38, 110, 0, 200, W, h, hex('FFFFFF'), 1) end,
}
