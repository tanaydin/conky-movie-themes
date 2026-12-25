-- The Sixth Sense (1999): soğuk nefes, kırmızı kapı tokmağı ve balon, sarmal merdiven, çocuk çadırı
local _ENV = F.env()
local red, ice, slate = 'E0302E', 'BCD4E0', '2A3844'
theme {
    font = 'Bitstream Charter', data = 'Lato', radius = 4,
    text = 'E6EEF2', dim = '8CA0AE', label = 'B4CEDC', accent = 'FF8A80', warn = 'EBAA5A', crit = 'FF5C52',
    bars = { ice, red, '8AB0C4', '7E8C98', 'E8764A' }, net = { '8AB0C4', red },
    names = { system = 'South Philadelphia', net = 'Voices on the Tape', io = 'The Red Doorknob', proc = 'They Don’t Know', weather = 'It’s Getting Cold' }, title_h = 27,
    title = function(y, name, note) dot(PAD + 7, y + 11, 6.6, red) dot(PAD + 5, y + 9, 1.8, 'FFFFFF', 0.6) text(name, PAD + 22, y + 16.5, 16.5, 'E6EEF2', 'l', false, nil, true) if note then text(note, W - PAD, y + 16, 10.5, '8CA0AE', 'r', false, 'Lato') end grad(PAD + 22, y + 22, F.INNER - 22, 1, { { 0, ice }, { 1, ice, 0 } }, true) end,
    -- düşen ısı: termometre
    bar = function(x, y, w, h, pct, c, ghost) rrect(x + 4, y + 3, w - 4, 5, 2.5, '3A4A58') if ghost > pct then rrect(x + 4, y + 3, (w - 4) * ghost / 100, 5, 2.5, c, 0.35) end dot(x + 5, y + 5.5, 5, c) rrect(x + 4, y + 3.8, math.max(6, (w - 4) * pct / 100), 3.4, 1.7, c) for i = 1, w // 12 do rect(x + 6 + i * 12, y, 0.8, i % 3 == 0 and 3 or 2, '7E92A0') end dot(x + 3.8, y + 4, 1.4, 'FFFFFF', 0.7) end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '141C24' }, { 1, '4E6676' } }) for i = 0, 15 do local a, y = i * 0.42, 190 - i * 13.6 local x1, x2 = 222 + math.cos(a) * 40, 222 poly({ x2, y, x1, y + 6, 222 + math.cos(a + 0.42) * 40, y - 6, x2, y - 8 }, i % 2 == 0 and '5E7686' or '4A6070') end F.flow({ 262, 196, 240, 160, 184, 130, 210, 96, 260, 80, 238, 46, 186, 24 }, '8CA0AE', 2.4) rect(219, 0, 6, 202, '2A3844')
        rect(292, 30, 78, 152, '1E2A34') rect(296, 34, 70, 148, '3E5260') F.frame(304, 44, 54, 56, 1, '2A3844', 2) F.frame(304, 108, 54, 62, 1, '2A3844', 2) glow(356, 112, 22, red, 0.8) dot(356, 112, 5.4, red) dot(354.4, 110, 1.5, 'FFFFFF', 0.8) rect(0, 182, W, 20, '141C24')
        F.man(280, 190, 1.05, '0E141A') local t = second() for i = 0, 4 do local k = ((i * 12 + t * 6) % 60) / 60 oval(270 - k * 36, 152 - k * 10, 5 + k * 13, 4 + k * 8, 'E6F2F8', 0.45 * (1 - k)) end local by = math.sin(t / 4) * 5 line({ 398, 96 + by, 394, 130, 400, 182 }, 'BCD4E0', 0.9) oval(398, 74 + by, 16, 20, red) oval(392, 66 + by, 4, 6, 'FFFFFF', 0.45) poly({ 394, 97 + by, 402, 97 + by, 398, 92 + by }, red)
        F.veil('1C2630', 186, 180, 0.7) F.stamp(PAD - 2, 72, { size = 58, c = 'F2F8FA', c2 = 'FF6A60', c3 = 'DCE8EE' }) at(66, 196, 0, 1, 1, function() poly({ -40, 0, 0, -44, 40, 0 }, 'A82A2A') poly({ -13, 0, 0, -30, 13, 0 }, 'FFD88A') poly({ -40, 0, 0, -44, -13, 0 }, 'C83634') F.man(2, 0, 0.42, '3A1A14') end)
    end, paper = F.fade('26333E', '10171D'),
}
