-- Platoon (1986): dizlerinin üstünde kolları havada asker, helikopterler, orman, turuncu duman, künyeler
local _ENV = F.env()
local org, olive, blk, bone = 'F07E2E', '7A8450', '10120B', 'EFE9D2'
local function heli(x, y, s) at(x, y, 0, s, s, function() F.blob({ -16, -2, -10, -9, 6, -9, 14, -2, 8, 5, -10, 5 }, blk) poly({ 10, -5, 40, -3, 40, 0, 10, 1 }, blk) line({ 40, -9, 40, 4 }, blk, 2) line({ -2, -9, -2, -14 }, blk, 2) local w_ = second() % 2 == 0 and 34 or 18 line({ -2 - w_, -14, -2 + w_, -14 }, blk, 1.4) line({ -12, 9, 9, 9 }, blk, 1.4) end) end
theme {
    font = 'Courier 10 Pitch', data = 'Liberation Sans Narrow', upper = true, radius = 1,
    text = bone, dim = '9C9E80', label = 'D3D09A', accent = 'FFC98A', warn = 'EDA23A', crit = 'F2583A',
    bars = { olive, org, 'D3C9A0', '80836A', 'DE5636' }, net = { 'A9B87A', org },
    names = { system = 'Bravo Company', net = 'PRC-25 Radio', io = 'Ammo Crate', proc = 'Two Sergeants', weather = 'Near the Cambodian Border' }, title_h = 27,
    title = F.icon_title(function(x, y) for i = 0, 1 do at(x - 2 + i * 5, y + i * 2, 0.35 - i * 0.6, 1, 1, function() rrect(-3.6, -7, 7.2, 13, 3, i == 0 and '8E9484' or 'C9CDBE') dot(0, -4.6, 0.9, blk) for k = 0, 2 do rect(-2, -1.4 + k * 2.1, 4, 0.7, blk) end end) end end, bone, { size = 14.5, dx = 27, rule = '5E6242' }),
    -- fişek kemeri
    bar = F.cells(5.6, function(x, y, h, c, a) rect(x, y + 4.6, 4.2, h - 5, c, a) F.blob({ x + 0.4, y + 4.6, x + 1, y + 1.6, x + 2.1, y - 0.6, x + 3.2, y + 1.6, x + 3.8, y + 4.6 }, a == 1 and bone or c, a) rect(x - 0.7, y + 7, 5.6, 1.5, a == 1 and blk or c, a) end, '3B3F2A', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6E3A1E' }, { 0.55, 'F08A3A' }, { 1, 'FFD890' } }) dot(330, 104, 40, 'FFF0C0') glow(330, 104, 140, 'FFE3A0', 0.8) local t = second() for i = 0, 8 do dot(206 + math.sin(t / 5 + i) * 7 + i * 5, 168 - i * 15, 12 + i * 3, 'C8501E', 0.38) end heli(220 + t * 0.6, 34, 0.82) heli(300 + t * 0.4, 56, 0.55) heli(364 + t * 0.3, 24, 0.62)
        for i = 0, 8 do local x = 168 + i * 32 F.flow({ x, 180, x + 3, 150, x - 2, 126 - i % 3 * 10 }, '3E3A1C', 3) for k = 0, 5 do local a = -2.9 + k * 0.52 F.flow({ x - 2, 126 - i % 3 * 10, x - 2 + math.cos(a) * 15, 118 - i % 3 * 10 + math.sin(a) * 9, x - 2 + math.cos(a) * 27, 130 - i % 3 * 10 + math.sin(a) * 9 }, '3E3A1C', 2.4) end end F.blob({ -20, 214, -20, 172, 100, 168, 200, 176, 320, 172, 430, 178, 430, 214 }, blk)
        at(324, 178, 0, 1.55, 1.55, function() line({ -4, -18, 2, -4, -16, 0 }, blk, 7) line({ 4, -18, 11, -4, -4, 1 }, blk, 7) F.blob({ -8, -14, -10, -34, -4, -42, 5, -41, 9, -32, 8, -14 }, blk) line({ -6, -38, -19, -52, -22, -72 }, blk, 5) line({ 6, -38, 20, -50, 25, -70 }, blk, 5) for i = -1, 1 do line({ -22, -72, -23 + i * 3, -78 }, blk, 1.7) line({ 25, -70, 26 + i * 3, -76 }, blk, 1.7) end oval(1, -47, 5, 6.4, blk, 1, -0.35) end) for i = 0, 40 do local x = 150 + i * 7 line({ x, 190, x + math.sin(i * 2.3) * 5, 172 - i % 4 * 4 }, blk, 1.8) end
        F.veil('6E3216', 190, 172, 0.5) F.stamp(PAD - 2, 72, { size = 54, c = 'FFF6E0', c2 = 'FFD890', c3 = 'FFF0D8', upper = true, sub = 'Liberation Sans Narrow' }) for i = 0, 1 do at(52 + i * 30, 176, -0.25 + i * 0.5, 1, 1, function() F.flow({ 0, -14, -5 + i * 10, -24, 4, -30 }, 'C9CDBE', 1.2) rrect(-10, -16, 20, 34, 8, i == 0 and '9A9E8C' or 'C9CDBE') dot(0, -11, 1.7, blk) for k = 0, 3 do rect(-6, -4 + k * 4.4, 12 - k * 2, 1.4, blk) end end) end
    end, paper = F.fade('2B2D1C', '10120B'),
}
