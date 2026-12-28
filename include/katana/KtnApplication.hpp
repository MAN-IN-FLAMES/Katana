// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_APPLICATION_HPP__
#define __KTN_APPLICATION_HPP__

#include <katana/KtnMacros.hpp>
#include <katana/KtnRenderer.hpp>
#include <katana/KtnResult.hpp>
#include <katana/KtnWindow.hpp>

NS_KTN_BEGIN

class KTN_EXPORT KtnApplication {
  public:
    KtnApplication() {}
    KTN_DISABLE_COPY_MOVE(KtnApplication);

    virtual ~KtnApplication();

    static KtnApplication* getInstance();

    virtual KtnResult init();
    void              run();

  protected:
    virtual KtnResult shutdown();

  private:
    KtnWindow   m_window;
    KtnRenderer m_renderer;
};

NS_KTN_END

#endif // __KTN_APPLICATION_HPP__