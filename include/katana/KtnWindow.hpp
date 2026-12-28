// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_WINDOW_HPP__
#define __KTN_WINDOW_HPP__

#include <katana/KtnMacros.hpp>
#include <katana/KtnResult.hpp>

NS_KTN_BEGIN

class KTN_EXPORT KtnWindow final {
  public:
    KtnWindow();
    KTN_DISABLE_COPY_MOVE(KtnWindow);

    ~KtnWindow();

    static KtnWindow* getInstance();

  private:
    KtnResult init();
    KtnResult shutdown();

    struct Impl;
    Impl* m_pImpl;
};

NS_KTN_END

#endif // __KTN_WINDOW_HPP__