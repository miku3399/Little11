#import <sys/sysctl.h>
#import <string.h>

static inline BOOL iPad9RoundIsSupportedDevice(void) {
    char machine[64] = {0};
    size_t size = sizeof(machine);

    if (sysctlbyname("hw.machine", machine, &size, NULL, 0) != 0) {
        return NO;
    }

    return (strcmp(machine, "iPad12,1") == 0 ||
            strcmp(machine, "iPad12,2") == 0);
}
