-- On the Waterfront (1954): iskele vinci, çatıda güvercin kümesi, çuval kancası, sis, kareli ceket
local _ENV = F.env()
local steel, red, blk, bone, rust = '7E97A6', 'B8382E', '14191E', 'EDEAE0', 'C07A4A'
theme {
    font = 'Liberation Sans Narrow', data = 'Lato', upper = true, radius = 2,
    text = bone, dim = '92A0A8', label = 'BCD0DA', accent = 'F2B48E', warn = 'E3A04E', crit = 'EE6450',
    bars = { steel, rust, 'D9CFB0', '78868E', 'DC6648' }, net = { steel, rust },
    names = { system = 'Hoboken, Pier 4', net = 'Deaf and Dumb', io = 'Cargo Hold', proc = 'The Longshoremen', weather = 'Fog on the Hudson' },
    core = function(i) return 'Dock ' .. i end, title_h = 27,
    title = F.icon_title(function(x, y) line({ x, y - 9, x, y - 1 }, 'BCD0DA', 2.2) F.flow({ x, y - 1, x + 6, y + 3, x + 2, y + 8.6, x - 4, y + 7, x - 5, y + 3 }, 'BCD0DA', 2.2) line({ x - 5, y - 9, x + 5, y - 9 }, rust, 3) end, bone, { size = 17, dx = 24, rule = '4E5E68' }),
    -- istiflenmiş sandıklar
    bar = F.cells(11, function(x, y, h, c, a) rect(x, y + 0.6, 10, h - 1.2, c, a) if a == 1 then F.frame(x + 0.6, y + 1.2, 8.8, h - 2.4, 0, blk, 0.9, 0.6) line({ x + 1, y + h - 1.6, x + 9, y + 1.6 }, blk, 0.9, 0.6) end end, '303B43', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '6E8290' }, { 0.6, 'C9CFCC' }, { 1, '8E9CA2' } }) F.city(1171, 122, 20, 78, '9CAAB0', 'C9CFCC', 14, 26) rect(0, 122, W, 82, '5E727E') for i = 0, 9 do rect(170 + i * 41 % 240, 127 + i * 4, 32, 1.3, 'C9CFCC', 0.6) end at(330, 140, 0, 1, 1, function() F.blob({ -96, -20, -86, 8, 98, 8, 98, -20 }, blk) rect(-94, -6, 192, 3, red) rect(-16, -46, 60, 28, bone) for i = 0, 4 do dot(-7 + i * 11, -35, 2.6, blk) end rect(6, -68, 16, 23, blk) rect(6, -62, 16, 6, red) line({ -56, -20, -56, -86 }, blk, 3) line({ -56, -84, -96, -48 }, blk, 2) line({ -56, -84, -24, -42 }, blk, 2) end)
        local t = second() line({ 234, 92, 234, 116 + math.sin(t / 3) * 6 }, blk, 1.4) at(234, 124 + math.sin(t / 3) * 6, 0, 1, 1, function() poly({ 0, -9, 17, 6, -17, 6 }, blk, 0.4) rrect(-16, 4, 32, 14, 3, 'C9A66E') line({ -5, 4, -5, 18 }, '8E6A3E', 1.4) line({ 6, 4, 6, 18 }, '8E6A3E', 1.4) end) rect(0, 176, W, 28, '3A342C') for i = 0, 12 do rect(150 + i * 23, 176, 1.4, 28, blk) end rect(0, 174, W, 3, '5E5446')
        for i = 0, 4 do oval(180 + i * 60 + math.sin(t / 8 + i) * 10, 156 + i % 2 * 8, 50, 7, bone, 0.4) end at(306, 200, 0, 1.75, 1.75, function() line({ -4, -18, -6, 0 }, '2A3038', 6) line({ 4, -18, 6, 0 }, '2A3038', 6) F.blob({ -11, -14, -11, -36, 0, -41, 11, -36, 11, -14 }, red) clip(-10, -38, 20, 24, function() for i = 0, 3 do rect(-10 + i * 6.4, -40, 2, 27, '5E1A16') rect(-11, -34 + i * 6, 22, 1.8, '5E1A16') end end) line({ -10, -35, -14, -22, -8, -15 }, red, 5) line({ 10, -35, 15, -27, 20, -33 }, red, 5) dot(0, -46, 5.4, 'E3BE9A') F.blob({ -6, -46, -5, -53, 1, -55, 6, -51, 6, -46, 0, -50 }, '3A2A20') F.blob({ 15, -36, 19, -41, 26, -39, 33, -34, 24, -33 }, 'D5D9DA') dot(18, -41, 2.6, 'D5D9DA') end)
        for i = 0, 4 do F.bird(214 + i * 22 + t * 0.4, 26 + i % 3 * 12, 0.8, blk) end F.veil('8296A2', 188, 176, 0.6) F.stamp(PAD - 2, 72, { size = 64, c = 'FFFFFF', c2 = '8E1E18', c3 = blk, upper = true, sub = 'Lato' }) at(56, 180, 0, 1, 1, function() rect(-34, -26, 68, 34, '5E4A38') for i = 0, 8 do line({ -32 + i * 8, -24, -32 + i * 8, 6 }, 'A9B4B8', 0.8) end poly({ -39, -25, 0, -38, 39, -25 }, blk) for i, x in ipairs({ -17, 8 }) do F.blob({ x - 9, 5, x - 7, -5, x + 1, -9, x + 7, -3, x + 5, 5 }, i == 1 and 'D5D9DA' or '8E9CA6') dot(x + 5, -9, 3.6, i == 1 and 'D5D9DA' or '8E9CA6') poly({ x + 8, -10, x + 12, -8.4, x + 8, -7.4 }, rust) end end)
    end, paper = F.fade('232C33', '0F1418'),
}
