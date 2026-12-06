local currency = {}

local function norm(s)
    return (s or ''):gsub('%c', ''):lower():gsub('%s+', ' ')
                    :gsub('^%s+', ''):gsub('%s+$', '')
end

local function title(s)
    return (s or ''):gsub("(%a)([%w_']*)", function(a, b)
        return a:upper() .. b:lower()
    end)
end

function currency.is_beastcoin(name)
    local s = norm(name)
    if s == '' then
        return false
    end
    return s:find('ancient beastcoin', 1, true) ~= nil
            or s == 'anc. beastcoin'
            or s == 'anc beastcoin'
            or s == 'anct. beastcoin'
            or s == 'anct beastcoin'
end

function currency.is_cur(name)
    local s = norm(name)
    return s:find('bronzepiece', 1, true) ~= nil
            or s:find('whiteshell', 1, true) ~= nil
            or s:find('byne bill', 1, true) ~= nil
            or s:find('silverpiece', 1, true) ~= nil
            or s:find('jadeshell', 1, true) ~= nil
            or currency.is_beastcoin(name)
end

function currency.is_hundo(name)
    local s = norm(name)
    if s:find('byne bill', 1, true) then
        return s:find('^100 ') ~= nil or s:find('one hundred', 1, true) ~= nil
    end
    if s:find('silverpiece', 1, true) then
        return s:find('montiont', 1, true) ~= nil or s:find('m.', 1, true) ~= nil
    end
    if s:find('jadeshell', 1, true) then
        return s:find('lungo-nango', 1, true) ~= nil or s:find('l.', 1, true) ~= nil
    end
    return false
end

function currency.to_units(name, qty)
    qty = tonumber(qty) or 0
    return currency.is_hundo(name) and (100 * qty) or qty
end

-- Groups 1- and 100-piece currency under the same name.
function currency.base_cur(name)
    if currency.is_beastcoin(name) then
        return 'Ancient Beastcoin'
    end
    local s = norm(name)
    if s:find('byne bill', 1, true) then
        return 'Byne Bill'
    end
    if s:find('whiteshell', 1, true) or s:find('jadeshell', 1, true) then
        return 'Whiteshell'
    end
    if s:find('bronzepiece', 1, true) or s:find('silverpiece', 1, true) then
        return 'Bronzepiece'
    end
    return title(name)
end

local DISPLAY = {
    ['Ancient Beastcoin'] = { 'Ancient Beastcoin', 'Beastcoin' },
    ['Bronzepiece'] = { 'Ordelle Bronzepiece', 'Bronze' },
    ['Whiteshell'] = { 'Tukuku Whiteshell', 'Tukus' },
    ['Byne Bill'] = { 'One Byne Bill', 'Byne' },
}

function currency.display_cur(base)
    local names = DISPLAY[base]
    return names and names[1] or base
end

function currency.short_cur(base)
    local names = DISPLAY[base]
    return names and names[2] or base
end

return currency
