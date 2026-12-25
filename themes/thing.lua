-- The Thing (1982): buz üssü, yanan enkaz, mavi işaret fişeği, kan testi, donmuş ışık
local _ENV = F.env()
local ice, flare, fire = 'A4DCF4', '4AC8FF', 'FF7A2A'
theme {
    font = 'Liberation Mono', data = 'Liberation Sans Narrow', upper = true, radius = 3,
    text = 'E4F2F8', dim = '84A0B0', label = ice, accent = 'FFFFFF', warn = 'F6AE4A', crit = 'FF5A46',
    bars = { flare, fire, 'D5E6EE', '7A8E9C', 'E03A30' }, net = { flare, fire },
    names = { system = 'Outpost 31', net = 'Radio Is Dead', io = 'Blood Samples', proc = 'Who Is It?', weather = 'Antarctica, First Winter' },
    core = function(i) return 'Dish ' .. i end, title_h = 26,
    title = function(y, name, note, i) text(name, PAD, y + 15.5, 14, 'E4F2F8', 'l', true) if note then text(note, W - PAD, y + 15, 11, '84A0B0', 'r', false, 'Liberation Sans Narrow') end rect(PAD, y + 20, F.INNER, 2, ice) local r = random(i * 17) for k = 0, 24 do local x = PAD + k * 15 + r(0, 8) poly({ x, y + 22, x + 4, y + 22, x + 2, y + 22 + r(1.5, 5) }, ice, 0.85) end end,
    -- petri kaplarındaki örnek
    bar = F.cells(12, function(x, y, h, c, a, i) ring(x + 5, y + h / 2, 4.6, a == 1 and 'E4F2F8' or c, 1, a) if a == 1 then oval(x + 5, y + h / 2 + 0.4, 3.2, 2.7, c) dot(x + 4 + i % 3, y + 4.4, 0.8, 'FFFFFF', 0.8) end end, '4A6474', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '060E18' }, { 1, '1E4664' } }) for k = 0, 2 do F.blob({ 170, 24 + k * 12, 230, 8 + k * 14, 300, 30 + k * 12, 370, 12 + k * 10, 440, 28 + k * 12, 440, 36 + k * 14, 360, 28 + k * 13, 300, 48 + k * 12, 230, 24 + k * 15 }, ({ '2E8E8A', '2A6EA0', '4A5AB0' })[k + 1], 0.35) end F.stars(541, 50, 0, 0, W, 110, 'FFFFFF') F.hills(542, 126, 16, 204, '2A5674', 1, 40) F.hills(543, 164, 6, 204, 'CFE6F0', 1, 70, true)
        rect(300, 128, 92, 36, '182630') poly({ 294, 128, 306, 116, 386, 116, 398, 128 }, 'DCEEF4') for i = 0, 4 do rect(308 + i * 17, 138, 9, 9, i % 2 == 0 and 'FFD88A' or '2A3E4A') end line({ 376, 116, 376, 66 }, '182630', 1.6) for i = 0, 3 do line({ 371 + i, 76 + i * 11, 381 - i, 76 + i * 11 }, '182630', 1.2) end dot(376, 66, 2, 'FF4A3A', second() % 2) poly({ 208, 168, 250, 146, 292, 164, 280, 176, 214, 178 }, '101820') for i = 0, 4 do F.flame(218 + i * 14, 166 - i % 2 * 8, 1 + i % 3 * 0.45) end
        at(300, 196, 0, 1.5, 1.5, function() local c = '0A1218' F.blob({ -11, 0, -13, -26, -7, -36, 7, -36, 13, -26, 11, 0 }, c) for i = 0, 15 do local a = i * math.pi / 8 dot(math.cos(a) * 8, -42 + math.sin(a) * 8.6, 2.8, '4A3A2E') end glow(0, -42, 12, 'FFFFFF', 0.9) dot(0, -42, 6.4, 'F2FCFF') for i = 0, 7 do local a = i * math.pi / 4 line({ math.cos(a) * 6, -42 + math.sin(a) * 6, math.cos(a) * 15, -42 + math.sin(a) * 15 }, 'F2FCFF', 0.9, 0.8) end line({ 11, -30, 21, -40, 23, -52 }, c, 5) end) glow(335, 112, 44, flare, 0.95) dot(335, 114, 3.4, 'FFFFFF') local t = second() for i = 0, 5 do dot(337 + i * 5 + math.sin(t + i) * 3, 106 - i * 9, 4 + i * 2, flare, 0.25) end
        F.veil('0C1C2C', 196, 204, 0.6) F.stamp(PAD - 2, 72, { size = 56, c = 'F2FAFE', c2 = flare, c3 = 'D5E8F0', upper = true, sub = 'Liberation Mono' })
    end, paper = F.fade('152634', '081019'), overlay = function() F.snow(70, 'FFFFFF', 0.8, 0, 204, 544) end,
}
