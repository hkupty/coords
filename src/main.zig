const std = @import("std");
const fs = std.fs;
const Dir = fs.Dir;
const Allocator = std.mem.Allocator;

var buf: [4 * 1024]u8 = undefined;
const root = "/home/hkupty/code";
var fwriter = fs.File.stdout().writer(&buf);
var out = &fwriter.interface;

fn git_or_child(parent: Dir, trail: []const u8) void {
    var tl_iter = parent.iterateAssumeFirstIteration();
    while (tl_iter.next() catch unreachable) |entry| {
        switch (entry.kind) {
            .directory => {
                var intermediary = parent.openDir(entry.name, .{ .iterate = true }) catch continue;
                defer intermediary.close();
                intermediary.access(".git", .{}) catch continue;
                _ = out.write(trail) catch unreachable;
                out.writeByte(fs.path.sep) catch unreachable;
                _ = out.write(entry.name) catch unreachable;
                out.writeByte('\n') catch unreachable;
                continue;
            },
            else => {},
        }
    }
}

pub fn main() u8 {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const alloc = arena.allocator();
    var root_dir = fs.openDirAbsolute(root, .{ .iterate = true }) catch return 1;
    defer root_dir.close();
    var root_iter = root_dir.iterateAssumeFirstIteration();
    while (root_iter.next() catch unreachable) |entry| {
        switch (entry.kind) {
            .directory => {
                var intermediary = root_dir.openDir(entry.name, .{ .iterate = true }) catch continue;
                defer intermediary.close();
                const next_trail = fs.path.join(alloc, &.{ root, entry.name }) catch unreachable;
                git_or_child(intermediary, next_trail);
            },
            else => {},
        }
    }

    out.flush() catch return 2;
    return 0;
}
