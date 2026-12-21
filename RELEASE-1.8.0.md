# FArchive 1.8.0

New since 1.7.0:

- **Archive > Remove Mac files...** takes macOS's own files out of the
  archive itself: `.DS_Store`, `._name`, `__MACOSX`, folder icons,
  `.Trashes`, `.Spotlight-V100`, `.fseventsd` and the like. It works for
  ZIP, LHA, ZOO, ARC, LZX, TAR and TAR.GZ. An archive without any isn't
  rewritten; one with nothing else is left alone. In a ZIP the members'
  extra fields (Unix owner and times) go too.
- *Skip Mac files* knows the same, longer list.
- LZX archives with merged groups: members can now be deleted; the group
  is packed again without them.
- STREX: a new `CLEANMAC` command; `LIST` no longer answers every good
  archive with an error.
