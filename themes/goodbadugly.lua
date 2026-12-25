-- The Good, the Bad and the Ugly (1966): kızgın güneş, üç silüet, fişek dizisi
local _ENV = F.env()
local black, red, sand = hex('1C0E08'), hex('C2310F'), hex('F2C06A')
local function gunman(x, y, s, wide)
    at(x, y, 0, s, s, function()
        oval(0, -66, 15 + wide, 2.8, black) poly({ -8, -66, -6, -76, 6, -76, 8, -66 }, black)
        dot(0, -61, 5.5, black)
        poly({ -6, -56, 6, -56, 15 + wide, -24, 9, -26, 8, 0, 3, 0, 0, -22, -3, 0, -8, 0, -9, -26, -15 - wide, -24 }, black)
    end)
end
theme {
    font = 'Bitstream Charter', data = 'Lato',
    text = hex('2A140A'), dim = hex('70411F'), label = hex('8E1F08'), accent = hex('8E1F08'), warn = hex('A23A00'), crit = hex('B80F0A'),
    bars = { hex('B57A1E'), hex('A85A24'), hex('8E6A34'), hex('7A4A3A'), red }, net = { hex('8E1F08'), hex('B57A1E') },
    names = { system = 'The Good', net = 'Telegraph', io = 'The Bad', proc = 'The Ugly', weather = 'High Noon' },
    title_h = 27,
    title = function(y, name, note)
        text(name:upper(), PAD, y + 18, 18, hex('8E1F08'), 'l', true)
        if note then text(note, W - PAD, y + 17, 10.5, hex('70411F'), 'r', false, 'Lato') end
        rect(PAD, y + 22, W - 2 * PAD, 2.4, black) rect(PAD, y + 25.4, W - 2 * PAD, 0.8, black)
    end,
    -- fişekler: dolu olanlar pirinç, boşlar yalnız çizgi
    bar = function(x, y, w, h, pct, c, ghost)
        local n = w // 7
        for i = 0, n - 1 do
            local p, bx = (i + 0.5) / n * 100, x + i * 7
            if p <= pct then
                rect(bx, y + 4, 5, h - 4, c) rect(bx, y + h - 1.6, 5, 1.6, black, 0.6) rect(bx + 1, y + 5, 1.2, h - 7, hex('FFE9A8'), 0.6)
                poly({ bx + 0.4, y + 4, bx + 1.4, y + 0.5, bx + 3.6, y + 0.5, bx + 4.6, y + 4 }, hex('7A3A22'))
            elseif p <= ghost then rect(bx, y + 4, 5, h - 4, c, 0.4)
            else rect(bx + 2, y + h - 3.2, 1.6, 2, hex('70411F'), 0.6) end
        end
    end,
    header_h = 188,
    header = function()
        grad(0, 0, W, 188, { { 0, hex('D9480F') }, { 0.55, hex('F59A23') }, { 1, hex('FFD774') } })
        dot(210, 96, 78, hex('FFF0B0'), 0.35) dot(210, 96, 66, hex('FFF3C4'))
        poly({ 0, 150, 40, 120, 74, 120, 92, 146, 150, 152, 420, 148, 420, 188, 0, 188 }, hex('A8431A'))
        poly({ 330, 150, 346, 112, 390, 112, 404, 150 }, hex('A8431A'))
        rect(0, 168, W, 20, hex('5E2310'))
        text(clock(), 210, 112, 50, hex('8E1F08'), 'c', true)
        gunman(66, 180, 1.25, 0) gunman(354, 180, 1.25, 3) gunman(210, 184, 0.72, 4)
        text(date('%A'), 12, 24, 17, hex('FFF3C4'), 'l', true) text(date('%d %B %Y'), 12, 41, 12.5, hex('FFF3C4'), 'l', true)
        text(up(), 408, 24, 12.5, hex('FFF3C4'), 'r', true)
    end,
    paper = function(h)
        grad(0, 0, W, h, { { 0, sand }, { 1, hex('E3A854') } })
        local r = random(2) for i = 1, 200 do dot(r(0, W), r(188, h), r(0.4, 1.3), hex('8E5A24'), 0.35) end
    end,
}
