# hfim-probe-openocd

The probe package for boards that OpenOCD 0.12 or newer serves as it ships
in Debian. It holds no binary, only the manifest hfim reads to start
OpenOCD with the board's config and wait for its GDB ports.

```bash
hfim probe install hfim-probe-openocd@0.12.0     # or `hfim setup` in a template that pins it
```

`install.sh` only checks that `openocd` on PATH is 0.12 or newer.
