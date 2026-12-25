-- The Grand Budapest Hotel (2014): simetrik pembe otel, teleferik, pasta kutusu, mor üniforma, çapraz anahtarlar
local _ENV = F.env()
local pink, rose, purple, red, cream = 'F6B8C0', 'D8788E', '6A3E8A', 'C8323E', 'FFF2E8'
theme {
    font = 'League Spartan', data = 'P052', radius = 9,
    text = '4A2440', dim = '9A6E86', label = 'A83A5E', accent = 'B0244A', warn = 'A45A00', crit = 'BE1E2E',
    bars = { 'D8567A', purple, 'D89A3A', '9E8496', '4E94A8' }, net = { purple, 'D8567A' },
    names = { system = 'Reception', net = 'Society of the Crossed Keys', io = 'Mendl’s Box', proc = 'Lobby Boys', weather = 'Zubrowka, the Alps' },
    core = function(i) return 'Floor ' .. i end, title_h = 28,
    title = function(y, name, note) rrect(PAD, y, F.INNER, 23, 4, pink) F.frame(PAD + 2, y + 2, F.INNER - 4, 19, 3, rose, 1) for s = -1, 1, 2 do line({ PAD + 14 - s * 5, y + 16, PAD + 14 + s * 5, y + 6 }, 'B07A1E', 1.8) ring(PAD + 14 - s * 5, y + 16.4, 1.8, 'B07A1E', 1.3) end text(name, PAD + 28, y + 16.4, 14, purple, 'l', true) if note then text(note, W - PAD - 9, y + 16, 11, '8E3A5E', 'r', false, 'P052') end end,
    -- kurdeleli küçük pasta kutuları
    bar = F.cells(12, function(x, y, h, c, a) rect(x, y + 2, 10.6, h - 2, c, a) if a == 1 then rect(x + 4.6, y + 2, 1.6, h - 2, cream) rect(x, y + 5.6, 10.6, 1.4, cream) ring(x + 3.7, y + 1.2, 1.4, cream == 0 and c or 'D8567A', 1) ring(x + 7, y + 1.2, 1.4, 'D8567A', 1) end end, 'EBCBCB', 0.99),
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 206, { { 0, 'F2C8C0' }, { 1, 'FBEADC' } }) F.hills(911, 86, 32, 206, 'E0A8AA', 1, 34) F.hills(912, 118, 18, 206, 'C98E98', 1, 30) for i = 0, 17 do F.pine(176 + i * 15, 190 - i % 3 * 6, 0.85, i % 2 == 0 and '7A6A80' or '8E7A8E') end rect(0, 188, W, 18, 'FFFFFF')
        at(302, 186, 0, 1, 1, function() rect(-92, -72, 184, 72, pink) rect(-60, -92, 120, 92, 'F8C6CC') rect(-26, -108, 52, 108, pink) poly({ -98, -72, -60, -72, -60, -84, -90, -84 }, purple) poly({ 98, -72, 60, -72, 60, -84, 90, -84 }, purple) rect(-64, -96, 128, 5, rose) for _, x in ipairs({ -44, 44 }) do F.blob({ x - 13, -96, x - 11, -110, x, -121, x + 11, -110, x + 13, -96 }, purple) line({ x, -120, x, -130 }, purple, 1.4) end poly({ -31, -108, 0, -127, 31, -108 }, rose) line({ 0, -126, 0, -138 }, purple, 1.4) poly({ 0, -138, 11, -135, 0, -132 }, red) text('GRAND BUDAPEST', 0, -98 + 0, 5.6, purple, 'c', true) for j = 0, 2 do for i = 0, 13 do local x = -88 + i * 13 if math.abs(x + 3) > 10 or j < 2 then rrect(x, -66 + j * 21, 7, 13, 3, (i * 3 + j + second() // 10) % 5 == 0 and 'FFE59A' or cream) rect(x - 1, -52 + j * 21, 9, 1.4, rose) end end end rrect(-10, -20, 20, 20, 8, purple) rect(-16, -23, 32, 4, red) F.man(-19, 1, 0.42, purple, { hat = true }) F.man(19, 1, 0.42, purple, { hat = true }) end)
        local k = second() / 60 line({ 176, 160, 420, 66 }, '6E4A62', 1) at(186 + k * 40, 156 - k * 15.4, 0, 1, 1, function() line({ 0, 0, 0, 6 }, '6E4A62', 1.4) rrect(-10, 6, 20, 13, 3, red) rect(-7, 9, 14, 5, cream) end)
        F.stamp(PAD - 2, 72, { size = 58, c = purple, c2 = red, c3 = '4A2440', sub = 'P052' }) at(62, 200, 0, 1, 1, function() rect(-28, -34, 56, 34, 'F2A0B0') rect(-28, -34, 56, 6, 'E98A9E') rect(-3, -34, 6, 34, '4E8AC0') for _, s in ipairs({ -1, 1 }) do F.blob({ 0, -34, s * 14, -46, s * 18, -36, s * 6, -33 }, '4E8AC0') end text('MENDL’S', -15.6, -11, 5.4, red, 'c', true) end)
    end, paper = F.fade('FFF7F2', 'FBE6E2'),
}
