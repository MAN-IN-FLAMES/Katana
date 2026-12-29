// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_MACROS_HPP__
#define __KTN_MACROS_HPP__

#include <katana/KtnExport.hpp>

#define NS_KTN_NAME  Katana
#define NS_KTN_BEGIN namespace NS_KTN_NAME {
#define NS_KTN_END   }
#define USING_NS_KTN using namespace NS_KTN_NAME

#define KTN_DISABLE_COPY_MOVE(__CLASS__)                                                                                                   \
    __CLASS__(__CLASS__&&)                 = delete;                                                                                       \
    __CLASS__(__CLASS__ const&)            = delete;                                                                                       \
    __CLASS__& operator=(__CLASS__&&)      = delete;                                                                                       \
    __CLASS__& operator=(__CLASS__ const&) = delete

#endif // __KTN_MACROS_HPP__