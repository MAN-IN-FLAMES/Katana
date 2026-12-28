// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include "TestMain.hpp"
#include "TestApplication.hpp"

int TestMain() {
    using enum KtnResult;

    TestApplication application;

    if (application.init() == KTN_OK)
        application.run();

    return 0;
}