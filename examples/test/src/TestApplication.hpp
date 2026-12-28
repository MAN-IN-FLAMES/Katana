// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __TEST_APPLICATION_HPP__
#define __TEST_APPLICATION_HPP__

#include <katana/KtnApplication.hpp>

USING_NS_KTN;

class TestApplication : public KtnApplication {
  public:
    using KtnApplication::KtnApplication;

    KtnResult init() override;

  protected:
    KtnResult shutdown() override;
};

#endif // __TEST_APPLICATION_HPP__