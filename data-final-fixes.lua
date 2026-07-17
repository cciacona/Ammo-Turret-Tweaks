local magazine_multiplier = settings.startup["catr-ammo-magazine-size-multiplier"].value
local include_single_shot_ammo = settings.startup["catr-include-single-shot-ammo"].value
local turret_range_multiplier = settings.startup["catr-turret-range-multiplier"].value

local function round_shot_count(value)
  return math.max(1, math.floor(value + 0.5))
end

-- Apply the multiplier to every multi-shot ammo prototype, including ammo
-- added by other mods. Single-shot rockets and shells are opt-in because
-- multiplying them changes ammunition consumption much more dramatically.
for _, ammo in pairs(data.raw.ammo or {}) do
  local original_magazine_size = ammo.magazine_size or 1

  if include_single_shot_ammo or original_magazine_size > 1 then
    ammo.magazine_size = round_shot_count(original_magazine_size * magazine_multiplier)
  end
end

local turret_types = {
  "turret",
  "ammo-turret",
  "electric-turret",
  "fluid-turret"
}

local function multiply_standard_turret_range(turret)
  local attack_parameters = turret.attack_parameters

  if not attack_parameters or not attack_parameters.range then
    return
  end

  attack_parameters.range = attack_parameters.range * turret_range_multiplier

  -- prepare_range defaults to attack range when omitted. If another prototype
  -- explicitly sets it, keep both ranges in the same proportion.
  if turret.prepare_range then
    turret.prepare_range = turret.prepare_range * turret_range_multiplier
  end
end

for _, prototype_type in pairs(turret_types) do
  for _, turret in pairs(data.raw[prototype_type] or {}) do
    multiply_standard_turret_range(turret)
  end
end
