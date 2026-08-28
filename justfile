cc: build
  ./build/main

build:
  cmake --build build

cmake:
  cmake -S. -Bbuild -GNinja -DCMAKE_BUILD_TYPE=Debug --fresh

py:
  pytest -s

envrc:
  direnv allow
