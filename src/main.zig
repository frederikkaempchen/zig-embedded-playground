const RCC_AHB1ENR = @as(*volatile u32, @ptrFromInt(0x40023830));
const GPIOC_MODER = @as(*volatile u32, @ptrFromInt(0x40020800));
const GPIOC_ODR = @as(*volatile u32, @ptrFromInt(0x40020814));

export fn _start() callconv(.c) noreturn {
    main();
}

fn delay(count: usize) void {
    var i: usize = 0;
    while (i < count) : (i += 1) {
        asm volatile ("nop");
    }
}

export fn main() noreturn {
    // Enable GPIOC clock
    RCC_AHB1ENR.* = 0x00000004;

    // PC13 output
    GPIOC_MODER.* &= ~(@as(u32, 0b11) << 26);
    GPIOC_MODER.* |= (@as(u32, 0b01) << 26);

    while (true) {
        // LED on
        GPIOC_ODR.* = 0;

        delay(500_000);

        // LED off
        GPIOC_ODR.* = 0x2000;

        delay(500_000);
    }
}
