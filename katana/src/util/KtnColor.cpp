// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/util/KtnColor.hpp>

NS_KTN_BEGIN


int KtnColor::hex() {
    return KtnColors::toHex(r, g, b, a);
}

int KtnColors::toHex(uint8_t r, uint8_t g, uint8_t b, uint8_t a) {
    return (r << 24) | (g << 16) | (b << 8) | a; // 0xRRGGBBAA
}

KtnColor KtnColors::fromRGB(uint8_t r, uint8_t g, uint8_t b, uint8_t a) {
    return KtnColor(KtnColors::toHex(r, g, b, a));
}

NS_KTN_END