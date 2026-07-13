# Wayland Support

GRE now includes support for running samples in Wayland environments, with automatic fallback to X11/XWayland.

## How It Works

The platform abstraction layer (`platform.hpp`/`platform.cpp`) provides:

1. **Automatic detection** of WAYLAND_DISPLAY vs DISPLAY environment variables
2. **GLFW initialization hints** to prefer Wayland if available
3. **Graceful fallback** to X11 or XWayland if Wayland is unavailable
4. **Platform info logging** for debugging

## Building with Wayland Support

### On Linux (Debian/Ubuntu)

Install Wayland development packages:
```bash
sudo apt install libwayland-dev libwayland-egl-dev libegl1-mesa-dev libgles2-mesa-dev libglfw3-dev
```

Rebuild GLFW (if your system package lacks Wayland support):
```bash
git clone https://github.com/glfw/glfw.git
cd glfw
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release -DGLFW_BUILD_WAYLAND=ON -DGLFW_BUILD_X11=ON ..
cmake --build . && sudo cmake --install .
```

Rebuild GRE:
```bash
cd /path/to/gre
mkdir build && cd build
cmake -DCMAKE_BUILD_TYPE=Release ..
cmake --build .
```

During CMake configuration, you'll see:
```
 - Wayland/EGL support detected
```

If Wayland is not available, the build will proceed without it (no errors).

## Running Samples

### In Wayland
Simply run samples normally in a Wayland session:
```bash
./bin/BasicSceneManipulation
```

Output will show:
```
Platform: Wayland (GLFW Wayland backend available)
```

### In X11
If you're in X11 or have Wayland but Wayland support isn't available in GLFW:
```bash
./bin/BasicSceneManipulation
```

Output will show:
```
Platform: X11/XWayland
```
or if using Wayland with XWayland fallback:
```
Platform: Wayland (XWayland fallback will be used via X11)
```

## Platform API

The `gre::Platform` class provides utilities for samples and applications:

```cpp
#include "platform.hpp"

// Initialize platform hints before glfwInit()
gre::Platform::initHints();

// Query detected display server
std::string server = gre::Platform::getDisplayServer();  // "wayland", "x11", or "none"

// Check if native Wayland support is available
bool hasWayland = gre::Platform::hasWaylandSupport();

// Get human-readable platform info
std::string info = gre::Platform::getPlatformInfo();
fprintf(stderr, "%s\n", info.c_str());
```

## Implementation Details

- **Wayland detection**: Environment variable checks (WAYLAND_DISPLAY, DISPLAY)
- **GLFW hints**: Only set if GLFW_PLATFORM constants are available (GLFW 3.4+)
- **Compilation flags**: HAVE_WAYLAND define when Wayland packages are detected
- **Fallback behavior**: GLFW automatically chooses the best available backend if no hint is set

## Troubleshooting

**Sample fails to run in Wayland:**
- Ensure GLFW is built with Wayland support: `glfw-info` or check GLFW build logs
- Check that Wayland packages (libwayland-dev, libwayland-egl-dev) are installed
- Verify XWayland is available as fallback: `which Xwayland`

**Platform detection shows X11 even in Wayland:**
- This is likely because Wayland detection requires DISPLAY variable be unset
- Check: `echo $WAYLAND_DISPLAY $DISPLAY` (first should be set, second empty)
- If both are set, GLFW will prefer X11; this is intentional to avoid conflicts

**Compilation error about undefined Wayland symbols:**
- Ensure pkg-config can find Wayland packages: `pkg-config --list-all | grep wayland`
- If not found, install libwayland-dev and retry cmake

## References

- [GLFW Platform Support](https://www.glfw.org/docs/latest/compile.html#compile_options)
- [Wayland Protocol](https://wayland.freedesktop.org/)
- [XWayland](https://wayland.freedesktop.org/xserver.html)
