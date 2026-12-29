// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnApplication.hpp>
#include <katana/KtnWindow.hpp>

#include <SDL3/SDL.h>

NS_KTN_BEGIN

static inline KtnApplication* s_pInstance;

KtnApplication::~KtnApplication() {
    shutdown();
}

KtnApplication* KtnApplication::getInstance() {
    // todo: assertions incase this is nullptr
    return s_pInstance;
}

KtnResult KtnApplication::init() {
    using enum KtnResult;

    if (s_pInstance)
        // theres already an application instance
        return KTN_OK;

    if (!SDL_Init(SDL_INIT_VIDEO))
        return KTN_SDL_FAILED_INIT;

    // TODO: Handle other renderers such as GLES, and possibly even Vulkan? Vulkan is not a priority however.
    bool glAttributeSet = SDL_GL_SetAttribute(SDL_GL_CONTEXT_MAJOR_VERSION, 3) &&
                          SDL_GL_SetAttribute(SDL_GL_CONTEXT_MINOR_VERSION, 3) &&
                          SDL_GL_SetAttribute(SDL_GL_CONTEXT_PROFILE_MASK, SDL_GL_CONTEXT_PROFILE_CORE);
    
    if (!glAttributeSet)
        return KTN_GL_FAILED_ATTRIBUTE;

    KtnResult const kWindowResult = m_window.init();

    if (kWindowResult != KTN_OK)
        return kWindowResult;

    KtnResult const kRendererResult = m_renderer.init();

    if (kRendererResult != KTN_OK)
        return kRendererResult;

    s_pInstance = this;

    return KTN_OK;
}

KtnResult KtnApplication::run() {
    using enum KtnResult;

    if (!s_pInstance)
        return KTN_NO_APP_INSTANCE;

    uint64_t uLastTicksNs      = SDL_GetTicksNS();
    uint64_t uNextFrameTicksNS = uLastTicksNs;

    // todo: make FPS customizable
    constexpr uint64_t kTargetFrameTicksNS = 1'000'000'000 / 60; // 1 second / 60 frames

    m_window.m_bRunning = true;

    while (m_window.m_bRunning) {
        // calculate delta time

        uint64_t    uNowTicksNS = SDL_GetTicksNS();
        float const kDeltaTime  = (uNowTicksNS - uLastTicksNs) / 1'000'000'000.f; // unused
        uLastTicksNs            = uNowTicksNS;

        m_window.pollEvents();

        if (m_window.m_bMinimized) {
            SDL_DelayNS(100'000'000); // Delay by 1 / 10th of a second
            uNextFrameTicksNS = SDL_GetTicksNS();
            continue;
        }

        m_renderer.clear();

        // frame pacing logic

        uNextFrameTicksNS += kTargetFrameTicksNS;
        uNowTicksNS = SDL_GetTicksNS();

        if (uNowTicksNS < uNextFrameTicksNS)
            SDL_DelayPrecise(uNextFrameTicksNS - uNowTicksNS);
        else
            uNextFrameTicksNS = uNowTicksNS;
    }

    return KTN_OK;
}

KtnResult KtnApplication::shutdown() {
    using enum KtnResult;

    if (!s_pInstance)
        return KTN_NO_APP_INSTANCE;

    KtnResult const kRendererResult = m_renderer.shutdown();
    m_window.shutdown();

    SDL_Quit();

    s_pInstance = nullptr;

    return kRendererResult == KTN_OK ? KTN_OK : KTN_PARTIAL_OK;
}

NS_KTN_END