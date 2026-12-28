// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnApp.hpp>

#include <SDL3/SDL.h>
#include <glad/glad.h>

NS_KTN_BEGIN

struct KtnApp::Impl {
    KtnResult init(KtnApp* pInstance) {
        using enum KtnResult;

        if (s_pInstance)
            // theres already an application instance
            return KTN_OK;

        if (!SDL_Init(SDL_INIT_VIDEO))
            return KTN_SDL_FAILED_INIT;

        // these calls can fail apparently but i dont think theyre worth catching
        SDL_GL_SetAttribute(SDL_GL_CONTEXT_MAJOR_VERSION, 3);
        SDL_GL_SetAttribute(SDL_GL_CONTEXT_MINOR_VERSION, 3);
        SDL_GL_SetAttribute(SDL_GL_CONTEXT_PROFILE_MASK, SDL_GL_CONTEXT_PROFILE_CORE);

        s_pInstance = pInstance;
        return KTN_OK;
    }

    KtnResult shutdown() {
        using enum KtnResult;

        if (!s_pInstance)
            return KTN_NO_APP_INSTANCE;

        SDL_Quit();
        s_pInstance = nullptr;

        return KTN_OK;
    }

    static KtnApp* s_pInstance;
};

KtnApp::KtnApp()
    : m_pImpl(new Impl) {}

KtnApp::~KtnApp() {
    shutdown();
    delete m_pImpl;
}

KtnApp* KtnApp::getInstance() {
    // todo: assertions incase this is nullptr
    return Impl::s_pInstance;
}

KtnResult KtnApp::init() {
    return m_pImpl->init(this);
}

// todo: KtnApp::run

KtnResult KtnApp::shutdown() {
    return m_pImpl->shutdown();
}

NS_KTN_END