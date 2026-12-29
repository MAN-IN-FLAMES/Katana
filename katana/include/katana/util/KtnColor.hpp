// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_COLOR_HPP__
#define __KTN_COLOR_HPP__

#include <cstdint>
#include <katana/KtnMacros.hpp>

NS_KTN_BEGIN

struct KTN_EXPORT KtnColor {
  public:
    constexpr KtnColor(int hex = 0) {
        // Convert to R, G, B, A values.
        this->r = static_cast<uint8_t>((hex >> 24) & 0xFF);
        this->g = static_cast<uint8_t>((hex >> 16) & 0xFF);
        this->b = static_cast<uint8_t>((hex >> 8) & 0xFF);
        this->a = static_cast<uint8_t>(hex & 0xFF);
    }

    int hex();

    uint8_t r{};
    uint8_t g{};
    uint8_t b{};
    uint8_t a{};
};

namespace KtnColors {
    constexpr static KtnColor TRANSPARENT = KtnColor(0x00000000);
    constexpr static KtnColor BLACK = KtnColor(0x000000FF);
    constexpr static KtnColor WHITE = KtnColor(0xFFFFFFFF);
    constexpr static KtnColor GRAY = KtnColor(0x808080FF);
    constexpr static KtnColor RED = KtnColor(0xFF0000FF);
    constexpr static KtnColor ORANGE = KtnColor(0xFF6A00FF);
    constexpr static KtnColor YELLOW = KtnColor(0xFFD800FF);
    constexpr static KtnColor GREEN = KtnColor(0x267F00FF);
    constexpr static KtnColor LIME = KtnColor(0x4CFF00FF);
    constexpr static KtnColor BLUE = KtnColor(0x0026FFFF);
    constexpr static KtnColor PURPLE = KtnColor(0xB200FFFF);
    constexpr static KtnColor PINK = KtnColor(0xFF00DCFF);

    int toHex(uint8_t r, uint8_t g, uint8_t b, uint8_t a = 255);
    KtnColor fromRGB(uint8_t r, uint8_t g, uint8_t b, uint8_t a = 255);
};

NS_KTN_END

#endif // __KTN_COLOR_HPP__