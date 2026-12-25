-- 12 Angry Men (1957): kuşbakışı jüri masası. İşlemci yükseldikçe oylar "guilty" olur
local _ENV = F.env()
local ink, paper_c, grey = hex('191919'), hex('E9E7E1'), hex('5A5A58')
theme {
    font = 'URW Gothic', data = 'Liberation Sans', radius = 2,
    text = ink, dim = hex('5C5B57'), label = ink, accent = hex('000000'), warn = hex('9A4A00'), crit = hex('B01212'),
    bars = { hex('2A2A2A'), hex('4A4A4A'), hex('5E5E5E'), hex('777773'), hex('3A3A3A') }, net = { hex('222222'), hex('80807A') },
    names = { system = 'Deliberation', net = 'Testimony', io = 'Exhibit A', proc = 'Suspects', weather = 'Hottest Day of the Year' },
    core = function(i) return 'Juror ' .. i end,
    title_h = 24,
    title = function(y, name, note)
        rect(PAD - 6, y + 1, W - 2 * PAD + 12, 19, ink)
        text(name, PAD, y + 15, 13, paper_c, 'l', true)
        if note then text(note, W - PAD, y + 15, 10.5, hex('C9C7C0'), 'r', false, 'Liberation Sans') end
    end,
    note = hex('E0DED6'),
    -- on iki oy pusulası
    bar = function(x, y, w, h, pct, c, ghost)
        local s = w / 12
        for i = 0, 11 do
            local part = math.max(0, math.min(1, pct / 100 * 12 - i))
            rect(x + i * s, y, s - 2.5, h, hex('C6C4BC'))
            if ghost / 100 * 12 > i then rect(x + i * s, y + h - 3, s - 2.5, 3, c, 0.6) end
            if part > 0.04 then rect(x + i * s, y, (s - 2.5) * part, h, c) end
        end
    end,
    header_h = 178,
    header = function()
        grad(0, 0, W, 178, { { 0, hex('2B2B2A') }, { 1, hex('4B4A47') } })
        poly({ 250, 0, 420, 0, 420, 110 }, hex('FFFFFF'), 0.07)
        for i = 0, 5 do poly({ 262 + i * 26, 0, 274 + i * 26, 0, 420, 146 - i * 26, 420, 134 - i * 26 }, hex('FFFFFF'), 0.07) end
        local guilty = math.floor(num('cpu cpu0') / 100 * 12 + 0.5)
        local seats = { { 46, 89 }, { 374, 89 } }
        for i = 0, 4 do seats[#seats + 1] = { 98 + i * 56, 30 } seats[#seats + 1] = { 98 + i * 56, 148 } end
        for i, s in ipairs(seats) do
            oval(s[1] + 3, s[2] + 4, 15, 13, hex('000000'), 0.35)
            local on = i <= guilty
            rrect(s[1] - 14, s[2] - 12, 28, 24, 7, on and hex('141414') or hex('D8D5CC'))
            text(i, s[1], s[2] + 4.5, 12.5, on and hex('F0EEE6') or ink, 'c', true)
        end
        rrect(71, 50, 286, 82, 5, hex('000000'), 0.35)
        rrect(67, 46, 286, 82, 5, hex('B5AFA2')) frame(71, 50, 278, 74, 4, hex('8B8578'), 1)
        for _, p in ipairs({ { 88, 60, 0.3 }, { 322, 104, -0.2 }, { 92, 106, -0.4 }, { 318, 58, 0.15 } }) do at(p[1], p[2], p[3], 1, 1, function() rect(-9, -6, 18, 12, hex('F5F3EC')) rect(-6, -2, 11, 1, grey) rect(-6, 1, 8, 1, grey) end) end
        text(clock(), 210, 97, 44, ink, 'c', true)
        text(date('%a %d %b %Y') .. ',  ' .. up(), 210, 115, 11, ink, 'c')
    end,
    footer_h = 24,
    footer = function(y)
        local g = math.floor(num('cpu cpu0') / 100 * 12 + 0.5)
        text('Guilty ' .. g .. '    Not guilty ' .. 12 - g, W / 2, y + 12, 13, ink, 'c', true)
    end,
    paper = function(h)
        rect(0, 0, W, h, paper_c)
        for y = 186, h, 19 do rect(0, y, W, 0.6, hex('BDBBB3'), 0.6) end
    end,
}
