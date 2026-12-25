-- Good Will Hunting (1997): koridordaki kara tahta, ağaç graflar, parktaki bank
local _ENV = F.env()
local chalk, board, yellow, wood = hex('EEF2E8'), hex('24453A'), hex('F4DC8A'), hex('8A5E38')
theme {
    font = 'Z003', data = 'Lato', radius = 4,
    text = chalk, dim = hex('9DB8A8'), label = yellow, accent = yellow, warn = hex('FFBE7A'), crit = hex('FF9A8A'),
    bars = { chalk, hex('9AD0E0'), yellow, hex('E0A8C0'), hex('FFB07A') }, net = { hex('9AD0E0'), yellow },
    names = { system = 'The Hallway Problem', net = 'Got Her Number', io = 'Library Card, $1.50', proc = 'The Boys from Southie', weather = 'Bench in the Public Garden' },
    title_h = 27, title = function(y, name, note) text(name, PAD, y + 17, 19.5, yellow) if note then text(note, W - PAD, y + 16, 10.5, hex('9DB8A8'), 'r', false, 'Lato') end for i = 0, 2 do F.flow({ PAD, y + 22.5 + i * 0.7, PAD + 130, y + 21.6 + i * 0.6, PAD + 260, y + 23 - i * 0.4, W - PAD - i * 7, y + 22 + i * 0.5 }, chalk, 0.7, 0.5) end end,
    -- graf: düğümler ve kenarlar
    bar = function(x, y, w, h, pct, c, ghost)
        local n = math.max(4, w // 18) local s = (w - 6) / n for i = 0, n do local p = i / n * 100 local X, Y = x + 3 + i * s, y + 5.5 + (i % 2 == 0 and 2.8 or -2.8) local on, g = p <= pct and pct > 0, p <= ghost
            if i < n then local e = math.max(0, math.min(1, (pct / 100 * n - i))) local Y2 = y + 5.5 + (i % 2 == 0 and -2.8 or 2.8) line({ X, Y, X + s, Y2 }, hex('9DB8A8'), 0.7, 0.4) if e > 0 then line({ X, Y, X + s * e, Y + (Y2 - Y) * e }, c, 1.8) elseif g then line({ X, Y, X + s, Y2 }, c, 1.4, 0.4) end end dot(X, Y, on and 2.6 or 1.6, on and c or hex('9DB8A8'), on and 1 or 0.6) end
    end,
    clip = true, header_h = 198,
    header = function()
        rect(0, 0, W, 198, wood) rect(0, 0, W, 5, hex('B88A5A')) rect(8, 10, W - 16, 172, board) glow(130, 60, 200, hex('5E8A78'), 0.35) glow(330, 120, 120, hex('5E8A78'), 0.3) rect(8, 182, W - 16, 7, hex('B88A5A')) rrect(286, 178, 26, 5, 2, chalk) rrect(320, 177, 16, 6, 2, yellow) rrect(350, 172, 40, 11, 2, hex('4A3226')) rect(350, 180, 40, 3, chalk)
        local function g(p, e, x, y, s) for _, q in ipairs(e) do line({ x + p[q[1]][1] * s, y + p[q[1]][2] * s, x + p[q[2]][1] * s, y + p[q[2]][2] * s }, chalk, 1.5, 0.9) end for i, q in ipairs(p) do dot(x + q[1] * s, y + q[2] * s, 3.6, i == 1 and yellow or chalk) end end      -- indirgenemez ağaçlar
        g({ { 0, 0 }, { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 }, { 0, -1.5 }, { 0, 1.5 }, { 1.6, 0 }, { -1.6, 0 } }, { { 1, 2 }, { 1, 3 }, { 1, 4 }, { 1, 5 }, { 1, 6 }, { 1, 7 }, { 1, 8 }, { 1, 9 } }, 226, 52, 17) g({ { 0, 0 }, { 1.6, 0 }, { -1, -1 }, { -1, 1 }, { -1.4, 0 }, { 2.6, -1 }, { 2.8, 0 }, { 2.6, 1 } }, { { 1, 2 }, { 1, 3 }, { 1, 4 }, { 1, 5 }, { 2, 6 }, { 2, 7 }, { 2, 8 } }, 306, 52, 17) g({ { 0, 0 }, { 0, 1.3 }, { 0, 2.6 }, { -1, -0.8 }, { 1, -0.8 }, { -1.1, 1.3 }, { 1.1, 1.3 }, { -0.9, 3.4 }, { 0.9, 3.4 } }, { { 1, 2 }, { 2, 3 }, { 1, 4 }, { 1, 5 }, { 2, 6 }, { 2, 7 }, { 3, 8 }, { 3, 9 } }, 384, 40, 14)
        text('A² = Σ aᵢⱼ', 206, 116, 17, chalk, 'l', false, 'DejaVu Serif', true, 0.85) text('det(z − A) ≠ 0', 290, 120, 14, chalk, 'l', false, 'DejaVu Serif', true, 0.7) F.frame(200, 134, 96, 28, 2, yellow, 1.4, 0.9) text('n = 10', 248, 154, 17, yellow, 'c', false, 'DejaVu Serif', true) F.flow({ 310, 150, 340, 140, 366, 152, 396, 142 }, chalk, 1.2, 0.6)
        F.stamp(PAD + 2, 74, { size = 54, c = chalk, c2 = yellow, c3 = hex('D5E0D0'), face = 'Lato', sub = 'Z003', day = 24, tail = ', not your fault' })
    end,
    paper = function(h) rect(0, 0, W, h, hex('1D382F')) for i = 1, 6 do glow(random(i * 5)() * W, 200 + i * 120, 130, hex('5E8A78'), 0.14) end end,
}
