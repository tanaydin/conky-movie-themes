-- High and Low (1963): tepedeki villa, aşağıda sıcak şehir, hızlı tren, tek renk: pembe duman
local _ENV = F.env()
local white, grey, pink = hex('EFEFEC'), hex('9FA1A2'), hex('F08AA8')
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 0,
    text = white, dim = grey, label = hex('D5D6D4'), accent = pink, warn = hex('E8B478'), crit = hex('F27A70'),
    bars = { white, hex('C2C4C4'), hex('A2A5A6'), hex('82868A'), pink }, net = { white, pink },
    names = { system = '天国  The Hilltop', net = '電話  Ransom Calls', io = '鞄  Two Briefcases', proc = '地獄  The City Below', weather = '暑  Heatstroke' },
    title_h = 27, title = function(y, name, note, i) text(name, PAD, y + 17, 14.5, white, 'l', true) if note then text(note, W - PAD, y + 17, 10.5, grey, 'r', false, 'Lato') end rect(PAD, y + 23, W - 2 * PAD, 0.8, grey) rect(PAD, y + 22, 40, 2.4, i % 2 == 1 and white or pink) end,
    -- hızlı tren vagonları
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1, w, 1, hex('55585A')) if ghost > pct then rect(x, y + 3, w * ghost / 100, h - 5, c, 0.3) end local l = w * pct / 100 if l < 3 then return end
        clip(x, y, l, h, function() local n = w // 24 for i = 0, n do local e = x + l - i * 25 if i == 0 then F.blob({ e - 24, y + 1.6, e - 8, y + 1.4, e, y + h - 3, e - 3, y + h - 1.6, e - 24, y + h - 1.6 }, c) rect(e - 24, y + 1.6, 12, h - 3.2, c) else rrect(e - 24, y + 1.6, 24, h - 3.2, 1, c) end for k = 0, 2 do rect(e - 22 + k * 5.4, y + 3.6, 3.4, 2.6, hex('17181A')) end end end)
    end,
    clip = true, header_h = 198,
    header = function()
        grad(0, 0, W, 198, { { 0, hex('D9DAD8') }, { 1, hex('8E9294') } }) F.blob({ 180, 210, 210, 112, 280, 66, 440, 58, 440, 210 }, hex('3E4245'))
        rect(276, 34, 128, 34, hex('F6F6F4')) rect(268, 29, 144, 6, hex('1C1E20')) for i = 0, 4 do rect(282 + i * 24, 40, 20, 24, hex('55606A')) line({ 284 + i * 24, 60, 296 + i * 24, 42 }, white, 1, 0.6) end F.man(334, 64, 0.52, hex('111214')) rect(270, 67, 140, 4, hex('1C1E20'))
        local r = random(24) for i = 0, 46 do local x, y = r(-10, 420), r(140, 182) + (i % 3) * 5 local w_ = r(18, 34) rect(x, y, w_, 40, i % 2 == 0 and hex('26292B') or hex('34383A')) poly({ x - 3, y + 1, x + w_ / 2, y - 8, x + w_ + 3, y + 1 }, hex('17191B')) if i % 4 == 0 then rect(x + 6, y + 8, 4, 4, white, 0.8) end end
        rect(238, 122, 11, 40, hex('17191B')) for i = 0, 7 do oval(244 + i * 7 + math.sin(second() / 3 + i) * 3, 116 - i * 12, 5 + i * 2.6, 6 + i * 1.8, pink, 0.95 - i * 0.09) end      -- filmdeki tek renk
        F.stamp(PAD - 2, 70, { size = 56, c = hex('17191B'), c2 = hex('B8446A'), c3 = hex('232628'), sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('26292B') }, { 1, hex('111314') } }) end,
}
