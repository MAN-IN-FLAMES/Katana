// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_MEMORY_HPP__
#define __KTN_MEMORY_HPP__

#include <katana/KtnMacros.hpp>

#include <cstddef>
#include <new>
#include <utility>

NS_KTN_BEGIN

/// Class responsible for allocating memory. Internal use for Katana only.
///
/// @note Wrapper over `new` and `delete` for tracking framework-owned allocations.
/// @note No throw on allocation.
class KTN_EXPORT KtnMemory final {
  public:
    KtnMemory() = delete;

    template <typename T, typename... TArgs>
    static T* allocate(TArgs&&... tArgs) {
        T* pVal = new (std::nothrow) T(std::forward<TArgs>(tArgs)...);

        if (!pVal)
            return nullptr;

        size_t const knSize = sizeof(T);

        s_nCurrentSize += knSize;
        s_nTotalSize += knSize;

        return pVal;
    }

    template <typename T>
    static void free(T* pVal) {
        if (!pVal)
            return;

        delete pVal;

        s_nCurrentSize -= sizeof(T);
    }

    static size_t currentSize() {
        return s_nCurrentSize;
    }

    static size_t totalSize() {
        return s_nTotalSize;
    }

  private:
    static inline size_t s_nCurrentSize;
    static inline size_t s_nTotalSize;
};

/// Short wrapper over `KtnMemory::allocate<[..]>`.
template <typename T, typename... TArgs>
static T* KtnAlloc(TArgs&&... tArgs) {
    return KtnMemory::allocate<T>(std::forward<TArgs>(tArgs)...);
}

/// Short wrapper over `KtnMemory::free`.
template <typename T>
static void KtnFree(T* pVal) {
    KtnMemory::free(pVal);
}

NS_KTN_END

#endif // __KTN_MEM_HPP__