-- There Will Be Blood (2007): alev alan petrol kulesi, kara fışkırma, ufuk, bowling lobutları
local _ENV = F.env()
local oil, fire, sky = '0C0A09', 'FF8A2A', 'C8B48A'
theme {
    font = 'P052', data = 'Lato', radius = 1,
    text = 'F0E4CC', dim = 'A8957A', label = 'DDB87A', accent = 'FFC87A', warn = 'F09A38', crit = 'F0583A',
    bars = { 'D8A04A', 'A8A698', 'E8703A', '857A6A', 'C83A24' }, net = { 'A8A698', 'E8703A' },
    names = { system = 'Little Boston', net = 'Pipeline to the Sea', io = 'The Reservoir', proc = 'Drilling Crew', weather = 'Church of the Third Revelation' }, title_h = 28,
    title = function(y, name, note, i) text(name, PAD, y + 16.5, 17, 'DDB87A', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, 'A8957A', 'r', false, 'Lato') end rect(PAD, y + 21.5, F.INNER, 2, '000000') local r = random(i * 7) for _ = 1, 5 do local x, l = PAD + r(10, 360), r(3, 9) rrect(x, y + 21.5, 2.4, l, 1.2, '000000') end end,
    -- ham petrol dolan boru
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 1, w, h - 2, 4, '4E4232') if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4, c, 0.3) end local l = math.max(5, w * pct / 100) rrect(x, y + 1, l, h - 2, 4, c) F.flow({ x + 2, y + 6.4, x + l * 0.25, y + 5, x + l * 0.5, y + 7, x + l * 0.75, y + 5, x + l - 2, y + 6.4 }, oil, 1.6, 0.6) for i = 1, w // 46 do rect(x + i * 46 - 3, y, 5, h, '6E5E46') end end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'A8906A' }, { 0.7, 'E8C48A' }, { 1, 'D8A86A' } }) local r, t = random(511), second() for i = 0, 15 do local k = i / 15 dot(296 + k * 96 + math.sin(t / 5 + i) * 5, 60 - k * 70, 17 + k * 34, oil, 0.75 - k * 0.32) end F.hills(512, 156, 9, 204, '8A6A42', 1, 70, true) rect(0, 178, W, 26, '5A4228')
        glow(290, 70, 120, fire, 0.8) for i = 0, 8 do local h_ = 40 + (i * 7 + t * 5) % 24 F.blob({ 276 + i * 3.4 - 9, 118, 272 + i * 4, 92 - i % 3 * 8, 282 + i * 3 + math.sin(t + i) * 7, 84 - h_, 290 + i * 3, 90, 282 + i * 3.4 + 9, 118 }, i % 2 == 0 and fire or 'FFC04A', 0.85) end line({ 290, 178, 290, 60 }, oil, 5)
        for s = -1, 1, 2 do line({ 290 + s * 34, 180, 290 + s * 9, 66 }, oil, 4.4) end for i = 0, 6 do local w1, w2 = 34 - i * 3.6, 34 - (i + 1) * 3.6 line({ 290 - w1, 178 - i * 16, 290 + w1, 178 - i * 16 }, oil, 2.4) line({ 290 - w1, 178 - i * 16, 290 + w2, 162 - i * 16 }, oil, 1.6) line({ 290 + w1, 178 - i * 16, 290 - w2, 162 - i * 16 }, oil, 1.6) end rect(276, 60, 28, 6, oil)
        F.house(350, 180, 34, 18, '2A1E14', oil, 'FFC04A') poly({ 392, 180, 392, 148, 399, 132, 406, 148, 406, 180 }, '2A1E14') line({ 399, 134, 399, 121 }, '2A1E14', 2) line({ 395, 126, 403, 126 }, '2A1E14', 2) for i, x in ipairs({ 214, 232 }) do F.man(x, 190, 1.05 - i * 0.12, oil, { hat = true, coat = true }) end
        F.stamp(PAD - 2, 74, { size = 62, c = oil, c2 = '8E1E12', c3 = '2A1C10' }) for i = 0, 3 do at(32 + i * 19, 196, i == 2 and 0.5 or 0, 1, 1, function() F.blob({ -4.4, 0, -6, -10, -2.4, -20, -3, -27, 3, -27, 2.4, -20, 6, -10, 4.4, 0 }, 'F6EEDC') rect(-2.6, -21, 5.2, 1.6, 'C83A24') end) end
    end, paper = F.fade('30261A', '14100B'),
}
