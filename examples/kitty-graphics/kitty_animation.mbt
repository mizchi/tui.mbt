///|
#derive(Debug, Eq)
pub(all) struct MotionStep {
  pos : Int32
  vel : Int32
}

///|
/// Advance a position by velocity with boundary bounce.
pub fn advance_position(
  pos : Int32,
  vel : Int32,
  min_pos : Int32,
  max_pos : Int32,
) -> MotionStep {
  let next = pos + vel
  if next < min_pos {
    MotionStep::{ pos: min_pos, vel: -vel, }
  } else if next > max_pos {
    MotionStep::{ pos: max_pos, vel: -vel, }
  } else {
    MotionStep::{ pos: next, vel, }
  }
}
