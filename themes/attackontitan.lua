-- Attack on Titan: The Last Attack (2024): surların ardında buhar, çelik halatlar, kanatlar
local _ENV = F.env()
local steam, red, green, bone, dark = hex('F0B89A'), hex('B8281E'), hex('5E7A58'), hex('F2E6D2'), hex('1A1210')
local function wing(x, y, s, c, a) for i = 0, 5 do F.blob({ x, y + i * 3 * s, x + s * (22 - i * 2.4), y - s * (15 - i * 5), x + s * (31 - i * 4), y - s * (17 - i * 6), x + s * (20 - i * 2.4), y - s * (6 - i * 5.4) }, c, a) end end
theme {
    font = 'C059', data = 'Lato', upper = true, radius = 2,
    text = bone, dim = hex('B79A88'), label = hex('F0C8A0'), accent = hex('FF9A72'), warn = hex('F2AE4A'), crit = hex('FF6450'),
    bars = { hex('D8482E'), hex('8FA888'), hex('D9B27A'), hex('A08E84'), hex('F0763A') }, net = { hex('8FA888'), hex('D8482E') },
    names = { system = 'Wall Maria', net = 'Signal Flares', io = 'The Basement', proc = 'Survey Corps', weather = 'Beyond the Sea' },
    core = function(i) return 'Sqd ' .. i end, title_h = 27,
    title = function(y, name, note) wing(PAD + 1, y + 14, 0.42, bone) at(PAD - 0.5, 0, 0, -1, 1, function() end) text(name, PAD + 20, y + 16, 14.5, bone, 'l', true) if note then text(note, W - PAD, y + 15, 9.5, hex('B79A88'), 'r', false, 'Lato') end rect(PAD, y + 21.5, W - 2 * PAD, 1.4, red) end,
    -- değiştirilebilir bıçak: çentikli
    bar = function(x, y, w, h, pct, c, ghost)
        local l = 15 + (w - 15) * pct / 100 rect(x + 14, y + h - 3, w - 14, 0.8, hex('6A544A')) if ghost > pct then rect(x + 14, y + 3, (w - 15) * ghost / 100, h - 6, c, 0.3) end rrect(x, y + 2.4, 12, 5.4, 1.6, hex('6A5A50')) rect(x + 11, y + 0.6, 3, 9.4, hex('B9A898')) poly({ x + 14, y + 2.4, x + l, y + 2.4, x + math.max(14, l - 5), y + 8.4, x + 14, y + 8.4 }, c) for i = 1, (l - 16) // 9 do line({ x + 14 + i * 9, y + 2.4, x + 11 + i * 9, y + 8.4 }, dark, 1, 0.75) end
    end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, hex('7A1E18') }, { 0.55, hex('E8764A') }, { 1, hex('F8D0A0') } }) glow(290, 110, 160, hex('FFE9C0'), 0.7)
        for i, q in ipairs({ { 214, 0.62 }, { 382, 0.7 }, { 252, 0.82 }, { 346, 0.88 }, { 298, 1.1 } }) do at(q[1], 176, 0, q[2], q[2], function() local c = ({ hex('C2583C'), hex('B24E36'), hex('8E3626'), hex('82301F'), hex('4A1812') })[i]      -- buhar içinde dev siluetler, yüz ayrıntısı yok
            F.blob({ -26, 20, -34, -50, -28, -76, 0, -84, 28, -76, 34, -50, 26, 20 }, c) oval(0, -96, 14, 18, c) line({ -30, -66, -42, -26, -36, 10 }, c, 11) line({ 30, -66, 42, -26, 36, 10 }, c, 11) for k = 0, 3 do rect(-15 + 0, -66 + k * 9, 30, 1.6, hex('F0A880'), i == 5 and 0.35 or 0.2) end if i >= 3 then dot(-5, -98, 1.8, hex('FFE9C0')) dot(5, -98, 1.8, hex('FFE9C0')) end end) end
        local t = second() for i = 0, 13 do oval((i * 43 + t * (1 + i % 3)) % 470 - 20, 118 + i % 4 * 14, 34 + i % 3 * 12, 12, hex('FFF0DC'), 0.22) end
        rect(0, 160, W, 42, hex('6A5A4C')) rect(0, 157, W, 5, hex('8E7C68')) for row = 0, 3 do for i = -1, 12 do F.frame(i * 38 + row % 2 * 19, 163 + row * 10, 37, 9.4, 0, hex('4A3E34'), 0.9) end end for i = 0, 10 do rect(i * 42 + 4, 150, 22, 9, hex('6A5A4C')) end
        for i, q in ipairs({ { 224, 66, -0.5 }, { 366, 50, 0.6 }, { 180, 116, -0.3 } }) do line({ q[1], q[2], q[1] + 60 * (i == 2 and -1 or 1), q[2] + 26 }, dark, 0.9) line({ q[1], q[2], q[1] - 40, 0 }, dark, 0.9) at(q[1], q[2] + 10, q[3], 0.62, 0.62, function() F.man(0, 14, 1, dark) poly({ -6, -14, 6, -14, 15, 10, -13, 12 }, hex('3E5A40')) line({ 6, -12, 24, -20 }, bone, 2) line({ -6, -12, -22, -22 }, bone, 2) end) end
        F.stamp(PAD - 2, 70, { size = 56, c = bone, c2 = hex('FFE0A8'), c3 = hex('2A120E'), upper = true, sub = 'C059' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A1F19') }, { 1, dark } }) at(W - 150, h - 130, 0, 1, 1, function() wing(0, 0, 4.4, bone, 0.05) end) end,
}
