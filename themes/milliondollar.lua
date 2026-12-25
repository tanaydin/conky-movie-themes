-- Million Dollar Baby (2004): loş boks salonu, tek spot, speed bag, yeşil cüppe, limonlu turta
local _ENV = F.env()
local green, lamp, blk, red = '3E9A6A', 'FFE9B0', '0F1412', 'D8442E'
theme {
    font = 'Lato', data = 'Lato', radius = 4,
    text = 'EEF0E6', dim = '94A298', label = 'A3D8B4', accent = lamp, warn = 'E8A64C', crit = 'F06C54',
    bars = { '5EB88A', lamp, 'D85A44', '84928A', 'E8914A' }, net = { '5EB88A', lamp },
    names = { system = 'The Hit Pit', net = 'Mo Chuisle', io = 'Speed Bag', proc = 'Protect Yourself', weather = 'Lemon Pie, Homemade' },
    core = function(i) return 'Rd. ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 16.5, 'EEF0E6', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '94A298', 'r') end for k = 0, 2 do rect(PAD, y + 20 + k * 2.2, F.INNER, 1, ({ 'D85A44', 'EEF0E6', '5EB88A' })[k + 1], 0.85) end end,
    -- ring ipi, tamamlanan rauntlar
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 1, 3, h - 2, c) rect(x + w - 3, y + 1, 3, h - 2, '4E5E54') for k = 0, 2 do rect(x, y + 2 + k * 3.4, w, 1, '3E4C44') if ghost > pct then rect(x, y + 2 + k * 3.4, w * ghost / 100, 1, c, 0.45) end rect(x, y + 1.7 + k * 3.4, w * pct / 100, 1.7, c) end if pct > 2 then rrect(x + w * pct / 100 - 3, y, 5, h, 2, c) end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, blk) for i = 0, 5 do rect(178 + i * 42, 26, 36, 44, '18211D') for k = 0, 1 do rect(178 + i * 42, 40 + k * 14, 36, 1.4, blk) end end poly({ 290, 14, 318, 14, 396, 192, 212, 192 }, lamp, 0.2) poly({ 280, 14, 328, 14, 318, 2, 290, 2 }, '2E3A34') glow(304, 14, 50, lamp, 0.9) rect(0, 168, W, 36, '1E2A24') oval(304, 184, 92, 14, 'C9C6A6', 0.55)
        for i = 0, 2 do line({ 178, 118 + i * 16, 420, 112 + i * 18 }, ({ red, 'EEF0E6', green })[i + 1], 2.4, 0.9) end rect(182, 98, 9, 92, '2E3A34') rect(180, 106, 13, 44, red)
        local t = second() at(304, 186, 0, 1.7, 1.7, function() line({ -4, -20, -11, -10, -10, 0 }, 'E3B48E', 5) line({ 4, -20, 10, -10, 9, 0 }, 'E3B48E', 5) rect(-13, -3, 6, 4, blk) rect(6, -3, 6, 4, blk) F.blob({ -11, -10, -8, -23, 7, -23, 12, -10 }, green) rect(-8, -24, 16, 3, lamp) F.blob({ -7, -23, -8, -37, 0, -41, 8, -37, 7, -23 }, 'EEF0E6') line({ 7, -36, 15, -31, 13, -42 }, 'E3B48E', 4.4) line({ -6, -36, -13, -29, -6, -36 + t % 2 * -4 }, 'E3B48E', 4.4) dot(13, -44, 5, red) dot(-4, -39 + t % 2 * -4, 5, red) dot(1, -47, 5, 'E3B48E') F.blob({ -5, -45, -5, -52, 4, -54, 7, -48, 2, -50 }, '8E5A34') F.flow({ -5, -50, -11, -47, -12, -40 }, '8E5A34', 2.4) end)
        local a = math.sin(t * 2.2) * 0.5 rect(362, 40, 44, 6, '4E5E54') at(384, 46, a, 1, 1, function() line({ 0, 0, 0, 8 }, '94A298', 1.4) F.blob({ -3, 7, -12, 24, -8, 36, 8, 36, 12, 24, 3, 7 }, 'A85A2E') F.flow({ -7, 16, -8, 26, -5, 32 }, 'E0935E', 1.8) end)
        F.stamp(PAD - 2, 72, { size = 60, c = 'F8F6E6', c2 = '7ED8A4', c3 = 'D9E0D4' }) at(60, 178, 0, 1, 1, function() oval(0, 12, 36, 6, 'EEF0E6') poly({ -26, 8, 24, 8, 30, -8, -20, -8 }, 'F8DC5A') poly({ -20, -8, 30, -8, 25, -17, -15, -16 }, 'FFF6DC') F.blob({ -18, -12, -12, -23, -4, -16, 3, -25, 11, -17, 19, -24, 29, -10 }, 'FFFBEA') rect(-26, 6, 52, 4, 'D8964A') end)
    end, paper = F.fade('1C2822', '0B100E'),
}
