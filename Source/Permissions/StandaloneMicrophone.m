// SPDX-License-Identifier: MIT
//
// Checks the microphone permission when the standalone app starts, and asks for it if it is
// missing. Compiled into the standalone only: inside a DAW the permission is the DAW's.
//
// JUCE's stock standalone application has no hook to call this from, so it waits for AppKit to
// say the app has finished launching. JUCE has made its window by then.

#import <AppKit/AppKit.h>
#import "StoatworksPermissions.h"

__attribute__((constructor)) static void checkMicrophoneOnceLaunched(void)
{
    [NSNotificationCenter.defaultCenter
        addObserverForName:NSApplicationDidFinishLaunchingNotification
                    object:nil
                     queue:nil
                usingBlock:^(__unused NSNotification* note) {
                    const swp_request microphone = {
                        .kind = SWP_MICROPHONE,
                        .why = "Without it, MixerReturn on its own hears no audio input, so there is nothing to sum.",
                    };
                    swp_check_at_launch(&microphone, 1);
                }];
}
