----------------------------------------------------------------------------------------------------
--- Initialize this mod's globals
----------------------------------------------------------------------------------------------------

local const = require('lib.constants')

---@class dico.Mod
---@field other_mods table<string, string>
---@field settings ff2.ModSettings
---@field DiCo dico.DiCo
---@field Gui dico.Gui
---@field DescGui dico.DescGui
local This = {
    other_mods = {
        compaktcircuit = 'compaktcircuit',
        ['compaktcircuit-factorio21'] = 'compaktcircuit',
        ['compakt-circuits-redux'] = 'compaktcircuit',
    },
    remote_apis = {
        PickerDollies = 'picker_dollies',
        compaktcircuit = 'compaktcircuit',
    },
    settings = require('lib.settings'),
}

function This.boot()
    This.DiCo = require('scripts.dico')
    This.Gui = require('scripts.gui')
    This.DescGui = require('scripts.desc-gui')
end

--------------------------------------------------------------------------------
-- Framework intializer
--------------------------------------------------------------------------------

---@return FrameworkConfig config
function This.framework_init()
    return {
        -- prefix is the internal mod prefix
        prefix = const.prefix,
        -- prefix for log messages
        log_prefix = const.log_prefix,
        -- name is a human readable name
        name = const.name,
        -- The filesystem root.
        root = const.root,
        -- Remote interface name
        exported_api_name = const.dico_name,
    }
end

function This:init()
end

return This
