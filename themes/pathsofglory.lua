-- Paths of Glory (1957): siper koridoru, dikenli tel, şato zemini; soğuk gri
local _ENV = F.env()
local mud, pale, blue, brass = hex('2B2D2C'), hex('DFE2DE'), hex('8FA5B4'), hex('C9AE72')
theme {
    font = 'Nimbus Sans Narrow', data = 'Liberation Sans', upper = true, radius = 0,
    text = pale, dim = hex('979C98'), label = blue, accent = brass, warn = hex('E0A050'), crit = hex('EE6A58'),
    bars = { hex('C4CAC6'), blue, brass, hex('8A8E8A'), hex('D0765A') }, net = { blue, brass },
    names = { system = 'The Ant Hill', net = 'Field Telephone', io = 'Supply Trench', proc = '701st Regiment', weather = 'No Man’s Land' },
    core = function(i) return 'Co. ' .. i end, title_h = 26,
    title = function(y, name, note) text(name, PAD, y + 16, 17, pale, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('979C98'), 'r', false, 'Liberation Sans') end line({ PAD, y + 21.5, W - PAD, y + 21.5 }, hex('6E7470'), 1) for i = 0, 15 do local x = PAD + 10 + i * 24 line({ x - 3, y + 18.5, x + 3, y + 24.5 }, hex('9A9F9A'), 1.1) line({ x + 3, y + 18.5, x - 3, y + 24.5 }, hex('9A9F9A'), 1.1) end end,
    -- sıralı askerler
    bar = F.cells(8, function(x, y, h, c, a) dot(x + 3.4, y + 2.6, 2.2, c, a) rect(x + 0.4, y + 2, 6, 1.1, c, a) rrect(x + 0.9, y + 5, 5, h - 5, 1.4, c, a) end, hex('474B49')),
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 110, { { 0, hex('6E7674') }, { 1, hex('C6CBC6') } }) for i = 0, 4 do oval(210 + i * 48 + second() % 20 * 0.4, 34 + i % 2 * 14, 40, 13 + i % 3 * 5, hex('4A504E'), 0.35) end
        poly({ 0, 72, 270, 98, 270, 128, 0, 196 }, hex('4A4238')) poly({ 420, 40, 306, 98, 306, 128, 420, 196 }, hex('564D42')) poly({ 270, 128, 306, 128, 420, 196, 0, 196 }, hex('2E2A24'))      -- siper perspektifi
        for i = 0, 8 do local k = (i / 8) ^ 1.6 local x = 306 + k * 114 line({ x, 98 - k * 58, x, 128 + k * 68 }, hex('2E2820'), 1 + k * 5) x = 270 - k * 270 line({ x, 98 - k * 26, x, 128 + k * 68 }, hex('2E2820'), 1 + k * 5) end for i = 1, 4 do local k = i / 5 line({ 306, 98 + 30 * k, 420, 40 + 156 * k }, hex('2E2820'), 1.4) line({ 270, 98 + 30 * k, 0, 72 + 124 * k }, hex('2E2820'), 1.4) end
        for i = 0, 6 do local k = (i / 6) ^ 1.5 line({ 272 - k * 180, 134 + k * 60, 304 + k * 90, 134 + k * 60 }, hex('5E5444'), 1 + k * 5) end F.man(288, 158, 1.15, hex('14150F'), { coat = true }) rrect(282, 110, 12, 5, 2, hex('14150F')) F.man(281, 134, 0.5, hex('14150F')) F.man(297, 132, 0.45, hex('14150F'))
        for i = 0, 3 do line({ 330 + i * 26, 88 - i * 14, 326 + i * 26, 62 - i * 14 }, hex('1C1D18'), 2.4) end F.flow({ 322, 74, 346, 52, 366, 58, 392, 30, 424, 26 }, hex('1C1D18'), 1.2) F.flow({ 322, 80, 344, 66, 370, 48, 396, 42, 424, 18 }, hex('1C1D18'), 1.2)
        grad(0, 0, 230, 140, { { 0, hex('5A615F'), 1 }, { 0.6, hex('5A615F'), 0.8 }, { 1, hex('5A615F'), 0 } }, true)
        text(clock(), PAD - 2, 70, 66, hex('F6F7F4'), 'l', true) text(date('%A'):upper(), PAD, 95, 19, hex('F0D79A'), 'l', true) text(date('%d %B %Y'):upper(), PAD, 113, 14, pale, 'l', true) text((up() .. ' at the front'):upper(), PAD, 129, 12, pale, 'l', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, mud }, { 1, hex('171918') } }) end,
}
