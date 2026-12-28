// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/KtnRenderer.hpp>
#include <katana/KtnWindow.hpp>

#include <SDL3/SDL.h>
#include <glad/glad.h>

NS_KTN_BEGIN

static inline KtnRenderer* s_pInstance;

KtnRenderer* KtnRenderer::getInstance() {
    return s_pInstance;
}

void KtnRenderer::clear() {
    glClear(GL_COLOR_BUFFER_BIT);
}

KtnResult KtnRenderer::init() {
    using enum KtnResult;

    // its expected that this function only gets called once during `KtnApp` initializaion
    // so no check for `s_pInstance`

    // its expected that `KtnWindow` has been initialized before the renderer
    m_pSDLGLContext = SDL_GL_CreateContext(KtnWindow::getInstance()->m_pSDLHandle);

    if (!m_pSDLGLContext)
        return KTN_FAIL_CREATE_GL_CTX;

    if (!gladLoadGLLoader((GLADloadproc) SDL_GL_GetProcAddress))
        return KTN_FAIL_GLAD_LOADER;

    s_pInstance = this;

    return KTN_OK;
}

KtnResult KtnRenderer::shutdown() {
    using enum KtnResult;

    s_pInstance = nullptr;

    if (!SDL_GL_DestroyContext(m_pSDLGLContext))
        return KTN_FAIL_DESTROY_GL_CTX;

    m_pSDLGLContext = nullptr;

    return KTN_OK;
}

NS_KTN_END