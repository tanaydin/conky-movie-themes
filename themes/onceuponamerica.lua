-- Once Upon a Time in America (1984): köprü, ara sokak, köstekli saat, sis; sepya
local _ENV = F.env()
local sepia, steel, dark, cream = hex('C99A5E'), hex('7E8E94'), hex('1E1712'), hex('F3E3C4')
theme {
    font = 'Noto Serif Display', data = 'P052', radius = 4,
    text = cream, dim = hex('AC9678'), label = hex('E3BC82'), accent = hex('FFDDA0'), warn = hex('E8A04A'), crit = hex('EE7358'),
    bars = { sepia, hex('9DB2B8'), hex('E3CDA0'), hex('9A8474'), hex('D8754A') }, net = { hex('9DB2B8'), sepia },
    names = { system = 'The Lower East Side', net = 'The Telephone Rings', io = 'Locker at the Station', proc = 'Old Friends', weather = 'Winter in Brooklyn' },
    core = function(i) return ({ '1921', '1933', '1968', '1922' })[i] or 'Core ' .. i end, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 16.5, 17, hex('E3BC82'), 'l', true) if note then text(note, W - PAD, y + 16, 11, hex('AC9678'), 'r', false, 'P052') end rect(PAD, y + 25, W - 2 * PAD, 1.2, sepia, 0.8) for k = 0, 3 do local x0, s = PAD + k * 95, 95 curve(x0, y + 20, x0 + s * 0.3, y + 26, x0 + s * 0.7, y + 26, x0 + s, y + 20, sepia, 0.8, 0.8) for m = 1, 6 do local t = m / 7 rect(x0 + s * t, y + 20 + 4.4 * 4 * t * (1 - t), 0.6, 5 - 4.4 * 4 * t * (1 - t), sepia, 0.7) end end end, note_y = 16,
    -- saat zinciri
    bar = function(x, y, w, h, pct, c, ghost)
        local n = w // 8 for i = 0, n - 1 do local p = (i + 0.5) / n * 100 local X = x + 4 + i * 8 local on = p <= pct if i % 2 == 0 then oval(X, y + 5.5, 4.4, 3, on and c or hex('4E4032'), on and 1 or p <= ghost and 0.9 or 0.8) oval(X, y + 5.5, 2.4, 1.3, dark) else rrect(X - 4, y + 4.6, 8, 1.8, 0.9, on and c or p <= ghost and c or hex('4E4032'), on and 1 or p <= ghost and 0.5 or 0.8) end end
    end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, hex('B99C74') }, { 1, hex('EBD6AE') } }) rect(272, 10, 46, 192, steel) rect(268, 6, 54, 7, hex('5E6C72')) rect(281, 26, 28, 54, hex('D9C39A')) rect(281, 96, 28, 40, hex('D9C39A')) dot(295, 26, 14, hex('D9C39A')) for i = 0, 6 do line({ 281, 30 + i * 8, 309, 38 + i * 8 }, hex('5E6C72'), 1.2) line({ 309, 30 + i * 8, 281, 38 + i * 8 }, hex('5E6C72'), 1.2) end for k = 0, 2 do F.flow({ 180, 60 + k * 4, 240, 38 + k * 3, 294, 10 + k * 2, 350, 40 + k * 3, 420, 66 + k * 4 }, hex('5E6C72'), 1.6) end rect(150, 112, 280, 8, hex('5E6C72')) for i = 0, 26 do local x = 180 + i * 10 line({ x, 114, x, 62 - math.abs(12 - math.abs(x - 295) / 9.6) * 3.6 + 0 }, hex('5E6C72'), 0.7, 0.7) end
        poly({ 168, 0, 240, 0, 226, 202, 168, 202 }, hex('5A3626')) poly({ 420, 0, 356, 0, 368, 202, 420, 202 }, hex('4E2E20')) for i = 0, 24 do line({ 168, i * 8.4, 240 - i * 0.6, i * 8.4 }, hex('3E2418'), 0.7) line({ 356 + i * 0.5, i * 8.4, 420, i * 8.4 }, hex('362015'), 0.7) end for i = 0, 3 do rect(182, 18 + i * 44, 24, 28, i == 1 and hex('F6DDA0') or hex('2A1A12')) rect(384, 10 + i * 46, 24, 28, i == 2 and hex('F6DDA0') or hex('2A1A12')) end
        poly({ 226, 202, 256, 166, 334, 166, 368, 202 }, hex('8E7A5C')) for i, q in ipairs({ { 262, 1.12 }, { 281, 1 }, { 299, 1.06 }, { 316, 0.92 }, { 332, 0.72 } }) do F.man(q[1], 188 + i % 2 * 3, q[2], dark, { hat = i ~= 3, coat = i % 2 == 1 }) end for i = 0, 4 do oval(236 + i * 34, 190 + i % 2 * 5, 40, 8, hex('F6EBD0'), 0.35) end
        grad(0, 0, 200, 202, { { 0, hex('D9BE92') }, { 0.84, hex('D9BE92') }, { 1, hex('D9BE92'), 0 } }, true) F.stamp(PAD - 2, 72, { size = 58, c = dark, c2 = hex('8E4A1E'), sub = 'P052', tail = ', in bed early' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A2C20') }, { 1, hex('19120D') } }) end,
}
