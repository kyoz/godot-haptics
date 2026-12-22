//
//  haptics.m
//  haptics
//
//  Created by Kyoz on 07/07/2023.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#ifdef VERSION_4_0
#include "core/object/class_db.h"
#else
#include "core/class_db.h"
#endif

#include "haptics.h"

Haptics *Haptics::instance = NULL;

Haptics::Haptics() {
    instance = this;
    NSLog(@"initialize haptics");
}

Haptics::~Haptics() {
    if (instance == this) {
        instance = NULL;
    }
    NSLog(@"deinitialize haptics");
}

Haptics *Haptics::get_singleton() {
    return instance;
};


void Haptics::_bind_methods() {    
    ClassDB::bind_method("light", &Haptics::light);
    ClassDB::bind_method("medium", &Haptics::medium);
    ClassDB::bind_method("heavy", &Haptics::heavy);
}

// Keep the generators alive and prepared, so the next impact has less delay
static void play_impact(UIImpactFeedbackStyle style) {
    void (^play)(void) = ^{
        static UIImpactFeedbackGenerator *generators[3];

        UIImpactFeedbackGenerator *generator = generators[style];
        if (generator == nil) {
            generator = [[UIImpactFeedbackGenerator alloc] initWithStyle:style];
            generators[style] = generator;
        }

        [generator impactOccurred];
        [generator prepare];
    };

    // UIKit must be used on the main thread
    if ([NSThread isMainThread]) {
        play();
    } else {
        dispatch_async(dispatch_get_main_queue(), play);
    }
}

void Haptics::light() {
    play_impact(UIImpactFeedbackStyleLight);
}

void Haptics::medium() {
    play_impact(UIImpactFeedbackStyleMedium);
}

void Haptics::heavy() {
    play_impact(UIImpactFeedbackStyleHeavy);
}
