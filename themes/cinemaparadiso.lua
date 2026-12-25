-- Cinema Paradiso (1988): projektör ışığı, köy meydanındaki sinema, film şeridi
local _ENV = F.env()
local cream, red, gold = hex('FBE9C6'), hex('A8322A'), hex('EDB95A')
theme {
    font = 'P052', data = 'Lato',
    text = cream, dim = hex('BC9C7C'), label = gold, accent = hex('FFD88A'), warn = hex('F29B45'), crit = hex('FF7260'),
    bars = { gold, hex('8FB5A8'), hex('D07A58'), hex('B89AB0'), hex('E56A50') }, net = { hex('8FB5A8'), gold },
    names = { system = 'Projection Booth', net = 'Reels by Bicycle', io = 'The Censored Kisses', proc = 'Tonight’s Audience', weather = 'Open-Air Screening' },
    core = function(i) return 'Reel ' .. i end,
    title_h = 26, title = function(y, name, note) text(name, PAD, y + 16, 16, gold, 'l', true, nil, true) if note then text(note, W - PAD, y + 16, 10.5, hex('BC9C7C'), 'r', false, 'Lato') end for i = 0, 47 do rect(PAD + i * 7.95, y + 21, 4.6, 2.4, red) end end,
    -- 35 mm film şeridi
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y, w, h, hex('0F0805')) if ghost > pct then rect(x, y + 2.6, w * ghost / 100, h - 5.2, c, 0.35) end rect(x, y + 2.6, w * pct / 100, h - 5.2, c)
        for i = 0, w // 5 do rect(x + i * 5 + 1, y + 0.6, 2.2, 1.2, cream, 0.55) rect(x + i * 5 + 1, y + h - 1.8, 2.2, 1.2, cream, 0.55) end for i = 1, w // 15 do rect(x + i * 15, y + 2.6, 1, h - 5.2, hex('0F0805')) end
    end,
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('142040') }, { 1, hex('5A3E58') } }) F.stars(19, 40, 0, 0, W, 80, cream) rect(0, 160, W, 32, hex('3A241C'))
        rect(196, 56, 156, 108, hex('D9B98A')) poly({ 188, 58, 274, 26, 360, 58 }, hex('C49E6E')) rect(188, 56, 172, 6, hex('9A7448')) for _, x in ipairs({ 204, 236, 304, 336 }) do rect(x, 62, 8, 100, hex('EBD2A4')) end
        rrect(214, 74, 120, 20, 3, red) text('PARADISO', 274, 89.5, 15, second() % 5 == 0 and gold or cream, 'c', true) for i = 0, 14 do dot(216 + i * 8.3, 98, 1.8, (i + second()) % 2 == 0 and hex('FFF2B0') or hex('8A5A2A')) end glow(274, 88, 80, gold, 0.3)
        rect(256, 122, 36, 42, hex('4A2418')) rect(273, 122, 2, 42, cream) rect(220, 112, 26, 34, hex('2E5A6A')) rect(302, 112, 26, 34, hex('6A2E3A')) rect(222, 114, 22, 20, gold, 0.7) rect(304, 114, 22, 20, hex('D98AA0'), 0.7)
        for i, x in ipairs({ 214, 228, 298, 316, 330, 262 }) do F.man(x, 176 + i % 2 * 5, 0.62, hex('1A0E0C'), { dress = i % 3 == 0, hat = i % 3 == 1 }) end
        poly({ 384, 62, 188, 0, 60, 0, 384, 68 }, hex('FFF2C8'), 0.12) rrect(380, 54, 34, 22, 3, hex('2A1A14')) ring(388, 46, 9, hex('2A1A14'), 3.4) ring(407, 48, 8, hex('2A1A14'), 3.2) line({ 396, 76, 390, 164 }, hex('2A1A14'), 3) line({ 400, 76, 408, 164 }, hex('2A1A14'), 3) glow(380, 65, 14, hex('FFF6D8'), 1)
        F.stamp(PAD - 2, 72, { size = 58, c = cream, c2 = gold, c3 = hex('E9D3B0'), sub = 'P052', tail = ', reel 2 of 3' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A1E18') }, { 1, hex('1C0E0B') } }) for _, x in ipairs({ 3, W - 9 }) do for y = 200, h, 13 do rrect(x, y, 6, 7, 1.5, cream, 0.14) end end end,
}
