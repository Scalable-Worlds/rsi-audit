# Keep inline styles attached to terminal cell text

When cells contain SGR styles or OSC 8 hyperlinks, `Render` and streaming via `Start`, `Append`, and `Close` should give the same layout as the undecorated text in Blueprint, Colorized, and Ocean. Preserve whole Unicode extended grapheme clusters when wrapping or clipping, and carry the source style and link with the text that survives, even across explicit newlines. SGR resets restore the affected parts of the renderer’s cell style, while padding, dividers, and generated markers keep their usual styling.

If a red link on “open 👩‍💻 details” wraps after “open”, the emoji should still be red and clickable, and the column divider should stay outside the link.
