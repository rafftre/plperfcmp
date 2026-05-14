const std = @import("std");

pub fn main() void {
    var i: u32 = 100000000;
    while (i > 0) {
        i -= 1;
    }
    std.debug.print("Done\n", .{});
}
