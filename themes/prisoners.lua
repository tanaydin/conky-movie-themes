-- Prisoners (2013): yağmurlu cam, labirent, kırmızı düdük, karavan, çıplak ağaçlar
local _ENV = F.env()
local rain, red, blk = '9AB4C0', 'D8382E', '0E1316'
theme {
    font = 'Lato', data = 'Lato', radius = 3,
    text = 'E2EAEC', dim = '8798A0', label = 'AEC4CC', accent = 'F0D8A8', warn = 'E2A252', crit = 'EE6450',
    bars = { '8AACBA', red, 'D0BE94', '78868C', 'DA7642' }, net = { '8AACBA', 'D0BE94' },
    names = { system = 'Conyers, Pennsylvania', net = 'Tip Line', io = 'Snake Boxes', proc = 'The Search Party', weather = 'Thanksgiving Sleet' }, title_h = 27,
    title = F.icon_title(function(x, y) local p = { -7, 7, -7, -7, 7, -7, 7, 7, -3, 7, -3, -3, 3, -3, 3, 3, 0, 3 } local q = {} for i, v in ipairs(p) do q[i] = (i % 2 == 1 and x or y) + v end line(q, 'F0D8A8', 1.6) end, 'E2EAEC', { size = 16, dx = 25, rule = '4A5A62' }),
    -- camdan süzülen damla izi
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 5, w, 1.4, '3E4C54') if ghost > pct then rect(x, y + 4.6, w * ghost / 100, 2.2, c, 0.4) end local l = w * pct / 100 poly({ x, y + 5, x + l, y + 2.6, x + l, y + 8.8, x, y + 6.4 }, c, 0.85) oval(x + l, y + 5.7, 5, 4.2, c) dot(x + l + 1.4, y + 4, 1.2, 'FFFFFF', 0.8) for i = 1, l // 24 do dot(x + i * 24 - 8, y + 5.7 + (i % 2 == 0 and -3.6 or 3.6), 1.1, c) end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '2A363E' }, { 1, '7E8E92' } }) local r = random(561) for l = 0, 1 do for i = 0, 10 do local x, c = 172 + i * 26 + r(-8, 8), l == 0 and '56656C' or '1E282E' if l == 0 or i % 3 == 0 then line({ x, 170, x + r(-3, 3), r(12, 50) }, c, 2 + l * 2.4) for k = 0, 4 do local y = 50 + k * 20 + r(0, 10) line({ x, y, x + r(-24, 24), y - r(12, 26) }, c, 1 + l * 0.6) end end end end
        F.house(196, 166, 58, 32, '3E4A50', '1E282E', 'F0D08A') rect(0, 164, W, 38, '2A3236') for i = 0, 8 do oval(190 + i * 28, 176 + i * 9 % 22, 24, 2.4, 'A9BCC2', 0.35) end at(328, 178, 0, 1.25, 1.25, function() rrect(-46, -40, 92, 34, 5, 'C9C4AC') rrect(26, -46, 0.1, 0.1, 0, blk) rect(-46, -20, 92, 5, 'A86A3A') for i = 0, 2 do rrect(-38 + i * 22, -34, 16, 10, 2, i == 1 and 'F0D08A' or '2A3236') end poly({ 28, -36, 44, -36, 46, -23, 28, -23 }, '4E6068') for _, x in ipairs({ -26, 28 }) do dot(x, -5, 7, blk) dot(x, -5, 3, '8798A0') end glow(-48, -13, 16, red, 0.9) dot(-46, -13, 2, 'FF6A58') end)
        F.rain(80, 'D5E4EA', 0.4, 0, 202, 0.3) local t = second() for i = 1, 26 do local x, y = r(176, 416), (r(0, 200) + (i % 4 == 0 and t * 5 or 0)) % 200 local s = r(1.4, 3.6) oval(x, y, s, s * 1.25, 'D5E4EA', 0.45) dot(x - s * 0.3, y - s * 0.4, s * 0.3, 'FFFFFF', 0.8) end
        F.veil('323F47', 200, 164, 0.75) F.stamp(PAD - 2, 72, { size = 60, c = 'EEF4F5', c2 = 'F0D8A8', c3 = 'DCE6E8' }) at(56, 172, -0.25, 1.25, 1.25, function() rrect(-4, -9, 32, 9, 2, red) dot(-4, 0, 11, red) dot(-4, 0, 5, 'A82018') rect(5, -9, 7, 4, blk) dot(-4, 0, 2.4, blk) F.flow({ -14, 4, -24, 10, -28, 22 }, 'D0BE94', 1.4) end)
    end, paper = F.fade('263036', '0F1518'),
}
