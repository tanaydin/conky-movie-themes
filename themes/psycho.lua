-- Psycho (1960): kayan çizgiler, tepedeki ev, motel tabelası, duş perdesi
local _ENV = F.env()
local white, grey = hex('F2F2F0'), hex('9C9C9A')
theme {
    font = 'Nimbus Sans Narrow', data = 'Liberation Sans', upper = true, radius = 0,
    text = white, dim = grey, label = white, accent = white, warn = hex('E8C08A'), crit = hex('F2756A'),
    bars = { white, hex('C6C6C4'), hex('A6A6A4'), hex('868684'), hex('D8D8D6') }, net = { white, hex('8E8E8C') }, note = hex('2A2A2A'),
    names = { system = 'Bates Motel', net = 'Switchboard', io = 'The Swamp', proc = 'Guest Register', weather = 'Rain on the Highway' },
    core = function(i) return 'Cabin ' .. i end, title_h = 26,
    title = function(y, name, note)      -- ortadan kesilip kaymış yazı
        rect(PAD - 6, y, W - 2 * PAD + 12, 21, white)
        clip(0, y, W, 10.5, function() text(name, PAD + 3, y + 17, 18, hex('111111'), 'l', true) end) clip(0, y + 10.5, W, 11, function() text(name, PAD, y + 17, 18, hex('111111'), 'l', true) end)
        if note then text(note, W - PAD, y + 15, 10, hex('2A2A2A'), 'r', false, 'Liberation Sans') end
    end,
    bar = F.cells(5, function(x, y, h, c, a, i) local o = i * 37 % 5 - 2 rect(x, y + math.max(0, o), 2.6, h - math.abs(o), c, a) end, hex('3A3A3A')),
    clip = true, header_h = 190,
    header = function()
        grad(0, 0, W, 190, { { 0, hex('4A4A4A') }, { 1, hex('B9B9B7') } })
        for i = 1, 7 do oval(i * 67 - 40, 30 + i % 3 * 17, 70, 9, hex('1C1C1C'), 0.25) end
        F.blob({ 170, 200, 220, 140, 300, 112, 380, 118, 440, 150, 440, 200 }, hex('141414'))
        local k = hex('0A0A0A') rect(284, 52, 56, 70, k) poly({ 278, 54, 290, 30, 334, 30, 346, 54 }, k) rect(300, 12, 20, 40, k) poly({ 296, 16, 310, -2, 324, 16 }, k) rect(340, 78, 30, 42, k) poly({ 336, 80, 355, 64, 374, 80 }, k) rect(276, 92, 8, 30, k)
        rect(306, 60, 11, 18, hex('F6E9B8')) rect(292, 60, 7, 15, hex('3A3A3A')) rect(324, 60, 7, 15, hex('3A3A3A')) rect(306, 20, 7, 12, hex('3A3A3A')) F.man(311.5, 78, 0.36, k, { dress = true })
        for i = 0, 7 do rect(318 + i * 5 - i * 9, 122 + i * 8, 14, 2, hex('4A4A4A')) end
        rect(366, 130, 3, 60, k) rrect(340, 128, 68, 38, 2, white) rect(343, 131, 62, 32, k) text('MOTEL', 374, 147, 15, white, 'c', true) text(second() % 4 == 0 and 'NO VACANCY' or 'VACANCY', 374, 159, 9.5, second() % 3 == 0 and grey or white, 'c', true)
        clip(0, 0, 250, 58, function() text(clock(), PAD + 4, 82, 74, white, 'l', true) end) clip(0, 58, 250, 40, function() text(clock(), PAD - 4, 82, 74, white, 'l', true) end)
        text(date('%A'):upper(), PAD, 112, 22, hex('0A0A0A'), 'l', true) text(date('%d %B %Y'):upper(), PAD, 131, 14, hex('0A0A0A'), 'l', true) text((up() .. ', 12 cabins'):upper(), PAD, 147, 11.5, hex('0A0A0A'), 'l', true)
    end,
    paper = function(h) rect(0, 0, W, h, hex('171717')) for x = 0, W, 14 do grad(x, 190, 14, h, { { 0, hex('FFFFFF'), 0.0 }, { 0.5, hex('FFFFFF'), 0.055 }, { 1, hex('FFFFFF'), 0 } }, true) end end,
}
