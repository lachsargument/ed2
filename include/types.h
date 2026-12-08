#ifndef ED2_TYPES_H
#define ED2_TYPES_H

#include <limits.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

typedef uint8_t	  u8;
typedef int8_t	  i8;
typedef uint16_t  u16;
typedef int16_t	  i16;
typedef uint32_t  u32;
typedef int32_t	  i32;
typedef uint64_t  u64;
typedef int64_t	  i64;
typedef size_t	  usize;
typedef ptrdiff_t isize;
typedef uintptr_t uptr;

#if CHAR_BIT != 8
#error "ed2 requires CHAR_BIT == 8"
#endif

#endif /* ED2_TYPES_H */
