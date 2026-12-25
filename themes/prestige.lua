-- The Prestige (2006): Tesla bobini, kuş kafesi, tarladaki silindir şapkalar
local _ENV = F.env()
local brass, volt, ink = hex('D8AE62'), hex('A9D8FF'), hex('0E0D12')
theme {
    font = 'C059', data = 'P052',
    text = hex('F0E6D2'), dim = hex('A6977E'), label = brass, accent = volt, warn = hex('F0A450'), crit = hex('F5705E'),
    bars = { volt, brass, hex('B98A5A'), hex('8E8A9C'), hex('E0885A') }, net = { volt, brass },
    names = { system = 'The Pledge', net = 'The Turn', io = 'The Diary', proc = 'Are You Watching Closely?', weather = 'Colorado Springs' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 16, 15.5, brass, 'l', true, nil, true) if note then text(note, W - PAD, y + 16, 11, hex('A6977E'), 'r', false, 'P052') end rect(PAD, y + 22, W - 2 * PAD, 0.8, brass) rect(PAD, y + 24, W - 2 * PAD, 0.5, brass, 0.6) poly({ W / 2 - 5, y + 23, W / 2, y + 19.5, W / 2 + 5, y + 23, W / 2, y + 26.5 }, brass) end,
    -- elektrik arkı
    bar = function(x, y, w, h, pct, c, ghost)
        local cy = y + h / 2 rect(x, cy - 0.4, w, 0.8, brass, 0.35) if ghost > pct then rect(x, cy - 1.2, w * ghost / 100, 2.4, c, 0.35) end
        local l, r, p = w * pct / 100, random(math.floor(x + y) + second()), { x, cy }
        for i = 1, math.max(1, l // 7) do p[#p + 1], p[#p + 2] = x + i * 7, cy + r(-4.4, 4.4) end if l < 4 then return end
        p[#p - 1], p[#p] = x + l, cy line(p, c, 4, 0.25) line(p, c, 1.5) dot(x, cy, 3, brass) dot(x + l, cy, 2.6, hex('FFFFFF'))
    end,
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('17152A') }, { 1, hex('3A3850') } }) F.hills(9, 120, 26, 192, hex('201F30'), 1, 50) F.hills(3, 160, 4, 192, hex('15141C'), 1, 70, true)
        rect(290, 82, 20, 84, hex('7A4E2A')) for i = 0, 15 do rect(288, 84 + i * 5, 24, 2.4, brass) end rect(276, 160, 48, 12, hex('4A3020')) glow(300, 66, 100, volt, 0.45) oval(300, 74, 32, 11, brass) oval(300, 70, 26, 6, hex('F6DDA0'))
        local r = random(second() + 40) for i = 0, 6 do local a = -math.pi + r(-0.3, 3.6) local p, x, y = { 300, 72 }, 300, 72 for k = 1, 7 do x, y = x + math.cos(a) * 13 + r(-7, 7), y + math.sin(a) * 11 + r(-7, 7) p[#p + 1], p[#p + 2] = x, y end line(p, volt, 3, 0.25) line(p, hex('F2FAFF'), 1) end
        local n = random(5) for i = 1, 22 do local x, y = n(196, 416), n(166, 190) at(x, y, n(-0.5, 0.5), 1, 1, function() oval(0, 0, 9, 2.2, hex('050507')) rect(-5, -9, 10, 9, hex('050507')) rect(-5, -3, 10, 1.4, hex('5A5468')) end) end
        ring(376, 72, 1, brass, 1) for i = -3, 3 do F.flow({ 376, 72, 376 + i * 6, 84, 376 + i * 7, 116 }, brass, 1) end rect(353, 114, 46, 4, brass) oval(376, 102, 8, 4.6, hex('FFE27A')) dot(383, 98, 3.4, hex('FFE27A')) poly({ 386, 97, 390, 98.5, 386, 100 }, hex('E8803A')) line({ 370, 108, 382, 108 }, brass, 1)
        F.stamp(PAD - 2, 72, { size = 58, c = hex('FBF2DE'), c2 = brass, sub = 'P052', tail = ' in the box' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1E1A20') }, { 1, ink } }) frame(8, 200, W - 16, h - 208, 2, brass, 0.8, 0.35) end,
}
