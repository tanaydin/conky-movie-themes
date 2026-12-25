-- The Gold Rush (1925): uçurumda sallanan kulübe, ekmek dansı, haşlanmış bot, karda küçük serseri
local _ENV = F.env()
local ink, snow, gold, grey = '1A1A1C', 'F2F3F1', 'E8C46A', '9A9C9E'
theme {
    font = 'C059', data = 'Lato', radius = 1,
    text = snow, dim = 'A2A4A6', label = 'E3DCC4', accent = 'FFE59A', warn = 'DDA85E', crit = 'E47A62',
    bars = { gold, 'E3E5E4', 'A9ADB0', '7E8286', 'CC7E54' }, net = { 'E3E5E4', gold },
    names = { system = 'Chilkoot Pass', net = 'New Year’s Eve Dance', io = 'Boiled Boot', proc = 'The Lone Prospectors', weather = 'Blizzard, Klondike' }, title_h = 28,
    title = function(y, name, note) rect(PAD - 4, y + 1, F.INNER + 8, 23, '101012') F.frame(PAD - 4, y + 1, F.INNER + 8, 23, 2, 'A2A4A6', 1) for _, x in ipairs({ PAD + 2, W - PAD - 2 }) do F.star(x + (x < 100 and 5 or -5), y + 12.5, 3.6, gold, 1, 4, 0.35) end text(name, PAD + 16, y + 17.4, 15, snow, 'l', false, nil, true) if note then text(note, W - PAD - 16, y + 16.6, 10.5, 'A2A4A6', 'r', false, 'Lato') end end,
    -- çatala takılmış dans eden ekmekler
    bar = F.cells(14, function(x, y, h, c, a, i) local s = a == 1 and (second() + i) % 2 or 0 line({ x + 6, y - 0.4, x + 4 - s * 1.4, y + 6.4 }, a == 1 and 'D5D8DA' or c, 1.1, a) line({ x + 6, y - 0.4, x + 8.4 + s * 1.4, y + 6.4 }, a == 1 and 'D5D8DA' or c, 1.1, a) oval(x + 3 - s * 1.4, y + 8.6, 3.2, 2.2, c, a) oval(x + 9.4 + s * 1.4, y + 8.6, 3.2, 2.2, c, a) end, '4A4C50'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6E7276' }, { 1, 'D9DBD9' } }) F.hills(1011, 78, 30, 204, 'A9ADB0', 1, 38) F.hills(1012, 108, 16, 204, 'C2C5C5', 1, 34) F.blob({ -20, 224, -20, 166, 90, 156, 200, 160, 270, 150, 322, 146, 332, 154, 320, 180, 330, 214, 330, 224 }, snow) F.blob({ 332, 154, 320, 180, 330, 224, 346, 224, 334, 186 }, '8A8E92') local t = second() local a = math.sin(t * 0.7) * 0.11 + 0.06
        at(318, 148, a, 1, 1, function() rect(-46, -54, 100, 54, '4A4238') for i = 0, 6 do rect(-46, -51 + i * 7.6, 100, 1.4, '2E2822') end poly({ -56, -52, 4, -86, 64, -52 }, '2E2822') poly({ -58, -51, 4, -88, 66, -51, 58, -52, 4, -79, -50, -52 }, snow) rect(-30, -38, 20, 38, ink) rect(14, -40, 24, 19, 'FFE9A8') rect(25, -40, 2, 19, '2E2822') rect(14, -31, 24, 2, '2E2822') rect(36, -80, 9, 21, '2E2822') F.man(48, 0, 0.7, ink, { hat = true, arm = { 14, -30 } }) end) for i = 0, 3 do dot(362 + math.sin(t / 3 + i) * 3 + i * 3, 58 - i * 10, 4 + i * 2, snow, 0.55) end
        at(228, 172, 0, 1.45, 1.45, function() line({ -3, -20, -6, 0 }, '4A4A4C', 6) line({ 4, -20, 7, 0 }, '4A4A4C', 6) oval(-8, 1, 6, 2.2, ink) oval(9, 1, 6, 2.2, ink) F.blob({ -8, -17, -8, -37, 0, -40, 8, -37, 8, -17 }, ink) F.blob({ -9, -36, 0, -40, 10, -36, 7, -31, -7, -31 }, '8A8E92') line({ 7, -34, 14, -24 }, ink, 4) line({ 14, -24, 18, 2 }, '6A5638', 1.6) line({ -7, -34, -13, -24, -5, -20 }, ink, 4) dot(0, -45, 5.4, 'EFE6D6') rect(-1.8, -43.6, 3.8, 2.4, ink) F.blob({ -6, -46, -5, -51, 5, -51, 6, -46, 0, -48 }, ink) oval(0, -51, 9, 1.8, ink) F.wedge(0, -51, 6, math.pi, 2 * math.pi, ink) end)
        F.veil('9A9EA2', 186, 156, 0.65) F.stamp(PAD - 2, 72, { size = 60, c = ink, c2 = '6A3E14', c3 = ink }) oval(62, 190, 40, 8, '8A8E92') oval(62, 188, 34, 5.4, 'FFFFFF') at(62, 186, 0, 1, 1, function() F.blob({ -20, 0, -21, -20, -10, -21, -6, -11, 10, -8, 19, -4, 19, 1 }, ink) for i = 0, 2 do F.flow({ -9 + i * 5, -10 + i, -3 + i * 5, -17, 4 + i * 5, -13 }, gold, 1.3) end end)
    end, paper = F.fade('2A2B2E', '111113'), overlay = function() F.snow(75, 'FFFFFF', 0.9, 0, 204, 1013) end,
}
