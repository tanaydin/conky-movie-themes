-- Django Unchained (2012): kan kırmızısı afiş, atlı, kırılan zincir, pamuk
local _ENV = F.env()
local red, bone, black = hex('B3161B'), hex('F2E3C4'), hex('140C0A')
theme {
    font = 'URW Bookman', data = 'Lato', upper = true, radius = 3,
    text = bone, dim = hex('D9A48C'), label = hex('FFD98A'), accent = hex('FFE3A0'), warn = hex('FFB24A'), crit = hex('FFE04A'),
    bars = { bone, hex('E8A64A'), hex('D9876A'), hex('C9A08A'), hex('FF9A5A') }, net = { bone, hex('E8A64A') },
    names = { system = 'The D Is Silent', net = 'Telegraph Office', io = 'Bill of Sale', proc = 'Dead or Alive', weather = 'Snow in the Rockies' },
    title_h = 26, title = function(y, name, note) rect(PAD - 6, y + 1, W - 2 * PAD + 12, 20, black) text(name, PAD, y + 16, 13.5, hex('FFD98A'), 'l', true) if note then text(note, W - PAD, y + 15, 9.5, bone, 'r', false, 'Lato') end end,
    note = bone,
    -- zincir; dolmayan kısım kopuk
    bar = F.cells(10, function(x, y, h, c, a, i) if i % 2 == 0 then F.frame(x - 0.5, y + 2, 11, 7, 3.5, c, 2, a) else rrect(x + 0.5, y + 4.3, 9, 2.4, 1.2, c, a) end end, hex('5A0F10')),
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('C8201E') }, { 1, hex('8E0F14') } }) dot(292, 92, 72, bone) local r = random(3) for i = 1, 40 do local a, d = r(0, 6.28), r(58, 78) dot(292 + math.cos(a) * d, 92 + math.sin(a) * d, r(1, 5), hex('B51A1C')) end
        F.hills(14, 172, 5, 196, black, 1, 60, true)
        at(292, 172, 0, 1.2, 1.2, function() local c = black      -- at ve binici
            F.blob({ -34, -32, -36, -44, -18, -50, 14, -48, 28, -54, 30, -36, 18, -30, -20, -29 }, c) F.blob({ 18, -46, 32, -72, 40, -76, 54, -62, 52, -57, 42, -61, 34, -44, 26, -38 }, c) poly({ 37, -74, 39, -82, 42, -74 }, c)
            for _, q in ipairs({ { -30, -36, -36, -18, -30, 0 }, { -22, -34, -20, -16, -22, 0 }, { 16, -34, 17, -16, 14, 0 }, { 24, -36, 34, -22, 30, -6 } }) do line(q, c, 5) end F.flow({ -34, -44, -46, -36, -44, -14 }, c, 5)
            F.blob({ -10, -44, -10, -74, -2, -80, 6, -76, 8, -46 }, c) line({ 2, -48, 12, -34, 8, -22 }, c, 6) dot(-1, -86, 6, c) oval(-1, -90, 14, 2.6, c) rrect(-7, -99, 12, 9, 3, c) line({ 4, -72, 18, -62, 34, -62 }, c, 3) line({ -10, -58, -22, -98 }, c, 2) end)
        for i, x in ipairs({ 208, 228, 372, 394 }) do F.flow({ x, 188, x + 2, 170, x - 2, 156 + i * 3 }, hex('4A2A1C'), 1.4) for k = 0, 2 do dot(x - 4 + k * 4, 156 + i * 3 + k % 2 * 4, 4, bone) end end
        F.stamp(PAD - 2, 70, { size = 54, c = bone, c2 = hex('FFD98A'), c3 = bone, upper = true, sub = 'URW Bookman', day = 18 })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('8E0F14') }, { 1, hex('5E0A0E') } }) local r = random(9) for i = 1, 120 do rect(r(0, W), r(196, h), r(1, 10), 0.7, black, 0.25) end end,
}
