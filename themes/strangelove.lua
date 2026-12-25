-- Dr. Strangelove (1964): savaş odası masası, halka ışık, dünya haritasındaki rotalar, düşen bomba
local _ENV = F.env()
local white, grey, black, amber = hex('F2F2EE'), hex('9D9D99'), hex('0D0D0E'), hex('F2C84A')
theme {
    font = 'Quicksand', data = 'Liberation Mono', radius = 4,
    text = white, dim = grey, label = white, accent = amber, warn = hex('F2A64A'), crit = hex('FF6A5A'),
    bars = { white, hex('C6C6C2'), hex('A4A4A0'), hex('80807C'), amber }, net = { white, amber },
    names = { system = 'The War Room', net = 'Hello, Dimitri?', io = 'CRM 114 Discriminator', proc = 'No Fighting in Here', weather = 'Mineshaft Gap' },
    core = function(i) return 'Wing ' .. i end, title_h = 27,
    title = function(y, name, note) F.frame(PAD - 5, y + 2, 232, 20, 0, white, 1.4) text(name, PAD + 2, y + 16.6, 14.5, white, 'l', false) if note then text(note, W - PAD, y + 16, 10.5, grey, 'r', false, 'Liberation Mono') end end,
    -- bombanın rotası: kesik çizgiler, hedef
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, l = y + h / 2, w * pct / 100 for i = 0, w // 8 do rect(x + i * 8, cy - 0.5, 4, 1, grey, 0.45) end if ghost > pct then rect(x, cy - 1.4, w * ghost / 100, 2.8, c, 0.35) end if l > 6 then for i = 0, (l - 6) // 8 do rect(x + i * 8, cy - 1.7, 6, 3.4, c) end end
        local ex = x + math.max(6, l) poly({ ex, cy, ex - 9, cy - 4.4, ex - 6.6, cy, ex - 9, cy + 4.4 }, c) ring(x + w - 4, cy, 3.6, grey, 0.9) dot(x + w - 4, cy, 1.1, grey)
    end,
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, black) rect(176, 10, 236, 78, hex('26262A')) F.frame(176, 10, 236, 78, 0, hex('5A5A5E'), 1)      -- dev harita
        for _, p in ipairs({ { 190, 28, 216, 20, 244, 26, 236, 42, 222, 50, 214, 60, 202, 44 }, { 222, 60, 236, 62, 234, 78, 226, 84 }, { 284, 30, 300, 24, 312, 32, 300, 40, 286, 40 }, { 286, 46, 308, 46, 312, 60, 300, 78, 292, 62 }, { 314, 24, 360, 16, 402, 26, 390, 44, 364, 56, 340, 50, 318, 40 }, { 372, 66, 394, 66, 394, 78, 374, 78 } }) do F.blob(p, hex('8A8A88'), 0.75) end
        for i, q in ipairs({ { 214, 34, 340, 32 }, { 226, 30, 362, 26 }, { 206, 40, 326, 38 }, { 232, 38, 380, 36 } }) do local k = (second() / 60 * 2 + i * 0.2) % 1 local mx, my = (q[1] + q[3]) / 2, 8 - i for j = 0, 13 do local t = j / 14 if t < k then local x = (1 - t) ^ 2 * q[1] + 2 * t * (1 - t) * mx + t * t * q[3] local y = (1 - t) ^ 2 * q[2] + 2 * t * (1 - t) * (my + 12) + t * t * q[4] dot(x, y, 1.3, amber) end end F.star(q[3], q[4], 3.4, white, 1, 4, 0.3) end
        for i = 0, 5 do oval(294, 112, 92 - i, 11 - i * 0.6, hex('FFFFFF'), i == 5 and 1 or 0.12) end oval(294, 112, 80, 7, black) poly({ 210, 114, 378, 114, 420, 166, 168, 166 }, hex('FFFFFF'), 0.10)
        oval(294, 164, 118, 25, hex('3A3A3E')) oval(294, 161, 118, 25, hex('E4E4DE')) oval(294, 161, 82, 15, hex('17171A')) for i = 0, 17 do local a = i * math.pi / 9 local x, y = 294 + math.cos(a) * 124, 161 + math.sin(a) * 28 dot(x, y - 9, 3.4, y > 161 and black or hex('4A4A4E')) rrect(x - 5, y - 6, 10, 11, 3, y > 161 and black or hex('4A4A4E')) oval(294 + math.cos(a) * 100, 160 + math.sin(a) * 20, 3.4, 1.4, hex('8A8A86')) end
        F.stamp(PAD - 2, 74, { size = 56, bold = false, c = white, c2 = amber, c3 = hex('CFCFCA') })
    end,
    paper = function(h) rect(0, 0, W, h, black) for i = 1, 6 do ring(W / 2, h * 0.62, i * 60, white, 0.7, 0.05) end end,
}
