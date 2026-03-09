# Phantom-Frida Anti-Detection Techniques

Comprehensive documentation of anti-detection techniques employed by phantom-frida.

## Detection Vectors (16 Total)

### Vectors 1-8: String-Based Detection

1. **Binary name** - Replaces "frida-server", "frida-agent", "frida-helper"
2. **Package name** - Changes "re.frida.*" to "re.<custom>.*"
3. **Library name** - Renames "libfrida-agent.so"
4. **Symbol name** - Modifies exported symbols
5. **Thread name** - Changes "gmain", "gdbus", "pool-spawner"
6. **File path** - Modifies "/data/local/tmp/frida-server"
7. **SELinux context** - Changes "frida_file", "frida_memfd" labels
8. **memfd name** - Renames from "frida-*" to "jit-cache"

### Vectors 9-12: Behavioral Detection

9. **Port detection** - Custom port instead of 27042
10. **Hook detection** - Disables certain libc hooks
11. **Memory pattern** - Modifies allocation patterns
12. **Syscall pattern** - Alters syscall sequences

### Vectors 13-16: Advanced Detection

13. **Timing analysis** - Adds jitter
14. **Stack trace** - Modifies stack frames
15. **Exception handling** - Custom handlers
16. **Code integrity** - Bypasses CRC/hash checks

## Extended Mode Binary Cleaning

**Server**: 14 residual strings cleaned
**Agent**: 162 residual strings cleaned
**Gadget**: 156 residual strings cleaned

Replacements:
- `"frida\0"` → `"libgc\0"`
- `"Frida\0"` → `"Xbndl\0"`
- `"FRIDA\0"` → `"XBNDL\0"`

## Build Artifacts

- **Server**: ~50MB (22MB compressed)
- **Gadget**: ~87MB (28MB compressed)
- **Format**: ELF 64-bit ARM aarch64
- **Stripped**: Yes

## Compilation Time

- **First build**: ~30-35 minutes (includes NDK download)
- **Subsequent**: ~13-20 minutes (NDK cached)
- **Extended overhead**: ~2-3 minutes

## Disk Requirements

- Android NDK r25c: ~1.5GB
- Frida source: ~500MB
- Build artifacts: ~2GB
- Output binaries: ~400MB
- **Total**: ~4.5GB (recommend 20GB free)
