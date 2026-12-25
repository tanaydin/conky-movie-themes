-- Hacksaw Ridge (2016): dik kayalık ve halat, sırtında yaralı taşıyan sıhhiyeci, duman, kutsal kitap
local _ENV = F.env()
local org, blk, bone, red = 'F0863A', '1A1512', 'F0E6D2', 'D8332A'
theme {
    font = 'Courier 10 Pitch', data = 'Lato', radius = 3,
    text = bone, dim = 'A99A86', label = 'E3BE8E', accent = 'FFD298', warn = 'EDA242', crit = 'F0644A',
    bars = { org, 'A8B488', 'E3D0A6', '8E8474', red }, net = { 'A8B488', org },
    names = { system = '77th Infantry', net = 'Field Radio', io = 'Aid Station', proc = 'One More', weather = 'Okinawa, May 1945' }, title_h = 27,
    title = F.icon_title(function(x, y) dot(x, y, 8.4, bone) rect(x - 2, y - 6, 4, 12, red) rect(x - 6, y - 2, 12, 4, red) end, bone, { size = 16, dx = 25, rule = '6E5A46' }),
    -- kurtarılanlar: çetele
    bar = function(x, y, w, h, pct, c, ghost) local n = w // 4 for i = 0, n - 1 do local p = (i + 0.5) / n * 100 local on = p <= pct if i % 5 < 4 then rect(x + i * 4, y + 0.8, 1.7, h - 1.6, on and c or p <= ghost and c or '51453A', on and 1 or p <= ghost and 0.45 or 1) elseif on then line({ x + i * 4 - 17, y + h - 1.6, x + i * 4 + 1.4, y + 1.6 }, c, 1.7) end end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '4A4440' }, { 0.6, 'D8703A' }, { 1, 'F8CE8A' } }) glow(262, 96, 120, 'FFE3A8', 0.8) local t = second() for i = 0, 8 do local x = 180 + i * 27 dot(x + math.sin(t / 6 + i) * 6, 24 + i % 3 * 13, 24 + i % 2 * 8, '2E2824', 0.4) end
        F.blob({ 296, 214, 290, 170, 300, 130, 292, 96, 306, 68, 340, 62, 430, 60, 430, 214 }, '4A3A2E') local r = random(831) for i = 1, 24 do local x, y = r(300, 420), r(72, 196) line({ x, y, x + r(-8, 8), y + r(8, 26) }, i % 2 == 0 and '5E4A3A' or '33281F', r(1.4, 4)) end for i = 0, 4 do F.flow({ 346 + i * 17, 62, 344 + i * 17, 50 - i % 2 * 7, 350 + i * 17, 44 }, blk, 2) end for i = 0, 1 do F.flame(382 + i * 24, 62, 0.8 + i * 0.3) end
        at(330, 63, 0, 0.98, 0.98, function() line({ -2, -18, -6, -8, -5, 0 }, blk, 4.4) line({ 4, -18, 8, -8, 6, 0 }, blk, 4.4) F.blob({ -7, -16, -8, -34, 0, -39, 8, -35, 7, -16 }, blk) dot(-2, -43, 4.6, blk) F.wedge(-2, -45, 6.8, math.pi, 2 * math.pi, blk) dot(-4, -47, 2.2, bone) rect(-4.6, -49, 1.2, 4, red) rect(-6, -47.6, 4, 1.2, red) F.blob({ -10, -38, 4, -45, 20, -34, 24, -18, 18, -16, 10, -32, -8, -31 }, '3E342A') dot(-13, -34, 4, '3E342A') end)
        line({ 302, 66, 268, 58 }, blk, 2) line({ 268, 58, 268, 126 }, 'E9D2A6', 1.8) at(268, 126 + math.sin(t / 3) * 6, math.sin(t / 2) * 0.05, 1, 1, function() F.flow({ 0, 0, -9, 16, 0, 26, 9, 16, 0, 0 }, 'E9D2A6', 2) F.blob({ -10, 14, 8, 10, 20, 22, 12, 28, -12, 26 }, blk) dot(-14, 16, 4.6, blk) end) F.blob({ -20, 220, -20, 188, 90, 182, 200, 190, 300, 186, 320, 220 }, blk) for i, x in ipairs({ 232, 254 }) do F.man(x, 192, 0.95, blk, { arm = { 12, -36 } }) end
        F.veil('8A5238', 190, 184, 0.7) F.stamp(PAD - 2, 72, { size = 56, c = 'FFF2DC', c2 = 'FFD298', c3 = 'FFEAD0' }) at(58, 170, -0.08, 1, 1, function() rrect(-20, -26, 40, 50, 3, '1E1410') rect(-16, -23, 33, 44, 'F0E6D2') rrect(-20, -26, 36, 49, 3, '3A2018') rect(-3.6, -17, 3.2, 26, 'D8B062') rect(-11, -9, 18, 3.2, 'D8B062') end)
    end, paper = F.fade('372B22', '17110D'),
}
