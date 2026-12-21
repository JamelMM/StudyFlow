{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load({
  config: {
    // Keep missing-glyph lookups on our own host instead of fonts.gstatic.com.
    // StudyFlow bundles DejaVu Sans for the symbols its content uses.
    fontFallbackBaseUrl: "assets/fonts/fallback/",
  },
});
