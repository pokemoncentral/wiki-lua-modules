-- Modulo per le chiamate interne ai template collegamento

local l = {}

-- stylua: ignore start
local txt = require('Wikilib-strings')
local tab = require('Wikilib-tables')
local css = require('Css')
-- stylua: ignore end

--[[

Template:ColoreTipo

Tipo su sfondo colorato. Lo sfondo è il nome di un colore, con la tonalità:
se manca è quello del tipo. Il testo nero o bianco lo sceglie il CSS.

--]]
l.colorType = function(type, color, shade)
    return txt.interp(
        '<span class="bg text-auto" style="--bg: ${bg}; padding: 0.1ex 0.3em 0.2ex 0.3em;">[[${type}]]</span>',
        { type = txt.fu(type), bg = css.color(color or type, shade) }
    )
end

l.color_type, l.typeColor, l.type_color = l.colorType, l.colorType, l.colorType

--[[

Template:Acolore

Collegamento all'abilità con scritta nera

--]]
l.aColor = function(ability, name)
    return txt.interp(
        '[[${ability}|<span class="text-black">${name}</span>]]',
        { ability = ability, name = name or txt.fu(ability) }
    )
end

l.a_color = l.aColor

--[[

Template:Bag

Returns the sprite of an item with a link to its page. The item name is case
sensitive because the module can't handle something like 'Fune di Fuga'.

The second parameter is for all optional named arguments. Done this way because
they are (potentially) many, all optional and each one may be there
independently of the others.

--]]
local NOSPRITEITEMS = {
    "Genefurioso",
    "Fiocco Pois",
    "Messaggio Visione",
    "Messaggio Surf",
    "Messaggio Ritratto",
    "Messaggio Musica",
    "Messaggio Morph",
    "Messaggio Fiore",
    "Messaggio Eon",
    "Messaggio Dolce",
    "Messaggio Cielo",
    "Messaggio Azzurro",
    "Bacca Misteriosa",
    "Bacca Miracolo",
    "Bacca Menta",
    "Bacca Ghiaccio",
    "Bacca Bruciata",
    "Bacca Amara",
    "Baccantiveleno",
    "Baccantiparalisi",
    "Bacca Oro",
    "Bacca",
}

l.bag = function(item, args)
    args = args or {}
    if tab.search(NOSPRITEITEMS, item) then
        return ""
    else
        return txt.interp(
            "[[File:${item} Sprite Zaino.png|${size}|${item}|link=${link}]]",
            {
                item = item,
                link = args.link
                    or (item == "Perla" and "Perla (strumento)" or item),
                size = "24px",
            }
        )
    end
end

--[[

Template:tt

Used to add a tooltip to a text.

--]]
l.tt = function(text, title)
    return table.concat({
        '<span class="explain tooltips" title="',
        title,
        '">',
        text,
        "</span>",
    })
end

return l
