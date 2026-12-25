-- Ran (1985): yanan kale, sarı-kırmızı-mavi sancaklı süvariler, bulutlar, uçurumdaki kör
local _ENV = F.env()
local Y, R, B, blk = 'F2BE2A', 'D82E24', '2E5EB0', '120E0C'
theme {
    font = 'Noto Serif CJK JP', data = 'Lato', radius = 1,
    text = 'F8EEDA', dim = 'B9A48E', label = Y, accent = 'FFD85A', warn = 'F29E3C', crit = 'FF5E4C',
    bars = { R, Y, '5E90E0', '978A80', 'F07A36' }, net = { '5E90E0', R },
    names = { system = '乱  Hidetora’s Domain', net = '伝令  Messengers', io = '第三の城  Third Castle', proc = '三兄弟  Three Sons', weather = '雲  Gathering Clouds' },
    core = function(i) return ({ 'Taro', 'Jiro', 'Saburo', 'Kaede' })[i] or 'Core ' .. i end, title_h = 27,
    title = function(y, name, note, i) local c = ({ Y, R, '5E90E0' })[i % 3 + 1] rect(PAD, y + 1, 1.6, 22, 'F8EEDA') rect(PAD + 1.6, y + 1, 9, 19, c) text(name, PAD + 20, y + 16, 14, 'F8EEDA', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'B9A48E', 'r', false, 'Lato') end rect(PAD + 20, y + 21.5, F.INNER - 20, 1, c, 0.8) end,
    -- sashimono sancak dizisi
    bar = F.cells(7, function(x, y, h, c, a, i) rect(x, y - 0.4, 1, h + 0.8, a == 1 and 'F8EEDA' or c, a) rect(x + 1, y + (a == 1 and (i + second()) % 2 * 0.8 or 0), 4.2, 7.6, c, a) end, '4E3C34', 0.95),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '4A3A4A' }, { 0.6, 'E8763A' }, { 1, 'F8C86A' } }) local t = second() for i = 0, 11 do local k = i / 11 dot(302 + math.sin(i * 1.7 + t / 7) * 40, 50 - k * 60, 26 + k * 30, '1E1618', 0.5) end glow(302, 110, 120, 'FF8A2A', 0.8)
        for i = 0, 11 do local x, h_ = 246 + i * 10.4, 34 + (i * 11 + t * 7) % 32 F.blob({ x - 9, 142, x - 8, 142 - h_ * 0.5, x + math.sin(t + i) * 6, 138 - h_ * 1.5, x + 8, 142 - h_ * 0.5, x + 9, 142 }, i % 2 == 0 and 'FF7A22' or 'FFB43A', 0.9) end for i = 0, 2 do local w_, y = 94 - i * 26, 150 - i * 30 rect(302 - w_ / 2, y - 18, w_, 20, 'E3D6C2') for k = 0, w_ // 14 - 1 do rect(306 - w_ / 2 + k * 14, y - 13, 6, 10, 'FF8A2A') end F.blob({ 302 - w_ / 2 - 15, y - 16, 302 - w_ / 2 + 5, y - 30, 302 + w_ / 2 - 5, y - 30, 302 + w_ / 2 + 15, y - 16, 302, y - 21 }, blk) end poly({ 240, 170, 250, 148, 354, 148, 366, 170 }, '4A3E38')
        rect(0, 166, W, 38, '3A3420') for i, q in ipairs({ { 188, Y }, { 222, Y }, { 256, R }, { 290, R }, { 324, R }, { 358, B }, { 392, B } }) do local x, y = q[1] + math.sin(t / 3 + i) * 2, 192 + i % 2 * 6 F.horse(x, y, 0.42, blk, blk, { run = (t + i) % 2 == 0 }) rect(x - 4, y - 66, 1.4, 34, blk) rect(x - 3, y - 66, 10, 23, q[2]) end
        F.veil('5A3E40', 200, 166, 0.65) F.stamp(PAD - 2, 72, { size = 56, c = 'FFF6E4', c2 = Y, c3 = 'F8EEDA', sub = 'Noto Serif CJK JP' }) text('乱', 70, 192, 46, R, 'c', true, 'Noto Serif CJK JP')
    end, paper = F.fade('34231E', '160E0C'),
}
