// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_APP_HPP__
#define __KTN_APP_HPP__

#include <katana/KtnMacros.hpp>
#include <katana/KtnResult.hpp>

NS_KTN_BEGIN

class KTN_EXPORT KtnApp {
  public:
    KtnApp();
    KTN_DISABLE_COPY_MOVE(KtnApp);

    virtual ~KtnApp();

    static KtnApp* getInstance();

    virtual KtnResult init();
    void              run();

  protected:
    virtual KtnResult shutdown();

  private:
    struct Impl;
    Impl* m_pImpl;
};

NS_KTN_END

#endif // __KTN_APP_HPP__