-- Casino (1995): rulet, neon tabela, zar ve fişler, çöldeki kum, parlak ceketler
local _ENV = F.env()
local red, gold, pink, blk = 'E0243E', 'F8C83A', 'FF6AA8', '14080E'
theme {
    font = 'League Spartan', data = 'Lato', upper = true, radius = 10,
    text = 'FFF0DC', dim = 'C2949A', label = gold, accent = 'FFDF7A', warn = 'FFA83A', crit = 'FF6A5E',
    bars = { red, gold, '4AC0E0', 'A07E88', 'FF8A3A' }, net = { '4AC0E0', pink },
    names = { system = 'The Tangiers', net = 'Eye in the Sky', io = 'The Count Room', proc = 'High Rollers', weather = 'Holes in the Desert' }, title_h = 28,
    title = function(y, name, note) for i = 0, 38 do local on = (i + second()) % 3 ~= 0 dot(PAD + 1 + i * 10, y + 23.6, 1.8, on and gold or '7A3A2E') if on then glow(PAD + 1 + i * 10, y + 23.6, 5, gold, 0.5) end end text(name, PAD, y + 16, 16, 'FFF0DC', 'l', true) if note then text(note, W - PAD, y + 15, 10, 'C2949A', 'r', false, 'Lato') end end, note_y = 15,
    -- yan yatmış fişler
    bar = F.cells(5, function(x, y, h, c, a, i) rrect(x, y, 4.2, h, 1.3, c, a) if a == 1 then rect(x, y + 2, 4.2, 1.6, 'FFFFFF') rect(x, y + h - 3.6, 4.2, 1.6, 'FFFFFF') end end, '4A1E2A', 0.99),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, blk) for i = 0, 17 do F.wedge(306, 220, 300, math.pi + i * math.pi / 18, math.pi + (i + 0.5) * math.pi / 18, (i + second() // 2) % 2 == 0 and '7A1230' or '5A0E26') end
        local cx, cy, a = 306, 110, second() * 0.1047 dot(cx, cy, 87, '6A3818') dot(cx, cy, 80, gold) for i = 0, 36 do F.wedge(cx, cy, 77, a + i * 0.1698, a + (i + 1) * 0.1698, i == 0 and '2E9A4A' or i % 2 == 0 and '1A1014' or 'C81E34') end for i = 0, 36, 2 do local q = a + (i + 0.5) * 0.1698 at(cx + math.cos(q) * 69, cy + math.sin(q) * 69, q + math.pi / 2, 1, 1, function() text(tostring((i * 7) % 37), 0, 3, 8, 'FFFFFF', 'c', true) end) end dot(cx, cy, 57, '8A4A22') ring(cx, cy, 57, gold, 1.6) dot(cx, cy, 32, 'A85E2C') for i = 0, 3 do local q = a + i * math.pi / 2 line({ cx, cy, cx + math.cos(q) * 27, cy + math.sin(q) * 27 }, gold, 4) dot(cx + math.cos(q) * 27, cy + math.sin(q) * 27, 4.4, gold) end dot(cx, cy, 9, 'FFE9A0') local b = -a * 2.2 dot(cx + math.cos(b) * 61, cy + math.sin(b) * 61, 4.4, 'FFFFFF')
        for i, q in ipairs({ { 372, 180, 0.3, 5 }, { 400, 160, -0.4, 6 } }) do at(q[1], q[2], q[3], 1, 1, function() rrect(-13, -13, 26, 26, 5, 'F02A44') for _, p in ipairs(q[4] == 5 and { { -6, -6 }, { 6, -6 }, { 0, 0 }, { -6, 6 }, { 6, 6 } } or { { -6, -7 }, { 6, -7 }, { -6, 0 }, { 6, 0 }, { -6, 7 }, { 6, 7 } }) do dot(p[1], p[2], 2.4, 'FFFFFF') end end) end
        F.veil('3A0A1C', 206, 204, 0.85) F.stamp(PAD - 2, 72, { size = 60, c = 'FFF6E4', c2 = gold, c3 = 'FFE4DC', upper = true, sub = 'Lato' }) for i, c in ipairs({ red, '2E8ED0', '2E9A4A', blk }) do for k = 0, i do rrect(16 + i * 27 - 14, 186 - k * 5, 24, 5.4, 2.4, c) rect(16 + i * 27 - 9, 186 - k * 5, 4, 5.4, 'FFFFFF') rect(16 + i * 27 + 2, 186 - k * 5, 4, 5.4, 'FFFFFF') end end
    end, paper = F.fade('3E0E1E', '1A060E'),
}
