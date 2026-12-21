#include <cstdio>
#include <gccore.h>

extern "C" const char *gmgetptr(void);
int main(void) {
    void *xfb = nullptr;
    GXRModeObj *rmode = nullptr;
    VIDEO_Init();
    PAD_Init();
    rmode = VIDEO_GetPreferredMode(nullptr);
    xfb = MEM_K0_TO_K1(SYS_AllocateFramebuffer(rmode));
    console_init(xfb, 20, 20, rmode->fbWidth, rmode->xfbHeight,
                 rmode->fbWidth * VI_DISPLAY_PIX_SZ);
    VIDEO_Configure(rmode);
    VIDEO_SetNextFramebuffer(xfb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    if (rmode->viTVMode & VI_NON_INTERLACE) {
        VIDEO_WaitVSync();
    }
    std::printf("%s", gmgetptr());
    std::fflush(stdout);
    while (true) {
        PAD_ScanPads();
        VIDEO_WaitVSync();
    }
    return 0;
}
