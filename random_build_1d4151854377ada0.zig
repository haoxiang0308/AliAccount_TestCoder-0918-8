const std = @import("std");

pub fn build(b: *std.build.Builder) void {
    // Standard target options allows the person running `zig build` to choose
    // what target to build for. Here we do not override the defaults, which
    // means any target is allowed, and the default is native. Other options
    // for restricting supported target set are available.
    const target = b.standardTargetOptions(.{});

    // Standard release options allow the person running `zig build` to select
    // between Debug, ReleaseSafe, ReleaseFast, and ReleaseSmall.
    const mode = b.standardReleaseOptions();

    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = .{ .path = "hello.zig" },
        .target = target,
        .optimize = mode,
    });

    b.installArtifact(exe);

    // This creates a build step. It's necessary to do this in build files
    // so that the build step can be added as a dependency to another 
    // build step.
    const run_cmd = exe.run();
    run_cmd.step.dependOn(b.getInstallStep());

    // By making the run step depend on the install step, it will first
    // install the result of the build and then run the executable.
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);

    // This allows the user to pass arguments to the application in the build
    // command itself, like this: `zig build run -- arg1 arg2
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }
}