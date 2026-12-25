-- Life Is Beautiful (1997): Toskana sokağı, bisiklet, oyunun bin puanı
local _ENV = F.env()
local ink, green, red, paper_c = hex('3D2B22'), hex('3F7A4C'), hex('B9402F'), hex('F8EBCF')
theme {
    font = 'URW Bookman', data = 'Lato',
    text = ink, dim = hex('7D6650'), label = green, accent = red, warn = hex('B06A00'), crit = red,
    bars = { green, hex('D08A2E'), hex('5E8FA8'), hex('A9785A'), red }, net = { green, red },
    names = { system = 'Buongiorno, Principessa!', net = 'Loudspeaker', io = 'The Bookshop', proc = 'Players', weather = 'Under the Tuscan Sky' },
    title_h = 25, title = rule_title(red, hex('7D6650'), hex('C9A97A'), nil, 15), graph = area_graph,
    mark = function(i, x, y, c) F.star(x + 5, y - 4, 5.5, i == 1 and hex('D08A2E') or hex('CDB48C')) return 17 end,
    -- hedefe giden oyuncak tank
    bar = F.tube { h = 4, r = 2, track = hex('E3CFA6'), tip = function(ex, cy, c, x)
        ex = math.max(ex, x + 14)
        rrect(ex - 14, cy - 1, 15, 6, 3, c) rrect(ex - 11, cy - 5, 8, 5, 1.5, c) line({ ex - 4, cy - 3, ex + 4, cy - 4 }, c, 1.6)
        for i = 0, 2 do dot(ex - 11 + i * 4.5, cy + 2.4, 1.2, paper_c) end
    end },
    clip = true, header_h = 186,
    header = function()
        grad(0, 0, W, 186, { { 0, hex('8CC5DC') }, { 1, hex('F6E3B4') } })
        for i, b in ipairs({ { 196, 62, 60, 'E2A65A' }, { 256, 44, 52, 'D9785A' }, { 308, 58, 56, 'EFC98A' }, { 364, 30, 60, 'CF8F6A' } }) do
            rect(b[1], b[2], b[3], 130, hex(b[4])) poly({ b[1] - 4, b[2], b[1] + b[3] + 4, b[2], b[1] + b[3] - 4, b[2] - 9, b[1] + 4, b[2] - 9 }, hex('A84E33'))
            for ky = 0, 2 do for kx = 0, 1 do local wx, wy = b[1] + 10 + kx * 26, b[2] + 12 + ky * 27
                rect(wx, wy, 10, 15, hex('4A5A5E')) rect(wx - 4, wy, 4, 15, green) rect(wx + 10, wy, 4, 15, green) end end
        end
        for i = 0, 12 do local x = 196 + i * 18 F.star(x, 24 + math.sin(i / 12 * math.pi) * 14, 0, red) poly({ x, 20 + math.sin(i / 12 * math.pi) * 14, x + 11, 20 + math.sin(i / 12 * math.pi) * 14, x + 5.5, 31 + math.sin(i / 12 * math.pi) * 14 }, ({ green, paper_c, red })[i % 3 + 1]) end
        rect(0, 160, W, 26, hex('CDB187')) for i = 0, 20 do rect(i * 22 + 4, 166 + i % 2 * 9, 14, 1.4, hex('A98C62')) end
        local a = second() / 60 * 12 * math.pi      -- bisiklet ve üçü bir arada
        for _, x in ipairs({ 262, 310 }) do ring(x, 156, 15, ink, 2) for k = 0, 3 do local q = a + k * math.pi / 4 line({ x - math.cos(q) * 14, 156 - math.sin(q) * 14, x + math.cos(q) * 14, 156 + math.sin(q) * 14 }, ink, 0.6) end end
        line({ 262, 156, 275, 132, 303, 132, 285, 156, 262, 156 }, red, 2.4) line({ 285, 156, 273, 126 }, red, 2.4) line({ 310, 156, 301, 124, 293, 122 }, ink, 2.2)
        at(279, 145, 0.12, 0.95, 0.95, function() F.blob({ -7, -14, -6, -32, 2, -36, 8, -30, 5, -14 }, hex('4C4038')) line({ 5, -29, 20, -20 }, hex('4C4038'), 3) line({ 0, -14, 9, -4, 5, 10 }, hex('4C4038'), 4) dot(4, -42, 6, hex('E3B48C')) rrect(-3, -51, 14, 6, 3, hex('4C4038')) end)
        at(300, 126, 0, 0.6, 0.6, function() F.blob({ -7, 4, -6, -14, 0, -18, 6, -14, 7, 4 }, hex('3E6E9E')) dot(0, -23, 6, hex('E3B48C')) end)
        at(255, 139, 0, 0.9, 0.9, function() F.blob({ -9, 4, -5, -16, 0, -20, 5, -16, 9, 6 }, green) dot(0, -25, 5.5, hex('E3B48C')) F.blob({ -6, -24, -3, -32, 4, -31, 5, -25, 0, -28 }, hex('5A3322')) end)
        F.stamp(PAD - 2, 66, { size = 54, c = ink, c2 = red, sub = 'URW Bookman', tail = ' = 1000 points' })
    end,
    paper = function(h) rect(0, 0, W, h, paper_c) for y = 186, h, 24 do for x = 0, W, 24 do dot(x + y % 48 / 4, y, 0.8, hex('D9BE8C'), 0.7) end end end,
}
