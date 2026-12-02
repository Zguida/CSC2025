# CSC2025 — x86/x64 MASM Assembly Projects

Archive of Visual Studio solutions and Microsoft Macro Assembler (MASM) exercises/assignments from **CSC2025**, containing compiled debug artifacts alongside source files.

## Structure

- `CSC2025.sln` — Visual Studio solution grouping the assembly projects.
- `AtoI/` — ASCII-to-integer conversion (`main.asm`).
- `Conditional/` — Conditional branching / control flow (`Conditional.asm`).
- `Exchange/` — Data swapping / exchange operations (`main.asm`).
- `Fibonacci/` — Fibonacci sequence computation (`main.asm`).
- `Final/` — Multi-file final project (`main.asm`, `AToI.asm`, `IToA.asm`, `ReadConsole.asm`, `WriteConsole.asm`).
- `HelloWorld/` — Basic console output (`HelloWorld.asm`).
- `Loop/` — Loop constructs and iteration (`main.asm`).
- `MASM/` — Starter/sandbox MASM project (`main.asm`).
- `PrintLine/` — Line printing routine (`main.asm`).
- `Debug/` & `x64/Debug/` — Build outputs, `.pdb` symbol files, `.ilk`, `.log`, and `.tlog` build logs.

## Tooling & Notes

- **Language / Toolchain:** x86 / x64 MASM via Visual Studio (`.vcxproj`, `.sln`).
- **Archive Note:** Includes intermediate and debug build directories (`Debug/`, `x64/Debug/`) generated during development.
