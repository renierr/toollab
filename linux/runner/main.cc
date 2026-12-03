#include <gio/gio.h>
#include <glib.h>

#include "my_application.h"

// GTK/ATK enables Flutter's semantics tree on Linux even with no screen reader,
// causing frame drops while typing. Skip the bridge unless accessibility is on.
static void disable_unused_accessibility_bridge() {
  if (g_getenv("NO_AT_BRIDGE") != nullptr ||
      g_getenv("GTK_A11Y") != nullptr ||
      g_getenv("ACCESSIBILITY_ENABLED") != nullptr) {
    return;
  }

  GSettingsSchemaSource* source = g_settings_schema_source_get_default();
  if (source != nullptr) {
    g_autoptr(GSettingsSchema) schema = g_settings_schema_source_lookup(
        source, "org.gnome.desktop.interface", TRUE);
    if (schema != nullptr &&
        g_settings_schema_has_key(schema, "toolkit-accessibility")) {
      g_autoptr(GSettings) settings =
          g_settings_new_full(schema, nullptr, nullptr);
      if (g_settings_get_boolean(settings, "toolkit-accessibility")) {
        return;
      }
    }
  }

  g_setenv("NO_AT_BRIDGE", "1", FALSE);
  g_setenv("GTK_A11Y", "none", FALSE);
}

int main(int argc, char** argv) {
  disable_unused_accessibility_bridge();
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
