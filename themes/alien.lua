-- Alien (1979): karanlık gemi terminali, çatlayan yumurta, hareket sensörü
local _ENV = F.env()
local acid, phos, bg = hex('C8F25A'), hex('8FE3B0'), hex('07100D')
theme {
    font = 'JetBrainsMono Nerd Font', data = 'JetBrainsMono Nerd Font', upper = true, radius = 10,
    text = hex('C9EBD6'), dim = hex('6E9C86'), label = phos, accent = acid, warn = hex('F2C24A'), crit = hex('FF6A4E'),
    bars = { phos, acid, hex('5FB8A8'), hex('7F9A8E'), hex('E0A04A') }, net = { phos, acid },
    names = { system = 'Mother 6000', net = 'Distress Beacon', io = 'Cargo Hold', proc = 'Crew Expendable', weather = 'Surface of LV-426' },
    core = function(i) return 'Dk ' .. (({ 'A', 'B', 'C', 'D' })[i] or i) end, title_h = 25,
    title = function(y, name, note, i) rrect(PAD - 4, y + 2, 26, 17, 3, acid) text(string.format('%02d', i), PAD + 9, y + 15, 12, bg, 'c', true) text(name, PAD + 30, y + 15, 12.5, acid, 'l', true) if note then text(note, W - PAD, y + 15, 9, hex('6E9C86'), 'r') end line({ PAD + 28, y + 20, W - PAD, y + 20 }, phos, 0.8, 0.4) end,
    -- omurga gibi kaburgalar
    bar = F.cells(7, function(x, y, h, c, a) curve(x, y + 0.5, x + 5.5, y + 2, x + 5.5, y + h - 2, x, y + h - 0.5, c, 2, a) end, hex('20382F')),
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('040806')) glow(296, 176, 170, acid, 0.35)
        for i = 0, 7 do ring(296, 230, 100 + i * 22, hex('1B3328'), 7, 0.9, math.pi * 1.08, math.pi * 1.92) end for i = 1, 9 do local a = math.pi * (1.05 + i * 0.09) line({ 296 + math.cos(a) * 90, 230 + math.sin(a) * 90, 296 + math.cos(a) * 270, 230 + math.sin(a) * 270 }, hex('10201A'), 4) end
        rect(0, 184, W, 16, hex('0B1712')) for _, q in ipairs({ { 206, 0.42 }, { 384, 0.5 }, { 238, 0.3 }, { 352, 0.3 } }) do at(q[1], 188, 0, q[2], q[2], function() F.blob({ -30, 0, -38, -40, -18, -84, 0, -92, 18, -84, 38, -40, 30, 0, 0, 6 }, hex('1D3027')) end) end
        at(296, 188, 0, 1, 1, function()      -- yumurta
            F.blob({ -32, 0, -42, -42, -22, -90, 0, -100, 22, -90, 42, -42, 32, 0, 0, 8 }, hex('3A5240')) F.blob({ -22, -8, -32, -42, -16, -80, -6, -88, -14, -44 }, hex('4A6244'), 0.8) local p = 0.6 + math.sin(second() * 1.1) * 0.3
            glow(0, -52, 46, acid, p) F.blob({ -2, -92, -7, -62, -3, -24, 0, -14, 4, -26, 7, -60, 2, -92 }, acid, 0.6 + p * 0.4) F.blob({ 0, -84, -3, -58, 0, -30, 3, -58 }, hex('FBFFE0')) end)
        for i = 0, 5 do oval(i * 80 + second() % 20, 190 + i % 2 * 4, 70, 7, hex('BFE8C8'), 0.13) end
        text(clock(), PAD - 2, 66, 50, phos, 'l', true) text(date('%A'):upper(), PAD, 92, 15, acid, 'l', true) text(date('%d.%m.%Y'), PAD, 110, 12.5, phos) text(up():upper(), PAD, 127, 11, hex('6E9C86'))
        text(second() % 2 == 0 and 'INTERFACE 2037 READY' or 'INTERFACE 2037 READY_', PAD, 150, 9.5, acid)
    end,
    paper = function(h) rect(0, 0, W, h, bg) glow(210, h * 0.55, 380, hex('16342A'), 0.7) for y = 0, h, 3 do rect(0, y, W, 1, hex('000000'), 0.22) end end,
}
