#include <emscripten.h>
#include <math.h>

extern "C" {

EMSCRIPTEN_KEEPALIVE
double sum(int n) {
    double s = 0;
    for (int i = 0; i < n; i++) {
        s += i;
    }
    return s;
}

EMSCRIPTEN_KEEPALIVE
double heavyMath(int iter) {
    double result = 0;
    for (int i = 0; i < iter; i++) {
        for (int j = 0; j < 1000; j++) {
            result += sin(i) * cos(j);
        }
    }
    return result;
}

}
