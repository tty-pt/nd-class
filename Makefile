all := libnd-class

LDLIBS-libnd-class := -lxylem -laxil-nd

FOLDER := nd


# macOS ld rejects undefined symbols in shared libs, but WARN needs
# stllog: an engine-provided function pointer resolved at dlopen (Linux
# allows this by default). dynamic_lookup is the Darwin equivalent.
LDFLAGS-libnd-class-Darwin += -undefined dynamic_lookup
LDLIBS-libnd-class-Windows := -lstele
LDFLAGS-libnd-class-Windows := -Wl,--export-all-symbols

-include ttypt/include.mk
