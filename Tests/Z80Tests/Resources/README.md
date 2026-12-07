# Z80 conformance test data

Test-only resources. They are never linked into the apps or embedded builds.

| File | What it is | Source | Licence |
|---|---|---|---|
| `Fuse/tests.in`, `Fuse/tests.expected` | Per-instruction CPU tests from the Fuse emulator: start state, expected end state, memory and bus timing events | https://sourceforge.net/p/fuse-emulator/fuse/ci/master/tree/z80/tests/ (downloaded 2026-12-06) | GPL-2.0-or-later |
| `Zex/zexdoc.com`, `Zex/zexall.com` | Frank D. Cringle's Z80 instruction exerciser (CP/M programs); zexdoc checks documented flags, zexall all flags | https://github.com/anotherlin/z80emu/tree/master/testfiles (downloaded 2026-12-06) | GPL-2.0-or-later |

SHA-256:

```
9f36e866f22e72ff1f8bf2100bf70ffbf58edd97b453500aab60acf1f403ebbb  Fuse/tests.in
15a6946f4addcf97e137b5bdd1d5fdb08124ff91f1b169f36a8bf4afe4bab6e4  Fuse/tests.expected
34923a7ed82285d3038b2d54bd64899e12173eebb61f9d07b4fc72e78af2ae8f  Zex/zexdoc.com
6e2da55147a04f28d303d5da6a1e6b771557ac244653590a0f24a2d39c8537e8  Zex/zexall.com
```
