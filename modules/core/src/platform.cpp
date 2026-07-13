#include "platform.hpp"
#include <cstdlib>
#include <GLFW/glfw3.h>

namespace gre
{

std::string Platform::getDisplayServer()
{
    if (std::getenv("WAYLAND_DISPLAY"))
    {
        return "wayland";
    }
    else if (std::getenv("DISPLAY"))
    {
        return "x11";
    }
    return "none";
}

void Platform::initHints()
{
    // On Wayland systems, prefer the Wayland backend if GLFW supports it
    std::string displayServer = getDisplayServer();
    
    if (displayServer == "wayland")
    {
#ifdef GLFW_PLATFORM_WAYLAND
        glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_WAYLAND);
#endif
    }
    else if (displayServer == "x11")
    {
#ifdef GLFW_PLATFORM_X11
        glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);
#endif
    }
    // If neither hint is explicitly set, GLFW will choose the best available.
}

bool Platform::hasWaylandSupport()
{
#ifdef GLFW_PLATFORM_WAYLAND
    return glfwPlatformSupported(GLFW_PLATFORM_WAYLAND);
#else
    return false;
#endif
}

std::string Platform::getPlatformInfo()
{
    std::string info = "Platform: ";
    std::string displayServer = getDisplayServer();
    
    if (displayServer == "wayland")
    {
        info += "Wayland";
        if (hasWaylandSupport())
        {
            info += " (GLFW Wayland backend available)";
        }
        else
        {
            info += " (XWayland fallback will be used via X11)";
        }
    }
    else if (displayServer == "x11")
    {
        info += "X11/XWayland";
    }
    else
    {
        info += "Unknown (no display server detected)";
    }
    
    return info;
}

} // namespace gre
