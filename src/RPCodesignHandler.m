// Copyright (c) 2024 Nightwind

#import <Foundation/Foundation.h>
#import "Headers/RPPathHelper.h"
#import "Headers/RPCodesignHandler.h"
#import "Headers/RPSpawnHandler.h"

@implementation RPCodesignHandler

+ (int)removeCodesignFromFile:(NSString *)file {
	return [RPSpawnHandler spawnWithArguments:@[
		@"ldid",
		@"-r",
		RP_SPAWN_PATH(file)
	]];
}

+ (int)addCodesignToFile:(NSString *)file {
	return [RPSpawnHandler spawnWithArguments:@[
		@"ldid",
		@"-S",
		RP_SPAWN_PATH(file)
	]];
}

+ (int)addCodesignToFile:(NSString *)file entitlementsPath:(NSString *)entitlementsPath {
	return [RPSpawnHandler spawnWithArguments:@[
		@"ldid",
		[@"-S" stringByAppendingString:RP_SPAWN_PATH(entitlementsPath)],
		RP_SPAWN_PATH(file)
	]];
}

@end