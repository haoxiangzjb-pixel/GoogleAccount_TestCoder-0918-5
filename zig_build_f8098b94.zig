const std = @import("std");

// Although we could implement our build logic here,
// the standard approach is to have this file only import and call
// the build function from build.zig.zon or build/main.zig
pub fn build(b: *std.Build) void {
    // Create executable
    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = b.path("hello.zig"),
        .target = b.standardTargetOptions(.{}),
        .optimize = b.standardOptimizeOption(.{}),
    });

    // Add the executable to the installation step
    b.installArtifact(exe);

    // Create a run step for convenience
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    // Create a run step
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}