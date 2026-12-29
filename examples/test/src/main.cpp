// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include "TestApplication.hpp"

int appMain() {
    using enum KtnResult;

    TestApplication application;

    if (application.init() == KTN_OK)
        application.run();

    return 0;
}

#ifndef _WIN32

int main(int argc, char* argv[]) {
    return appMain();
}

#else
    #include <Windows.h>

int WINAPI wWinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, PWSTR pCmdLine, int nCmdShow) {
    return appMain();
}

#endif
