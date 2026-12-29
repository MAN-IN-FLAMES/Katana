// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/geometry/KtnRectangle.hpp>

NS_KTN_BEGIN

KtnRectangle::KtnRectangle(float width, float height, float x, float y) {
    this->width = width;
    this->height = height;

    this->x = x;
    this->y = y;
}

float KtnRectangle::top() {
    return y; // Returns y. As in (wh)y?
}

float KtnRectangle::bottom() {
    return y + height;
}

float KtnRectangle::left() {
    return x; // Returns x. As in... Uh... I don't got a joke for this one.
}

float KtnRectangle::right() {
    return x + width;
}

NS_KTN_END