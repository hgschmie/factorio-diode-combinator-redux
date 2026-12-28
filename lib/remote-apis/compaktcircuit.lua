--------------------------------------------------------------------------------
-- CompactCircuit (https://mods.factorio.com/mod/compaktcircuit) support
--------------------------------------------------------------------------------

local const = require('lib.constants')

---@class (partial) LuaRemote.InterfaceMap
---@field compaktcircuit CompaktCircuitRemoteInterface

---@class CompaktCircuitAddCombinatorParams
---@field name string
---@field packed_names string[]
---@field interface_name string

---@class CompaktCircuitRemoteInterface
---@field add_combinator fun(params: CompaktCircuitAddCombinatorParams)

local function ccs_init()
    if remote.interfaces['compaktcircuit'] and remote.interfaces['compaktcircuit']['add_combinator'] then
        remote.call('compaktcircuit', 'add_combinator', {
            name = const.dico_name,
            packed_names = { const.dico_name_packed },
            interface_name = const.dico_name,
        })
    end
end

return {
    on_init = ccs_init,
    on_load = ccs_init,
}
