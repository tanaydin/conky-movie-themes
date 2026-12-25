-- A Silent Voice (2016): köprü üstünde iki genç, koi balıkları, işaret dili, yüzlerdeki X, defter, kiraz ağaçları
local _ENV = F.env()
local sky, pink, teal, navy, koi = '8ED0F0', 'F8B0C4', '4EB8C0', '34486A', 'F0683E'
theme {
    font = 'Quicksand', data = 'Noto Serif CJK JP', radius = 12,
    text = navy, dim = '7E90AC', label = '3A86B4', accent = 'D8486E', warn = 'A86400', crit = 'CC2E3A',
    bars = { '4EA8D8', 'F07A9A', teal, '94A4BC', koi }, net = { teal, 'F07A9A' },
    names = { system = '聲の形  Koe no Katachi', net = '手話  Sign Language', io = '筆談ノート  Notebook', proc = '友達  Friends', weather = '桜  Bridge in Spring' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15.5, 14.5, '3A86B4', 'l', true, 'Noto Serif CJK JP') if note then text(note, W - PAD, y + 15, 10, '7E90AC', 'r') end for i = 0, 3 do ring(PAD + 330, y + 22, 3 + i * 0, 'FFFFFF', 0.1, 0) end rect(PAD, y + 22, F.INNER, 0.9, '4EA8D8', 0.7) for i = 0, 2 do local x = PAD + 60 + i * 120 at(x, y + 22, 0, 1, 0.35, function() ring(0, 0, 13, '4EA8D8', 1.6) ring(0, 0, 7, '4EA8D8', 1.4) end) end end,
    -- suya düşen ses halkaları
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 3.6, w, 4, 2, 'D3E4EE') if ghost > pct then rrect(x, y + 3.6, w * ghost / 100, 4, 2, c, 0.35) end local l = math.max(4, w * pct / 100) rrect(x, y + 3.6, l, 4, 2, c) for i = 1, 3 do ring(x + l, y + 5.6, i * 2.6, c, 1.3, 1.1 - i * 0.28) end dot(x + l, y + 5.6, 1.6, c) end,
    clip = true, header_h = 206,
    header = function()
        grad(0, 0, W, 206, { { 0, '9AD8F4' }, { 0.6, 'FDE9EC' }, { 1, 'D5EEF2' } }) F.cloud(230, 34, 0.9, 'FFFFFF', 0.9) F.cloud(364, 24, 0.8, 'FFFFFF', 0.9) for i, q in ipairs({ { 178, 118, 1.3 }, { 404, 118, 1.5 }, { 372, 116, 1 } }) do F.tree(q[1], q[2], q[3], '8E6A5E', pink) end rect(0, 148, W, 58, '7CCAD8') rect(150, 112, 280, 10, 'C8505A') for i = 0, 13 do rect(164 + i * 20, 90, 3, 24, 'C8505A') end rect(150, 88, 280, 4, 'E0707A') F.blob({ 150, 122, 170, 148, 190, 152, 250, 128, 350, 128, 410, 152, 430, 122 }, 'A83E48', 0.9)
        at(276, 113, 0, 1.6, 1.6, function() F.man(0, 0, 1.02, '3E4A6E', { arm = { 11, -26 } }) dot(0, -37, 5, 'F6D0B0') F.blob({ -6, -37, -7, -43, -2, -46, 3, -45, 7, -42, 5.6, -37, 0, -40 }, '2E2A34') F.man(26, 0, 0.98, 'F2F4F8', { dress = true, arm = { -10, -27 } }) dot(26, -35.6, 5, 'F6D6BC') F.blob({ 19, -24, 19.4, -38, 26, -43, 33, -38, 33, -24, 30, -34, 22, -36 }, 'C88A6E') dot(31, -34, 1.4, 'F078A0') end) local t = second() for i = 0, 2 do at(300, 58, 0, 1, 1, function() ring(0, 0, 8 + (i * 9 + t * 2) % 27, '4EA8D8', 1.4, 0.8 - ((i * 9 + t * 2) % 27) / 36) end) end
        for i, q in ipairs({ { 214, 170 }, { 286, 186 }, { 354, 168 }, { 398, 190 } }) do local x = q[1] + math.sin(t / 5 + i) * 11 at(x, q[2], i % 2 == 0 and 0.2 or -0.15, i % 2 == 0 and -1.3 or 1.3, 1.3, function() F.blob({ -11, 0, -2, -4.4, 10, -2, 12, 0, 10, 2, -2, 4.4 }, i == 3 and 'FFFFFF' or koi) F.blob({ -9, 0, -19, -5, -17, 0, -19, 5 }, i == 3 and 'FFFFFF' or koi, 0.8) oval(2, -1, 3.4, 2, i == 3 and koi or 'FFFFFF') end) at(x, q[2], 0, 1, 0.3, function() ring(0, 0, 25, 'FFFFFF', 1.6, 0.7) end) end
        local r = random(1001) for i = 1, 26 do local x, y = (r(0, W) + t * 0.7) % W, (r(0, 200) + t * r(1, 3)) % 200 oval(x, y, 2.6, 1.5, 'F890AC', 0.9, t / 4 + i) end F.veil('BEE6F4', 184, 148, 0.7)
        F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'D8486E', c3 = navy, sub = 'Quicksand' }) for i = 0, 3 do local x = 34 + i * 32 dot(x, 172, 12, 'F6D6BC') F.blob({ x - 13, 172, x - 12, 160, x, 156, x + 12, 160, x + 13, 172, x + 5, 165, x - 5, 165 }, ({ '4A3A3A', '8E5E3E', '2E2A34', 'C88A6E' })[i + 1]) line({ x - 8, 164, x + 8, 182 }, '4EA8D8', 3) line({ x + 8, 164, x - 8, 182 }, '4EA8D8', 3) end
    end, paper = F.fade('F7FBFD', 'E3EFF5'),
}
