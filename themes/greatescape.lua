-- The Great Escape (1963): dikenli tel üstünden motosiklet, tünel kesiti, gözetleme kulesi, beyzbol topu
local _ENV = F.env()
local olive, dirt, blk = '7E8A4E', '7A5636', '221C14'
theme {
    font = 'League Spartan', data = 'Lato', radius = 3,
    text = 'F4EEDA', dim = 'AEA88C', label = 'E3CE7E', accent = 'FFE494', warn = 'EDA646', crit = 'F06E52',
    bars = { 'B8C46A', 'E0A450', '9CB8C4', '908A72', 'DC6E42' }, net = { '9CB8C4', 'E0A450' },
    names = { system = 'Stalag Luft III', net = 'Pebble Signals', io = 'Forged Papers', proc = 'Tom, Dick and Harry', weather = 'The Swiss Border' },
    core = function(i) return ({ 'Tom', 'Dick', 'Harry', 'Cooler' })[i] or 'Hut ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15.5, 15.5, 'E3CE7E', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'AEA88C', 'r', false, 'Lato') end for k = 0, 1 do F.flow({ PAD, y + 21 + k * 2.4, PAD + 95, y + 23.4 - k * 2.4, PAD + 190, y + 21 + k * 2.4, PAD + 285, y + 23.4 - k * 2.4, W - PAD, y + 21 + k * 2.4 }, 'AEA88C', 0.9) end for i = 0, 9 do local x = PAD + 20 + i * 38 line({ x - 3, y + 19, x + 3, y + 25.4 }, 'E3CE7E', 1) line({ x + 3, y + 19, x - 3, y + 25.4 }, 'E3CE7E', 1) end end,
    -- kazılan tünel, içinde vagon
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 0.6, w, h - 0.6, 2, '5A4630') if ghost > pct then rrect(x, y + 0.6, w * ghost / 100, h - 0.6, 2, c, 0.3) end local l = math.max(9, w * pct / 100) rrect(x, y + 0.6, l, h - 0.6, 2, '1A140E') for i = 0, l // 12 do if i * 12 + 2 < l then rect(x + i * 12, y + 0.6, 1.8, h - 0.6, 'C8A06A') end end rect(x, y + h - 1.4, l, 1.2, 'C8A06A') rect(x, y + 0.6, l, 1.4, 'C8A06A') rrect(x + l - 11, y + 4, 9, 4, 1, c) dot(x + l - 9, y + 9, 1.2, c) dot(x + l - 4, y + 9, 1.2, c) end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '8EC0D4' }, { 1, 'F2ECC4' } }) F.hills(681, 96, 26, 204, 'A3B8A8', 1, 46) F.hills(682, 134, 7, 204, 'A8B86A', 1, 60, true) rect(0, 156, W, 48, dirt) F.blob({ -10, 162, -10, 150, 200, 148, 430, 152, 430, 162 }, olive)
        for i = 0, 6 do local x = 182 + i * 38 line({ x, 154, x, 116 }, blk, 3) if i < 6 then for k = 0, 2 do line({ x, 122 + k * 10, x + 38, 122 + k * 10 }, blk, 0.9) for q = 0, 2 do local X = x + 8 + q * 12 line({ X - 2, 120 + k * 10, X + 2, 124 + k * 10 }, blk, 0.9) line({ X + 2, 120 + k * 10, X - 2, 124 + k * 10 }, blk, 0.9) end end end end
        for _, q in ipairs({ -9, 9 }) do line({ 400 + q * 1.4, 154, 400 + q * 0.7, 74 }, '4E3E2A', 3) end line({ 388, 140, 409, 100 }, '4E3E2A', 1.6) rect(384, 52, 32, 22, '6A5438') rect(388, 56, 24, 9, blk) poly({ 379, 52, 400, 38, 421, 52 }, '4E3E2A')
        local s = math.sin(second() * 0.8) * 2 at(290, 92 + s, -0.32, 1.25, 1.25, function() local c = blk for _, x in ipairs({ -22, 24 }) do ring(x, 0, 11, c, 3.4) for k = 0, 2 do local a = k * 1.05 + second() line({ x - math.cos(a) * 9, -math.sin(a) * 9, x + math.cos(a) * 9, math.sin(a) * 9 }, c, 0.7) end end F.blob({ -24, -8, -14, -15, 10, -17, 16, -10, 6, 0, -12, 2 }, '5E6A3A') line({ 24, 0, 14, -24, 9, -25 }, c, 2.6) line({ -8, -16, 4, -8, 0, 2 }, 'C8B48A', 5) F.blob({ -16, -16, -10, -36, -2, -40, 4, -35, -4, -14 }, '4A6A8A') line({ 0, -35, 10, -29, 12, -24 }, '4A6A8A', 3.6) dot(5, -44, 5.4, 'E8BC94') F.blob({ -1, -44, 0, -50, 8, -51, 10, -46, 4, -47 }, 'D8B060') line({ -24, 6, -44, 4 }, 'FFFFFF', 1.2, 0.6) line({ -26, 10, -52, 11 }, 'FFFFFF', 1.2, 0.6) end)
        rrect(0, 174, 392, 20, 5, '1A140E') for i = 0, 19 do rect(6 + i * 20, 174, 2.4, 20, 'C8A06A') end rect(0, 174, 392, 2.4, 'C8A06A') rect(0, 191, 392, 2.4, 'C8A06A') local x = 40 + second() * 5 at(x, 191, 0, 1, 1, function() rrect(-16, -6, 32, 4, 1, 'C8A06A') dot(-10, -1, 2, 'D5D9DC') dot(10, -1, 2, 'D5D9DC') oval(-1, -9, 13, 3, 'B8BE8A') dot(13, -10, 3, 'E8BC94') end) glow(x + 26, 182, 18, 'FFE08A', 0.7)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = '8E3A14', c3 = '2A2418' }) dot(150, 134, 11, 'FBF6EA') ring(141, 134, 9, 'C83A2E', 1.3, 1, -0.8, 0.8) ring(159, 134, 9, 'C83A2E', 1.3, 1, 2.35, 3.93)
    end, paper = F.fade('363524', '181710'),
}
