#include <errno.h>
#include <stddef.h>
#include <stdint.h>

#include "SEGGER_RTT.h"

extern char _end;
extern char __HeapLimit;

int _write(int file, char *buffer, int length)
{
    if ((file != 1 && file != 2) || length < 0) {
        errno = EBADF;
        return -1;
    }

    return SEGGER_RTT_Write(0, buffer, (unsigned)length);
}

void *_sbrk(ptrdiff_t increment)
{
    static uintptr_t heap_end;
    const uintptr_t heap_start = (uintptr_t)&_end;
    const uintptr_t heap_limit = (uintptr_t)&__HeapLimit;
    uintptr_t previous;

    if (heap_end == 0) {
        heap_end = heap_start;
    }

    previous = heap_end;
    if (increment >= 0) {
        if ((uintptr_t)increment > heap_limit - heap_end) {
            errno = ENOMEM;
            return (void *)-1;
        }
        heap_end += (uintptr_t)increment;
    } else {
        uintptr_t decrement = (uintptr_t)(-(increment + 1)) + 1;
        if (decrement > heap_end - heap_start) {
            errno = ENOMEM;
            return (void *)-1;
        }
        heap_end -= decrement;
    }

    return (void *)previous;
}
