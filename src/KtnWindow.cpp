// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnWindow.hpp>

NS_KTN_BEGIN

struct KtnWindow::Impl {
    KtnResult init(KtnWindow* pInstance) {
        using enum KtnResult;

        if (s_pInstance)
            // theres already a window instance
            return KTN_OK;

        s_pInstance = pInstance;
        return KTN_OK;
    }

    KtnResult shutdown() {
        using enum KtnResult;

        if (!s_pInstance)
            return KTN_NO_WINDOW_INSTANCE;

        s_pInstance = nullptr;

        return KTN_OK;
    }

    static KtnWindow* s_pInstance;
};

KtnWindow::KtnWindow()
    : m_pImpl(new Impl) {}

KtnWindow::~KtnWindow() {
    delete m_pImpl;
}

KtnWindow* KtnWindow::getInstance() {
    return Impl::s_pInstance;
}

KtnResult KtnWindow::init() {
    return m_pImpl->init(this);
}

KtnResult KtnWindow::shutdown() {
    return m_pImpl->shutdown();
}

NS_KTN_END