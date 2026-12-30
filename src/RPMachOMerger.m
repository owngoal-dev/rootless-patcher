// Copyright (c) 2024 Nightwind

#import <Foundation/Foundation.h>
#import "Headers/RPPathHelper.h"
#import "Headers/RPMachOMerger.h"
#import "Headers/RPSpawnHandler.h"

@implementation RPMachOMerger

+ (int)mergeMachOsAtPaths:(NSArray<NSString *> *)paths outputPath:(NSString *)outputPath {
	NSMutableArray *const args = [NSMutableArray array];
	[args addObject:@"lipo"];
	for (NSString *path in paths) {
		[args addObject:RP_SPAWN_PATH(path)];
	}
	[args addObject:@"-output"];
	[args addObject:RP_SPAWN_PATH(outputPath)];
	[args addObject:@"-create"];

	return [RPSpawnHandler spawnWithArguments:args];
}

@end