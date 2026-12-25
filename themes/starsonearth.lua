-- Like Stars on Earth (2007): suluboya gölet, kâğıt uçak, dans eden harfler, balıklar
local _ENV = F.env()
local P = { 'F0603E', 'F6A82A', '4EB46A', '3A94D8', '9A5EC4', 'F078A4' }
local function fish(x, y, s, c, f) at(x, y, 0, s * (f and -1 or 1), s, function() F.blob({ -9, 0, 0, -5.4, 9, 0, 0, 5.4 }, c) poly({ -7, 0, -14, -5, -14, 5 }, c) dot(5, -1, 1, 'FFFFFF') end) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 14,
    text = '33405A', dim = '74809A', label = '2A78BE', accent = 'D2482A', warn = 'A86400', crit = 'CC3224',
    bars = { P[1], P[4], P[3], P[5], P[2] }, net = { P[4], P[1] },
    names = { system = 'Third Standard', net = 'Letters That Dance', io = 'Flip Book', proc = 'The Art Fair', weather = 'By the Pond' }, title_h = 27,
    title = function(y, name, note, i) local x = PAD for ch in name:gmatch('.') do local r = random(#name * 3 + x * 7 // 1) at(x, y + 16 + r(-1.4, 1.4), r(-0.1, 0.1), 1, 1, function() x = x + (text(ch, 0, 0, 17, P[(x // 11 + i) % 6 + 1], 'l', true) or 9) end) if ch == ' ' then x = x + 1 end end if note then text(note, W - PAD, y + 16, 10.5, '74809A', 'r') end end,
    -- suluboya fırça darbesi
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 2, w, h - 4, 3.5, 'E4DDCE') if ghost > pct then rrect(x, y + 2, w * ghost / 100, h - 4, 3.5, c, 0.3) end local l = math.max(6, w * pct / 100) F.blob({ x, y + 3, x + l * 0.3, y + 0.6, x + l * 0.7, y + 2, x + l + 1, y + 1, x + l - 2, y + 5.6, x + l + 2, y + 9, x + l * 0.6, y + 10, x + l * 0.25, y + 9.2, x, y + 9.6 }, c, 0.85) F.flow({ x + 3, y + 4, x + l * 0.5, y + 3.4, x + l - 5, y + 4.4 }, 'FFFFFF', 1.2, 0.4) end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, 'FFF6E0') local r = random(309) for i = 1, 16 do oval(r(0, W), r(0, 90), r(20, 60), r(10, 24), ({ '9AD4F2', 'C2E8F6', 'FCE3A0' })[i % 3 + 1], 0.45) end dot(376, 34, 19, 'F9C23A', 0.95) for i = 0, 11 do local a = i * 0.5236 line({ 376 + math.cos(a) * 24, 34 + math.sin(a) * 24, 376 + math.cos(a) * 32, 34 + math.sin(a) * 32 }, 'F6A82A', 2.6) end
        F.hills(310, 104, 12, 202, '8CCB7A', 0.9, 60) oval(300, 164, 140, 40, '4EA8D8') oval(296, 158, 120, 28, '7CC6E8', 0.8) for i, q in ipairs({ { 230, 160 }, { 280, 176 }, { 338, 156 }, { 372, 176 }, { 306, 148 } }) do fish(q[1] + math.sin(second() / 5 + i) * 7, q[2], 0.95, P[i], i % 2 == 0) end
        F.tree(212, 134, 1.25, '8E5E3A', '4EB46A', 0.9) F.man(258, 134, 0.8, P[1]) line({ 262, 116, 272, 112 }, P[1], 2.4) at(296, 72 + math.sin(second() / 3) * 4, -0.25, 1.3, 1.3, function() poly({ -15, 0, 17, -7, -4, 8 }, 'FFFFFF') poly({ -15, 0, 17, -7, -8, 3 }, 'D5E3EE') poly({ -8, 3, 17, -7, -5, 10 }, 'A9BED0') end) for i = 0, 5 do dot(270 - i * 9, 80 + i * i, 1.2, '74809A') end
        for i, q in ipairs({ { 'b', 34, 0.2 }, { 'd', 62, -0.25 }, { 'p', 90, 0.15 }, { 'q', 118, -0.1 } }) do at(q[2], 184, q[3], 1, 1, function() text(q[1], 0, 0, 27, P[i + 1], 'c', true) end) end F.stamp(PAD - 2, 72, { size = 56, c = '33405A', c2 = 'D2482A', c3 = '33405A' })
    end, paper = F.fade('FFFCF2', 'F8EFDA'),
}
