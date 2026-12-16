#include "level.hpp"

#include <fstream>

int main(int argc, char* argv[]) {
    if (argc > 2) {
        std::cerr << "ERR USAGE\n";
        return 2;
    }

    std::ifstream file;
    if (argc == 2) {
        file.open(argv[1]);
        if (!file) {
            std::cerr << "ERR FILE\n";
            return 1;
        }
    }

    // С файлом и клавиатурой дальше работаем одинаково.
    std::istream& input = (argc == 2) ? file : std::cin;
    Parser parser;
    Validator validator;
    Logger logger;
    std::string line;
    while (std::getline(input, line)) {
        // В файлах Windows перед переводом строки может остаться символ CR.
        if (!line.empty() && line.back() == '\r') {
            line.pop_back();
        }

        Result result = parser.parse(line);
        if (result.ok) {
            result = validator.check(result.value);
        }
        logger.print(result);
    }

    if (input.bad()) {
        std::cerr << "ERR FILE\n";
        return 1;
    }
    return 0;
}
