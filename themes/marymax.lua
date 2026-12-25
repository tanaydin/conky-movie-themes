-- Mary and Max (2009): kahverengi Melbourne ile gri New York, kırmızı ponpon, daktilo, mektuplar, kondanse süt
local _ENV = F.env()
local brown, grey, red, cream = 'A8794A', '8E9094', 'E0322A', 'F0E4CC'
theme {
    font = 'Courier 10 Pitch', data = 'Quicksand', radius = 9,
    text = 'F3EBDC', dim = 'AFA18F', label = 'E3BE8A', accent = 'FF8A78', warn = 'E8A552', crit = 'FF5E4E',
    bars = { brown, 'B5B8BC', red, '8A8276', 'E3C27A' }, net = { 'B5B8BC', brown },
    names = { system = 'Lamington Drive', net = 'Dear Pen-Friend', io = 'Chocolate Hot Dogs', proc = 'The Noblets', weather = 'Melbourne & New York' }, title_h = 27,
    title = F.icon_title(function(x, y) dot(x, y, 7, red) for i = 0, 8 do local a = i * 0.698 dot(x + math.cos(a) * 6, y + math.sin(a) * 6, 2.6, red) end dot(x - 2, y - 2, 2, 'FF8A78', 0.8) end, 'F3EBDC', { size = 15, dx = 25, rule = '6E5E4C' }),
    -- damgalı pullar
    bar = F.cells(12, function(x, y, h, c, a) rect(x, y + 0.6, 10, h - 1.2, a == 1 and cream or c, a) if a == 1 then rect(x + 1.4, y + 2, 7.2, h - 4, c) dot(x + 5, y + 4.6, 1.5, cream) for i = 0, 2 do dot(x + 1.6 + i * 3.4, y + 0.4, 0.9, '2E2721') dot(x + 1.6 + i * 3.4, y + h - 0.4, 0.9, '2E2721') end end end, '4B4137', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, 'C9A272' }, { 1, 'E8CFA0' } }) poly({ 300, 0, 430, 0, 430, 204, 276, 204 }, '5E6064') F.cloud(250, 30, 0.7, 'F0DEB8', 0.7) F.city(1031, 170, 40, 104, '3A3C40', 'B5B8BC', 18, 30) rect(0, 0, 0, 0, grey) poly({ 0, 40, 293, 40, 280, 172, 0, 172 }, 'D9B585') F.hills(1032, 134, 6, 172, 'B98E5E', 1, 40, true) rect(290, 60, 0, 0, grey) F.house(222, 162, 62, 40, 'A8794A', '6E4A2E', cream) poly({ 0, 162, 281, 162, 276, 204, 0, 204 }, '8E6238') poly({ 281, 162, 430, 162, 430, 204, 276, 204 }, '2E3034') line({ 300, 0, 276, 204 }, cream, 3)
        at(250, 190, 0, 1.15, 1.15, function() line({ -4, -10, -4, 0 }, 'E3B48A', 4) line({ 4, -10, 4, 0 }, 'E3B48A', 4) F.blob({ -10, -7, -9, -26, 0, -30, 9, -26, 10, -7 }, '6E4A2E') oval(0, -39, 14, 12, 'F0C8A0') F.blob({ -15, -36, -14, -50, 0, -56, 14, -50, 15, -36, 8, -46, -8, -46 }, '4A2E1E') F.blob({ -5, -45, 0, -47, 3, -43, -2, -40, -6, -41 }, '7A4A2A') dot(-5, -38, 4.4, 'FFFFFF') dot(5, -38, 4.4, 'FFFFFF') ring(-5, -38, 4.6, '2A1C14', 1.2) ring(5, -38, 4.6, '2A1C14', 1.2) dot(-4.4, -38, 1.3, '2A1C14') dot(5.6, -38, 1.3, '2A1C14') line({ -3, -31, 3, -31 }, '7A3A2A', 1.2) dot(9, -54, 3.4, red) end)
        at(350, 192, 0, 1.2, 1.2, function() F.blob({ -28, 0, -30, -28, -18, -44, 18, -44, 30, -28, 28, 0 }, '6E7074') oval(0, -56, 17, 16, 'D5D3CE') F.blob({ -13, -44, 0, -38, 13, -44, 8, -36, -8, -36 }, 'C2C0BB') dot(-6, -59, 4.6, 'FFFFFF') dot(6, -59, 4.6, 'FFFFFF') dot(-5, -59, 1.4, '1E1E20') dot(5, -59, 1.4, '1E1E20') line({ -11, -65, -2, -64 }, '3A3C40', 2.2) line({ 2, -64, 11, -65 }, '3A3C40', 2.2) F.blob({ -3, -56, 3, -56, 5, -49, -5, -49 }, 'B9B6B0') line({ -6, -45, 6, -45 }, '3A3C40', 1.4) F.wedge(0, -69, 11, math.pi, 2 * math.pi, '2E3034') dot(0, -81, 5, red) for i = 0, 6 do local a = i * 0.9 dot(math.cos(a) * 4, -81 + math.sin(a) * 4, 2.4, red) end end)
        local t = second() local k = (t % 30) / 30 at(262 + k * 70, 84 - math.sin(k * math.pi) * 44, math.sin(t) * 0.1, 1, 1, function() rect(-13, -9, 26, 17, 'FFF9EA') line({ -13, -9, 0, 2, 13, -9 }, 'A8794A', 1) rect(7, 0, 4, 5, red) end)
        F.stamp(PAD - 2, 72, { size = 56, c = '3A2618', c2 = 'B4201A', c3 = '3A2618' }) at(62, 178, 0, 1, 1, function() rect(-16, -28, 32, 20, 'FFF9EA') for i = 0, 2 do rect(-12, -24 + i * 4.4, 23 - i * 6, 1.2, '6E4A2E') end rrect(-26, -11, 52, 7, 3, '2E2721') poly({ -23, -5, 23, -5, 32, 15, -32, 15 }, '4A3E34') for j = 0, 2 do for i = 0, 7 do dot(-20 - j * 2.4 + i * (5.7 + j * 0.7), -1 + j * 5.4, 1.9, cream) end end end)
    end, paper = F.fade('3A3129', '1B1713'),
}
