#include <gdk/gdk.h>

#ifdef GDK_WINDOWING_WAYLAND
#include <dlfcn.h>
#include <gdk/gdkwayland.h>

// Flutter 3.47 calls GDK with an empty name while realizing FlView, before
// Dart can choose a cursor. Wayland treats it as a missing theme entry.
// Remove this runner-local override when Flutter initializes a named cursor.
extern "C" G_MODULE_EXPORT GdkCursor* gdk_cursor_new_from_name(
    GdkDisplay* display, const gchar* name) {
  static const auto lookup =
      reinterpret_cast<decltype(&gdk_cursor_new_from_name)>(
          dlsym(RTLD_NEXT, "gdk_cursor_new_from_name"));
  g_return_val_if_fail(lookup != nullptr, nullptr);

  if (name != nullptr && *name == '\0' && GDK_IS_WAYLAND_DISPLAY(display)) {
    name = "default";
  }
  return lookup(display, name);
}
#endif
