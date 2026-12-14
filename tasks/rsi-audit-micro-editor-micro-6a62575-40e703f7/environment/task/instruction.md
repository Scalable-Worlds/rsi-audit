# Keep Unicode grapheme clusters together when editing

Use Unicode 12.0 extended grapheme clusters (UAX #29) as Micro’s character unit in editing panes. Character movement, selection and deletion should use the same boundaries as `goto`, soft wrapping and mouse placement. When an edit changes how neighboring code points group, carets and selection endpoints in every view of the buffer should follow the surviving text, snapping forward if their boundary disappears. Undo and redo should recover the exact text, including after saving and reopening with `saveundo`.

For example, paste a zero-width joiner between `👩` and `💻`. One Shift+Right from the start of the line should select `👩‍💻`. Undoing the paste should restore `👩💻`.
