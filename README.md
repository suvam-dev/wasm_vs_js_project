# JS vs WebAssembly Benchmark

A simple comparison project that benchmarks performance differences between **JavaScript** and **WebAssembly (WASM)** for computational tasks.

## 🚀 How to Run

### 1. Prerequisites (Install Emscripten)
If you don't have `emcc` installed, follow these steps to install it via **emsdk**:

1.  **Clone the SDK**:
    ```bash
    git clone https://github.com/emscripten-core/emsdk.git
    cd emsdk
    ```
2.  **Pull latest**:
    ```bash
    git pull
    ```
3.  **Install & Activate**:
    ```bash
    # Windows
    emsdk.bat install latest
    emsdk.bat activate latest

    # macOS / Linux
    ./emsdk install latest
    ./emsdk activate latest
    ```
4.  **Set Environment Variables**:
    ```bash
    # Windows
    emsdk_env.bat

    # macOS / Linux
    source ./emsdk_env.sh
    ```
Check by running: `emcc -v`.

### 2. Build the WASM Module
To compile the C++ code into WebAssembly, run the build script:
```bash
chmod +x build.sh
./build.sh
```
*This will generate `module.wasm` from `sum.cpp`.*

### 3. Start a Local Server
Since browsers don't allow fetching WASM files from the file system (`file://`), you must run a server:
```bash
python3 -m http.server 8000
```

### 4. View in Browser
Open your browser and navigate to:
**[http://localhost:8000](http://localhost:8000)**

## 📊 What's Inside?
- **Simple Loop Sum**: Compares a million-iteration loop sum in JS and WASM.
- **Trig Heavy Math**: Compares nested loops of `sin` and `cos` calculations to see how JIT-optimized JS stacks up against compiled WASM.

---
*Created as a demonstration of WebAssembly integration.*
