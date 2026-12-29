// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_RENDERER_HPP__
#define __KTN_RENDERER_HPP__

#include <katana/KtnMacros.hpp>
#include <katana/KtnResult.hpp>

// forward declare
struct SDL_GLContextState;

NS_KTN_BEGIN

class KTN_EXPORT KtnRenderer final {
  public:
    KtnRenderer() {}
    KTN_DISABLE_COPY_MOVE(KtnRenderer);

    static KtnRenderer* getInstance();

    // todo: change from `float*` to something like `KtnVec4`
    void setClearColor(float* pData);
    void clear();

  private:
    KtnResult init();
    KtnResult shutdown();

    SDL_GLContextState* m_pSDLGLContext = nullptr;

    friend class KtnApplication;
};

NS_KTN_END

#endif // __KTN_RENDERER_HPP__