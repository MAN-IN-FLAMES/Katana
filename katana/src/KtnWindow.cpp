// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnWindow.hpp>

#include <SDL3/SDL.h>

NS_KTN_BEGIN

static inline KtnWindow* s_pInstance;

KtnWindow* KtnWindow::getInstance() {
    return s_pInstance;
}

KtnResult KtnWindow::init() {
    using enum KtnResult;

    // its expected that this function only gets called once during `KtnApp` initializaion
    // so no check for `s_pInstance`

    // todo: make customizable
    // Also allow for the user to create and manipulate multiple windows -Surv
    m_pSDLHandle = SDL_CreateWindow("Katana", 1280, 720, SDL_WINDOW_OPENGL | SDL_WINDOW_RESIZABLE);

    if (!m_pSDLHandle)
        return KTN_FAIL_CREATE_WINDOW;

    s_pInstance = this;

    return KTN_OK;
}

void KtnWindow::shutdown() {
    s_pInstance = nullptr;

    SDL_DestroyWindow(m_pSDLHandle);
    m_pSDLHandle = nullptr;
}

void KtnWindow::pollEvents() {
    SDL_Event event{};

    while (SDL_PollEvent(&event)) {
        switch (event.type) {
        case SDL_EVENT_QUIT:             m_bRunning = false; break;
        case SDL_EVENT_WINDOW_MINIMIZED: m_bMinimized = true; break;
        case SDL_EVENT_WINDOW_RESTORED:  m_bMinimized = false; break;
        }
    }
}

NS_KTN_END