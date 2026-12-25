-- How to Train Your Dragon (2010): kara ejderha ve binicisi, bulutlar üstü, Viking köyü, kalkan, kuyruk yüzgeci
local _ENV = F.env()
local night, org, teal, green = '14161C', 'F08A3A', '3E9AB0', 'A8E04A'
local function drake(x, y, s, f, c) at(x, y, 0, s, s, function() for _, d in ipairs({ -1, 1 }) do F.blob({ d * 4, -4, d * 26, -26 - f, d * 62, -24 - f, d * 86, -4 + f, d * 62, -6 + f * 0.5, d * 46, 7, d * 32, 1, d * 18, 12 }, c) for k = 0, 2 do line({ d * 14, -10, d * (44 + k * 14), -14 - f * 0.5 + k * 6 }, '2E323C', 1.2) end end F.blob({ -9, 6, -10, -12, 0, -20, 10, -12, 9, 6, 0, 16 }, c) F.flow({ 0, 10, 4, 26, 14, 36, 26, 38 }, c, 5) F.blob({ 24, 38, 36, 28, 40, 38, 30, 42 }, c) F.blob({ 24, 38, 34, 46, 28, 52, 20, 44 }, 'D8402E') F.blob({ -13, -18, -11, -31, 0, -34, 11, -31, 13, -18, 0, -11 }, c) poly({ -9, -30, -14, -42, -4, -33 }, c) poly({ 9, -30, 14, -42, 4, -33 }, c) for _, e in ipairs({ -6, 6 }) do oval(e, -22, 3.4, 3, green) oval(e, -22, 0.9, 2.4, night) end end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 10,
    text = 'F0F4F2', dim = '94AAB4', label = 'FFBE7A', accent = 'BEF06A', warn = 'FFAC42', crit = 'FF7058',
    bars = { org, '5AB8D0', green, '8E9CA6', 'E8553A' }, net = { '5AB8D0', org },
    names = { system = 'Isle of Berk', net = 'Dragon Riders', io = 'Bork’s Manual', proc = 'Dragon Training', weather = 'Above the Clouds' }, title_h = 27,
    title = F.icon_title(function(x, y) dot(x, y, 8.4, '8E5E36') dot(x, y, 6.6, org) line({ x - 6, y, x + 6, y }, '8E5E36', 1.8) line({ x, y - 6, x, y + 6 }, '8E5E36', 1.8) dot(x, y, 2.6, 'D5DADC') end, 'F0F4F2', { size = 16, dx = 25, rule = '3E5E70' }),
    -- ejderha sırt dikenleri
    bar = F.cells(8, function(x, y, h, c, a) F.blob({ x, y + h, x + 1.4, y + 5, x + 6, y - 0.6, x + 5.6, y + 5, x + 7.4, y + h }, c, a) end, '30424E'),
    clip = true, header_h = 204,
    header = function()
        local t = second() grad(0, 0, W, 204, { { 0, '2E6E94' }, { 0.6, 'F0A86A' }, { 1, 'FFE2AA' } }) dot(258, 128, 23, 'FFF6D8') glow(258, 128, 90, 'FFEFB8', 0.8) F.blob({ 346, 210, 354, 160, 364, 134, 384, 128, 404, 140, 430, 134, 430, 210 }, '2E4A58') for i, q in ipairs({ { 362, 158 }, { 390, 148 }, { 404, 166 } }) do poly({ q[1] - 13, q[2], q[1], q[2] - 17, q[1] + 13, q[2] }, '5E3A28') rect(q[1] - 9, q[2], 18, 10, '7A4E34') rect(q[1] - 2, q[2] + 3, 4, 7, 'FFD88A') line({ q[1] - 12, q[2] + 1, q[1] - 17, q[2] - 6 }, '5E3A28', 2) line({ q[1] + 12, q[2] + 1, q[1] + 17, q[2] - 6 }, '5E3A28', 2) end
        for i, q in ipairs({ { 190, 186, 1.2 }, { 270, 196, 1.5 }, { 350, 200, 1.4 }, { 90, 196, 1.6 }, { 408, 196, 1.2 } }) do F.cloud(q[1] + math.sin(t / 9 + i) * 5, q[2], q[3], 'FFF6E8', 0.92) end for i, q in ipairs({ { 214, 40 }, { 236, 54 } }) do drake(q[1], q[2], 0.17, math.sin(t + i) * 9, '7A3A2E') end
        at(318, 78, -0.16, 1, 1, function() drake(0, 0, 1.12, math.sin(t * 1.4) * 9, night) at(0, -18, 0, 1, 1, function() F.blob({ -7, 8, -7, -8, 0, -12, 7, -8, 7, 8 }, '4E7A4A') dot(0, -17, 5.4, 'F2C8A0') F.blob({ -6.4, -15, -6, -24, 1, -26, 7, -21, 6, -16, 0, -20 }, '7A4426') line({ -6, -5, -13, 3 }, '7A4E34', 3) line({ 6, -5, 13, 3 }, '7A4E34', 3) end) end)
        F.stamp(PAD - 2, 72, { size = 60, c = 'FFFFFF', c2 = 'FFE08A', c3 = 'F6F8F4' })
    end, paper = F.fade('24343E', '10191F'),
}
