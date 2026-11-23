#include <cstdlib>

int main() {
    system("iverilog -o regsetTest regset.v regsetTB.v | ./regsetTest");
    return 0;
}