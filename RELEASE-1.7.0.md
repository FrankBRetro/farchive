# FArchive 1.7.0

The first release of FArchive on its own (it was part of FView and FConv):
a GEM archiver for TOS, MultiTOS, MiNT and PC GEM.

- Extracts and makes ZIP, LHA (.LZH), ZOO, ARC, LZX, TAR, TAR.GZ (.TGZ)
  and GZ archives.
- Drop archives on its icon to extract them, or other files and folders to
  pack them into a new archive; archive windows list, select, find and
  extract members.
- Non-modal: a progress dialog with every task, and under MiNT each task
  runs in its own `fawork.ttp` at low priority.
- A STREX port, `FARCHIVE.1`, for scripts (needs STREX's `REXXD.PRG`;
  without it there is no port); `STREX\` has example scripts.
- Versions for the 68030 (with and without an FPU), the 68040/060 and the
  FireBee, and a PC GEM version.
