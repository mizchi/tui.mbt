///|
#derive(Debug, Eq)
pub struct RectSprite {
  id : Int32
  placement_id : Int32
  x : Int32
  y : Int32
  w : Int32
  h : Int32
  vx : Int32
  vy : Int32
}

///|
pub fn rect_sprite(
  id : Int32,
  placement_id : Int32,
  x : Int32,
  y : Int32,
  w : Int32,
  h : Int32,
  vx : Int32,
  vy : Int32,
) -> RectSprite {
  RectSprite::{ id, placement_id, x, y, w, h, vx, vy, }
}

///|
#derive(Debug, Eq)
pub struct ImageSprite {
  id : Int32
  placement_id : Int32
  x : Int32
  y : Int32
  cols : Int32
  rows : Int32
  crop : @image.ImageRect?
  vx : Int32
  vy : Int32
}

///|
pub fn image_sprite(
  id : Int32,
  placement_id : Int32,
  x : Int32,
  y : Int32,
  cols : Int32,
  rows : Int32,
  vx : Int32,
  vy : Int32,
) -> ImageSprite {
  ImageSprite::{ id, placement_id, x, y, cols, rows, crop: None, vx, vy, }
}

///|
pub fn image_sprite_with_crop(
  id : Int32,
  placement_id : Int32,
  x : Int32,
  y : Int32,
  cols : Int32,
  rows : Int32,
  crop : @image.ImageRect,
  vx : Int32,
  vy : Int32,
) -> ImageSprite {
  ImageSprite::{ id, placement_id, x, y, cols, rows, crop: Some(crop), vx, vy, }
}

///|
fn clamp_range(value : Int32, min_value : Int32, max_value : Int32) -> Int32 {
  if value < min_value {
    min_value
  } else if value > max_value {
    max_value
  } else {
    value
  }
}

///|
fn max_pos(total : Int32, size : Int32) -> Int32 {
  let total_clamped = if total <= 0 { 0 } else { total }
  let size_clamped = if size <= 0 { 1 } else { size }
  if total_clamped <= size_clamped {
    0
  } else {
    total_clamped - size_clamped
  }
}

///|
pub fn step_rect(
  rect : RectSprite,
  max_cols : Int32,
  max_rows : Int32,
) -> RectSprite {
  let max_x = max_pos(max_cols, rect.w)
  let max_y = max_pos(max_rows, rect.h)
  let step_x = advance_position(rect.x, rect.vx, 0, max_x)
  let step_y = advance_position(rect.y, rect.vy, 0, max_y)
  RectSprite::{
    id: rect.id,
    placement_id: rect.placement_id,
    x: clamp_range(step_x.pos, 0, max_x),
    y: clamp_range(step_y.pos, 0, max_y),
    w: rect.w,
    h: rect.h,
    vx: step_x.vel,
    vy: step_y.vel,
  }
}

///|
pub fn step_image(
  image : ImageSprite,
  max_cols : Int32,
  max_rows : Int32,
) -> ImageSprite {
  let max_x = max_pos(max_cols, image.cols)
  let max_y = max_pos(max_rows, image.rows)
  let step_x = advance_position(image.x, image.vx, 0, max_x)
  let step_y = advance_position(image.y, image.vy, 0, max_y)
  ImageSprite::{
    id: image.id,
    placement_id: image.placement_id,
    x: clamp_range(step_x.pos, 0, max_x),
    y: clamp_range(step_y.pos, 0, max_y),
    cols: image.cols,
    rows: image.rows,
    crop: image.crop,
    vx: step_x.vel,
    vy: step_y.vel,
  }
}

///|
pub fn rect_changed(prev : RectSprite, next : RectSprite) -> Bool {
  prev.x != next.x || prev.y != next.y || prev.w != next.w || prev.h != next.h
}

///|
pub fn image_changed(prev : ImageSprite, next : ImageSprite) -> Bool {
  if prev.x != next.x {
    true
  } else if prev.y != next.y {
    true
  } else if prev.cols != next.cols {
    true
  } else if prev.rows != next.rows {
    true
  } else {
    prev.crop != next.crop
  }
}
