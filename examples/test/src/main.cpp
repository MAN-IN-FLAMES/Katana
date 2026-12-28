// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include "TestMain.hpp"

#ifndef _WIN32

int main(int argc, char* argv[]) {
    return TestMain();
}

#else
    #include <Windows.h>

int WINAPI wWinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, PWSTR pCmdLine, int nCmdShow) {
    return TestMain();
}

#endif
