-- The Shawshank Redemption (1994): hücre duvarındaki delikten görünen sahil, duvara atılan çentikler
local _ENV = F.env()
local stone, dark, sand, gold = hex('3A3F47'), hex('1B1E23'), hex('E9D3A0'), hex('F2C879')
local hole = {}
do
    local r = random(7)
    for i = 0, 21 do
        local a, d = i / 22 * 2 * math.pi, 50 + r(-6, 7)
        hole[#hole + 1] = 98 + math.cos(a) * d * 1.18
        hole[#hole + 1] = 88 + math.sin(a) * d
    end
end
theme {
    font = 'Courier 10 Pitch', data = 'Liberation Sans',
    text = hex('E8E6DF'), dim = hex('A4A8AE'), label = hex('CBB98F'), accent = gold, warn = hex('F0A050'), crit = hex('FF7A66'),
    bars = { hex('D9D4C6'), hex('8FC7CF'), hex('D8B26A'), hex('B9A0C8'), hex('E09A6B') }, net = { hex('7FC4CC'), hex('E3B266') },
    names = { system = 'Cell Block 5', net = 'Mail Room', io = 'Library', proc = 'Inmates', weather = 'The Yard' },
    title_h = 24, title = rule_title(gold, hex('A4A8AE'), hex('6A707A')),
    -- beşli çentikler
    bar = function(x, y, w, h, pct, c, ghost)
        local n = w // 23 * 5
        local on, back = math.floor(pct / 100 * n + 0.5), ghost / 100 * n
        for i = 0, n - 1 do
            local gx, k = x + i // 5 * 23, i % 5
            local col, a = i < on and c or hex('7A818C'), i < on and 1 or i < back and 0.7 or 0.28
            if k < 4 then line({ gx + k * 4 + 2, y + 1, gx + k * 4 + 1.5, y + h - 1 }, col, 1.7, a)
            else line({ gx - 0.5, y + h - 2, gx + 17, y + 2 }, col, 1.7, a) end
        end
    end,
    header_h = 172,
    header = function()
        glow(98, 88, 120, sand, 0.45)
        within(hole, function()
            grad(20, 20, 160, 74, { { 0, hex('2F8FC9') }, { 1, hex('BFE6EE') } })
            rect(20, 84, 160, 26, hex('1F8FA6'))
            for i = 0, 3 do line({ 40 + i * 28, 92 + i % 2 * 7, 58 + i * 28, 92 + i % 2 * 7 }, hex('DFF6F5'), 1, 0.7) end
            grad(20, 106, 160, 50, { { 0, sand }, { 1, hex('C9A468') } })
            -- ters çevrilmiş kayık
            poly({ 74, 118, 86, 108, 122, 108, 132, 118 }, hex('7A4A2B'))
            line({ 76, 118, 130, 118 }, hex('E8E0D0'), 2)
            dot(132, 46, 8, hex('FFF6D0'))
        end)
        for i = 1, #hole, 2 do
            local j = i % #hole + 2
            line({ hole[i], hole[i + 1], hole[j] or hole[1], hole[j + 1] or hole[2] }, hex('15171B'), 4)
        end
        for _, p in ipairs({ { 150, 40, 184, 18 }, { 44, 128, 20, 152 }, { 150, 132, 176, 156 }, { 46, 44, 26, 26 } }) do line(p, hex('15171B'), 1.5, 0.8) end
        text(clock(), 400, 82, 58, hex('F4F1E6'), 'r', true)
        text(date('%A'), 400, 108, 17, gold, 'r', true)
        text(date('%d %B %Y'), 400, 126, 13, hex('D5D2C8'), 'r')
        text(up() .. ' of a life sentence', 400, 146, 11.5, hex('A4A8AE'), 'r')
        -- kaya çekici
        at(196, 152, -0.5, 1, 1, function() rect(-2, -2, 4, 34, hex('8A5A33')) poly({ -14, -6, 10, -8, 12, 0, -4, 2 }, hex('B9BEC6')) end)
    end,
    paper = function(h)
        rect(0, 0, W, h, stone)
        local r = random(3)
        for row = 0, h // 34 do
            for i = -1, 5 do
                local x = i * 84 + row % 2 * 42
                rect(x + 1, row * 34 + 1, 82, 32, r() > 0.5 and hex('2E333A') or hex('2A2E35'), 1)
            end
        end
        grad(0, 0, W, h, { { 0, dark, 0.1 }, { 1, dark, 0.65 } })
    end,
}
