let wasm;

async function loadWasm() {
    const response = await fetch("module.wasm");
    const buffer = await response.arrayBuffer();
    const result = await WebAssembly.instantiate(buffer);
    wasm = result.instance.exports;
}

function log(msg) {
    document.getElementById("output").textContent += msg + "\n";
}

function heavyMathJS(iter) {
    let result = 0;
    for (let i = 0; i < iter; i++) {
        for (let j = 0; j < 1000; j++) {
            result += Math.sin(i) * Math.cos(j);
        }
    }
    return result;
}

function sumJS(n) {
    let s = 0;
    for (let i = 0; i < n; i++) {
        s += i;
    }
    return s;
}

async function runTests() {
    document.getElementById("output").textContent = "Running baseline tests...\n";
    await loadWasm();


    let n = 100000000;
    let iter = 5000;

    let t1 = performance.now();
    sumJS(n);
    let t2 = performance.now();
    log("JS Simple Loop Sum: " + Math.round(t2 - t1) + " ms");

    t1 = performance.now();
    wasm.sum(n);
    t2 = performance.now();
    log("WASM Simple Loop Sum: " + Math.round(t2 - t1) + " ms\n");

    log("Running heavy math tests...");

    t1 = performance.now();
    heavyMathJS(iter);
    t2 = performance.now();
    log("JS Heavy Math: " + Math.round(t2 - t1) + " ms");

    t1 = performance.now();
    wasm.heavyMath(iter);
    t2 = performance.now();
    log("WASM Heavy Math: " + Math.round(t2 - t1) + " ms");
}
