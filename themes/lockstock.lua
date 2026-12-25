-- Lock, Stock and Two Smoking Barrels (1998): dumanlı çifte, iskambil kareleri, sarı-sepya Londra, pub tabelası
local _ENV = F.env()
local olive, sepia, blk, red = 'B8A24A', 'D8BE7A', '17130C', 'D8402A'
theme {
    font = 'Liberation Sans Narrow', data = 'Liberation Mono', upper = true, radius = 1,
    text = 'F2E6C2', dim = 'A3946A', label = 'E3C66A', accent = 'FFE48A', warn = 'F0A23A', crit = 'F0603E',
    bars = { 'D8B64A', red, 'A8B49A', '8E8262', 'E0803A' }, net = { 'A8B49A', red },
    names = { system = 'The Set-Up', net = 'Barry the Baptist', io = 'Antique Shotguns', proc = 'Three-Card Brag', weather = 'East End Grey' },
    core = function(i) return ({ 'Lock', 'Stock', 'Barrel', 'Smoke' })[i] or 'Core ' .. i end, title_h = 26,
    title = F.tag_title('E3C66A', blk, { size = 15, r = 0, note = 'A3946A' }),
    -- çifte namlu, ucunda duman
    bar = function(x, y, w, h, pct, c, ghost) for k = 0, 1 do rrect(x, y + 1 + k * 5, w, 4, 1.6, '4A4028') if ghost > pct then rrect(x, y + 1 + k * 5, w * ghost / 100, 4, 1.6, c, 0.35) end rrect(x, y + 1 + k * 5, math.max(4, w * pct / 100), 4, 1.6, c) end local X, t = x + w * pct / 100, second() for i = 0, 2 do dot(X + 4 + i * 4.4, y + 5 - (i + t) % 3, 1.7 + i * 0.6, 'F2E6C2', 0.55 - i * 0.15) end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '6E6434' }, { 1, 'D8C27A' } }) F.city(721, 170, 40, 90, '8E8048', 'E9DC9E', 22, 40) for i = 0, 1 do local x = 366 + i * 28 rect(x, 60, 7, 110, '6A5E32') end rect(0, 168, W, 34, '4A4224') for i = 0, 3 do local x = 188 + i * 58 at(x, 40 + i % 2 * 10, -0.18 + i * 0.12, 1, 1, function() rrect(-18, -26, 36, 52, 3, 'F6EED2') local s, c = ({ '♠', '♥', '♣', '♦' })[i + 1], i % 2 == 0 and blk or red text(({ 'A', '7', 'K', '3' })[i + 1], -13, -12, 13, c, 'l', true) text(s, 0, 13, 27, c, 'c', false, 'DejaVu Sans') end) end
        at(298, 150, -0.12, 1, 1, function() F.blob({ -118, 24, -122, 0, -96, -6, -66, -12, -44, -11, -46, 1, -66, 4, -92, 24 }, '6E3E1E') rrect(-60, -15, 40, 17, 3, 'A8A89E') for i = 0, 2 do F.flow({ -52 + i * 10, -4, -48 + i * 10, -11, -44 + i * 10, -4 }, blk, 0.9) end rrect(-22, -15, 134, 7.6, 2, blk) rrect(-22, -7, 134, 7.6, 2, '2E2A1E') F.blob({ -18, 1, 22, 1, 26, 5, -14, 8 }, '6E3E1E') ring(-38, 6, 6, blk, 2) dot(112, -11, 3, '000000') dot(112, -3, 3, '000000') end)
        local t = second() for i = 0, 9 do local k = ((i * 6 + t * 3) % 60) / 60 dot(410 + math.sin(i + t / 5) * 9 - k * 26, 128 - k * 124, 6 + k * 20, 'F6EED2', 0.5 * (1 - k)) end F.veil('8E8248', 176, 168, 0.85)
        F.stamp(PAD - 2, 72, { size = 64, c = blk, c2 = '8E2A16', c3 = '2A2414', upper = true, sub = 'Liberation Mono' }) for i = 0, 5 do rrect(PAD + i * 13, 178, 9, 15, 1.4, red) rect(PAD + i * 13, 189, 9, 5, 'E3C66A') end
    end, paper = F.fade('332C18', '16120A'),
}
