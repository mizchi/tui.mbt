///|
test "to_crater_node: simple text" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.text("Hello")
  let crater = @vnode.to_crater_node(ctx, node)
  assert_eq(crater.id, "v1")
  @debug.assert_eq(ctx.texts.get("v1"), Some("Hello"))
}

///|
test "to_crater_node: row with children" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.row([@vnode.text("A"), @vnode.text("B")])
  let crater = @vnode.to_crater_node(ctx, node)
  assert_eq(crater.children.length(), 2)
  @debug.assert_eq(ctx.texts.get("v2"), Some("A"))
  @debug.assert_eq(ctx.texts.get("v3"), Some("B"))
}

///|
test "to_crater_node: column with gap" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.column(gap=1.0, [
    @vnode.text("Line 1"),
    @vnode.text("Line 2"),
  ])
  let crater = @vnode.to_crater_node(ctx, node)
  assert_eq(crater.children.length(), 2)
}

///|
test "to_crater_node: styled text" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.text("Red", fg="red", bold=true)
  let crater = @vnode.to_crater_node(ctx, node)
  // Text with style wraps in a text element
  let style = ctx.styles.get(crater.id)
  assert_true(style is Some(_))
}

///|
test "to_crater_node: show conditional" {
  let ctx = @vnode.RenderContext::new()
  let visible = @vnode.show(fn() { true }, fn() { @vnode.text("Visible") })
  let _crater = @vnode.to_crater_node(ctx, visible)
  // Should have text content
  @debug.assert_eq(ctx.texts.get("v1"), Some("Visible"))
}

///|
test "to_crater_node: show conditional hidden" {
  let ctx = @vnode.RenderContext::new()
  let hidden = @vnode.show(fn() { false }, fn() { @vnode.text("Hidden") })
  let crater = @vnode.to_crater_node(ctx, hidden)
  // Should be empty node
  assert_eq(crater.children.length(), 0)
  // No text content for hidden node
  @debug.assert_eq(ctx.texts.get("v1"), None)
}

///|
test "to_crater_node: for_each" {
  let ctx = @vnode.RenderContext::new()
  let list = @vnode.for_each(fn() {
    [@vnode.text("Item 1"), @vnode.text("Item 2"), @vnode.text("Item 3")]
  })
  let crater = @vnode.to_crater_node(ctx, list)
  assert_eq(crater.children.length(), 3)
}

///|
test "to_crater_node: spacer" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.row([
    @vnode.text("Left"),
    @vnode.spacer(),
    @vnode.text("Right"),
  ])
  let crater = @vnode.to_crater_node(ctx, node)
  assert_eq(crater.children.length(), 3)
}

///|
test "to_crater_node: border" {
  let ctx = @vnode.RenderContext::new()
  let node = @vnode.row(border="single", [@vnode.text("Bordered")])
  let crater = @vnode.to_crater_node(ctx, node)
  let style = ctx.styles.get(crater.id)
  assert_true(style is Some(_))
  assert_true(style.unwrap().border is Some(_))
}
