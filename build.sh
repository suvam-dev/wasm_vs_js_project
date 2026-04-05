emcc sum.cpp -O3 -s WASM=1 -s EXPORTED_FUNCTIONS="['_sum', '_heavyMath']" --no-entry -o module.wasm
