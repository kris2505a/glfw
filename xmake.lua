target("GLFW")
    set_kind("shared")
    set_languages("c99")
    set_warnings("none")

    -- Include directories
    add_includedirs("include", "src", {public = true})

    -- Shared base source files
    add_files(
        "src/context.c",
        "src/init.c",
        "src/input.c",
        "src/monitor.c",
        "src/null_init.c",
        "src/null_joystick.c",
        "src/null_monitor.c",
        "src/null_window.c",
        "src/platform.c",
        "src/vulkan.c",
        "src/window.c"
    )

    -- Export GLFW symbols when building as a dynamic library
    add_defines("_GLFW_BUILD_DLL")

    -- Linux (X11)
    if is_plat("linux") then
        set_fpmodels("pic")
        add_defines(
          "_GLFW_X11",
          "_POSIX_C_SOURCE=200809L"
        )


        add_files(
            "src/x11_init.c",
            "src/x11_monitor.c",
            "src/x11_window.c",
            "src/xkb_unicode.c",
            "src/posix_module.c",
            "src/posix_time.c",
            "src/posix_thread.c",
            "src/glx_context.c",
            "src/egl_context.c",
            "src/osmesa_context.c",
            "src/linux_joystick.c",
            "src/posix_poll.c"
        )

        add_syslinks(
            "pthread",
            "m",
            "dl",
            "X11",
            "Xcursor",
            "Xrandr",
            "Xinerama",
            "Xi"
        )

    -- macOS (Cocoa)
    elseif is_plat("macosx") then
        set_fpmodels("pic")
        add_defines("_GLFW_COCOA")

        add_files(
            "src/cocoa_init.m",
            "src/cocoa_monitor.m",
            "src/cocoa_window.m",
            "src/cocoa_joystick.m",
            "src/cocoa_time.c",
            "src/nsgl_context.m",
            "src/posix_thread.c",
            "src/posix_module.c",
            "src/osmesa_context.c",
            "src/egl_context.c"
        )

        add_frameworks(
            "Cocoa",
            "IOKit",
            "CoreFoundation",
            "CoreVideo"
        )

    -- Windows (Win32)
    elseif is_plat("windows") then
        add_defines(
            "_GLFW_WIN32",
            "_CRT_SECURE_NO_WARNINGS"
        )

        add_files(
            "src/win32_init.c",
            "src/win32_joystick.c",
            "src/win32_module.c",
            "src/win32_monitor.c",
            "src/win32_time.c",
            "src/win32_thread.c",
            "src/win32_window.c",
            "src/wgl_context.c",
            "src/egl_context.c",
            "src/osmesa_context.c"
        )

        add_syslinks(
            "gdi32",
            "user32",
            "shell32"
        )
    end

    -- Address Sanitizer configuration if mode is set to debug
    if is_mode("asan", "debug-as") then
        set_symbols("debug")
        set_optimize("none")
        set_policy("build.sanitizer.address", true)
    end
