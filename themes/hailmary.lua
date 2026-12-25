-- Project Hail Mary (2026): uzay gemisi, kırmızı ışıltılı gezegen, beş kollu taş dost, müzik notaları
local _ENV = F.env()
local red, amber, teal = 'F0483E', 'F8B84A', '5AD0C4'
local function rocky(x, y, s) local t = second() at(x, y, 0, s, s, function() for i = 0, 4 do local a = -2.83 + i * 0.63 + 3.14 * 0 local q = i - 2 local k = (i + t) % 2 * 2 line({ q * 5, -8, q * 14, -17 + math.abs(q) * 2 - k, q * 18, 0 }, 'A8744A', 6) dot(q * 14, -17 + math.abs(q) * 2 - k, 3.6, 'C8905E') end poly({ -16, -10, -11, -21, 2, -24, 13, -20, 17, -9, 8, -2, -9, -2 }, 'C8905E') poly({ -11, -21, 2, -24, 0, -13, -9, -12 }, 'DDAA78') poly({ 13, -20, 17, -9, 8, -9 }, '8E5E3A') end) end
theme {
    font = 'URW Gothic', data = 'Lato', radius = 8,
    text = 'F0F2F4', dim = '94A0AE', label = amber, accent = 'FFD88A', warn = 'FFAA40', crit = 'FF6656',
    bars = { red, teal, amber, '8A94A8', 'F08A4A' }, net = { teal, red },
    names = { system = 'The Hail Mary', net = 'Speaking in Chords', io = 'Astrophage Tanks', proc = 'Amaze, Amaze, Amaze', weather = 'Tau Ceti' },
    core = function(i) return 'Spin ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) F.star(x, y, 8, amber, 1, 5, 0.42) dot(x, y, 2.6, '2A1A1E') end, 'F0F2F4', { size = 15.5, rule = '4A5464' }),
    -- nota dizeği: yüzdeye kadar çalan akor
    bar = function(x, y, w, h, pct, c, ghost) for k = 0, 2 do rect(x, y + 2 + k * 3.4, w, 0.7, '4A5464') end for i = 0, w // 10 - 1 do local p, Y = (i + 0.5) / (w // 10) * 100, y + 2 + (i * 7 % 3) * 3.4 local on = p <= pct if on or p <= ghost then oval(x + 4 + i * 10, Y, 3.2, 2.5, c, on and 1 or 0.4, -0.3) if on and i % 3 == 0 then oval(x + 4 + i * 10, y + 2 + ((i * 7 + 2) % 3) * 3.4, 3.2, 2.5, c, 0.7, -0.3) end end end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '0A0A14') F.stars(641, 80, 0, 0, W, 204, 'FFFFFF') glow(392, 186, 190, red, 0.7) dot(392, 206, 92, '7ACB9A') oval(370, 160, 50, 9, 'A8E8BE', 0.7, -0.35) oval(400, 182, 60, 8, '4E9A78', 0.7, -0.3) ring(392, 206, 96, red, 3, 0.8) local r, t = random(642), second() for i = 1, 70 do local a = r(-3.0, -1.2) local d = 98 + r(0, 44) dot(392 + math.cos(a + t * 0.003) * d, 206 + math.sin(a + t * 0.003) * d, r(0.6, 1.8), i % 3 == 0 and 'FFC8B0' or red, r(0.5, 1)) end
        at(266, 62, -0.42, 1.05, 1.05, function() rrect(-50, -12, 88, 24, 5, 'D9DEE4') rect(-50, 3, 88, 9, 'A3ABB6') F.blob({ 37, -12, 54, -7, 62, 0, 54, 7, 37, 12 }, 'F0F2F4') dot(48, -1, 3.6, '2E4A6A') for i = 0, 2 do rect(-36 + i * 24, -12, 3, 24, '7E8896') rrect(-30 + i * 24, -4, 10, 6, 2, i == 1 and amber or '2E4A6A') end for k = -1, 1 do poly({ -50, k * 8 - 4, -62, k * 8 - 6, -62, k * 8 + 6, -50, k * 8 + 4 }, '5E6874') glow(-70, k * 8, 15, red, 1) end rect(-10, -36, 3, 24, '7E8896') rect(-28, -40, 40, 6, '3E6EA0') rect(-10, 12, 3, 24, '7E8896') rect(-28, 34, 40, 6, '3E6EA0') end)
        F.flow({ 312, 62, 338, 88, 352, 104 }, 'E8E4D8', 3) F.veil('0A0A14', 190, 204, 0.6) F.stamp(PAD - 2, 72, { size = 60, c = 'F6F6F2', c2 = amber, c3 = 'DCE2E8', bold = false, sub = 'Lato' }) rocky(66, 194, 1.25) for i = 0, 2 do local x, y = 100 + i * 19, 162 - (i + t) % 3 * 6 oval(x, y, 4, 3, teal, 1, -0.3) line({ x + 3.6, y - 1, x + 3.6, y - 15 }, teal, 1.6) end
    end, paper = F.fade('1E2230', '0C0E16'),
}
