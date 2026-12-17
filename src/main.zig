const builtin = @import("builtin");

fn write(file_desc: usize, string: []const u8) usize {
   switch (builtin.os.tag) {
        .linux => {
            return asm volatile ("syscall"
                : [ret] "={rax}" (-> usize),
                : [number] "{rax}" (1),
                  [file_desc] "{rdi}" (file_desc),
                  [string] "{rsi}" (string.ptr),
                  [len] "{rdx}" (string.len),
                : .{ .rcx = true, .r11 = true, .memory = true });
        },
        .macos => @compileError("macOS support not yet added."),
        .windows => @compileError("Windows support not yet added."),
        else => @compileError("Unsupported operating system. Use std.Io for printing."),
    }
}


// Only prints text
pub fn println(string: []const u8) void {
    _ = write(1, string);
    _ = write(1, "\n");
}

// Use if you want to mix text with variables
// pub fn printfln() void {}
