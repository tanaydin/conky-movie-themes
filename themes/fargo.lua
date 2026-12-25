-- Fargo (1996): bembeyaz kar, kahverengi otomobil, dev oduncu heykeli, kürklü kasket, nakış
local _ENV = F.env()
local red, blue, snow, brown = 'C8352A', '3E6E9A', 'F4F7F8', '7A4E32'
local function stitch(x1, y1, x2, y2, c, s) s = s or 6 local d = math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) local n = d // s for i = 0, n - 1 do local a, b = i / n, (i + 0.62) / n line({ x1 + (x2 - x1) * a, y1 + (y2 - y1) * a, x1 + (x2 - x1) * b, y1 + (y2 - y1) * b }, c, 1.8) end end
theme {
    font = 'C059', data = 'Lato', radius = 6,
    text = '2A3640', dim = '7A8C98', label = 'B02E22', accent = 'B8281C', warn = 'A45E00', crit = 'BE2018',
    bars = { red, blue, 'C8963A', '8A9AA4', brown }, net = { blue, red },
    names = { system = 'Brainerd Police', net = 'You Betcha', io = 'The Wood Chipper', proc = 'Funny Lookin’ Fellas', weather = 'And It’s a Beautiful Day' }, title_h = 28,
    title = function(y, name, note, i) text(name, PAD, y + 16, 16.5, 'B02E22', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '7A8C98', 'r', false, 'Lato') end stitch(PAD, y + 23, W - PAD, y + 23, i % 2 == 0 and blue or red, 7) end,
    -- çapraz dikiş (cross-stitch)
    bar = F.cells(6, function(x, y, h, c, a) for k = 0, 1 do local Y = y + 0.8 + k * 5 line({ x + 0.4, Y, x + 4.4, Y + 4 }, c, 1.4, a) line({ x + 4.4, Y, x + 0.4, Y + 4 }, c, 1.4, a) end end, 'CFDCE2'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'D3DFE4' }, { 0.6, snow }, { 1, 'FFFFFF' } }) F.hills(861, 122, 4, 204, 'E3EBEE', 1, 60, true) for i = 0, 8 do line({ 160 + i * 34, 128, 160 + i * 34, 96 }, '9AA8B0', 1.4) line({ 154 + i * 34, 99, 166 + i * 34, 99 }, '9AA8B0', 1.2) end F.flow({ 150, 99, 240, 103, 330, 99, 430, 103 }, '9AA8B0', 0.6)
        at(372, 156, 0, 1.18, 1.18, function() rect(-18, -8, 38, 10, '8A9AA4') line({ -7, -40, -8, -8 }, '2E4A6A', 11) line({ 8, -40, 9, -8 }, '2E4A6A', 11) F.blob({ -18, -36, -18, -70, 0, -78, 18, -70, 17, -36 }, red) for i = -2, 2 do line({ i * 7, -74 + math.abs(i) * 2, i * 7, -37 }, '5A120C', 1) end for i = 0, 3 do line({ -17, -66 + i * 8, 17, -66 + i * 8 }, '5A120C', 1) end dot(0, -86, 9.4, 'F2C8A0') F.blob({ -10, -86, -9, -74, 0, -68, 9, -74, 10, -86, 0, -80 }, '2A1C14') F.blob({ -10, -90, -9, -99, 0, -102, 9, -99, 10, -90 }, '2A1C14') dot(-3, -87, 1.3, '2A1C14') dot(4, -87, 1.3, '2A1C14') line({ -16, -64, -26, -50, -22, -40 }, red, 7) line({ -24, -4, -21, -84 }, brown, 3) F.blob({ -20, -84, -35, -90, -36, -72, -20, -77 }, 'A9B4BA') end)
        F.blob({ -10, 214, -10, 152, 120, 144, 240, 156, 430, 150, 430, 214 }, 'FFFFFF') F.flow({ 190, 158, 250, 172, 300, 190, 320, 206 }, 'D3DFE4', 4) F.flow({ 212, 156, 282, 170, 344, 188, 372, 206 }, 'D3DFE4', 4) F.car(262, 184, 0.98, 'A8683E', 'sedan') glow(306, 171, 24, 'FFF0B8', 0.7) for i = 0, 5 do oval(196 - i * 9, 186 - i, 8 + i * 1.5, 4, 'D3DFE4', 0.6) end
        F.stamp(PAD - 2, 72, { size = 60, c = '22303A', c2 = red, c3 = '2A3640' }) at(58, 186, 0, 1, 1, function() F.blob({ -24, 4, -26, -14, -14, -28, 14, -28, 26, -14, 24, 4 }, brown) rrect(-27, -9, 54, 15, 6, 'C9A67E') rrect(-31, -7, 11, 22, 5, 'C9A67E') rrect(20, -7, 11, 22, 5, 'C9A67E') F.star(0, -14, 8, 'E8BC4A', 1, 6, 0.55) end) for i = 0, 4 do dot(112 + i * 10, 190 + i % 2 * 5, 2, 'B9C9D0') end
    end, paper = F.fade('FAFCFC', 'E3ECF0'), overlay = function() F.snow(80, 'FFFFFF', 0.95, 0, 150, 862) end,
}
