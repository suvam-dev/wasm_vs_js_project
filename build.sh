#!/bin/bash
emcc cpp/sum.cpp -o wasm/module.wasm -s EXPORTED_FUNCTIONS='["_sum", "_heavyMath"]' -s EXPORTED_RUNTIME_METHODS='["cwrap"]' --no-entry
