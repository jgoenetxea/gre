#ifndef PLATFORM_H
#define PLATFORM_H

#include <string>

namespace gre
{

/**
 * Platform initialization helper for cross-environment window/context creation.
 * Provides automatic fallback between Wayland and X11/XWayland based on environment.
 */
class Platform
{
public:
    /**
     * Query the detected display server environment.
     * @return "wayland" if WAYLAND_DISPLAY is set, "x11" if DISPLAY is set, "none" if neither.
     */
    static std::string getDisplayServer();

    /**
     * Initialize platform preferences for GLFW before glfwInit().
     * On Wayland systems, hints GLFW to prefer Wayland if available;
     * otherwise GLFW falls back to X11 or XWayland automatically.
     *
     * This function should be called before glfwInit().
     */
    static void initHints();

    /**
     * Check if Wayland support is available in GLFW.
     * @return true if GLFW was built with Wayland support.
     */
    static bool hasWaylandSupport();

    /**
     * Get human-readable platform info for logging.
     * @return A string describing the current platform configuration.
     */
    static std::string getPlatformInfo();
};

} // namespace gre

#endif // PLATFORM_H
