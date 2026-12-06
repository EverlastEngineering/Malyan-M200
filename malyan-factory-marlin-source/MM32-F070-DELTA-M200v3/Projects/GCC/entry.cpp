extern "C" void __libc_init_array(void);
void firmware_main();

extern "C" void _init() __attribute__((weak));
extern "C" void _fini() __attribute__((weak));

extern "C" void _init()
{
}

extern "C" void _fini()
{
}

extern "C" int main()
{
    __libc_init_array();
    firmware_main();

    for (;;) {
    }
}
