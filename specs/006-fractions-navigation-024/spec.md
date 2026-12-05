# Typst Studio 0.2.4

## Requirements and acceptance

- Both native apps expose an Insert Large Inline Fraction command. It inserts portable Typst markup with display-size math and bounds-based vertical edges scoped to the fraction. Adjacent lines gain space according to the actual math height. Existing files are changed only by invoking the command. Validate with ordinary versus large fractions and the lines immediately before and after.
- Both apps show a temporary highlight on the mapped source span or character and at the PDF destination. Keep the existing mapping protocol, included-file behavior and preview entry. Verify Unicode graphemes, repeat formulas and cross-file jumps. If PDF text geometry does not resolve, mark the mapped point without implying a character was identified.
- Bundle locally built Windows ARM64 and x64 installers and a macOS ARM64 DMG, all 0.2.4. Push source to GitHub. Publish binaries only after user approval following local testing. Use no Actions and clear build staging after verification.

## Plan

1. Reuse Typst's `display` and scoped `text` bounds, following the approach used in [breather](https://github.com/nathan-ed/typst-package-breather). Expose the portable snippet in the native Typeset menus and provide a local demo.
2. Keep Tinymist's rendered-point and source-span mapping. Use AppKit temporary attributes and a PDFKit page-coordinate overlay on macOS, Scintilla indicators and PDFium glyph bounds on Windows. Do not fork the compiler or add a runtime package dependency.
3. Exercise existing mapping and native tests together with focused tests for the changed behavior. Build, package, verify versions and hashes, push source and clean staging.

References: [inline display fractions](https://github.com/typst/typst/discussions/3801), [Typst line-box issue](https://github.com/typst/typst/issues/1028), [Tinymist](https://github.com/Myriad-Dreamin/tinymist), [TeXstudio navigation](https://github.com/texstudio-org/texstudio/blob/master/utilities/manual/source/viewing.md).
