-- Oldboy (2003): mor desenli duvar kâğıdı, çekiç, koridor; 15 yılın çentikleri
local _ENV = F.env()
local violet, green, red, bone = hex('8E5AA8'), hex('7FA08A'), hex('D22F3A'), hex('EDE4DC')
theme {
    font = 'Noto Serif CJK KR', data = 'Lato', radius = 2,
    text = bone, dim = hex('A893AE'), label = hex('D0A8E0'), accent = hex('FF7A80'), warn = hex('F0A850'), crit = hex('FF5A5A'),
    bars = { hex('B080CC'), green, red, hex('A08A92'), hex('E8764A') }, net = { green, red },
    names = { system = '감옥  Room 7.5', net = '전화  Who Is This?', io = '군만두  Fried Dumplings', proc = '복도  The Corridor', weather = '눈  Snow and Hypnosis' },
    core = function(i) return 'Year ' .. i end, title_h = 27,
    title = function(y, name, note) rect(PAD - 6, y + 1, W - 2 * PAD + 12, 20, hex('4A2A5A')) rect(PAD - 6, y + 1, 3, 20, red) text(name, PAD + 4, y + 16, 14, bone, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, hex('D0BCD6'), 'r', false, 'Lato') end end, note = hex('D0BCD6'),
    -- çekiç, vurduğu yere kadar
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2, x + math.max(8, w * pct / 100) for i = 0, w // 6 do rect(x + i * 6, cy - 0.4, 3, 0.8, hex('A893AE'), 0.5) end if ghost > pct then rect(x, cy - 1.5, w * ghost / 100, 3, c, 0.35) end rrect(x, cy - 1.7, ex - x - 3, 3.4, 1.4, c) rrect(ex - 6, y - 0.5, 5.4, h - 1.5, 1.2, bone) F.flow({ ex - 5, y + h - 2.5, ex - 4, y + h, ex - 7, y + h + 1 }, bone, 1.8)
    end,
    clip = true, header_h = 200,
    header = function()
        rect(0, 0, W, 200, hex('5A3470')) for row = 0, 6 do for i = 0, 9 do local x, y = i * 46 + row % 2 * 23, row * 34 at(x, y, 0, 1, 1, function() for k = 0, 3 do at(0, 0, k * math.pi / 2 + 0.785, 1, 1, function() F.blob({ 0, 0, 7, -7, 0, -17, -7, -7 }, k % 2 == 0 and hex('7E4E98') or hex('6A4080')) end) end dot(0, 0, 3, red, 0.7) end) end end
        rect(0, 168, W, 32, hex('2A1A30')) rect(0, 164, W, 5, hex('3A2444')) poly({ 218, 24, 402, 24, 402, 164, 218, 164 }, hex('1A1420')) poly({ 218, 24, 402, 24, 356, 62, 264, 62 }, hex('3E5A4E')) poly({ 218, 164, 402, 164, 356, 124, 264, 124 }, hex('2C3E36')) poly({ 218, 24, 264, 62, 264, 124, 218, 164 }, hex('55705E')) poly({ 402, 24, 356, 62, 356, 124, 402, 164 }, hex('4A6454')) rect(264, 62, 92, 62, hex('7FA08A')) glow(310, 88, 80, hex('E8F2C8'), 0.6)
        for i, q in ipairs({ { 288, 128, 0.85 }, { 300, 130, 0.95 }, { 326, 129, 0.9 }, { 340, 128, 0.85 }, { 314, 126, 0.8 } }) do F.man(q[1], q[2], q[3], hex('16201C')) line({ q[1] + 5, q[2] - 24, q[1] + 9, q[2] - 48 }, hex('16201C'), 1.4) end F.man(252, 160, 1.7, hex('0E0A10'), { coat = true, arm = { 16, -20 } }) F.star(252, 98, 11, hex('0E0A10'), 1, 13, 0.7) at(281, 124, 0.7, 1, 1, function() rect(-2, -4, 4, 24, hex('B98A5A')) rrect(-9, -10, 18, 8, 2, hex('D5D9DC')) end)
        F.frame(218, 24, 184, 140, 0, hex('120A16'), 5) rect(0, 0, 176, 146, hex('2A1A30'), 0.72) F.stamp(PAD - 3, 66, { size = 50, c = bone, c2 = hex('FF8A8A'), c3 = hex('E0D0E0'), sub = 'Lato' }) for i = 0, 14 do local gx = PAD + i // 5 * 32 local k = i % 5 if k < 4 then line({ gx + k * 6, 176, gx + k * 6 + 1, 192 }, bone, 1.8) else line({ gx - 2, 190, gx + 22, 178 }, red, 1.8) end end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2E1C38') }, { 1, hex('150D1A') } }) for row = 0, h // 60 do for i = 0, 5 do F.star(i * 84 + row % 2 * 42, 210 + row * 60, 15, violet, 0.06, 4, 0.35, 0.785) end end end,
}
