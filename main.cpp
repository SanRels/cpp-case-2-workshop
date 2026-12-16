#include <iostream>
#include <string>

int main() {
    std::string line;
    int count = 0;

    // Считаем все строки, даже пустые. Их содержимое пока не проверяем.
    while (std::getline(std::cin, line)) {
        std::cout << "INPUT: " << line << '\n';
        ++count;
    }

    std::cout << "LINES=" << count << '\n';
    return 0;
}
