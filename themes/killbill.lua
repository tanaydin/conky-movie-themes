-- Kill Bill (2003-2025): sarı üzerine siyah şerit, mavi gece karı, katana, üstü çizilen liste
local _ENV = F.env()
local yellow, black, red = hex('FFD400'), hex('111111'), hex('D3121B')
theme {
    font = 'Nimbus Sans Narrow', data = 'Liberation Sans', upper = true, radius = 0,
    text = black, dim = hex('5E5000'), label = black, accent = red, warn = hex('A83C00'), crit = red,
    bars = { hex('2A2A2A'), hex('4E4E4E'), hex('3A3A3A'), hex('6A6A6A'), red }, net = { black, red }, note = hex('FFE96A'),
    names = { system = 'Five-Point Palm', net = 'Okinawa Calling', io = 'Hattori Steel', proc = 'Death List', weather = 'Snow in the Garden' },
    core = function(i) return 'Vol. ' .. i end, title_h = 26,
    title = function(y, name, note) rect(0, y + 1, W, 20, black) text(name, PAD, y + 16.5, 16, yellow, 'l', true) if note then text(note, W - PAD, y + 15.5, 10, hex('FFE96A'), 'r', false, 'Liberation Sans') end end,
    mark = function(i, x, y, c) text(i .. '.', x, y, 12, red, 'l', true, 'Liberation Sans') if i > 5 then line({ x + 18, y - 4, x + 80, y - 5 }, red, 2, 0.9) end return 20 end,
    -- katana
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, l = y + 6, 20 + (w - 20) * pct / 100
        rect(x + 20, cy - 0.5, w - 20, 1, hex('A98C00')) if ghost > pct then rect(x + 20, cy - 2, (w - 20) * ghost / 100, 3.4, c, 0.35) end
        rrect(x, cy - 2.4, 16, 4.8, 1, black) for i = 0, 3 do poly({ x + 1 + i * 4, cy, x + 3 + i * 4, cy - 2, x + 5 + i * 4, cy, x + 3 + i * 4, cy + 2 }, yellow) end oval(x + 17.5, cy, 1.6, 5, red)
        poly({ x + 19, cy - 2.2, x + math.max(20, l - 7), cy - 2.6, x + l, cy - 4, x + math.max(20, l - 3), cy + 2, x + 19, cy + 2.2 }, c) line({ x + 20, cy + 0.6, x + math.max(20, l - 6), cy + 0.2 }, hex('FFFFFF'), 0.7, 0.8)
    end,
    clip = true, header_h = 192,
    header = function()
        grad(0, 0, W, 192, { { 0, hex('0C2B5E') }, { 1, hex('3F86C4') } })
        for i = 0, 6 do rect(i * 64 - 6, 0, 3, 128, hex('081B3C')) end rect(0, 40, W, 3, hex('081B3C')) rect(0, 84, W, 3, hex('081B3C')) grad(0, 128, W, 64, { { 0, hex('BFDCF2') }, { 1, hex('F2F8FD') } })
        F.man(262, 178, 2, hex('F2C500'), { arm = { 20, -34 } }) line({ 254, 124, 252, 142, 252, 176 }, black, 2.4) line({ 270, 124, 272, 142, 272, 176 }, black, 2.4) F.blob({ 253, 102, 254, 92, 264, 90, 272, 96, 274, 112, 268, 106, 262, 98 }, hex('E8CF8A')) line({ 300, 112, 374, 74 }, hex('F4F8FF'), 3) line({ 294, 115, 302, 111 }, black, 5)
        F.man(372, 176, 1.55, black) F.man(326, 170, 1.05, hex('0A1428')) F.man(398, 168, 1.0, hex('0A1428')) line({ 330, 140, 338, 118 }, hex('DCE9F5'), 1.4) line({ 392, 140, 386, 120 }, hex('DCE9F5'), 1.4)
        local r = random(6) for i = 1, 22 do dot(r(284, 400), r(160, 190), r(0.6, 3.2), red) end
        rect(0, 0, 196, 192, yellow) rect(180, 0, 8, 192, black) rect(12, 0, 5, 192, black)
        text(clock(), 28, 76, 66, black, 'l', true) text(date('%A'):upper(), 29, 104, 21, red, 'l', true) text(date('%d %B %Y'):upper(), 29, 125, 15, black, 'l', true) text(up():upper(), 29, 144, 13, black, 'l', true)
    end,
    paper = function(h) rect(0, 0, W, h, yellow) rect(W - 12, 192, 5, h, black) rect(7, 192, 5, h, black) end,
}
