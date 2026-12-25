-- 2001: A Space Odyssey (1968): siyah dikilitaş, hizalanan gök cisimleri, kırmızı göz, yıldız geçidi
local _ENV = F.env()
local red = 'FF3A24'
local function eye(x, y, r) dot(x, y, r, 'B9BEC4') dot(x, y, r * 0.9, '08080A') glow(x, y, r, red, 0.95) dot(x, y, r * 0.42, 'D81E10') dot(x, y, r * 0.16, 'FFE08A') end
theme {
    font = 'URW Gothic', data = 'Liberation Sans', radius = 2,
    text = 'F2F3F5', dim = '9298A2', label = 'D5D9DE', accent = 'FF8A70', warn = 'F6B648', crit = 'FF5038',
    bars = { 'F2F3F5', '5AA8E8', 'F08A3A', '9A8AE0', red }, net = { '5AA8E8', red },
    names = { system = 'Logic Memory Center', net = 'AE-35 Unit', io = 'Pod Bay', proc = 'Hibernation', weather = 'Jupiter, and Beyond' },
    core = function(i) return ({ 'COM', 'MEM', 'NAV', 'VEH' })[i] or 'SYS ' .. i end, title_h = 26,
    title = F.icon_title(function(x, y) eye(x, y, 7) end, 'F2F3F5', { bold = false, size = 16.5, rule = '5A606A' }),
    -- yarık ekran renk koridoru
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 1, w, h - 2, '22252B') if ghost > pct then rect(x, y + 1, w * ghost / 100, h - 2, c, 0.3) end local l = w * pct / 100 grad(x, y + 1, l, (h - 2) / 2, { { 0, c, 0.2 }, { 1, c } }, true) grad(x, y + h / 2, l, (h - 2) / 2, { { 0, c, 0.1 }, { 1, c, 0.7 } }, true) rect(x, y + h / 2 - 0.5, l, 1, 'FFFFFF', 0.85) for i = 1, l // 14 do rect(x + i * 14 - 5, y + 2 + i * 3 % 5, 5, 1.4, 'FFFFFF', 0.7) end end,
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, '020308') F.stars(307, 90, 0, 0, W, 204, 'E9F0FA') glow(300, 66, 90, 'FFF4D8', 0.9) dot(300, 66, 13, 'FFFBEE') dot(300, 24, 7, 'B9A88A') F.wedge(300, 24, 7, math.pi, 2 * math.pi, '4A4236')
        dot(300, 214, 92, '2A5E9E') oval(276, 160, 30, 9, '6E9AC4', 0.6, -0.2) oval(332, 172, 36, 8, 'DCE9F4', 0.5, 0.15) ring(300, 214, 92, '9AD0FA', 1.8, 0.9, math.pi, 2 * math.pi)
        poly({ 284, 62, 316, 62, 319, 148, 281, 148 }, '000000') line({ 284, 62, 316, 62 }, '6E7684', 1) line({ 316, 62, 319, 148 }, '3E444E', 1)
        local a = second() * 0.1 at(384, 62, a, 1, 1, function() ring(0, 0, 21, 'D5D9DE', 5) ring(0, 0, 21, '7E848E', 1) line({ -20, 0, 20, 0 }, 'D5D9DE', 2.4) line({ 0, -20, 0, 20 }, 'D5D9DE', 2.4) dot(0, 0, 5, 'F2F3F5') end) eye(50, 172, 17)
        text('DAISY, DAISY', 78, 176, 10, '9298A2', 'l', false, 'Liberation Sans') F.stamp(PAD - 2, 72, { size = 62, c = 'F2F3F5', c2 = 'FF8A70', bold = false })
    end, paper = F.fade('15181E', '07080B'),
}
