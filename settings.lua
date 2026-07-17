data:extend({
  {
    type = "double-setting",
    name = "catr-ammo-magazine-size-multiplier",
    setting_type = "startup",
    default_value = 3,
    minimum_value = 0.1,
    maximum_value = 100,
    order = "a-a"
  },
  {
    type = "bool-setting",
    name = "catr-include-single-shot-ammo",
    setting_type = "startup",
    default_value = false,
    order = "a-b"
  },
  {
    type = "double-setting",
    name = "catr-turret-range-multiplier",
    setting_type = "startup",
    default_value = 1.3,
    minimum_value = 0.1,
    maximum_value = 10,
    order = "b-a"
  }
})
