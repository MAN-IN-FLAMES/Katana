// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include "TestApplication.hpp"

KtnResult TestApplication::init() {
    using enum KtnResult;

    // super init
    KtnResult const kApplicationResult = KtnApplication::init();

    // early out if super call failed
    if (kApplicationResult != KTN_OK)
        return kApplicationResult;

    // nothing for now :(

    return KTN_OK;
}

KtnResult TestApplication::shutdown() {
    // nothing for now :(

    // super shutdown
    return KtnApplication::shutdown();
}