-- A Beautiful Mind (2001): pencere camına yazılan formüller, güvercinler, kalemler, ışıldayan sayılar
local _ENV = F.env()
local ice, gold, wood = 'D9ECF0', 'F4CE7A', '5E4636'
theme {
    font = 'Z003', data = 'Lato', radius = 5,
    text = 'EEF1EA', dim = '9FACA8', label = 'D5E3D8', accent = gold, warn = 'EDAA54', crit = 'F07860',
    bars = { gold, '8EC0C8', 'D5E3D8', '8E9892', 'E0845A' }, net = { '8EC0C8', gold },
    names = { system = 'Governing Dynamics', net = 'Hidden Messages', io = 'Princeton Library', proc = 'Imaginary Friends', weather = 'Ivy and Snow' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 18, 23, gold, 'l') if note then text(note, W - PAD, y + 16.5, 10.5, '9FACA8', 'r', false, 'Lato') end rect(PAD, y + 24, F.INNER, 0.8, '9FACA8', 0.7) end,
    -- grafikteki eğri altında kalan alan
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1, w, 1, '5E6A66') local function area(q, a) local n = 24 local p, L = { x, y + h - 1 }, w * q / 100 for i = 0, n do local X = i / n * L p[#p + 1] = x + X p[#p + 1] = y + h - 2 - (0.5 + 0.5 * math.sin(X / 13)) * (h - 3) end p[#p + 1] = x + L p[#p + 1] = y + h - 1 if L > 4 then poly(p, c, a) end end if ghost > pct then area(ghost, 0.35) end area(pct, 1) end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, wood) rect(178, 0, 242, 176, '7E9E9A') grad(178, 0, 242, 176, { { 0, '8EB4C0' }, { 1, 'E3DDB8' } }) for i = 0, 5 do F.tree(196 + i * 42, 176, 0.9 + i % 2 * 0.3, '7A8A7A', '9AB08E', 0.6) end rect(240, 104, 94, 72, 'C9B894', 0.75) poly({ 234, 104, 287, 74, 340, 104 }, 'A8957A', 0.75) for i = 0, 3 do rect(248 + i * 22, 116, 11, 26, '8EA8A8', 0.8) end
        local I = 'FFFFFF' text('∑ xᵢ → N', 194, 40, 19, I, 'l', false, 'Lato', true) text('f(σ) ≥ f(τ)', 306, 34, 17, I, 'l', false, 'Lato', true) text('∂²u/∂t²', 200, 76, 18, I, 'l', false, 'Lato', true) text('π(s₁, s₂)', 322, 78, 17, I, 'l', false, 'Lato', true) text('ζ(s) = 0', 340, 132, 17, I, 'l', false, 'Lato', true) line({ 196, 88, 196, 146, 262, 146 }, I, 1.6) F.flow({ 198, 142, 212, 128, 224, 98, 240, 128, 260, 142 }, I, 1.8) ring(334, 110, 22, I, 1.4, 0.7) line({ 334, 88, 334, 132 }, I, 1, 0.6) line({ 312, 110, 356, 110 }, I, 1, 0.6)
        for _, x in ipairs({ 178, 296, 414 }) do rect(x - 3, 0, 6, 176, '4A3528') end rect(178, 92, 242, 5, '4A3528') rect(170, 174, 250, 9, '7A5C46') for i, q in ipairs({ { 372, 170, -1 }, { 398, 172, 1 } }) do at(q[1], q[2], 0, q[3], 1, function() F.blob({ -12, 0, -9, -8, 3, -11, 8, -6, 4, 2, -5, 4 }, '6E7E8A') dot(8, -11, 4.2, '5E6E7E') poly({ 11, -12, 16, -10, 11, -9 }, gold) dot(9, -12, 0.8, 'FFFFFF') end) end
        at(272, 206, 0, 1.5, 1.5, function() local c = '221A15' F.blob({ -16, 2, -14, -22, -6, -29, 6, -29, 14, -22, 16, 2 }, c) dot(0, -37, 7.4, c) line({ 10, -25, 20, -38, 24, -54 }, c, 5) line({ 24, -54, 22, -62 }, 'FFFFFF', 2) end)
        local r = random(second() // 2 + 591) for i = 1, 4 do local x, y = 214 + i * 38, r(150, 166) glow(x, y, 15, gold, 0.8) text(tostring(r() * 10 // 1), x, y + 5, 14, 'FFF6D8', 'c', true, 'Lato') end F.stamp(PAD - 2, 72, { size = 64, c = 'F6F2E4', c2 = gold, c3 = 'E9E4D6', sub = 'Lato' }) for i = 0, 5 do at(28 + i * 17, 176, 0, 1, 1, function() rrect(-3, -18, 6, 32, 2, i % 2 == 0 and '1E2A3A' or 'B8322E') rect(1.4, -17, 1.2, 11, gold) poly({ -2.4, 14, 2.4, 14, 0, 20 }, gold) end) end
    end, paper = F.fade('2C3632', '141A18'),
}
