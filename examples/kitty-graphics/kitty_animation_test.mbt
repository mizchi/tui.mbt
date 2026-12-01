///|
test "advance_position within bounds" {
  let step = @example-kitty-graphics.advance_position(5, 1, 1, 10)
  assert_eq(step, @example-kitty-graphics.MotionStep::{ pos: 6, vel: 1, })
}

///|
test "advance_position bounce at min" {
  let step = @example-kitty-graphics.advance_position(1, -1, 1, 10)
  assert_eq(step, @example-kitty-graphics.MotionStep::{ pos: 1, vel: 1, })
}

///|
test "advance_position bounce at max" {
  let step = @example-kitty-graphics.advance_position(10, 1, 1, 10)
  assert_eq(step, @example-kitty-graphics.MotionStep::{ pos: 10, vel: -1, })
}
