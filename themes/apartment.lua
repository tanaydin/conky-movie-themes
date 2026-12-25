-- The Apartment (1960): sonsuz masa sıraları, tek ışıklı daire, anahtar, iskambil
local _ENV = F.env()
theme {
    font = 'URW Gothic', data = 'Lato', radius = 4,
    text = 'EFEDE6', dim = 'A3A29C', label = 'E9D9A8', accent = 'F4DE96', warn = 'E8AE5A', crit = 'EE7A64',
    bars = { 'E9D9A8', 'C9CCCB', 'A9B4B8', '8E9294', 'D89A6A' }, net = { 'C9CCCB', 'E9D9A8' },
    names = { system = '19th Floor', net = 'Switchboard', io = 'Key Under the Mat', proc = 'Consolidated Life', weather = 'Central Park West' },
    core = function(i) return 'Desk ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) ring(x - 3, y, 3.6, 'E9D9A8', 1.8) rect(x, y - 0.8, 10, 1.8, 'E9D9A8') rect(x + 5, y, 1.6, 4, 'E9D9A8') rect(x + 8, y, 1.6, 4, 'E9D9A8') end, 'EFEDE6', { rule = '77766F', dx = 25 }),
    -- pencere pencere apartman
    bar = F.cells(9, function(x, y, h, c, a, i) rect(x, y + 0.5, 7, h - 1, c, a) rect(x + 3.1, y + 0.5, 0.8, h - 1, '1C1C1B', 0.7) rect(x, y + 5, 7, 0.8, '1C1C1B', 0.7) end, '45443F'),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, 'D9D7CF' }, { 1, '9A9992' } }) local vx, vy = 300, 58
        for i = -9, 9 do line({ vx + i * 9, vy, vx + i * 46, -20 }, 'B9B7AE', 1) end for i = 0, 7 do local k = (i / 7) ^ 2 rect(170, 50 - k * 60, 260, 3 + k * 8, 'F8F6EC') end   -- tavan ışıkları
        for r_ = 0, 6 do local k = (r_ / 6) ^ 1.7 local y, s = 70 + k * 112, 0.22 + k * 0.95 for c_ = -6, 6 do local x = vx + c_ * 62 * s if x > 150 - k * 20 then at(x, y, 0, s, s, function() rect(-22, -14, 44, 4, '4A4943') rect(-20, -10, 5, 16, '5E5D56') rect(15, -10, 5, 16, '5E5D56') rrect(-7, -24, 14, 10, 2, '33322E') dot(0, -31, 5.6, '2A2926') F.blob({ -10, -14, -8, -26, 8, -26, 10, -14 }, '2A2926') end) end end end
        glow(300, 134, 40, 'FFF2C0', 0.7) F.veil('CFCDC4', 200, 200, 0.96)
        F.stamp(PAD - 2, 72, { size = 58, c = '262522', c2 = '7A4A1E', c3 = '33322E', bold = false }) for i, q in ipairs({ { 30, -0.2, '♠' }, { 48, 0, '♥' }, { 66, 0.2, '♣' } }) do at(q[1], 176, q[2], 1, 1, function() rrect(-9, -14, 18, 27, 2, 'FBF9F2') text(q[3], 0, 5, 13, i == 2 and 'B83A2E' or '262522', 'c', false, 'DejaVu Sans') end) end
    end,
    paper = F.fade('2F2E2B', '181817'),
}
