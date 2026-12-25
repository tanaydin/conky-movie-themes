-- Die Hard (1988): gökdelen, kırık cam, helikopter ışığı, çıplak ayak izleri, Noel
local _ENV = F.env()
local fire, red, green = 'FF8A32', 'E03A32', '46B06A'
theme {
    font = 'Liberation Sans', data = 'Liberation Sans', upper = true, radius = 2,
    text = 'F0EFEA', dim = '9AA2AE', label = 'F2B25A', accent = 'FFCB7A', warn = 'F6A43C', crit = 'FF5E48',
    bars = { red, '6AB4DC', green, '8E949E', fire }, net = { '6AB4DC', red },
    names = { system = 'Nakatomi Tower', net = 'Walkie-Talkie', io = 'The Vault, Seven Locks', proc = 'Party Crashers', weather = 'Christmas Eve in L.A.' },
    core = function(i) return 'Floor ' .. 29 + i end, title_h = 26,
    title = F.icon_title(function(x, y, i) local c = ({ red, green, 'F2C24A' })[i % 3 + 1] rect(x - 1.6, y - 7, 3.2, 3, 'C8CCD2') dot(x, y + 1.6, 5.6, c) dot(x - 2, y - 0.4, 1.4, 'FFFFFF', 0.7) end, 'F0EFEA', { size = 13.5, rule = '4E5868' }),
    -- kat kat asansör
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 6 - 1 do local p = (i + 0.5) / (w // 6) * 100 rect(x + i * 6, y + 1, 4.6, h - 2, p <= pct and c or p <= ghost and c or '363D49', p > pct and p <= ghost and 0.4 or 1) if p <= pct then rect(x + i * 6 + 1, y + 3, 2.6, 2.4, 'FFF2C8', 0.65) end end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '0A1226' }, { 1, '4A3A5E' } }) F.stars(321, 40, 0, 0, W, 110, 'FFFFFF') F.city(322, 202, 24, 66, '121A2C', 'F4CE7A', 18, 40)
        local r = random(323) poly({ 262, 202, 262, 34, 302, 18, 342, 34, 342, 202 }, '2E3648') poly({ 302, 18, 342, 34, 342, 202, 302, 202 }, '222938') for j = 0, 15 do for i = 0, 6 do rect(267 + i * 10.6, 42 + j * 10.4, 7.4, 6.4, r() > 0.45 and 'F4DC9A' or '465268') end end
        local f = math.sin(second() * 2) * 3 for i, q in ipairs({ { 272, 38, 20 }, { 292, 24, 30 }, { 316, 22, 28 }, { 334, 34, 19 } }) do F.flame(q[1], q[2] + 6, q[3] / 13 + f * 0.02) end glow(302, 20, 80, fire, 0.5) for i = 1, 16 do local a = r(0, 6.28) local d = r(40, 92) poly({ 302 + math.cos(a) * d, 78 + math.sin(a) * d * 0.6, 306 + math.cos(a) * d, 74 + math.sin(a) * d * 0.6, 308 + math.cos(a) * d, 84 + math.sin(a) * d * 0.6 }, 'CFE6F2', 0.75) end
        poly({ 214, 52, 268, 128, 246, 146 }, 'FFF8D8', 0.28) at(204, 46 + f * 0.5, 0.08, 1, 1, function() F.blob({ -19, -2, -10, -11, 10, -9, 15, 0, 6, 7, -12, 6 }, '0A0E18') rect(12, -4, 27, 3.4, '0A0E18') rect(36, -11, 3, 11, '0A0E18') rect(-32, -14, 62, 1.8, '0A0E18') rect(-1.6, -14, 2.4, 6, '0A0E18') line({ -15, 10, 10, 10 }, '0A0E18', 1.8) dot(-14, 5, 2, 'FFF8D8') end)
        at(366, 150, 0.5, 1, 1, function() for i = 0, 3 do line({ i * -5, -60 + i * 21, i * -5 - 2, -40 + i * 21 }, 'B9BEC4', 1.6) end end) F.stamp(PAD - 2, 70, { size = 54, c = 'F4F2EA', c2 = fire, c3 = 'D5DAE2', upper = true })
        for i = 0, 5 do at(28 + i * 26, 182 + i % 2 * 9, 1.4, 1, 1, function() oval(0, 0, 3.4, 6.4, red, 0.9) for k = -2, 2 do dot(k * 1.7, -8 + math.abs(k) * 0.5, 1, red, 0.9) end end) end
    end, paper = F.fade('1E2432', '0D1018'),
}
