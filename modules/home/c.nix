{pkgs, ...}:
{
  home.packages = with pkgs; [
    # Compilers
    gcc
    emscripten

    # Debug/reverse
    gdb
    valgrind
    ghidra

    # Build systems
    cmake
    gnumake
    automake
    autoconf
    scons

    # Packages
    pkg-config    
    sfml_2
    csfml_2
    SDL2.dev
    freetype
    simgrid

    # riscv toolchain requirements
    bison
    flex
    gmp
    mpfr
    libtool
    gperf
    patchutils
    bc
    zlib
    zlib.dev
    expat
    dtc
    libmpc
    gawk

    # Other
    man-pages
    man-pages-posix
    clang-tools
  ];
}
