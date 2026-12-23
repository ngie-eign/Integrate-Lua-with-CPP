#include <filesystem>
#include <iostream>
#include <lua.hpp>

int main(int, char **argv)
{
    // ngie: added to deal with exe being called from an arbitrary directory.
    std::filesystem::path exe_path = argv[0];
    auto bindir = exe_path.parent_path();
    auto script_path = (bindir.empty() ? "." : bindir) / "script.lua";

    lua_State *L = luaL_newstate();
    luaL_openlibs(L);
    if (luaL_loadfile(L, script_path.c_str()) || lua_pcall(L, 0, 0, 0))
    {
        std::cout << "Error: " << lua_tostring(L, -1) << std::endl;
        lua_pop(L, 1);
    }
    lua_close(L);
    return 0;
}
