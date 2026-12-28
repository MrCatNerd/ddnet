setup:
    cmake -Bbuild -GNinja

build:
    cmake --build build -j $(nproc)

compile-commands:
    cmake -Bbuild -GNinja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
    ln -sfn build/compile_commands.json compile_commands.json

run:
    ./build/DDNet
