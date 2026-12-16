#pragma once

#include <iostream>
#include <stdexcept>
#include <string>

struct Result {
    bool ok;
    int value;
    std::string reason;
};

class Parser {
public:
    Result parse(const std::string& line) {
        // Сначала проверяем, что полей ровно два и оба непустые.
        auto pos = line.find(';');
        if (pos == std::string::npos || pos == 0 || pos + 1 == line.size()
            || line.find(';', pos + 1) != std::string::npos) {
            return {false, 0, "FORMAT"};
        }
        if (line.substr(0, pos) != "LEVEL") {
            return {false, 0, "TAG"};
        }

        // Разрешаем только цифры и один минус в начале.
        std::string number = line.substr(pos + 1);
        std::size_t start = (number[0] == '-') ? 1 : 0;
        if (start == number.size()) {
            return {false, 0, "FORMAT"};
        }
        for (std::size_t i = start; i < number.size(); ++i) {
            if (number[i] < '0' || number[i] > '9') {
                return {false, 0, "FORMAT"};
            }
        }

        try {
            return {true, std::stoi(number), ""};
        } catch (const std::out_of_range&) {
            // Число не помещается в int, значит, точно не входит в 0..100.
            return {false, 0, "RANGE"};
        }
    }
};

class Validator {
public:
    Result check(int value) {
        if (value < 0 || value > 100) {
            return {false, 0, "RANGE"};
        }
        return {true, value, ""};
    }
};

class Logger {
public:
    void print(const Result& result) {
        if (result.ok) {
            std::cout << "OK " << result.value << '\n';
        } else {
            std::cout << "ERR " << result.reason << '\n';
        }
    }
};
