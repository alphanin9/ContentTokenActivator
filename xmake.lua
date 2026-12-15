set_project("Content token activator")
set_version("1.2.0", { build = "%y%m%d%H" })

set_plat("windows")
set_arch("x64")
set_languages("c++latest")
set_symbols("debug")
set_strip("all")
set_optimize("fastest")
set_runtimes("MD")
add_cxxflags("/GR-")

add_repositories("cp2077-repo https://github.com/alphanin9/cp2077-xmake-repo.git")
add_requires("red4ext-sdk", "red-lib", "semver")

local cp2077_path = os.getenv("CP2077_PATH")

target("Content token activator")
    set_default(true)
    set_kind("shared")
    set_warnings("more")
    add_files("src/**.cpp")
    add_headerfiles("src/**.hpp")
    add_includedirs("src/")
    add_packages("red4ext-sdk", "red-lib", "semver")
    set_filename("ContentTokenActivator.dll")
    add_files("src/**.rc")
    add_syslinks("Version", "User32")
    add_defines("WINVER=0x0601", "WIN32_LEAN_AND_MEAN", "NOMINMAX")
    set_configdir("src")
    add_configfiles("config/ProjectTemplate.hpp.in", { prefixdir = "Config" })
    add_configfiles("config/ProjectMetadata.rc.in", { prefixdir = "Config" })
    set_configvar("NAME", "Content token activator")
    set_configvar("DESC", "Content token activator for Cyberpunk 2077")
    set_configvar("AUTHOR_NAME", "not_alphanine")

    add_cxxflags("/Oi", "/Os", "/GL")
    add_ldflags("/LTCG")
    set_rundir(path.join(cp2077_path, "bin", "x64"))

    on_package( function (target)
        os.rm("packaging/*")
        os.rm("packaging_pdb/*")

        os.mkdir("packaging/red4ext/plugins/ContentTokenActivator")
        os.mkdir("packaging/bin/x64/plugins/cyber_engine_tweaks/mods/ContentTokenActivator")

        os.cp("LICENSE.md", "packaging/red4ext/plugins/ContentTokenActivator")
        os.cp("THIRDPARTY_LICENSES.md", "packaging/red4ext/plugins/ContentTokenActivator")

        os.cp("scripting/*", "packaging/bin/x64/plugins/cyber_engine_tweaks/mods/ContentTokenActivator")

        local target_file = target:targetfile()

        os.cp(target_file, "packaging/red4ext/plugins/ContentTokenActivator")
        os.mkdir("packaging_pdb/red4ext/plugins/ContentTokenActivator")

        os.cp(path.join(
            path.directory(target_file),
            path.basename(target_file) .. ".pdb" -- Evil hack
        ), "packaging_pdb/red4ext/plugins/ContentTokenActivator")
    end)

add_rules("plugin.vsxmake.autoupdate")
