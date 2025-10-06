# Lab2

Маленький C++ проект з `Makefile`, `CMakeLists.txt` та прикладними `rules.ninja`/`build.ninja`.

### 1) Використання Makefile
```
make  
./bin/app
```

### 2) Використання CMake + Ninja
```
cmake -S . -B build -G Ninja  
cmake --build build  
./build/app
```

### 3) Використання ручного build.ninja
```
ninja -f build.ninja  
./bin/app
```
