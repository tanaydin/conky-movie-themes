-- Memento (2000): ters sırayla solan polaroidler, dövme yazısı, siyah-beyaz ve renkli yarılar
local _ENV = F.env()
local paper_c, ink, blue = hex('E3E6E4'), hex('1D2A33'), hex('2F6E8E')
theme {
    font = 'Z003', data = 'Lato', radius = 2,
    text = ink, dim = hex('5E7078'), label = blue, accent = hex('A8322A'), warn = hex('9A5A00'), crit = hex('B3261E'),
    bars = { blue, hex('5E8E8A'), hex('8A7A5E'), hex('7A7F88'), hex('A8322A') }, net = { blue, hex('A8322A') },
    names = { system = 'Remember This', net = 'Don’t Answer the Phone', io = 'Facts, Not Memories', proc = 'Don’t Believe His Lies', weather = 'Now, Where Was I?' },
    core = function(i) return 'Fact ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 17, 21, ink, 'l') if note then text(note, W - PAD, y + 16, 10.5, hex('5E7078'), 'r', false, 'Lato') end F.flow({ PAD, y + 23, PAD + 90, y + 22, PAD + 200, y + 24, W - PAD, y + 22.5 }, ink, 1.1, 0.8) end,
    -- sondan başa dolan çubuk: hikâye gibi geriye doğru
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + 1, w, h - 2, hex('C2C9C8')) if ghost > pct then rect(x + w - w * ghost / 100, y + 1, w * ghost / 100, h - 2, c, 0.35) end local l = w * pct / 100 rect(x + w - l, y + 1, l, h - 2, c)
        for i = 0, w // 12 do local X = x + w - i * 12 - 6 if x + w - X < l then line({ X + 2, y + 3, X - 1, y + h / 2, X + 2, y + h - 3 }, paper_c, 1.1, 0.8) end end
    end,
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('8FA8B0') }, { 1, hex('C9D3D2') } })
        local function pola(x, y, rot, f, fn) at(x, y, rot, 1, 1, function() rect(-39, -42, 82, 96, hex('000000'), 0.22) rect(-42, -46, 82, 96, hex('F8F7F2')) clip(-36, -40, 70, 66, function() fn() rect(-36, -40, 70, 66, hex('F2F0E6'), f) end) end) end
        pola(384, 70, 0.22, 0.75, function() rect(-36, -40, 70, 66, hex('6A7A84')) rrect(-26, -8, 50, 16, 4, hex('2A3238')) end)
        pola(316, 88, -0.13, 0.42, function() rect(-36, -40, 70, 66, hex('8FA0A0')) rrect(-28, -6, 56, 17, 5, hex('3A5A7A')) F.blob({ -18, -4, -12, -18, 10, -18, 18, -4 }, hex('3A5A7A')) dot(-15, 12, 6, hex('16181A')) dot(15, 12, 6, hex('16181A')) end)
        pola(244, 104, 0.07, 0.08, function() rect(-36, -40, 70, 66, hex('4A6470')) rect(-36, 8, 70, 20, hex('7A6A52')) F.man(0, 36, 1.5, hex('17222A'), { coat = true }) end) at(244, 104, 0.07, 1, 1, function() text('Remember him', -1, 42, 16, ink, 'c') end)
        text(clock(), PAD - 2, 66, 52, ink, 'l', true, 'Lato') text(date('%A'), PAD, 94, 25, hex('A8322A'), 'l') text(date('%d %B %Y'), PAD, 113, 13, ink, 'l', false, 'Lato') text(up() .. ' ago', PAD, 130, 11.5, ink, 'l', false, 'Lato') at(PAD, 172, 0, -1, 1, function() text('find him', -112, 0, 25, ink, 'l', false, nil, false, 0.55) end)
    end,
    paper = function(h) rect(0, 0, W, h, paper_c) clip(0, 0, W, h, function() glow(60, h * 0.6, 260, hex('FFFFFF'), 0.8) end) end,
}
