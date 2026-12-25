-- American History X (1998): siyah beyaz geçmiş, renkli şimdi; dalgalar ve basketbol sahası
local _ENV = F.env()
local white, grey, sea = hex('F0F0EE'), hex('A2A2A0'), hex('4FA3B8')
theme {
    font = 'League Spartan', data = 'Lato', radius = 0,
    text = white, dim = grey, label = hex('DADAD8'), accent = hex('F0B45A'), warn = hex('F0A04A'), crit = hex('F2685A'),
    bars = { white, sea, hex('C4C4C2'), hex('8E8E8C'), hex('F0B45A') }, net = { sea, white },
    names = { system = 'Before / After', net = 'Letters Home', io = 'The Essay', proc = 'Venice Beach', weather = 'Shoreline' },
    title_h = 25, title = function(y, name, note) rect(PAD - 6, y + 1, 5, 19, hex('F0B45A')) text(name, PAD + 6, y + 16, 15, white, 'l', true) if note then text(note, W - PAD, y + 15, 10.5, grey, 'r', false, 'Lato') end end,
    -- solda gri, ilerledikçe renge dönen şerit
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + 1, w, h - 2, hex('363638')) if ghost > pct then rect(x, y + 1, w * ghost / 100, h - 2, c, 0.35) end
        grad(x, y + 1, math.max(0.5, w * pct / 100), h - 2, { { 0, hex('77777A') }, { 1, c } }, true) for i = 1, 3 do rect(x + w * i / 4, y + 1, 1, h - 2, hex('161618')) end
    end,
    clip = true, header_h = 188,
    header = function()
        grad(0, 0, 210, 188, { { 0, hex('5A5A5C') }, { 1, hex('BEBEBC') } }) grad(210, 0, 210, 188, { { 0, hex('3F8FB0') }, { 0.6, hex('F2C58A') }, { 1, hex('E8925A') } })
        dot(210, 78, 0.1, white) clip(210, 0, 210, 130, function() dot(330, 112, 30, hex('FFF0C0')) end)
        clip(0, 0, 210, 188, function() rect(0, 118, 210, 70, hex('4A4A4C')) end) clip(210, 0, 210, 188, function() rect(210, 118, 210, 70, sea) end)
        for i = 0, 4 do local p, t = {}, second() * 0.3 for k = 0, 14 do p[#p + 1], p[#p + 2] = k * 30, 126 + i * 13 + math.sin(k * 1.1 + i + t) * 3 end clip(0, 0, 210, 188, function() F.flow(p, hex('D8D8D6'), 1.4, 0.7) end) clip(210, 0, 210, 188, function() F.flow(p, hex('E6F6F8'), 1.4, 0.8) end) end
        rect(372, 30, 5, 130, hex('2A2A2E')) rect(330, 24, 48, 34, hex('F0F0EE')) frame(330, 24, 48, 34, 0, hex('2A2A2E'), 2) frame(340, 38, 20, 14, 0, hex('D8583A'), 1.6) oval(346, 60, 13, 3, hex('D8583A')) for i = -3, 3 do line({ 346 + i * 4, 61, 346 + i * 2.6, 78 }, white, 0.9) end
        dot(300, 40, 10, hex('E07A2E')) F.flow({ 290, 40, 300, 38, 310, 40 }, hex('3A1E10'), 1) F.flow({ 300, 30, 298, 40, 300, 50 }, hex('3A1E10'), 1)
        rect(0, 158, W, 30, hex('19191B')) F.man(264, 172, 1.15, hex('19191B')) F.man(238, 172, 0.92, hex('19191B'))
        text(clock(), PAD - 2, 72, 60, hex('121214'), 'l', true) text(date('%A'), PAD, 96, 18, white, 'l', true) text(date('%d %B %Y'), PAD, 113, 13.5, hex('121214'), 'l', true) text(up(), PAD, 178, 12, grey, 'l', false, 'Lato')
    end,
    paper = function(h) rect(0, 0, W, h, hex('19191B')) end,
}
