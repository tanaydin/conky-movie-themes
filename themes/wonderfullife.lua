-- It's a Wonderful Life (1946): karlı kasaba gecesi, köprü, çan ve ışıklı ağaç
local _ENV = F.env()
local cream, gold, red, green = hex('FFF6E2'), hex('F6C95C'), hex('E0483E'), hex('3FA066')
theme {
    font = 'P052', data = 'Lato', radius = 12,
    text = cream, dim = hex('A8B8D0'), label = gold, accent = gold, warn = hex('FFA84A'), crit = hex('FF7A6E'),
    bars = { red, green, gold, hex('7FB2E8'), hex('F08A4A') }, net = { green, red },
    names = { system = 'Building and Loan', net = 'Everyone in Town', io = 'Home Savings', proc = 'Friends and Neighbors', weather = 'Will It Snow?' },
    title_h = 25,
    title = function(y, name, note)
        text(name, PAD, y + 15, 16, gold, 'l', true, nil, true)
        if note then text(note, W - PAD, y + 15, 10.5, hex('A8B8D0'), 'r', false, 'Lato') end
        -- renkli ampul dizisi
        local C = { red, gold, green, hex('7FB2E8') }
        line({ PAD, y + 21, W - PAD, y + 21 }, hex('274A3A'), 1.4)
        for i = 0, 19 do local on = (i + second()) % 4 ~= 0 dot(PAD + i * 20, y + 21.5, 2.3, C[i % 4 + 1], on and 1 or 0.4) if on then glow(PAD + i * 20, y + 21.5, 7, C[i % 4 + 1], 0.45) end end
    end,
    graph = area_graph,
    -- şeker çubuğu
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y, w, h, 5.5, hex('2A3E60'))
        if ghost > pct then clip(x, y, w * ghost / 100, h, function() rrect(x, y, w, h, 5.5, c, 0.4) end) end
        clip(x, y, w * pct / 100, h, function()
            rrect(x, y, w, h, 5.5, c) for i = 0, w // 12 do poly({ x + i * 12 + 6, y, x + i * 12 + 10, y, x + i * 12 + 4, y + h, x + i * 12, y + h }, hex('FFFFFF'), 0.75) end
        end)
    end,
    clip = true, header_h = 190,
    header = function()
        grad(0, 0, W, 190, { { 0, hex('101E3C') }, { 1, hex('3E5A88') } })
        dot(364, 36, 17, hex('FFF6D8')) glow(364, 36, 48, hex('FFF6D8'), 0.5)
        oval(80, 196, 180, 44, hex('C9D8EC')) oval(340, 200, 190, 40, hex('E2ECF8'))
        for i, b in ipairs({ { 222, 34, 40, 'A0483A' }, { 262, 30, 52, '6E7FA0' }, { 298, 36, 38, 'B58A4A' }, { 340, 32, 48, '8A4A5A' } }) do
            local x, w_, h_ = b[1], b[2], b[3] rect(x, 170 - h_, w_, h_, hex(b[4])) poly({ x - 4, 170 - h_, x + w_ / 2, 154 - h_, x + w_ + 4, 170 - h_ }, hex('F4F8FF'))
            for k = 0, 1 do for l = 0, 1 do rect(x + 6 + k * (w_ - 20), 176 - h_ + l * 15, 8, 9, hex('FFD977'), (i + k + l) % 4 == 0 and 0.45 or 1) end end
        end
        -- ağaç
        for i = 0, 3 do poly({ 392 - 10 - i * 5, 128 + i * 17, 392, 104 + i * 14, 392 + 10 + i * 5, 128 + i * 17 }, hex('24603E')) end
        for i = 0, 8 do dot(384 + i * 7 % 18, 126 + i * 6, 1.8, (i + second()) % 3 == 0 and hex('FFFFFF') or i % 2 == 0 and gold or red) end
        glow(392, 103, 12, gold, 0.9) dot(392, 103, 3, hex('FFF6D8'))
        -- çan, her saniye sallanır
        at(196, 26, second() % 2 == 0 and 0.22 or -0.22, 1, 1, function() ring(0, 0, 4, red, 2) poly({ -5, 5, 5, 5, 9, 20, 13, 26, -13, 26, -9, 20 }, gold) dot(0, 28, 3.6, hex('B8862A')) end)
        text(clock(), PAD, 96, 62, cream, 'l', true) text(date('%A'), PAD, 122, 18, gold, 'l', true, nil, true) text(date('%d %B %Y'), PAD, 141, 13, cream, 'l', false, 'Lato') 
        text(up(), PAD, 179, 12, hex('1C2E50'), 'l', true, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('16274A') }, { 1, hex('0C1730') } }) end,
    overlay = function(h)      -- kar
        local t = second() local r = random(77)
        for i = 1, 70 do local x, y, v, s = r(0, W), r(0, h), 6 + math.floor(r(0, 10)), r(0.8, 2.2) dot((x + math.sin(t / 3 + i) * 6) % W, (y + t * h / 60 * (1 + v % 3)) % h, s, hex('FFFFFF'), y < 0 and 0 or 0.55) end
    end,
}
