-- Inglourious Basterds (2009): sinema salonu alevler içinde, süt bardağı, bölüm kartları
local _ENV = F.env()
local yellow, red, dark, cream = hex('FFC928'), hex('D42A1E'), hex('1D1512'), hex('F6E7C6')
theme {
    font = 'Nimbus Sans Narrow', data = 'Lato', radius = 4,
    text = cream, dim = hex('BFA27E'), label = yellow, accent = yellow, warn = hex('FF9E3A'), crit = hex('FF6450'),
    bars = { red, yellow, hex('8FA06A'), hex('B08A6A'), hex('FF7A2E') }, net = { yellow, red },
    names = { system = 'Chapter One: The Farm', net = 'Chapter Two: Radio', io = 'Ch. Three: Nitrate Film', proc = 'Chapter Four: Tavern', weather = 'Chapter Five: Paris' },
    title_h = 27, title = function(y, name, note) rrect(PAD - 6, y + 1, 226, 21, 2, red) F.frame(PAD - 3.5, y + 3.5, 221, 16, 1, yellow, 1) text(name, PAD + 3, y + 16.5, 14.5, yellow, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('BFA27E'), 'r', false, 'Lato') end end,
    -- kibrit: yanan ucu yüzdeyi gösterir
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2 + 1, x + w * pct / 100 rect(x, cy - 1.3, w, 2.6, hex('4A3828')) if ghost > pct then rect(x, cy - 1.3, w * ghost / 100, 2.6, c, 0.45) end rect(x, cy - 1.3, w * pct / 100, 2.6, c)
        local f = second() % 2 glow(ex, cy - 2, 11, hex('FF9A2E'), 0.7) F.blob({ ex - 3.4, cy + 1, ex - 3, cy - 3, ex + f - 0.5, cy - 8.4, ex + 3, cy - 3, ex + 3.4, cy + 1 }, hex('FF8A1E')) F.blob({ ex - 1.6, cy + 1, ex, cy - 4.4, ex + 1.6, cy + 1 }, hex('FFF0A0'))
    end,
    clip = true, header_h = 198,
    header = function()
        rect(0, 0, W, 198, hex('3A0F0C')) glow(290, 90, 170, hex('FF7A1E'), 0.8) rect(206, 26, 172, 96, hex('F6E7C6')) grad(206, 26, 172, 96, { { 0, hex('FFE9B0'), 0 }, { 1, hex('FF7A1E'), 0.9 } })
        local r, t = random(second() + 2), second() for i = 0, 15 do local x, hh = 200 + i * 12, r(24, 78) F.blob({ x - 10, 128, x - 8, 128 - hh * 0.5, x + r(-4, 4), 128 - hh, x + 8, 128 - hh * 0.5, x + 10, 128 }, i % 2 == 0 and hex('F2541E') or hex('FF9A2A'), 0.9) end for i = 0, 11 do local x, hh = 206 + i * 15, r(10, 36) F.blob({ x - 6, 130, x, 130 - hh, x + 6, 130 }, hex('FFE27A')) end
        for i = 0, 5 do local k = i % 2 == 0 and hex('8E1A16') or hex('6A100E') F.blob({ 372 + i * 9, -10, 366 + i * 10, 60, 380 + i * 9, 140, 392 + i * 10, 140, 386 + i * 10, -10 }, k) F.blob({ 158 + i * 8, -10, 154 + i * 8, 60, 160 + i * 7, 140, 174 + i * 7, 140, 172 + i * 8, -10 }, k) end rect(150, 0, 270, 12, hex('8E1A16')) for i = 0, 17 do F.wedge(158 + i * 16, 11, 8, 0, math.pi, i % 2 == 0 and hex('A8201A') or hex('8E1A16')) end
        rect(0, 128, W, 70, dark) for row = 0, 2 do for i = 0, 13 - row do local x = 164 + i * 20 - row * 8 dot(x, 136 + row * 18, 6 + row, hex('0B0706')) rrect(x - 9 - row, 143 + row * 18, 18 + 2 * row, 20, 5, hex('0B0706')) end end
        rect(0, 0, 168, 198, yellow) rect(162, 0, 6, 198, red) text(clock(), 12, 72, 64, dark, 'l', true) text(date('%A'):upper(), 13, 98, 22, red, 'l', true) text(date('%d %B %Y'), 13, 117, 15, dark, 'l', true) text(up(), 13, 134, 12, dark, 'l', false, 'Lato')
        poly({ 14, 146, 46, 146, 42, 190, 18, 190 }, hex('FFFFFF'), 0.6) poly({ 16, 154, 44, 154, 41, 188, 19, 188 }, hex('FFFFFF')) for i = 0, 2 do text('✕', 66 + i * 22, 178, 17, red, 'l', true, 'DejaVu Sans') end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, dark }, { 1, hex('120C0A') } }) grad(0, h - 130, W, 130, { { 0, hex('F2541E'), 0 }, { 1, hex('F2541E'), 0.22 } }) end,
}
