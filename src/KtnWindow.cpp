// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnWindow.hpp>

NS_KTN_BEGIN

struct KtnWindow::Impl {};

KtnWindow::KtnWindow()
    : m_pImpl(new Impl) {}

KtnWindow::~KtnWindow() {
    delete m_pImpl;
}

NS_KTN_END