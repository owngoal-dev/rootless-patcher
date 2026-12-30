// Copyright (c) 2024 Nightwind

#ifndef RP_PATH_HELPER_H
#define RP_PATH_HELPER_H

#import <Foundation/Foundation.h>

#ifdef THEOS_PACKAGE_SCHEME_ROOTHIDE
#import <roothide.h>

#define RP_ROOT_PATH_NS(path) jbroot(path)
#define RP_ROOT_PATH_C(path) jbroot(path)
#define RP_SPAWN_PATH(path) rootfs(path)
#else
#if defined(__has_include)
#if __has_include(<rootless.h>)
#import <rootless.h>
#endif
#endif

#ifndef THEOS_PACKAGE_INSTALL_PREFIX
#ifdef THEOS_PACKAGE_SCHEME_ROOTLESS
#define THEOS_PACKAGE_INSTALL_PREFIX "/var/jb"
#else
#define THEOS_PACKAGE_INSTALL_PREFIX ""
#endif
#endif

#ifndef ROOT_PATH_NS
#define ROOT_PATH_NS(path) ([@THEOS_PACKAGE_INSTALL_PREFIX stringByAppendingString:(path)])
#endif

#define RP_ROOT_PATH_NS(path) ROOT_PATH_NS(path)
#define RP_ROOT_PATH_C(path) (path)
#define RP_SPAWN_PATH(path) (path)
#endif

#endif /* RP_PATH_HELPER_H */
