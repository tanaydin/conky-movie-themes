-- Andhadhun (2018): piyano tuşları, koyu gözlük, tavşan, beyaz baston, kırmızı elbise, pembe-mavi ışık
local _ENV = F.env()
local pink, blue, blk, wht, red = 'F0487A', '4E8AF0', '12101C', 'F6F2F6', 'E0283A'
local function bunny(x, y, s, c, f) at(x, y, 0, s * (f and -1 or 1), s, function() F.blob({ -14, 0, -15, -11, -7, -17, 6, -14, 9, 0 }, c) dot(9, -16, 6.4, c) F.blob({ 5, -20, -2, -35, 2, -38, 9, -22 }, c) F.blob({ 9, -21, 9, -37, 13, -38, 13, -20 }, c) dot(-14, -7, 3.6, c) dot(11, -17, 1.1, blk) end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 7,
    text = wht, dim = 'A298BC', label = 'FF9AB8', accent = 'A9CCFF', warn = 'FFB04E', crit = 'FF5A66',
    bars = { pink, blue, wht, '8A80A8', 'FFB04E' }, net = { blue, pink },
    names = { system = 'What Is Life?', net = 'London Letter', io = 'The Baby Grand', proc = 'Prime Witnesses', weather = 'Pune, Rabbit Field' },
    core = function(i) return ({ 'Do', 'Re', 'Mi', 'Fa', 'Sol', 'La', 'Ti', 'Do' })[i] or 'Core ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) dot(x - 5, y, 4.6, blk) dot(x + 5, y, 4.6, blk) ring(x - 5, y, 4.6, pink, 1.6) ring(x + 5, y, 4.6, blue, 1.6) line({ x - 1, y, x + 1, y }, wht, 1.4) line({ x - 7, y - 1.6, x - 4, y - 1.6 }, wht, 0.9) line({ x + 3, y - 1.6, x + 6, y - 1.6 }, wht, 0.9) end, wht, { size = 16, dx = 27, rule = '54487A' }),
    -- piyano klavyesi
    bar = function(x, y, w, h, pct, c, ghost) local n = w // 6 for i = 0, n - 1 do local p = (i + 0.5) / n * 100 rect(x + i * 6, y, 5.2, h, p <= pct and c or p <= ghost and c or '3A3354', p <= pct and 1 or p <= ghost and 0.42 or 1) end for i = 0, n - 2 do if i % 7 ~= 2 and i % 7 ~= 6 then rect(x + i * 6 + 3.8, y, 3.6, h * 0.56, blk) end end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3E2A8A' }, { 0.5, 'B0367E' }, { 1, 'F2705E' } }, true) local t = second() for i = 0, 4 do ring(306, 88, 24 + (i * 24 + t * 2) % 120, 'FFFFFF', 1.4, 0.4 - (i * 24 + t * 2) % 120 / 330) end glow(306, 80, 110, 'FFB4D0', 0.5) F.blob({ 214, 156, 214, 100, 236, 78, 282, 82, 312, 104, 360, 108, 384, 128, 386, 156 }, blk) F.blob({ 222, 96, 252, 20, 330, 40, 380, 92, 384, 112, 340, 100, 300, 92, 260, 80 }, '241E38') line({ 330, 108, 340, 58 }, 'C9A24A', 2) for i = 0, 6 do line({ 240 + i * 19, 92 + i * 3, 262 + i * 14, 40 + i * 6 }, 'C9A24A', 0.7, 0.8) end rect(200, 146, 190, 11, blk)
        for i = 0, 25 do local on = (t * 3 + i * 5) % 11 == 0 rect(202 + i * 7.1, 152 + (on and 2 or 0), 6.4, 19, on and pink or 'FBFAF6') end for i = 0, 24 do if i % 7 ~= 2 and i % 7 ~= 6 then rect(206.6 + i * 7.1, 152, 4.4, 11, blk) end end rect(200, 171, 190, 6, blk) rect(214, 177, 7, 27, blk) rect(370, 177, 7, 27, blk)
        at(296, 206, 0, 1.75, 1.75, function() F.blob({ -14, 2, -13, -26, -5, -37, 5, -37, 13, -26, 14, 2 }, '2E3A6E') poly({ -4, -36, 4, -36, 0, -26 }, wht) line({ -11, -28, -18, -20, -14, -19 }, '2E3A6E', 4) line({ 11, -28, 18, -20, 14, -19 }, '2E3A6E', 4) dot(0, -44, 6.4, 'D8A47E') F.blob({ -7.6, -42, -8, -51, 0, -56, 8, -51, 7.6, -42, 5, -48, -5, -48 }, blk) dot(-3.2, -44, 2.9, blk) dot(3.2, -44, 2.9, blk) line({ -4.6, -45, -3, -45 }, wht, 0.8) line({ 2, -45, 3.6, -45 }, wht, 0.8) F.flow({ -2.4, -39.6, 0, -39, 2.4, -39.6 }, '8E5A44', 1) end)
        at(394, 200, 0, 1.35, 1.35, function() F.man(0, 0, 1.08, red, { dress = true, arm = { -9, -20 } }) dot(0, -36, 4.8, 'E3B08A') F.blob({ -6, -24, -6, -39, 0, -43, 6, -39, 6, -24, 3, -36, -3, -37 }, blk) end) F.stamp(PAD - 2, 72, { size = 62, c = wht, c2 = 'FFB0C8', c3 = 'F0E6FA' }) bunny(48, 198, 1.1, wht) line({ 92, 200, 126, 152, 133, 152, 134, 157 }, wht, 3.4) line({ 92, 200, 98, 191.6 }, red, 3.6)
    end, paper = F.fade('2A2244', '110E1C'),
}
