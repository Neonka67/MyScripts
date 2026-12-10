--[[
	Visual by:Neonkaaa
	АДАПТАЦИЯ ДЛЯ VELOCITY (ЭКСПЛОЙТ)
	- Горизонтальный черно-желтый GUI
	- Колор-пикер (спектр + насыщенность + яркость)
	- Все пресеты досок работают через материалы Roblox по принципу Магмы
	- Выбор 1 игрока для чамсов + кнопка "Обновить список"
	- Красивые небеса с облаками
	- ОПТИМИЗАЦИЯ: оригиналы в атрибутах, инкрементальный refresh, батч, Heartbeat, LOD
]]

local Config = {
	MenuKey = Enum.KeyCode.RightShift,
	BatchSize = 400,
	MinPartSize = 1.5,

	Menu = {
		Background = Color3.fromRGB(14, 14, 15),
		HeaderBg   = Color3.fromRGB(20, 20, 22),
		Surface    = Color3.fromRGB(25, 25, 28),
		SurfaceAlt = Color3.fromRGB(36, 36, 40),
		Accent     = Color3.fromRGB(255, 210, 30),
		AccentDim  = Color3.fromRGB(190, 150, 15),
		Text       = Color3.fromRGB(255, 255, 255),
		TextOnAccent = Color3.fromRGB(16, 16, 18),
		TextMuted  = Color3.fromRGB(165, 165, 172),
		SwitchOff  = Color3.fromRGB(48, 48, 54),
		Danger     = Color3.fromRGB(225, 65, 85),
		TweenTime  = 0.15,
		Width      = 880,
		Height     = 580,
	},

	Studs = {
		Default = "CrackedLava",
		Order = { "CrackedLava", "EyeRed", "PurpleLightning", "NeonWaves", "CosmicNebula", "Glass", "Voiltt", "Kall", "Fif", "Hap" },
		Presets = {
			CrackedLava = { Label = "Магма", Material = Enum.Material.CrackedLava, Color = Color3.fromRGB(255, 140, 25), Reflectance = 0.08, Glow = true },
			EyeRed = { Label = "Глаз", Material = Enum.Material.Glass, Color = Color3.fromRGB(225, 30, 50), Reflectance = 0.35, Glow = false },
			PurpleLightning = { Label = "Молния", Material = Enum.Material.Neon, Color = Color3.fromRGB(255, 205, 35), Reflectance = 0.1, Glow = true },
			NeonWaves = { Label = "Волны", Material = Enum.Material.ForceField, Color = Color3.fromRGB(255, 225, 90), Reflectance = 0.25, Glow = true },
			Glass = { Label = "Glass", Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(255, 255, 255), Reflectance = 0, Glow = false, TextureId = "rbxassetid://71667876202507", StudsPerTile = 4, UseDecal = false },
			Voiltt = { Label = "Voiltt", Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(255, 255, 255), Reflectance = 0, Glow = false, TextureId = "rbxassetid://123938785192320", StudsPerTile = 4, UseDecal = false },
			Kall = { Label = "Kall", Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(255, 255, 255), Reflectance = 0, Glow = false, TextureId = "rbxassetid://130059509715170", StudsPerTile = 4, UseDecal = false },
			Fif = { Label = "Fif", Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(255, 255, 255), Reflectance = 0, Glow = false, TextureId = "rbxassetid://78029939428552", StudsPerTile = 4, UseDecal = false },
			Hap = { Label = "Hap", Material = Enum.Material.SmoothPlastic, Color = Color3.fromRGB(255, 255, 255), Reflectance = 0, Glow = false, TextureId = "rbxassetid://111616177374694", StudsPerTile = 4, UseDecal = false },
			CosmicNebula = { Label = "Космос", Material = Enum.Material.Metal, Color = Color3.fromRGB(36, 30, 18), Reflectance = 0.35, Glow = true },
		},
		Boards = { Enabled = true, Names = { "PalletLightBrown" }, UseShape = false, MinAspect = 2.5, MaxLength = 40, OnlyUnanchored = false },
		Glow = { Enabled = true, Intensity = 0.32, Size = 20, Threshold = 0.9 },
	},

	World = {
		Default = "Rain",
		Order = { "DreamSky", "Heaven", "Dawn", "Twilight", "StarNight", "CottonCandy", "Storm", "Rain", "Overcast", "Sunset", "NightNeon", "Mist", "Golden", "BloodSky", "Midnight", "Arctic", "AcidDay" },
		TweenTime = 1.2,
		Presets = {
			DreamSky = { Label = "Мечта", Wet = false, OwnSky = true,
				Lighting = { Brightness = 1.8, ClockTime = 17.3, Ambient = Color3.fromRGB(120,92,128), OutdoorAmbient = Color3.fromRGB(160,120,150), EnvironmentDiffuseScale = 0.8, EnvironmentSpecularScale = 0.9, ExposureCompensation = 0.1, FogEnd = 100000 },
				Atmosphere = { Density = 0.32, Offset = 0.3, Glare = 0.7, Haze = 1.1, Color = Color3.fromRGB(255,170,200), Decay = Color3.fromRGB(150,110,220) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,230,240), Saturation = 0.22, Contrast = 0.1, Brightness = 0.02 },
				Clouds = { Cover = 0.72, Density = 0.62, Color = Color3.fromRGB(255,205,225) },
				Sky = { SunAngularSize = 24, MoonAngularSize = 11, StarCount = 0, CelestialBodiesShown = true }, HideSun = false },
			Heaven = { Label = "Рай", Wet = false, OwnSky = true,
				Lighting = { Brightness = 2.4, ClockTime = 9.8, Ambient = Color3.fromRGB(135,150,175), OutdoorAmbient = Color3.fromRGB(165,185,215), EnvironmentDiffuseScale = 0.9, EnvironmentSpecularScale = 1, ExposureCompensation = 0.12, FogEnd = 100000 },
				Atmosphere = { Density = 0.3, Offset = 0.25, Glare = 0.6, Haze = 0.6, Color = Color3.fromRGB(190,220,255), Decay = Color3.fromRGB(255,235,200) },
				ColorCorrection = { TintColor = Color3.fromRGB(250,248,255), Saturation = 0.18, Contrast = 0.1, Brightness = 0.03 },
				Clouds = { Cover = 0.78, Density = 0.7, Color = Color3.fromRGB(255,255,255) },
				Sky = { SunAngularSize = 26, MoonAngularSize = 11, StarCount = 0, CelestialBodiesShown = true }, HideSun = false },
			Dawn = { Label = "Рассвет", Wet = false, OwnSky = true,
				Lighting = { Brightness = 1.7, ClockTime = 5.95, Ambient = Color3.fromRGB(118,92,110), OutdoorAmbient = Color3.fromRGB(165,112,100), EnvironmentDiffuseScale = 0.75, EnvironmentSpecularScale = 0.9, ExposureCompensation = 0.08, FogEnd = 100000 },
				Atmosphere = { Density = 0.34, Offset = 0.35, Glare = 0.8, Haze = 1.5, Color = Color3.fromRGB(255,180,130), Decay = Color3.fromRGB(190,100,140) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,228,210), Saturation = 0.2, Contrast = 0.12, Brightness = 0.02 },
				Clouds = { Cover = 0.62, Density = 0.58, Color = Color3.fromRGB(255,190,150) },
				Sky = { SunAngularSize = 28, MoonAngularSize = 11, StarCount = 600, CelestialBodiesShown = true }, HideSun = false },
			Twilight = { Label = "Сумерки", Wet = false, OwnSky = true,
				Lighting = { Brightness = 1.1, ClockTime = 18.55, Ambient = Color3.fromRGB(72,58,110), OutdoorAmbient = Color3.fromRGB(96,76,140), EnvironmentDiffuseScale = 0.6, EnvironmentSpecularScale = 0.9, ExposureCompensation = 0.12, FogEnd = 100000 },
				Atmosphere = { Density = 0.3, Offset = 0.2, Glare = 0.5, Haze = 1.2, Color = Color3.fromRGB(190,130,230), Decay = Color3.fromRGB(70,50,150) },
				ColorCorrection = { TintColor = Color3.fromRGB(235,220,255), Saturation = 0.25, Contrast = 0.15, Brightness = 0.01 },
				Clouds = { Cover = 0.55, Density = 0.55, Color = Color3.fromRGB(215,150,235) },
				Sky = { SunAngularSize = 22, MoonAngularSize = 14, StarCount = 2500, CelestialBodiesShown = true }, HideSun = false },
			StarNight = { Label = "Звёзды", Wet = false, OwnSky = true,
				Lighting = { Brightness = 0.5, ClockTime = 0.2, Ambient = Color3.fromRGB(34,44,82), OutdoorAmbient = Color3.fromRGB(46,62,112), EnvironmentDiffuseScale = 0.45, EnvironmentSpecularScale = 0.8, ExposureCompensation = 0.18, FogEnd = 100000 },
				Atmosphere = { Density = 0.1, Offset = 0, Glare = 0, Haze = 0.5, Color = Color3.fromRGB(70,100,175), Decay = Color3.fromRGB(26,40,92) },
				ColorCorrection = { TintColor = Color3.fromRGB(205,222,255), Saturation = 0.12, Contrast = 0.16, Brightness = 0.02 },
				Clouds = { Cover = 0.32, Density = 0.4, Color = Color3.fromRGB(100,125,185) },
				Sky = { SunAngularSize = 0, MoonAngularSize = 32, StarCount = 5000, CelestialBodiesShown = true }, HideSun = false },
			CottonCandy = { Label = "Вата", Wet = false, OwnSky = true,
				Lighting = { Brightness = 1.9, ClockTime = 16.2, Ambient = Color3.fromRGB(128,108,150), OutdoorAmbient = Color3.fromRGB(170,140,185), EnvironmentDiffuseScale = 0.85, EnvironmentSpecularScale = 0.9, ExposureCompensation = 0.1, FogEnd = 100000 },
				Atmosphere = { Density = 0.36, Offset = 0.3, Glare = 0.5, Haze = 1, Color = Color3.fromRGB(255,175,225), Decay = Color3.fromRGB(140,190,255) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,235,250), Saturation = 0.3, Contrast = 0.08, Brightness = 0.03 },
				Clouds = { Cover = 0.8, Density = 0.65, Color = Color3.fromRGB(255,195,240) },
				Sky = { SunAngularSize = 22, MoonAngularSize = 11, StarCount = 0, CelestialBodiesShown = true }, HideSun = false },
			Storm = { Label = "Гроза", Wet = true, Reflectance = 0.2, Darken = 0.92, ChangeMaterials = false, OwnSky = true,
				Lighting = { Brightness = 0.9, ClockTime = 15, Ambient = Color3.fromRGB(66,70,82), OutdoorAmbient = Color3.fromRGB(84,90,104), EnvironmentDiffuseScale = 0.4, EnvironmentSpecularScale = 0.7, ExposureCompensation = -0.1, FogEnd = 100000 },
				Atmosphere = { Density = 0.4, Offset = 0, Glare = 0, Haze = 2.4, Color = Color3.fromRGB(130,138,155), Decay = Color3.fromRGB(70,76,92) },
				ColorCorrection = { TintColor = Color3.fromRGB(225,230,240), Saturation = -0.12, Contrast = 0.2, Brightness = -0.03 },
				Clouds = { Cover = 1, Density = 1, Color = Color3.fromRGB(78,84,100) },
				Sky = { SunAngularSize = 0, MoonAngularSize = 0, StarCount = 0, CelestialBodiesShown = false }, HideSun = false },
			Rain = { Label = "Дождь", Wet = true, Reflectance = 0.18, Darken = 0.93, ChangeMaterials = true,
				MaterialMap = { [Enum.Material.Plastic] = Enum.Material.SmoothPlastic, [Enum.Material.Concrete] = Enum.Material.Slate },
				Lighting = { Brightness = 1.4, ClockTime = 14.5, Ambient = Color3.fromRGB(88,88,92), OutdoorAmbient = Color3.fromRGB(104,104,108), EnvironmentDiffuseScale = 0.6, EnvironmentSpecularScale = 1, ExposureCompensation = -0.1, FogEnd = 100000 },
				Atmosphere = { Density = 0, Offset = 0, Glare = 0, Haze = 0, Color = Color3.fromRGB(150,160,176), Decay = Color3.fromRGB(96,106,122) },
				ColorCorrection = { TintColor = Color3.fromRGB(238,234,230), Saturation = -0.05, Contrast = 0.06, Brightness = -0.01 },
				HideSun = true },
			Overcast = { Label = "Пасмурно", Wet = false,
				Lighting = { Brightness = 1.05, ClockTime = 13, Ambient = Color3.fromRGB(92,94,98), OutdoorAmbient = Color3.fromRGB(112,114,118), EnvironmentDiffuseScale = 0.45, EnvironmentSpecularScale = 0.2, ExposureCompensation = -0.15, FogEnd = 100000 },
				Atmosphere = { Density = 0.22, Offset = 0, Glare = 0, Haze = 1.2, Color = Color3.fromRGB(176,180,186), Decay = Color3.fromRGB(138,142,148) },
				ColorCorrection = { TintColor = Color3.fromRGB(235,235,236), Saturation = -0.28, Contrast = 0.04, Brightness = -0.03 },
				Clouds = { Cover = 0.95, Density = 0.85, Color = Color3.fromRGB(198,202,208) }, HideSun = true },
			Sunset = { Label = "Закат", Wet = false,
				Lighting = { Brightness = 1.65, ClockTime = 17.8, Ambient = Color3.fromRGB(115,78,92), OutdoorAmbient = Color3.fromRGB(155,98,86), EnvironmentDiffuseScale = 0.7, EnvironmentSpecularScale = 0.85, ExposureCompensation = 0.05, FogEnd = 100000 },
				Atmosphere = { Density = 0.18, Offset = 0.1, Glare = 0.45, Haze = 1.4, Color = Color3.fromRGB(255,165,120), Decay = Color3.fromRGB(175,85,110) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,224,208), Saturation = 0.18, Contrast = 0.12, Brightness = 0.01 },
				Clouds = { Cover = 0.65, Density = 0.6, Color = Color3.fromRGB(255,175,145) }, HideSun = false },
			NightNeon = { Label = "Ночь / Неон", Wet = true, Reflectance = 0.24, Darken = 0.88, ChangeMaterials = true,
				MaterialMap = { [Enum.Material.Plastic] = Enum.Material.SmoothPlastic },
				Lighting = { Brightness = 0.65, ClockTime = 1.5, Ambient = Color3.fromRGB(48,42,82), OutdoorAmbient = Color3.fromRGB(64,56,110), EnvironmentDiffuseScale = 0.5, EnvironmentSpecularScale = 1, ExposureCompensation = 0.18, FogEnd = 100000 },
				Atmosphere = { Density = 0.16, Offset = 0, Glare = 0, Haze = 0.9, Color = Color3.fromRGB(95,75,175), Decay = Color3.fromRGB(38,28,75) },
				ColorCorrection = { TintColor = Color3.fromRGB(220,212,255), Saturation = 0.2, Contrast = 0.16, Brightness = 0.02 }, HideSun = true },
			Mist = { Label = "Туман", Wet = false,
				Lighting = { Brightness = 0.95, ClockTime = 8.2, Ambient = Color3.fromRGB(105,112,120), OutdoorAmbient = Color3.fromRGB(128,134,142), EnvironmentDiffuseScale = 0.4, EnvironmentSpecularScale = 0.25, ExposureCompensation = -0.05, FogEnd = 100000 },
				Atmosphere = { Density = 0.42, Offset = 0.25, Glare = 0, Haze = 2.4, Color = Color3.fromRGB(190,198,208), Decay = Color3.fromRGB(150,158,168) },
				ColorCorrection = { TintColor = Color3.fromRGB(228,236,242), Saturation = -0.35, Contrast = 0.08, Brightness = -0.02 },
				Clouds = { Cover = 0.9, Density = 0.9, Color = Color3.fromRGB(205,210,218) }, HideSun = true },
			Golden = { Label = "Золотой час", Wet = false,
				Lighting = { Brightness = 1.9, ClockTime = 16.6, Ambient = Color3.fromRGB(112,98,82), OutdoorAmbient = Color3.fromRGB(148,126,98), EnvironmentDiffuseScale = 0.85, EnvironmentSpecularScale = 0.9, ExposureCompensation = 0.06, FogEnd = 100000 },
				Atmosphere = { Density = 0.12, Offset = 0.05, Glare = 0.55, Haze = 0.8, Color = Color3.fromRGB(255,212,155), Decay = Color3.fromRGB(215,165,110) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,240,214), Saturation = 0.14, Contrast = 0.1, Brightness = 0.02 }, HideSun = false },
			BloodSky = { Label = "Кровавый закат", Wet = false,
				Lighting = { Brightness = 1.35, ClockTime = 18.2, Ambient = Color3.fromRGB(110,38,48), OutdoorAmbient = Color3.fromRGB(155,48,62), EnvironmentDiffuseScale = 0.65, EnvironmentSpecularScale = 0.8, ExposureCompensation = 0.04, FogEnd = 100000 },
				Atmosphere = { Density = 0.25, Offset = 0.1, Glare = 0.3, Haze = 1.6, Color = Color3.fromRGB(255,85,95), Decay = Color3.fromRGB(120,22,36) },
				ColorCorrection = { TintColor = Color3.fromRGB(255,200,206), Saturation = 0.25, Contrast = 0.2, Brightness = -0.01 },
				Clouds = { Cover = 0.78, Density = 0.75, Color = Color3.fromRGB(210,75,88) }, HideSun = true },
			Midnight = { Label = "Полночь", Wet = false,
				Lighting = { Brightness = 0.45, ClockTime = 0, Ambient = Color3.fromRGB(32,38,66), OutdoorAmbient = Color3.fromRGB(44,54,92), EnvironmentDiffuseScale = 0.4, EnvironmentSpecularScale = 0.6, ExposureCompensation = 0.12, FogEnd = 100000 },
				Atmosphere = { Density = 0.14, Offset = 0, Glare = 0, Haze = 0.7, Color = Color3.fromRGB(65,85,145), Decay = Color3.fromRGB(24,32,64) },
				ColorCorrection = { TintColor = Color3.fromRGB(205,218,255), Saturation = -0.1, Contrast = 0.14, Brightness = 0.01 }, HideSun = true },
			Arctic = { Label = "Арктика", Wet = true, Reflectance = 0.2, Darken = 0.96, ChangeMaterials = false,
				Lighting = { Brightness = 2.05, ClockTime = 12, Ambient = Color3.fromRGB(130,152,175), OutdoorAmbient = Color3.fromRGB(156,182,208), EnvironmentDiffuseScale = 0.85, EnvironmentSpecularScale = 0.95, ExposureCompensation = 0.08, FogEnd = 100000 },
				Atmosphere = { Density = 0.18, Offset = 0, Glare = 0.2, Haze = 1.1, Color = Color3.fromRGB(210,234,255), Decay = Color3.fromRGB(155,188,222) },
				ColorCorrection = { TintColor = Color3.fromRGB(224,242,255), Saturation = 0.08, Contrast = 0.12, Brightness = 0.03 },
				Clouds = { Cover = 0.55, Density = 0.5, Color = Color3.fromRGB(235,245,255) }, HideSun = true },
			AcidDay = { Label = "Кислотный день", Wet = false,
				Lighting = { Brightness = 1.7, ClockTime = 15, Ambient = Color3.fromRGB(78,120,88), OutdoorAmbient = Color3.fromRGB(108,156,102), EnvironmentDiffuseScale = 0.75, EnvironmentSpecularScale = 0.85, ExposureCompensation = 0.06, FogEnd = 100000 },
				Atmosphere = { Density = 0.2, Offset = 0.05, Glare = 0.25, Haze = 1.3, Color = Color3.fromRGB(165,255,155), Decay = Color3.fromRGB(75,165,110) },
				ColorCorrection = { TintColor = Color3.fromRGB(224,255,218), Saturation = 0.35, Contrast = 0.18, Brightness = 0.02 }, HideSun = true },
		},
	},

	Shaders = {
		Default = "Neon",
		Order = { "Neon", "Cyber", "Crimson", "Emerald", "Noir", "Warm", "Dreamy", "UltraHDR", "Vaporwave", "Matrix", "Amber", "Frost" },
		Presets = {
			Neon = { Label = "Neon", Bloom = { Enabled = true, Intensity = 0.6, Size = 24, Threshold = 0.8 },
				ColorCorrection = { TintColor = Color3.fromRGB(255,245,210), Saturation = 0.25, Contrast = 0.18, Brightness = 0.02 },
				SunRays = { Enabled = true, Intensity = 0.14, Spread = 0.7 }, Lighting = { ExposureCompensation = 0.08, EnvironmentSpecularScale = 1 } },
			Cyber = { Label = "Cyber", Bloom = { Enabled = true, Intensity = 0.7, Size = 28, Threshold = 0.75 },
				ColorCorrection = { TintColor = Color3.fromRGB(210,242,255), Saturation = 0.32, Contrast = 0.24, Brightness = 0.01 },
				SunRays = { Enabled = true, Intensity = 0.1, Spread = 0.55 }, Lighting = { ExposureCompensation = 0.1, EnvironmentSpecularScale = 1 } },
			Crimson = { Label = "Crimson", Bloom = { Enabled = true, Intensity = 0.6, Size = 24, Threshold = 0.8 },
				ColorCorrection = { TintColor = Color3.fromRGB(255,214,224), Saturation = 0.28, Contrast = 0.22, Brightness = 0 },
				SunRays = { Enabled = true, Intensity = 0.12, Spread = 0.65 }, Lighting = { ExposureCompensation = 0.04, EnvironmentSpecularScale = 0.9 } },
			Emerald = { Label = "Emerald", Bloom = { Enabled = true, Intensity = 0.58, Size = 24, Threshold = 0.8 },
				ColorCorrection = { TintColor = Color3.fromRGB(216,255,236), Saturation = 0.24, Contrast = 0.16, Brightness = 0.02 },
				SunRays = { Enabled = true, Intensity = 0.14, Spread = 0.75 }, Lighting = { ExposureCompensation = 0.05, EnvironmentSpecularScale = 0.9 } },
			Noir = { Label = "Noir", Bloom = { Enabled = true, Intensity = 0.22, Size = 16, Threshold = 1.05 },
				ColorCorrection = { TintColor = Color3.fromRGB(232,234,240), Saturation = -0.88, Contrast = 0.36, Brightness = -0.04 },
				SunRays = { Enabled = false }, Lighting = { ExposureCompensation = -0.05 } },
			Warm = { Label = "Warm", Bloom = { Enabled = true, Intensity = 0.48, Size = 24, Threshold = 0.85 },
				ColorCorrection = { TintColor = Color3.fromRGB(255,224,192), Saturation = 0.16, Contrast = 0.12, Brightness = 0.03 },
				SunRays = { Enabled = true, Intensity = 0.22, Spread = 0.85 }, Lighting = { ExposureCompensation = 0.05 } },
			Dreamy = { Label = "Dreamy", Bloom = { Enabled = true, Intensity = 0.95, Size = 36, Threshold = 0.68 },
				ColorCorrection = { TintColor = Color3.fromRGB(250,236,255), Saturation = 0.14, Contrast = -0.02, Brightness = 0.05 },
				SunRays = { Enabled = true, Intensity = 0.18, Spread = 0.9 }, Lighting = { ExposureCompensation = 0.12 } },
			UltraHDR = { Label = "Ultra HDR", Bloom = { Enabled = true, Intensity = 0.55, Size = 22, Threshold = 0.82 },
				ColorCorrection = { TintColor = Color3.fromRGB(248,248,255), Saturation = 0.34, Contrast = 0.3, Brightness = 0.02 },
				SunRays = { Enabled = true, Intensity = 0.2, Spread = 0.8 },
				Lighting = { ExposureCompensation = 0.08, EnvironmentSpecularScale = 1, EnvironmentDiffuseScale = 0.85 } },
			Vaporwave = { Label = "Vaporwave", Bloom = { Enabled = true, Intensity = 0.85, Size = 30, Threshold = 0.72 },
				ColorCorrection = { TintColor = Color3.fromRGB(255,212,248), Saturation = 0.38, Contrast = 0.2, Brightness = 0.02 },
				SunRays = { Enabled = true, Intensity = 0.16, Spread = 0.75 }, Lighting = { ExposureCompensation = 0.08 } },
			Matrix = { Label = "Matrix", Bloom = { Enabled = true, Intensity = 0.75, Size = 24, Threshold = 0.76 },
				ColorCorrection = { TintColor = Color3.fromRGB(190,255,200), Saturation = 0.2, Contrast = 0.28, Brightness = -0.02 },
				SunRays = { Enabled = false }, Lighting = { ExposureCompensation = 0.02 } },
			Amber = { Label = "Amber", Bloom = { Enabled = true, Intensity = 0.6, Size = 24, Threshold = 0.8 },
				ColorCorrection = { TintColor = Color3.fromRGB(255,214,145), Saturation = 0.22, Contrast = 0.18, Brightness = 0.01 },
				SunRays = { Enabled = true, Intensity = 0.18, Spread = 0.7 }, Lighting = { ExposureCompensation = 0.06 } },
			Frost = { Label = "Frost", Bloom = { Enabled = true, Intensity = 0.5, Size = 22, Threshold = 0.85 },
				ColorCorrection = { TintColor = Color3.fromRGB(205,236,255), Saturation = 0.1, Contrast = 0.16, Brightness = 0.02 },
				SunRays = { Enabled = true, Intensity = 0.15, Spread = 0.8 }, Lighting = { ExposureCompensation = 0.07 } },
		},
	},

	MapSaturation = { Min = -100, Max = 100, Default = 0, Step = 5 },

	Trails = {
		TargetNames = { "PalletLightBrown" },
		Length = 0.92,
		CornerHeight = 0.16,
		CornerInset = 0.04,
		StartTransparency = 0.05,
		EndTransparency = 1,
		LightEmission = 0.95,
		Color = Color3.fromRGB(255, 210, 45),
		SparkleColor = Color3.fromRGB(255, 225, 110),
		SparklesEnabled = true,
		MinSpeed = 2,
		MaxDistance = 350,
		MaxPallets = 80,
		UpdateInterval = 0.08,
	},

	Chams = { FillColor = Color3.fromRGB(255, 200, 30), OutlineColor = Color3.fromRGB(255, 235, 120), FillTransparency = 0.52, OutlineTransparency = 0, IncludeLocalPlayer = false },
	Fov = { Min = 40, Max = 120, Default = 90, Step = 1 },
	Zoom = { Key = Enum.KeyCode.C, HoldMode = true, Fov = 28, TweenTime = 0.14 },
	AntiLag = { DefaultBind = nil },
	Save = { Enabled = true, Debounce = 1.5, WaitTime = 8, LoadRemote = "VisualFX_Load", SaveRemote = "VisualFX_Save" },
}

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local OLD_GUI_NAME = "Visual by:Neonkaaa"
local oldGui = PlayerGui:FindFirstChild(OLD_GUI_NAME)
if oldGui then oldGui:Destroy() end

local function snapshot(inst, props)
	local t = {}
	for _, p in ipairs(props) do t[p] = inst[p] end
	return t
end
local function applyProps(inst, props) for k, v in pairs(props) do inst[k] = v end end
local function isCharacterPart(inst)
	local model = inst:FindFirstAncestorOfClass("Model")
	while model do
		if model:FindFirstChildOfClass("Humanoid") then return true end
		model = model:FindFirstAncestorOfClass("Model")
	end
	return false
end
local function isInCamera(inst)
	local cam = Workspace.CurrentCamera
	return cam ~= nil and inst:IsDescendantOf(cam)
end
local function scanWorkspace(fn, isStale)
	task.spawn(function()
		local n = 0
		for _, d in ipairs(Workspace:GetDescendants()) do
			if isStale() then return end
			if d:IsA("BasePart") then fn(d); n += 1; if n % Config.BatchSize == 0 then task.wait() end end
		end
	end)
end
local function findMatchingAncestor(inst, names)
	local matched = nil
	local cur = inst
	while cur and cur ~= Workspace do
		local low = string.lower(cur.Name)
		for _, kw in ipairs(names) do if string.find(low, string.lower(kw), 1, true) then matched = cur end end
		cur = cur.Parent
	end
	return matched
end
local function isBoardPart(part)
	local b = Config.Studs.Boards
	if not b.Enabled then return false end
	if b.OnlyUnanchored and part.Anchored then return false end
	if findMatchingAncestor(part, b.Names) ~= nil then return true end
	if not b.UseShape then return false end
	local s = part.Size
	local long = math.max(s.X, s.Y, s.Z)
	local short = math.min(s.X, s.Y, s.Z)
	local mid = s.X + s.Y + s.Z - long - short
	if long > b.MaxLength then return false end
	return long / math.max(mid, 0.05) >= b.MinAspect
end

----------------------------------------------------------------------
-- MapFx (оптимизированный)
----------------------------------------------------------------------
local MapFx = {
	paint = false, wet = false,
	lastWet = nil, lastPaint = nil,
	gen = 0, activePreset = nil, wetCfg = nil,
	modified = setmetatable({}, { __mode = "k" }),
	pending = {}, pendingScheduled = false,
	conn = nil,
}

local HAS_ATTRS = pcall(function()
	local t = Instance.new("Part")
	t:SetAttribute("__probe", 1)
	assert(t:GetAttribute("__probe") == 1)
	t:SetAttribute("__probe", nil)
	t:Destroy()
end)
local FALLBACK_ORIG = setmetatable({}, { __mode = "k" })

local function storeOriginal(part)
	if HAS_ATTRS then
		if part:GetAttribute("VFX_OM") ~= nil then return end
		pcall(function()
			part:SetAttribute("VFX_OM", part.Material.Name)
			part:SetAttribute("VFX_OR", part.Reflectance)
			part:SetAttribute("VFX_OC", part.Color)
		end)
	else
		if FALLBACK_ORIG[part] then return end
		FALLBACK_ORIG[part] = { Material = part.Material, Reflectance = part.Reflectance, Color = part.Color }
	end
end
local function clearOriginal(part)
	if HAS_ATTRS then
		pcall(function()
			part:SetAttribute("VFX_OM", nil)
			part:SetAttribute("VFX_OR", nil)
			part:SetAttribute("VFX_OC", nil)
		end)
	else
		FALLBACK_ORIG[part] = nil
	end
end
local function getOriginal(part)
	if HAS_ATTRS then
		local name = part:GetAttribute("VFX_OM")
		if not name then return nil end
		local mat = Enum.Material.Plastic
		pcall(function() mat = Enum.Material[name] or Enum.Material.Plastic end)
		return { Material = mat, Reflectance = part:GetAttribute("VFX_OR") or 0, Color = part:GetAttribute("VFX_OC") or part.Color }
	end
	return FALLBACK_ORIG[part]
end

local function isMapPart(part)
	if not part:IsA("BasePart") or part:IsA("Terrain") then return false end
	if part.Transparency >= 0.95 then return false end
	if part.Size.Magnitude < Config.MinPartSize then return false end
	if isInCamera(part) or isCharacterPart(part) then return false end
	return true
end

local function clearTextures(part)
	local t = part:FindFirstChild("VFX_StudsTextures")
	while t do t:Destroy(); t = part:FindFirstChild("VFX_StudsTextures") end
end

local function applyTexture(part, p)
	if not p or not p.TextureId then clearTextures(part); return end
	local existing = part:FindFirstChild("VFX_StudsTextures")
	if existing then
		local ok, same = pcall(function()
			local isDecal = existing:IsA("Decal")
			if (p.UseDecal and true or false) ~= isDecal then return false end
			return existing.Texture == p.TextureId
		end)
		if ok and same then return end
	end
	clearTextures(part)
	for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
		local ok = pcall(function()
			if p.UseDecal then
				local d = Instance.new("Decal")
				d.Name = "VFX_StudsTextures"; d.Texture = p.TextureId; d.Face = face; d.Parent = part
			else
				local t = Instance.new("Texture")
				t.Name = "VFX_StudsTextures"; t.Texture = p.TextureId; t.Face = face
				t.StudsPerTileU = p.StudsPerTile or 4
				t.StudsPerTileV = p.StudsPerTile or 4
				t.Parent = part
			end
		end)
		if not ok then break end
	end
end

function MapFx.applyPart(part)
	if not part or not part.Parent then MapFx.modified[part] = nil; return end
	if not isMapPart(part) then return end

	local wantPaint = MapFx.paint and isBoardPart(part)
	local need = MapFx.wet or wantPaint

	if not need then
		if MapFx.modified[part] then
			local o = getOriginal(part)
			if o then
				pcall(function()
					part.Material = o.Material
					part.Reflectance = o.Reflectance
					part.Color = o.Color
				end)
				clearOriginal(part)
			end
			clearTextures(part)
			MapFx.modified[part] = nil
		end
		return
	end

	storeOriginal(part)
	MapFx.modified[part] = true

	local o = getOriginal(part)
	if not o then return end
	local mat, refl, col = o.Material, o.Reflectance, o.Color

	if wantPaint and MapFx.activePreset then
		local p = MapFx.activePreset
		if p.Material then mat = p.Material end
		if p.Color then col = p.Color end
		if p.Reflectance then refl = p.Reflectance end
	end
	if MapFx.wet and MapFx.wetCfg then
		local r = MapFx.wetCfg
		refl = math.max(refl, r.Reflectance or 0)
		col = col:Lerp(Color3.new(0,0,0), 1 - (r.Darken or 1))
		if r.ChangeMaterials and r.MaterialMap then mat = r.MaterialMap[mat] or mat end
	end

	if part.Material ~= mat then part.Material = mat end
	if part.Reflectance ~= refl then part.Reflectance = refl end
	if part.Color ~= col then part.Color = col end

	if wantPaint and MapFx.activePreset and MapFx.activePreset.TextureId then
		applyTexture(part, MapFx.activePreset)
	else
		clearTextures(part)
	end
end

local function flushPending()
	MapFx.pendingScheduled = false
	local q = MapFx.pending; MapFx.pending = {}
	for part in pairs(q) do
		if part.Parent then pcall(MapFx.applyPart, part) end
	end
end
local function queuePart(part)
	MapFx.pending[part] = true
	if not MapFx.pendingScheduled then
		MapFx.pendingScheduled = true
		task.delay(0.1, flushPending)
	end
end

function MapFx.refresh()
	local need = MapFx.wet or MapFx.paint
	local wasWet, wasPaint = MapFx.lastWet, MapFx.lastPaint
	local addingWet   = MapFx.wet   and not wasWet
	local addingPaint = MapFx.paint and not wasPaint
	local needFullScan = addingWet or addingPaint or (wasWet == nil and wasPaint == nil)

	MapFx.lastWet = MapFx.wet
	MapFx.lastPaint = MapFx.paint

	if need and not MapFx.conn then
		MapFx.conn = Workspace.DescendantAdded:Connect(function(d)
			if d:IsA("BasePart") then queuePart(d) end
		end)
	elseif not need and MapFx.conn then
		MapFx.conn:Disconnect(); MapFx.conn = nil
	end

	MapFx.gen += 1
	local gen = MapFx.gen

	if not need then
		for part in pairs(MapFx.modified) do
			if part.Parent then pcall(MapFx.applyPart, part) end
			MapFx.modified[part] = nil
		end
	elseif needFullScan then
		scanWorkspace(MapFx.applyPart, function() return gen ~= MapFx.gen end)
	else
		for part in pairs(MapFx.modified) do
			if gen ~= MapFx.gen then break end
			if part.Parent then pcall(MapFx.applyPart, part)
			else MapFx.modified[part] = nil end
		end
	end
end

----------------------------------------------------------------------
-- Studs
----------------------------------------------------------------------
local Studs = { enabled = false, preset = Config.Studs.Default, bloom = nil }
if not Config.Studs.Presets[Studs.preset] then Studs.preset = Config.Studs.Order[1] end

local function syncStudsBloom(p)
	local g = Config.Studs.Glow
	local wantBloom = Studs.enabled and g.Enabled and p and p.Glow == true
	if wantBloom then
		if not Studs.bloom then Studs.bloom = Instance.new("BloomEffect"); Studs.bloom.Name = "VFX_BoardBloom"; Studs.bloom.Parent = Lighting end
		Studs.bloom.Intensity = g.Intensity
		Studs.bloom.Size = g.Size
		Studs.bloom.Threshold = g.Threshold
	elseif Studs.bloom then
		Studs.bloom:Destroy(); Studs.bloom = nil
	end
end

local function applyStudsPreset()
	local p = Config.Studs.Presets[Studs.preset]
	if not p then return end
	MapFx.activePreset = p
	if p.TextureId and not p._checked then
		p._checked = true
		task.spawn(function()
			pcall(function()
				local probe = Instance.new("Decal"); probe.Texture = p.TextureId
				game:GetService("ContentProvider"):PreloadAsync({ probe }, function(_, status)
					if status ~= Enum.AssetFetchStatus.Success then
						pcall(function()
							game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Visual", Text = "ID " .. p.TextureId .. " не загрузился: " .. tostring(status.Name), Duration = 6 })
						end)
					end
				end)
				probe:Destroy()
			end)
		end)
	end
	syncStudsBloom(p)
	if Studs.enabled then MapFx.refresh() end
end

function Studs.SetPreset(name) if not Config.Studs.Presets[name] then return end; Studs.preset = name; applyStudsPreset() end
function Studs.Enable() if Studs.enabled then return end; Studs.enabled = true; MapFx.paint = true; applyStudsPreset(); MapFx.refresh() end
function Studs.Disable() if not Studs.enabled then return end; Studs.enabled = false; MapFx.paint = false; MapFx.activePreset = nil; syncStudsBloom(nil); MapFx.refresh() end

----------------------------------------------------------------------
-- World / Shaders / MapSat / FOV / Zoom
----------------------------------------------------------------------
local LIGHT_PROPS = { "Brightness", "ClockTime", "Ambient", "OutdoorAmbient", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ExposureCompensation", "FogEnd" }
local ATMO_PROPS = { "Density", "Offset", "Color", "Decay", "Glare", "Haze" }
local CLOUD_PROPS = { "Cover", "Density", "Color" }
local SKY_PROPS = { "SunAngularSize", "MoonAngularSize", "StarCount", "CelestialBodiesShown" }
local CC_NEUTRAL = { TintColor = Color3.new(1,1,1), Saturation = 0, Contrast = 0, Brightness = 0 }
local World = { enabled = false, preset = Config.World.Default, token = 0, tweens = {}, cache = nil }
if not Config.World.Presets[World.preset] then World.preset = Config.World.Order[1] end

local SHADER_LIGHT_PROPS = { "ExposureCompensation", "EnvironmentSpecularScale", "EnvironmentDiffuseScale" }
local Shaders = { enabled = false, preset = Config.Shaders.Default, bloom = nil, cc = nil, sunRays = nil, origLight = nil }
if not Config.Shaders.Presets[Shaders.preset] then Shaders.preset = Config.Shaders.Order[1] end

local MapSat = { percent = Config.MapSaturation.Default, cc = nil }
local function syncMapSaturation()
	local delta = math.clamp(MapSat.percent, Config.MapSaturation.Min, Config.MapSaturation.Max) / 100
	local worldSat = (World.enabled and Config.World.Presets[World.preset] and Config.World.Presets[World.preset].ColorCorrection and Config.World.Presets[World.preset].ColorCorrection.Saturation) or 0
	local shaderSat = (Shaders.enabled and Config.Shaders.Presets[Shaders.preset] and Config.Shaders.Presets[Shaders.preset].ColorCorrection and Config.Shaders.Presets[Shaders.preset].ColorCorrection.Saturation) or 0

	if World.enabled and World.cache and World.cache.cc then World.cache.cc.Saturation = math.clamp(worldSat + delta, -1, 2) end
	if Shaders.enabled and Shaders.cc then Shaders.cc.Saturation = math.clamp(shaderSat + delta, -1, 2) end

	local needStandalone = (math.abs(delta) > 0.001) and not (World.enabled or Shaders.enabled)
	if needStandalone then
		if not MapSat.cc then MapSat.cc = Instance.new("ColorCorrectionEffect"); MapSat.cc.Name = "VFX_MapSaturationCC"; MapSat.cc.Parent = Lighting end
		MapSat.cc.Enabled = true
		MapSat.cc.Saturation = math.clamp(delta, -1, 2)
	elseif MapSat.cc then MapSat.cc:Destroy(); MapSat.cc = nil end
end
function MapSat.SetPercent(p) MapSat.percent = math.clamp(p, Config.MapSaturation.Min, Config.MapSaturation.Max); syncMapSaturation() end
function MapSat.Reset() MapSat.percent = Config.MapSaturation.Default; syncMapSaturation() end

local function mergeTarget(base, override)
	local t = {}
	for k, v in pairs(base) do t[k] = v end
	if override then for k, v in pairs(override) do t[k] = v end end
	return t
end
local function worldTween(inst, props, time)
	local tw = TweenService:Create(inst, TweenInfo.new(time, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), props)
	tw:Play(); table.insert(World.tweens, tw)
end
local function cancelWorldTweens() for _, tw in ipairs(World.tweens) do tw:Cancel() end; table.clear(World.tweens) end
local function buildWorldCache()
	local cache = { light = snapshot(Lighting, LIGHT_PROPS) }
	local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
	local atmoCreated = false
	if not atmo then atmoCreated = true; atmo = Instance.new("Atmosphere"); atmo.Name = "VFX_WorldAtmosphere"; atmo.Density, atmo.Haze, atmo.Glare, atmo.Offset = 0, 0, 0, 0; atmo.Parent = Lighting end
	cache.atmo = { inst = atmo, props = snapshot(atmo, ATMO_PROPS), created = atmoCreated }
	local cc = Instance.new("ColorCorrectionEffect"); cc.Name = "VFX_WorldCC"; cc.Parent = Lighting; cache.cc = cc
	local terrain = Workspace.Terrain
	local clouds = terrain:FindFirstChildOfClass("Clouds")
	local cloudsCreated = false
	if not clouds then cloudsCreated = true; clouds = Instance.new("Clouds"); clouds.Name = "VFX_WorldClouds"; clouds.Cover, clouds.Density = 0, 0; clouds.Parent = terrain end
	cache.clouds = { inst = clouds, props = snapshot(clouds, CLOUD_PROPS), created = cloudsCreated }
	local sky = Lighting:FindFirstChildOfClass("Sky")
	if sky then cache.sky = { inst = sky, props = snapshot(sky, SKY_PROPS), parent = sky.Parent } end
	return cache
end
local function applyPreset(instant)
	local cache = World.cache
	local preset = Config.World.Presets[World.preset]
	if not cache or not preset then return end
	cancelWorldTweens()
	local delta = math.clamp(MapSat.percent, Config.MapSaturation.Min, Config.MapSaturation.Max) / 100
	local ccTarget = mergeTarget(CC_NEUTRAL, preset.ColorCorrection)
	ccTarget.Saturation = math.clamp((ccTarget.Saturation or 0) + delta, -1, 2)
	local targets = {
		{ Lighting, mergeTarget(cache.light, preset.Lighting) },
		{ cache.atmo.inst, mergeTarget(cache.atmo.props, preset.Atmosphere) },
		{ cache.cc, ccTarget },
		{ cache.clouds.inst, mergeTarget(cache.clouds.props, preset.Clouds) },
	}
	for _, t in ipairs(targets) do
		if instant then applyProps(t[1], t[2]) else worldTween(t[1], t[2], Config.World.TweenTime) end
	end
	pcall(function()
		local skyTarget
		if preset.OwnSky then
			if not cache.ownSky then
				cache.ownSky = Instance.new("Sky"); cache.ownSky.Name = "VFX_WorldSky"
				if cache.sky and cache.sky.inst.Parent then cache.sky.inst.Parent = nil; cache.skyHidden = true end
				cache.ownSky.Parent = Lighting
			end
			skyTarget = cache.ownSky
		else
			if cache.ownSky then
				cache.ownSky:Destroy(); cache.ownSky = nil
				if cache.skyHidden and cache.sky then cache.sky.inst.Parent = cache.sky.parent or Lighting; cache.skyHidden = false end
			end
			skyTarget = cache.sky and cache.sky.inst
		end
		if skyTarget then
			local base = (skyTarget == cache.ownSky) and {} or cache.sky.props
			local props = mergeTarget(base, preset.Sky)
			if preset.HideSun then props.SunAngularSize = 0 end
			for k, v in pairs(props) do pcall(function() skyTarget[k] = v end) end
		end
	end)
	MapFx.wet = preset.Wet == true; MapFx.wetCfg = preset; MapFx.refresh()
	syncMapSaturation()
end
function World.SetPreset(name) if not Config.World.Presets[name] then return end; World.preset = name; if World.enabled then applyPreset(false) end end
function World.Enable() if World.enabled then return end; World.enabled = true; World.token += 1; cancelWorldTweens(); if not World.cache then World.cache = buildWorldCache() end; applyPreset(false) end
function World.Disable(instant)
	if not World.enabled then return end
	World.enabled = false; World.token += 1
	local token = World.token
	cancelWorldTweens(); MapFx.wet = false; MapFx.refresh()
	local cache = World.cache
	if not cache then syncMapSaturation(); return end
	local function finish()
		if token ~= World.token or World.enabled then return end
		if cache.cc then cache.cc:Destroy() end
		if cache.atmo.created then cache.atmo.inst:Destroy() end
		if cache.clouds.created then cache.clouds.inst:Destroy() end
		World.cache = nil
		syncMapSaturation()
	end
	local targets = {
		{ Lighting, cache.light }, { cache.atmo.inst, cache.atmo.props }, { cache.cc, CC_NEUTRAL }, { cache.clouds.inst, cache.clouds.props },
	}
	pcall(function()
		if cache.ownSky then cache.ownSky:Destroy(); cache.ownSky = nil end
		if cache.sky then
			if cache.skyHidden then cache.sky.inst.Parent = cache.sky.parent or Lighting; cache.skyHidden = false end
			applyProps(cache.sky.inst, cache.sky.props)
		end
	end)
	if instant then for _, t in ipairs(targets) do applyProps(t[1], t[2]) end; finish() else
		for _, t in ipairs(targets) do worldTween(t[1], t[2], Config.World.TweenTime) end
		task.delay(Config.World.TweenTime + 0.05, finish)
	end
end

local function ensureShaderInstances()
	if not Shaders.bloom then Shaders.bloom = Instance.new("BloomEffect"); Shaders.bloom.Name = "VFX_ShaderBloom"; Shaders.bloom.Parent = Lighting end
	if not Shaders.cc then Shaders.cc = Instance.new("ColorCorrectionEffect"); Shaders.cc.Name = "VFX_ShaderCC"; Shaders.cc.Parent = Lighting end
	if not Shaders.sunRays then Shaders.sunRays = Instance.new("SunRaysEffect"); Shaders.sunRays.Name = "VFX_ShaderSunRays"; Shaders.sunRays.Parent = Lighting end
end
local function applyShaderPreset()
	if not Shaders.enabled then return end
	local p = Config.Shaders.Presets[Shaders.preset]
	if not p then return end
	ensureShaderInstances()
	local b = p.Bloom or {}
	Shaders.bloom.Enabled = b.Enabled == true
	if b.Intensity then Shaders.bloom.Intensity = b.Intensity end
	if b.Size then Shaders.bloom.Size = b.Size end
	if b.Threshold then Shaders.bloom.Threshold = b.Threshold end
	local c = p.ColorCorrection or {}
	local delta = math.clamp(MapSat.percent, Config.MapSaturation.Min, Config.MapSaturation.Max) / 100
	Shaders.cc.Enabled = true
	Shaders.cc.TintColor = c.TintColor or Color3.new(1,1,1)
	Shaders.cc.Saturation = math.clamp((c.Saturation or 0) + delta, -1, 2)
	Shaders.cc.Contrast = c.Contrast or 0
	Shaders.cc.Brightness = c.Brightness or 0
	local s = p.SunRays or {}
	Shaders.sunRays.Enabled = s.Enabled == true
	if s.Intensity then Shaders.sunRays.Intensity = s.Intensity end
	if s.Spread then Shaders.sunRays.Spread = s.Spread end
	if Shaders.origLight and p.Lighting then applyProps(Lighting, mergeTarget(Shaders.origLight, p.Lighting)) end
	syncMapSaturation()
end
function Shaders.SetPreset(name) if not Config.Shaders.Presets[name] then return end; Shaders.preset = name; if Shaders.enabled then applyShaderPreset() end end
function Shaders.Enable() if Shaders.enabled then return end; Shaders.enabled = true; if not Shaders.origLight then Shaders.origLight = snapshot(Lighting, SHADER_LIGHT_PROPS) end; applyShaderPreset() end
function Shaders.Disable()
	if not Shaders.enabled then return end
	Shaders.enabled = false
	if Shaders.bloom then Shaders.bloom:Destroy(); Shaders.bloom = nil end
	if Shaders.cc then Shaders.cc:Destroy(); Shaders.cc = nil end
	if Shaders.sunRays then Shaders.sunRays:Destroy(); Shaders.sunRays = nil end
	if Shaders.origLight then applyProps(Lighting, Shaders.origLight); Shaders.origLight = nil end
	syncMapSaturation()
end

local Fov = { enabled = false, value = math.clamp(Config.Fov.Default, Config.Fov.Min, Config.Fov.Max), orig = nil, fovConn = nil, camConn = nil }
local Zoom = { enabled = true, active = false, tween = nil }
local function getTargetCameraFov() if Zoom.enabled and Zoom.active then return Config.Zoom.Fov end; if Fov.enabled then return Fov.value end; return Fov.orig or 70 end
local function applyCameraFov(instant)
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local target = getTargetCameraFov()
	if Zoom.tween then Zoom.tween:Cancel(); Zoom.tween = nil end
	if instant or (not Zoom.enabled and not Fov.enabled) then cam.FieldOfView = target; return end
	local tw = TweenService:Create(cam, TweenInfo.new(Config.Zoom.TweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { FieldOfView = target })
	Zoom.tween = tw; tw:Play()
end
local function hookCamera(cam)
	if Fov.fovConn then Fov.fovConn:Disconnect(); Fov.fovConn = nil end
	if not cam then return end
	Fov.fovConn = cam:GetPropertyChangedSignal("FieldOfView"):Connect(function()
		if Zoom.tween and Zoom.tween.PlaybackState == Enum.PlaybackState.Playing then return end
		if Zoom.enabled and Zoom.active and cam.FieldOfView ~= Config.Zoom.Fov then cam.FieldOfView = Config.Zoom.Fov
		elseif Fov.enabled and cam.FieldOfView ~= Fov.value then cam.FieldOfView = Fov.value end
	end)
end
function Fov.SetValue(v) Fov.value = math.clamp(v, Config.Fov.Min, Config.Fov.Max); if Fov.enabled and not (Zoom.enabled and Zoom.active) then applyCameraFov(true) end end
function Fov.Enable()
	if Fov.enabled then return end
	Fov.enabled = true
	local cam = Workspace.CurrentCamera
	if cam and not Fov.orig then Fov.orig = cam.FieldOfView end
	hookCamera(cam)
	if not Fov.camConn then Fov.camConn = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() hookCamera(Workspace.CurrentCamera); applyCameraFov(true) end) end
	applyCameraFov(false)
end
function Fov.Disable()
	if not Fov.enabled then return end
	Fov.enabled = false
	local cam = Workspace.CurrentCamera
	if cam and Fov.orig and not (Zoom.enabled and Zoom.active) then cam.FieldOfView = Fov.orig end
	if not Zoom.enabled then
		if Fov.fovConn then Fov.fovConn:Disconnect(); Fov.fovConn = nil end
		if Fov.camConn then Fov.camConn:Disconnect(); Fov.camConn = nil end
		Fov.orig = nil
	end
end
function Zoom.SetActive(state) if Zoom.active == state then return end; Zoom.active = state; local cam = Workspace.CurrentCamera; if cam and not Fov.orig then Fov.orig = cam.FieldOfView end; hookCamera(cam); applyCameraFov(false) end
function Zoom.Enable()
	if Zoom.enabled then return end
	Zoom.enabled = true
	local cam = Workspace.CurrentCamera
	if cam and not Fov.orig then Fov.orig = cam.FieldOfView end
	hookCamera(cam)
	if not Fov.camConn then Fov.camConn = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() hookCamera(Workspace.CurrentCamera); applyCameraFov(true) end) end
end
function Zoom.Disable(instant)
	if not Zoom.enabled then return end
	Zoom.enabled = false; Zoom.active = false; applyCameraFov(instant == true)
	if not Fov.enabled then
		if Fov.fovConn then Fov.fovConn:Disconnect(); Fov.fovConn = nil end
		if Fov.camConn then Fov.camConn:Disconnect(); Fov.camConn = nil end
		Fov.orig = nil
	end
end

----------------------------------------------------------------------
-- Trails (оригинальный визуал + LOD-оптимизация)
----------------------------------------------------------------------
local Trails = {
	enabled = false, gen = 0,
	pallets = {}, count = 0,
	scheduled = setmetatable({}, { __mode = "k" }),
}

local function buildTrailColorSequence(baseCol)
	local h, s, v = baseCol:ToHSV()
	local c0 = baseCol
	local c1 = Color3.fromHSV((h + 0.03) % 1, math.clamp(s * 0.95, 0, 1), v)
	local c2 = Color3.fromHSV((h + 0.08) % 1, math.clamp(s * 0.85, 0, 1), v)
	local c3 = Color3.fromHSV((h + 0.14) % 1, math.clamp(s * 0.78, 0, 1), v)
	return ColorSequence.new({
		ColorSequenceKeypoint.new(0, c0),
		ColorSequenceKeypoint.new(0.38, c1),
		ColorSequenceKeypoint.new(0.75, c2),
		ColorSequenceKeypoint.new(1, c3),
	})
end
local function applyTrailColorToAll()
	local c = Config.Trails
	local seq = buildTrailColorSequence(c.Color)
	local spSeq = ColorSequence.new(c.SparkleColor)
	for _, data in pairs(Trails.pallets) do
		for _, pair in ipairs(data.trails) do
			if pair.trail and pair.trail.Parent then pair.trail.Color = seq end
			if pair.sparkle and pair.sparkle.Parent then pair.sparkle.Color = spSeq end
			if pair.burst and pair.burst.Parent then pair.burst.Color = seq end
		end
	end
end
function Trails.SetColor(col)
	Config.Trails.Color = col
	Config.Trails.SparkleColor = col
	applyTrailColorToAll()
end

local function getLocalPalletCorners(entity)
	if not entity or not entity.Parent or not entity:IsDescendantOf(Workspace) then return nil, nil end
	local parts = {}
	if entity:IsA("BasePart") then table.insert(parts, entity) else
		for _, d in ipairs(entity:GetDescendants()) do
			if d:IsA("BasePart") and d.Transparency < 0.95 then table.insert(parts, d) end
		end
	end
	if #parts == 0 then return nil, nil end
	local hostPart = nil
	if entity:IsA("Model") and entity.PrimaryPart then hostPart = entity.PrimaryPart else
		local best = -1
		for _, p in ipairs(parts) do
			local root = p.AssemblyRootPart
			local score = p.Size.Magnitude + ((root == p) and 100 or 0)
			if score > best then best = score; hostPart = p end
		end
	end
	if not hostPart then return nil, nil end
	local inv = hostPart.CFrame:Inverse()
	local minV = Vector3.new(math.huge, math.huge, math.huge)
	local maxV = Vector3.new(-math.huge, -math.huge, -math.huge)
	local signs = { Vector3.new(-.5,-.5,-.5), Vector3.new(.5,-.5,-.5), Vector3.new(-.5,.5,-.5), Vector3.new(.5,.5,-.5),
	                Vector3.new(-.5,-.5,.5), Vector3.new(.5,-.5,.5), Vector3.new(-.5,.5,.5), Vector3.new(.5,.5,.5) }
	for _, p in ipairs(parts) do
		local rel = inv * p.CFrame
		for _, s in ipairs(signs) do
			local pt = rel * (p.Size * s)
			minV = Vector3.new(math.min(minV.X, pt.X), math.min(minV.Y, pt.Y), math.min(minV.Z, pt.Z))
			maxV = Vector3.new(math.max(maxV.X, pt.X), math.max(maxV.Y, pt.Y), math.max(maxV.Z, pt.Z))
		end
	end
	local c = Config.Trails
	local sx = maxV.X - minV.X; local sz = maxV.Z - minV.Z
	local ix = sx * math.clamp(c.CornerInset, 0, 0.3); local iz = sz * math.clamp(c.CornerInset, 0, 0.3)
	local midY = (minV.Y + maxV.Y) * 0.5
	return hostPart, {
		Vector3.new(minV.X + ix, midY, minV.Z + iz),
		Vector3.new(maxV.X - ix, midY, minV.Z + iz),
		Vector3.new(maxV.X - ix, midY, maxV.Z - iz),
		Vector3.new(minV.X + ix, midY, maxV.Z - iz),
	}
end

local function removePalletTrails(entity)
	local data = Trails.pallets[entity]
	if not data then return end
	for _, inst in ipairs(data.instances) do
		if inst and inst.Parent then inst:Destroy() end
	end
	Trails.pallets[entity] = nil
	Trails.count -= 1
end

local function buildCornerTrailsFor(entity)
	if not Trails.enabled or Trails.pallets[entity] then return end
	if Trails.count >= Config.Trails.MaxPallets then return end
	local hostPart, corners = getLocalPalletCorners(entity)
	if not hostPart or not corners then return end
	local c = Config.Trails
	local halfH = c.CornerHeight * 0.5
	local colorSeq = buildTrailColorSequence(c.Color)
	local instances, trailList = {}, {}
	for idx, localCorner in ipairs(corners) do
		local aTop = Instance.new("Attachment"); aTop.Name = "VFX_CornerTop_" .. idx; aTop.Position = localCorner + Vector3.new(0, halfH, 0); aTop.Parent = hostPart
		local aBot = Instance.new("Attachment"); aBot.Name = "VFX_CornerBot_" .. idx; aBot.Position = localCorner - Vector3.new(0, halfH, 0); aBot.Parent = hostPart
		local tr = Instance.new("Trail")
		tr.Name = "VFX_CornerTrail_" .. idx
		tr.Attachment0 = aTop; tr.Attachment1 = aBot; tr.Lifetime = c.Length; tr.Color = colorSeq
		tr.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, c.StartTransparency),
			NumberSequenceKeypoint.new(0.35, 0.14),
			NumberSequenceKeypoint.new(0.7, 0.36),
			NumberSequenceKeypoint.new(0.92, 0.68),
			NumberSequenceKeypoint.new(1, c.EndTransparency),
		})
		tr.WidthScale = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1.45),
			NumberSequenceKeypoint.new(0.35, 1.15),
			NumberSequenceKeypoint.new(0.75, 0.65),
			NumberSequenceKeypoint.new(1, 0),
		})
		tr.LightEmission = c.LightEmission; tr.LightInfluence = 0.05; tr.FaceCamera = true; tr.MinLength = 0.01; tr.Enabled = false; tr.Parent = hostPart

		local sparkle = nil
		local burst = nil
		if c.SparklesEnabled then
			sparkle = Instance.new("ParticleEmitter")
			sparkle.Name = "VFX_TrailSparkle_" .. idx
			sparkle.Texture = "rbxassetid://243661504"
			sparkle.Color = ColorSequence.new(c.SparkleColor)
			sparkle.LightEmission = 1
			sparkle.LightInfluence = 0
			sparkle.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.19),
				NumberSequenceKeypoint.new(0.5, 0.11),
				NumberSequenceKeypoint.new(1, 0),
			})
			sparkle.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.1),
				NumberSequenceKeypoint.new(0.7, 0.45),
				NumberSequenceKeypoint.new(1, 1),
			})
			sparkle.Lifetime = NumberRange.new(0.45, 0.95)
			sparkle.Rate = 28
			sparkle.Speed = NumberRange.new(1.2, 3.4)
			sparkle.SpreadAngle = Vector2.new(180, 180)
			sparkle.Acceleration = Vector3.new(0, 1.6, 0)
			sparkle.Drag = 2.5
			sparkle.Rotation = NumberRange.new(0, 360)
			sparkle.RotSpeed = NumberRange.new(-140, 140)
			sparkle.Enabled = false
			sparkle.Parent = aTop

			burst = Instance.new("ParticleEmitter")
			burst.Name = "VFX_TrailMotes_" .. idx
			burst.Texture = "rbxassetid://243661504"
			burst.Color = colorSeq
			burst.LightEmission = 0.9
			burst.LightInfluence = 0
			burst.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.11),
				NumberSequenceKeypoint.new(0.6, 0.06),
				NumberSequenceKeypoint.new(1, 0),
			})
			burst.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(1, 1),
			})
			burst.Lifetime = NumberRange.new(0.35, 0.75)
			burst.Rate = 36
			burst.Speed = NumberRange.new(0.5, 2.2)
			burst.SpreadAngle = Vector2.new(180, 180)
			burst.Acceleration = Vector3.new(0, -0.8, 0)
			burst.Drag = 3.5
			burst.Enabled = false
			burst.Parent = aBot
		end

		table.insert(instances, aTop); table.insert(instances, aBot); table.insert(instances, tr)
		if sparkle then table.insert(instances, sparkle) end
		if burst then table.insert(instances, burst) end
		table.insert(trailList, { trail = tr, sparkle = sparkle, burst = burst })
	end
	Trails.pallets[entity] = { hostPart = hostPart, trails = trailList, instances = instances, lastOn = nil }
	Trails.count += 1
end

local function schedulePalletFromDescendant(desc)
	if not Trails.enabled then return end
	if not desc:IsA("BasePart") or desc:IsA("Terrain") then return end
	if isInCamera(desc) or isCharacterPart(desc) then return end
	local match = findMatchingAncestor(desc, Config.Trails.TargetNames)
	if not match then return end
	local entity = match:IsA("Model") and match or desc
	if Trails.pallets[entity] or Trails.scheduled[entity] then return end
	Trails.scheduled[entity] = true
	task.delay(0.2, function()
		Trails.scheduled[entity] = nil
		if Trails.enabled then buildCornerTrailsFor(entity) end
	end)
end

local pendingCheck = setmetatable({}, { __mode = "k" })
local pendingTimer = nil
local function flushCheck()
	pendingTimer = nil
	local q = pendingCheck; pendingCheck = setmetatable({}, { __mode = "k" })
	for part in pairs(q) do
		if part.Parent and Trails.enabled then pcall(schedulePalletFromDescendant, part) end
	end
end

function Trails.Enable()
	if Trails.enabled then return end
	Trails.enabled = true; Trails.gen += 1
	local gen = Trails.gen
	scanWorkspace(schedulePalletFromDescendant, function() return gen ~= Trails.gen end)
	Trails.addedConn = Workspace.DescendantAdded:Connect(function(d)
		if d:IsA("BasePart") then
			pendingCheck[d] = true
			if not pendingTimer then pendingTimer = task.delay(0.15, flushCheck) end
		end
	end)
	local acc = 0
	Trails.loopConn = RunService.Heartbeat:Connect(function(dt)
		acc += dt
		if acc < Config.Trails.UpdateInterval then return end
		acc = 0
		local c = Config.Trails; local cam = Workspace.CurrentCamera; local camPos = cam and cam.CFrame.Position
		for entity, data in pairs(Trails.pallets) do
			local hp = data.hostPart
			if not entity.Parent or not entity:IsDescendantOf(Workspace) or not hp or not hp.Parent then
				removePalletTrails(entity)
			else
				local speed = hp.AssemblyLinearVelocity.Magnitude
				local on = (not hp.Anchored) and (speed >= c.MinSpeed)
				if on and camPos then on = (hp.Position - camPos).Magnitude <= c.MaxDistance end
				if data.lastOn ~= on then
					data.lastOn = on
					for _, pair in ipairs(data.trails) do
						if pair.trail.Enabled ~= on then pair.trail.Enabled = on end
						if pair.sparkle and pair.sparkle.Enabled ~= on then pair.sparkle.Enabled = on end
						if pair.burst and pair.burst.Enabled ~= on then pair.burst.Enabled = on end
					end
				end
			end
		end
	end)
end
function Trails.Disable()
	if not Trails.enabled then return end
	Trails.enabled = false; Trails.gen += 1
	if Trails.addedConn then Trails.addedConn:Disconnect(); Trails.addedConn = nil end
	if Trails.loopConn then Trails.loopConn:Disconnect(); Trails.loopConn = nil end
	if pendingTimer then task.cancel(pendingTimer); pendingTimer = nil end
	pendingCheck = setmetatable({}, { __mode = "k" })
	local entities = {}
	for entity in pairs(Trails.pallets) do table.insert(entities, entity) end
	for _, entity in ipairs(entities) do removePalletTrails(entity) end
end

----------------------------------------------------------------------
-- Chams
----------------------------------------------------------------------
local Chams = { enabled = false, singleTarget = false, targetName = nil, highlights = {}, charConns = {}, conns = {}, onChanged = nil }
local function removeHighlight(player) local hl = Chams.highlights[player]; if hl then hl:Destroy(); Chams.highlights[player] = nil end end
local function shouldHighlight(player)
	if not Chams.enabled then return false end
	if player == LocalPlayer and not Config.Chams.IncludeLocalPlayer then return false end
	if Chams.singleTarget then
		if not Chams.targetName or Chams.targetName == "" then return false end
		return player.Name == Chams.targetName
	end
	return true
end
local function applyChams(player, char)
	removeHighlight(player)
	if not char or not shouldHighlight(player) then return end
	local c = Config.Chams
	local hl = Instance.new("Highlight")
	hl.Name = "VFX_Chams"; hl.Adornee = char; hl.DepthMode = Enum.HighlightDepthMode.Occluded
	hl.FillColor = c.FillColor; hl.OutlineColor = c.OutlineColor; hl.FillTransparency = c.FillTransparency; hl.OutlineTransparency = c.OutlineTransparency
	hl.Parent = char; Chams.highlights[player] = hl
end
local function refreshAllChams()
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character then applyChams(p, p.Character) else removeHighlight(p) end
	end
end
function Chams.SetColor(col)
	Config.Chams.FillColor = col
	local h, s, v = col:ToHSV()
	Config.Chams.OutlineColor = Color3.fromHSV(h, math.clamp(s * 0.65, 0, 1), math.clamp(v + 0.12, 0, 1))
	for _, hl in pairs(Chams.highlights) do
		if hl and hl.Parent then
			hl.FillColor = Config.Chams.FillColor
			hl.OutlineColor = Config.Chams.OutlineColor
		end
	end
end
local function watchPlayer(player)
	if Chams.charConns[player] then return end
	Chams.charConns[player] = player.CharacterAdded:Connect(function(char) applyChams(player, char) end)
	if player.Character then applyChams(player, player.Character) end
end
function Chams.SetSingleMode(state)
	Chams.singleTarget = (state == true)
	if Chams.singleTarget and (not Chams.targetName or Chams.targetName == "") then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer or Config.Chams.IncludeLocalPlayer then Chams.targetName = p.Name; break end
		end
	end
	refreshAllChams()
	if Chams.onChanged then Chams.onChanged() end
end
function Chams.SetTarget(name)
	Chams.targetName = name
	if name and name ~= "" then Chams.singleTarget = true end
	refreshAllChams()
	if Chams.onChanged then Chams.onChanged() end
end
function Chams.Enable()
	if Chams.enabled then return end
	Chams.enabled = true
	for _, p in ipairs(Players:GetPlayers()) do watchPlayer(p) end
	table.insert(Chams.conns, Players.PlayerAdded:Connect(function(p) watchPlayer(p); if Chams.onChanged then Chams.onChanged() end end))
	table.insert(Chams.conns, Players.PlayerRemoving:Connect(function(p)
		removeHighlight(p)
		local cn = Chams.charConns[p]; if cn then cn:Disconnect(); Chams.charConns[p] = nil end
		if Chams.singleTarget and Chams.targetName == p.Name then Chams.targetName = nil; refreshAllChams() end
		if Chams.onChanged then Chams.onChanged() end
	end))
	refreshAllChams()
end
function Chams.Disable()
	if not Chams.enabled then return end
	Chams.enabled = false
	for _, cn in ipairs(Chams.conns) do cn:Disconnect() end
	table.clear(Chams.conns)
	for p, cn in pairs(Chams.charConns) do cn:Disconnect(); Chams.charConns[p] = nil end
	for p in pairs(Chams.highlights) do removeHighlight(p) end
end

----------------------------------------------------------------------
-- AntiLag
----------------------------------------------------------------------
local AntiLag = { enabled = false, prevDisabled = nil, scriptRef = nil, bindKey = Config.AntiLag.DefaultBind }
local function findBeamScript() local ps = LocalPlayer:FindFirstChild("PlayerScripts"); if not ps then return nil end; return ps:FindFirstChild("CharacterAndBeamMove", true) end
function AntiLag.Enable()
	if AntiLag.enabled then return end
	AntiLag.enabled = true
	local scr = findBeamScript(); AntiLag.scriptRef = scr
	if scr and scr:IsA("LocalScript") then AntiLag.prevDisabled = scr.Disabled; scr.Disabled = true end
end
function AntiLag.Disable()
	if not AntiLag.enabled then return end
	AntiLag.enabled = false
	local scr = AntiLag.scriptRef or findBeamScript()
	if scr and scr:IsA("LocalScript") then scr.Disabled = (AntiLag.prevDisabled == true) end
	AntiLag.prevDisabled = nil; AntiLag.scriptRef = nil
end

----------------------------------------------------------------------
-- Particles
----------------------------------------------------------------------
local Particles = {
	enabled = false, shape = "Star", motion = "Rise",
	color = Color3.fromRGB(255, 210, 30), rainbow = false,
	distance = 30, count = 50, size = 4, speed = 4,
	list = {}, folder = nil, conn = nil, t = 0,
}
do
local PARTICLE_SHAPES = { "Star", "Heart", "Diamond", "Circle" }
local NEEDLE_SEQ = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })

local function pFrame(parent, size, pos, rot, round, col)
	local f = Instance.new("Frame")
	f.AnchorPoint = Vector2.new(0.5, 0.5); f.Position = pos; f.Size = size; f.Rotation = rot or 0
	f.BackgroundColor3 = col; f.BorderSizePixel = 0
	if round then local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0.5, 0); c.Parent = f end
	f.Parent = parent
	return f
end
local function pNeedle(parent, size, rot, col, vertical)
	local f = pFrame(parent, size, UDim2.fromScale(0.5, 0.5), rot, false, col)
	local g = Instance.new("UIGradient"); g.Transparency = NEEDLE_SEQ; g.Rotation = vertical and 90 or 0; g.Parent = f
	return f
end

local function pRoot()
	local ch = LocalPlayer.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	if hrp then return hrp.Position end
	local cam = Workspace.CurrentCamera
	return cam and cam.CFrame.Position or Vector3.new(0, 10, 0)
end
local function pEnsureFolder()
	local f = Particles.folder
	if f and f.Parent then return f end
	f = Instance.new("Folder"); f.Name = "VFX_Particles"
	f.Parent = Workspace.CurrentCamera or Workspace
	Particles.folder = f
	for _, p in ipairs(Particles.list) do p.part.Parent = f end
	return f
end

local function pRespawn(p, root, initial)
	local R = Particles.distance
	local ang = math.random() * math.pi * 2
	local r = R * math.sqrt(math.random())
	local mode = Particles.motion
	local y
	if mode == "Rise" then y = -3 + math.random() * 9
	elseif mode == "Fall" then y = 6 + math.random() * 14
	elseif mode == "Swirl" then y = -2 + math.random() * 10; r = R * (0.25 + 0.75 * math.random())
	else y = -2 + math.random() * 12 end
	p.ang, p.rad, p.y = ang, r, y
	p.pos = root + Vector3.new(math.cos(ang) * r, y, math.sin(ang) * r)
	p.life = 3.5 + math.random() * 4
	p.age = initial and math.random() * p.life or 0
	p.spin = (math.random() - 0.5) * 140
	p.phase = math.random() * 6.283
	p.drift = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5)
	p.sizeMul = 0.6 + math.random() * 0.8
end

local function pCreate(shapeName)
	if shapeName == "Mix" then shapeName = PARTICLE_SHAPES[math.random(#PARTICLE_SHAPES)] end
	local col = Particles.color
	local part = Instance.new("Part")
	part.Name = "VFX_Particle"; part.Anchored = true; part.CanCollide = false; part.CanTouch = false; part.CanQuery = false
	part.CastShadow = false; part.Transparency = 1; part.Size = Vector3.new(0.1, 0.1, 0.1)
	local bb = Instance.new("BillboardGui")
	bb.Adornee = part; bb.AlwaysOnTop = false; bb.LightInfluence = 0; bb.Size = UDim2.fromScale(0.01, 0.01)
	local holder = Instance.new("Frame")
	holder.AnchorPoint = Vector2.new(0.5, 0.5); holder.Position = UDim2.fromScale(0.5, 0.5); holder.Size = UDim2.fromScale(1, 1)
	holder.BackgroundTransparency = 1; holder.BorderSizePixel = 0; holder.Parent = bb
	local frames = {}
	local c = UDim2.fromScale(0.5, 0.5)
	if shapeName == "Circle" then frames[1] = pFrame(holder, UDim2.fromScale(0.8, 0.8), c, 0, true, col)
	elseif shapeName == "Diamond" then frames[1] = pFrame(holder, UDim2.fromScale(0.62, 0.62), c, 45, false, col)
	elseif shapeName == "Heart" then
		frames[1] = pFrame(holder, UDim2.fromScale(0.5, 0.5), UDim2.fromScale(0.5, 0.6), 45, false, col)
		frames[2] = pFrame(holder, UDim2.fromScale(0.5, 0.5), UDim2.fromScale(0.323, 0.423), 0, true, col)
		frames[3] = pFrame(holder, UDim2.fromScale(0.5, 0.5), UDim2.fromScale(0.677, 0.423), 0, true, col)
	else
		frames[1] = pNeedle(holder, UDim2.fromScale(1, 0.2), 0, col, false)
		frames[2] = pNeedle(holder, UDim2.fromScale(0.2, 1), 0, col, true)
		frames[3] = pNeedle(holder, UDim2.fromScale(0.75, 0.12), 45, col, false)
		frames[4] = pNeedle(holder, UDim2.fromScale(0.75, 0.12), -45, col, false)
		frames[5] = pFrame(holder, UDim2.fromScale(0.3, 0.3), c, 45, false, col)
	end
	bb.Parent = part
	part.Parent = pEnsureFolder()
	return { part = part, gui = bb, holder = holder, frames = frames, shape = shapeName, rot = 0 }
end

local function pSmooth(x) x = math.clamp(x, 0, 1); return x * x * (3 - 2 * x) end

local function pStep(dt)
	local P = Particles
	if not P.enabled then return end
	dt = math.min(dt, 0.1)
	P.t += dt
	pEnsureFolder()
	local root = pRoot()
	local sp = P.speed / 4
	local R = P.distance
	local parts, cfs = {}, {}
	for i, p in ipairs(P.list) do
		p.age += dt
		local mode = P.motion
		if mode == "Rise" then
			p.pos += Vector3.new(p.drift.X * 0.8 + math.sin(P.t + p.phase) * 0.5, 1.8 * sp, p.drift.Z * 0.8 + math.cos(P.t + p.phase) * 0.5) * dt
		elseif mode == "Fall" then
			p.pos += Vector3.new(math.sin(P.t * 0.9 + p.phase) * 0.9, -2.4 * sp, math.cos(P.t * 0.8 + p.phase) * 0.9) * dt
		elseif mode == "Swirl" then
			p.ang += (0.5 * sp) * dt
			p.y += 0.6 * sp * dt
			p.pos = root + Vector3.new(math.cos(p.ang) * p.rad, p.y, math.sin(p.ang) * p.rad)
		else
			p.pos += (p.drift * 1.6 + Vector3.new(math.sin(P.t * 0.8 + p.phase), math.cos(P.t * 0.6 + p.phase) * 0.5, math.cos(P.t * 0.7 + p.phase)) * 0.8) * sp * dt
		end
		local far = mode ~= "Swirl" and ((p.pos.X - root.X) ^ 2 + (p.pos.Z - root.Z) ^ 2) > (R * 1.35) ^ 2
		if p.age >= p.life or far then pRespawn(p, root, false) end

		local a = p.age / p.life
		local f = pSmooth(math.min(a / 0.15, (1 - a) / 0.25, 1))
		local pulse = 1 + 0.15 * math.sin(P.t * 3 + p.phase)
		local s = math.max(P.size * 0.3 * p.sizeMul * f * pulse, 0.001)
		p.gui.Size = UDim2.fromScale(s, s)
		if p.shape ~= "Heart" then p.rot += p.spin * dt; p.holder.Rotation = p.rot end
		if P.rainbow then
			local col = Color3.fromHSV((P.t * 0.15 + p.phase / 6.283) % 1, 0.75, 1)
			for _, fr in ipairs(p.frames) do fr.BackgroundColor3 = col end
		end
		parts[i] = p.part; cfs[i] = CFrame.new(p.pos)
	end
	if #parts > 0 then
		local ok = pcall(function() Workspace:BulkMoveTo(parts, cfs, Enum.BulkMoveMode.FireCFrameChanged) end)
		if not ok then for i, pt in ipairs(parts) do pt.CFrame = cfs[i] end end
	end
end

function Particles.Clear()
	for _, p in ipairs(Particles.list) do p.part:Destroy() end
	table.clear(Particles.list)
end
function Particles.Rebuild()
	Particles.Clear()
	if not Particles.enabled then return end
	pEnsureFolder()
	local root = pRoot()
	for i = 1, Particles.count do
		local p = pCreate(Particles.shape)
		pRespawn(p, root, true)
		Particles.list[i] = p
	end
end
function Particles.SetShape(name) Particles.shape = name; Particles.Rebuild() end
function Particles.SetMotion(name)
	Particles.motion = name
	local root = pRoot()
	for _, p in ipairs(Particles.list) do pRespawn(p, root, true) end
end
function Particles.SetColor(c)
	Particles.color = c
	if not Particles.rainbow then
		for _, p in ipairs(Particles.list) do for _, fr in ipairs(p.frames) do fr.BackgroundColor3 = c end end
	end
end
function Particles.SetRainbow(b)
	Particles.rainbow = b
	if not b then Particles.SetColor(Particles.color) end
end
function Particles.SetDistance(d)
	Particles.distance = d
	local root = pRoot()
	for _, p in ipairs(Particles.list) do pRespawn(p, root, true) end
end
function Particles.SetCount(n)
	Particles.count = n
	if not Particles.enabled then return end
	local root = pRoot()
	while #Particles.list < n do
		local p = pCreate(Particles.shape); pRespawn(p, root, true); table.insert(Particles.list, p)
	end
	while #Particles.list > n do
		local p = table.remove(Particles.list); p.part:Destroy()
	end
end
function Particles.SetSize(v) Particles.size = v end
function Particles.SetSpeed(v) Particles.speed = v end
function Particles.Enable()
	if Particles.enabled then return end
	Particles.enabled = true
	Particles.t = 0
	Particles.Rebuild()
	Particles.conn = RunService.Heartbeat:Connect(function(dt) pcall(pStep, dt) end)
end
function Particles.Disable()
	if not Particles.enabled then return end
	Particles.enabled = false
	if Particles.conn then Particles.conn:Disconnect(); Particles.conn = nil end
	Particles.Clear()
	if Particles.folder then Particles.folder:Destroy(); Particles.folder = nil end
end
end

----------------------------------------------------------------------
-- Atmosphere
----------------------------------------------------------------------
local Atmo = {
	time  = { on = false, v = 1080 },
	bloom = { on = false, i = 80, size = 24, th = 80 },
	rays  = { on = false, i = 25, spread = 80 },
	fog   = { on = false, d = 35, haze = 20, color = Color3.fromRGB(190, 200, 215) },
	wet   = { on = false, shine = 25, dark = 8 },
	mods = {}, conn = nil, orig = {}, inst = {}, wetToken = 0, wetCfg = nil, atmoSnap = nil, atmoCreated = nil,
}
do
	local function anyOn() return Atmo.time.on or Atmo.fog.on end
	local function fogEnd()
		local d = Atmo.fog.d
		if d <= 0 then return 100000 end
		return 40 + ((1 - d / 100) ^ 2) * 1500
	end
	local function ensureAtmosphere()
		local at = Lighting:FindFirstChildOfClass("Atmosphere")
		if not at then
			at = Instance.new("Atmosphere"); at.Name = "VFX_AtmoAtmosphere"; at.Density, at.Haze, at.Offset = 0, 0, 0; at.Parent = Lighting
			Atmo.atmoCreated = at
		end
		if not Atmo.atmoSnap then Atmo.atmoSnap = { Density = at.Density, Haze = at.Haze, Color = at.Color, Decay = at.Decay, Offset = at.Offset } end
		return at
	end
	local function restoreAtmosphere()
		if not Atmo.atmoSnap then return end
		local at = Lighting:FindFirstChildOfClass("Atmosphere")
		if at then
			if Atmo.atmoCreated and at == Atmo.atmoCreated then at:Destroy()
			else pcall(applyProps, at, Atmo.atmoSnap) end
		end
		Atmo.atmoSnap, Atmo.atmoCreated = nil, nil
	end
	local function step()
		if Atmo.time.on then Lighting.ClockTime = (Atmo.time.v % 1440) / 60 end
		if Atmo.fog.on then
			Lighting.FogStart = 0
			Lighting.FogEnd = fogEnd()
			Lighting.FogColor = Atmo.fog.color
			local h = Atmo.fog.haze
			if h > 0 then
				local at = ensureAtmosphere()
				at.Density = 0.05 + 0.45 * h / 100
				at.Haze = 0.5 + 7.5 * h / 100
				at.Color = Atmo.fog.color
				at.Decay = Atmo.fog.color:Lerp(Color3.new(0, 0, 0), 0.45)
			elseif Atmo.atmoSnap then restoreAtmosphere() end
		end
	end
	local function refreshLoop()
		if anyOn() and not Atmo.conn then
			Atmo.conn = RunService.Heartbeat:Connect(function() pcall(step) end)
		elseif not anyOn() and Atmo.conn then
			Atmo.conn:Disconnect(); Atmo.conn = nil
		end
	end

	function Atmo.ApplyStatic(key)
		if key == "bloom" then
			local b = Atmo.inst.bloom
			if not b or not b.Parent then b = Instance.new("BloomEffect"); b.Name = "VFX_AtmoBloom"; b.Parent = Lighting; Atmo.inst.bloom = b end
			b.Enabled = true; b.Intensity = Atmo.bloom.i / 100; b.Size = Atmo.bloom.size; b.Threshold = Atmo.bloom.th / 100
		elseif key == "rays" then
			local r = Atmo.inst.rays
			if not r or not r.Parent then r = Instance.new("SunRaysEffect"); r.Name = "VFX_AtmoRays"; r.Parent = Lighting; Atmo.inst.rays = r end
			r.Enabled = true; r.Intensity = Atmo.rays.i / 100; r.Spread = Atmo.rays.spread / 100
		end
	end
	function Atmo.ApplyWet()
		if not Atmo.wet.on then return end
		Atmo.wetCfg = {
			Reflectance = Atmo.wet.shine / 100,
			Darken = 1 - Atmo.wet.dark / 100,
			ChangeMaterials = true,
			MaterialMap = { [Enum.Material.Plastic] = Enum.Material.SmoothPlastic, [Enum.Material.Concrete] = Enum.Material.Slate },
		}
		MapFx.wet = true; MapFx.wetCfg = Atmo.wetCfg; MapFx.refresh()
	end
	function Atmo.WetDirty()
		Atmo.wetToken += 1
		local t = Atmo.wetToken
		task.delay(0.3, function() if t == Atmo.wetToken and Atmo.wet.on then Atmo.ApplyWet() end end)
	end

	Atmo.mods.time = {
		Enable = function() if Atmo.time.on then return end; Atmo.orig.time = Lighting.ClockTime; Atmo.time.on = true; refreshLoop() end,
		Disable = function() if not Atmo.time.on then return end; Atmo.time.on = false; refreshLoop(); if Atmo.orig.time then Lighting.ClockTime = Atmo.orig.time; Atmo.orig.time = nil end end,
	}
	Atmo.mods.bloom = {
		Enable = function() Atmo.bloom.on = true; Atmo.ApplyStatic("bloom") end,
		Disable = function() Atmo.bloom.on = false; if Atmo.inst.bloom then Atmo.inst.bloom:Destroy(); Atmo.inst.bloom = nil end end,
	}
	Atmo.mods.rays = {
		Enable = function() Atmo.rays.on = true; Atmo.ApplyStatic("rays") end,
		Disable = function() Atmo.rays.on = false; if Atmo.inst.rays then Atmo.inst.rays:Destroy(); Atmo.inst.rays = nil end end,
	}
	Atmo.mods.fog = {
		Enable = function()
			if Atmo.fog.on then return end
			Atmo.orig.fog = { FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart, FogColor = Lighting.FogColor }
			Atmo.fog.on = true; refreshLoop()
		end,
		Disable = function()
			if not Atmo.fog.on then return end
			Atmo.fog.on = false; refreshLoop()
			if Atmo.orig.fog then pcall(applyProps, Lighting, Atmo.orig.fog); Atmo.orig.fog = nil end
			restoreAtmosphere()
		end,
	}
	Atmo.mods.wet = {
		Enable = function() Atmo.wet.on = true; Atmo.ApplyWet() end,
		Disable = function()
			if not Atmo.wet.on then return end
			Atmo.wet.on = false
			if MapFx.wetCfg == Atmo.wetCfg then MapFx.wet = false; MapFx.wetCfg = nil; MapFx.refresh() end
		end,
	}
end

local Features = {
	{ id = "Studs",     tab = "Visual", order = 1, title = "Текстура досок", desc = "Материалы как у магмы", module = Studs },
	{ id = "Trails",    tab = "Visual", order = 2, title = "Трейсер углов",  desc = "Толстый след и частицы", module = Trails },
	{ id = "Chams",     tab = "Visual", order = 3, title = "Чамсы игроков",  desc = "Подсветка всех или 1 цели", module = Chams },
	{ id = "Particles", tab = "Visual", order = 5, title = "Партиклы",       desc = "Звёзды, сердечки, ромбики", module = Particles },
	{ id = "World",     tab = "World",  order = 1, title = "Погода и небо",  desc = "Смена времени и атмосферы", module = World },
	{ id = "Shaders",   tab = "World",  order = 2, title = "Шейдеры",        desc = "Bloom, тон и лучи", module = Shaders },
	{ id = "AtmoTime",  tab = "Atmo", col = "L", order = 1,  title = "Время суток",   desc = "Своё время, заморозка", module = Atmo.mods.time },
	{ id = "AtmoBloom", tab = "Atmo", col = "L", order = 10, title = "Блум",          desc = "Свечение ярких мест",   module = Atmo.mods.bloom },
	{ id = "AtmoRays",  tab = "Atmo", col = "L", order = 20, title = "Лучи солнца",   desc = "Sun rays",              module = Atmo.mods.rays },
	{ id = "AtmoFog",   tab = "Atmo", col = "R", order = 1,  title = "Туман и дымка", desc = "Дальность, цвет, дымка", module = Atmo.mods.fog },
	{ id = "AtmoWet",   tab = "Atmo", col = "R", order = 20, title = "Мокрая земля",  desc = "Блеск и затемнение карты", module = Atmo.mods.wet },
	{ id = "Fov",       tab = "Misc",   order = 1, title = "Свой FOV",       desc = "Угол обзора камеры", module = Fov },
	{ id = "Zoom",      tab = "Misc",   order = 2, title = "Зум на C",       desc = "Удержание приближения", module = Zoom, defaultOn = true },
	{ id = "AntiLag",   tab = "Misc",   order = 3, title = "Анти-лаг",       desc = "Отключает лучи", module = AntiLag, bindable = true },
}

local M = Config.Menu
local tweenInfo = TweenInfo.new(M.TweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local function new(class, props)
	local inst = Instance.new(class)
	for k, v in pairs(props) do if k ~= "Parent" then inst[k] = v end end
	inst.Parent = props.Parent
	return inst
end
local function corner(parent, radius) return new("UICorner", { CornerRadius = UDim.new(0, radius), Parent = parent }) end

local gui = new("ScreenGui", { Name = OLD_GUI_NAME, ResetOnSpawn = false, DisplayOrder = 999, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = PlayerGui })

local window = new("CanvasGroup", {
	Name = "Window",
	Size = UDim2.fromOffset(M.Width, M.Height),
	Position = UDim2.new(0.5, -math.floor(M.Width / 2), 0.5, -math.floor(M.Height / 2)),
	BackgroundColor3 = M.Background, BorderSizePixel = 0, Parent = gui,
})
corner(window, 12)
new("UIStroke", { Color = M.AccentDim, Thickness = 1.4, Parent = window })
local scale = new("UIScale", { Scale = 1, Parent = window })

local topBar = new("Frame", { Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = M.HeaderBg, BorderSizePixel = 0, Parent = window })
new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 12), Parent = topBar })
new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(0, 21), Size = UDim2.fromOffset(4, 18), BackgroundColor3 = M.Accent, BorderSizePixel = 0, Parent = topBar })
new("TextLabel", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.45, 0, 1, 0), BackgroundTransparency = 1, Text = "Visual by:Neonkaaa", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = topBar })
local closeBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = M.Danger, AutoButtonColor = false, Text = "X", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, Parent = topBar })
corner(closeBtn, 6)
closeBtn.Activated:Connect(function() window.Visible = false end)
local keyBadge = new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -32, 0.5, 0), Size = UDim2.fromOffset(82, 24), BackgroundColor3 = M.SurfaceAlt, Text = Config.MenuKey.Name, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, Parent = topBar })
corner(keyBadge, 6)

do
	local moveConn
	topBar.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		local dragStart, startPos = input.Position, window.Position
		if moveConn then moveConn:Disconnect() end
		moveConn = UserInputService.InputChanged:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				local d = i.Position - dragStart
				window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end)
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End and moveConn then moveConn:Disconnect(); moveConn = nil end end)
	end)
end

local SIDEBAR_W = 150
local body = new("ScrollingFrame", {
	Position = UDim2.fromOffset(SIDEBAR_W, 42),
	Size = UDim2.new(1, -SIDEBAR_W, 1, -42),
	BackgroundTransparency = 1, BorderSizePixel = 0,
	CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = M.Accent,
	Parent = window,
})
new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14), Parent = body })
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = body })

local tabBar = new("Frame", { Position = UDim2.fromOffset(0, 42), Size = UDim2.new(0, SIDEBAR_W, 1, -42), BackgroundColor3 = M.Surface, BorderSizePixel = 0, Parent = window })
new("Frame", { Position = UDim2.new(0, SIDEBAR_W - 1, 0, 42), Size = UDim2.new(0, 1, 1, -42), BackgroundColor3 = M.SurfaceAlt, BorderSizePixel = 0, Parent = window })
new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 11), Parent = tabBar })
new("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tabBar })

local tabPages, tabButtons = {}, {}
local tabDefs = {
	{ id = "Visual", label = "ВИЗУАЛ" },
	{ id = "World",  label = "МИР И ШЕЙДЕРЫ" },
	{ id = "Atmo",   label = "АТМОСФЕРА" },
	{ id = "Misc",   label = "РАЗНОЕ" },
	{ id = "Settings", label = "НАСТРОЙКИ" },
}
local function switchTab(tabId)
	for id, page in pairs(tabPages) do page.Visible = (id == tabId) end
	for id, btn in pairs(tabButtons) do
		local isCur = (id == tabId)
		TweenService:Create(btn, tweenInfo, {
			BackgroundColor3 = isCur and M.Accent or M.SurfaceAlt,
			TextColor3 = isCur and M.TextOnAccent or M.TextMuted,
		}):Play()
	end
end
for i, td in ipairs(tabDefs) do
	local btn = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = td.label, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = i, Parent = tabBar })
	corner(btn, 6)
	tabButtons[td.id] = btn
	btn.Activated:Connect(function() switchTab(td.id) end)
	local page = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = page })
	tabPages[td.id] = page
end

local toggles = {}
local markDirty = function() end
local waitingForBind = false
local bindButtonRef = nil

local function formatKeyName(kc) if not kc then return "БИНД" end return "[" .. kc.Name .. "]" end
local function updateBindButtonText()
	if not bindButtonRef then return end
	if waitingForBind then
		bindButtonRef.Text = "[...]"
		bindButtonRef.BackgroundColor3 = M.Accent
		bindButtonRef.TextColor3 = M.TextOnAccent
	else
		bindButtonRef.Text = formatKeyName(AntiLag.bindKey)
		bindButtonRef.BackgroundColor3 = AntiLag.bindKey and M.Accent or M.SwitchOff
		bindButtonRef.TextColor3 = AntiLag.bindKey and M.TextOnAccent or M.TextMuted
	end
end

local function createToggleCard(parent, order, feature)
	local row = new("TextButton", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = M.Surface, AutoButtonColor = false, Text = "", LayoutOrder = order, Parent = parent })
	corner(row, 8)
	new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = row })
	local rightPad = feature.bindable and 126 or 64
	new("TextLabel", { Position = UDim2.fromOffset(12, 5), Size = UDim2.new(1, -rightPad, 0, 16), BackgroundTransparency = 1, Text = feature.title, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
	new("TextLabel", { Position = UDim2.fromOffset(12, 22), Size = UDim2.new(1, -rightPad, 0, 15), BackgroundTransparency = 1, Text = feature.desc, Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = M.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
	if feature.bindable then
		local bindBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -62, 0.5, 0), Size = UDim2.fromOffset(56, 22), BackgroundColor3 = M.SwitchOff, AutoButtonColor = false, Text = "БИНД", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.TextMuted, Parent = row })
		corner(bindBtn, 6)
		bindButtonRef = bindBtn
		updateBindButtonText()
		bindBtn.Activated:Connect(function() waitingForBind = not waitingForBind; updateBindButtonText() end)
	end
	local switch = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(38, 20), BackgroundColor3 = M.SwitchOff, Parent = row })
	corner(switch, 10)
	local knob = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = M.Text, Parent = switch })
	corner(knob, 7)
	local state = false
	local api = {}
	function api.Get() return state end
	function api.Set(value, silent)
		state = value
		TweenService:Create(knob, tweenInfo, { Position = value and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }):Play()
		TweenService:Create(switch, tweenInfo, { BackgroundColor3 = value and M.Accent or M.SwitchOff }):Play()
		if not silent then
			markDirty()
			task.spawn(function()
				local ok, err = pcall(value and feature.module.Enable or feature.module.Disable)
				if not ok then warn("[Visual by:Neonkaaa] " .. feature.id .. ": " .. tostring(err)) end
			end)
		end
	end
	row.Activated:Connect(function() api.Set(not state) end)
	toggles[feature.id] = api
	return row
end

-- Вкладка "Визуал"
local visualSplit = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, Parent = tabPages.Visual })
local colLeft = new("Frame", { Size = UDim2.new(0.36, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = visualSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colLeft })

local colMid = new("Frame", { Position = UDim2.new(0.36, 3, 0, 0), Size = UDim2.new(0.34, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, Parent = visualSplit })
corner(colMid, 8)
new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = colMid })
new("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = colMid })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colMid })

local colRight = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.30, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, Parent = visualSplit })
corner(colRight, 8)
new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = colRight })
new("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = colRight })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colRight })

for _, feature in ipairs(Features) do
	if feature.tab == "Visual" then
		createToggleCard(colLeft, feature.order, feature)
		if feature.defaultOn then toggles[feature.id].Set(true, true) end
	end
end

local function createPresetGrid(parent, order, names, presetsMap, cols, cellHeight, getCurrent, onPick)
	local buttons = {}
	local container = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, LayoutOrder = order, Parent = parent })
	corner(container, 8)
	new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = container })
	new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), Parent = container })
	new("UIGridLayout", { CellSize = UDim2.new(1 / cols, -3, 0, cellHeight), CellPadding = UDim2.fromOffset(3, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = container })
	local function refresh()
		local cur = getCurrent()
		for name, btn in pairs(buttons) do
			local active = (name == cur)
			TweenService:Create(btn, tweenInfo, {
				BackgroundColor3 = active and M.Accent or M.SurfaceAlt,
				TextColor3 = active and M.TextOnAccent or M.Text,
			}):Play()
		end
	end
	for i, name in ipairs(names) do
		local preset = presetsMap[name]
		local btn = new("TextButton", { BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = preset.Label, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.Text, LayoutOrder = i, Parent = container })
		corner(btn, 5)
		buttons[name] = btn
		btn.Activated:Connect(function() onPick(name); refresh() end)
	end
	refresh()
	return { Refresh = refresh }
end

local studsUI = createPresetGrid(colLeft, 4, Config.Studs.Order, Config.Studs.Presets, 3, 24, function() return Studs.preset end, function(name)
	Studs.SetPreset(name)
	if not Studs.enabled then toggles.Studs.Set(true) end
	markDirty()
end)

-- Колор-пикер
local pickerHeader = new("Frame", { Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1, Parent = colMid })
local pickChamsBtn = new("TextButton", { Size = UDim2.new(1 / 3, -3, 1, 0), BackgroundColor3 = M.Accent, AutoButtonColor = false, Text = "Чамсы", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.TextOnAccent, Parent = pickerHeader })
corner(pickChamsBtn, 5)
local pickTrailsBtn = new("TextButton", { AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.new(1 / 3, -3, 1, 0), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Трейсы", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.Text, Parent = pickerHeader })
corner(pickTrailsBtn, 5)
local pickPartBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(1 / 3, -3, 1, 0), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Партиклы", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.Text, Parent = pickerHeader })
corner(pickPartBtn, 5)

local colorPreview = new("Frame", { Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = Config.Chams.FillColor, BorderSizePixel = 0, LayoutOrder = 2, Parent = colMid })
corner(colorPreview, 4)
new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = colorPreview })

local svBox = new("Frame", { Size = UDim2.new(1, 0, 0, 92), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = 3, Parent = colMid })
corner(svBox, 4)
new("UIStroke", { Color = Color3.fromRGB(25, 25, 25), Thickness = 1, Parent = svBox })
new("UIGradient", {
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
		ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
	}),
	Parent = svBox,
})
local satWhiteOverlay = new("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = svBox })
new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }), Parent = satWhiteOverlay })
local svCursor = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.15, 0), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = Color3.fromRGB(10, 10, 10), BorderSizePixel = 0, ZIndex = 4, Parent = svBox })
new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5, Parent = svCursor })
local svHit = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5, Parent = svBox })

local valBar = new("Frame", { Size = UDim2.new(1, 0, 0, 16), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = 4, Parent = colMid })
corner(valBar, 4)
new("UIStroke", { Color = Color3.fromRGB(25, 25, 25), Thickness = 1, Parent = valBar })
new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(12, 12, 12)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }), Parent = valBar })
local valCursor = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.88, 0, 0.5, 0), Size = UDim2.new(0, 6, 1, 2), BackgroundColor3 = Color3.fromRGB(10, 10, 10), BorderSizePixel = 0, ZIndex = 4, Parent = valBar })
new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 1.5, Parent = valCursor })
local valHit = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5, Parent = valBar })

local activePickerTarget = "Chams"
local pickerState = {
	Chams = { h = 0.13, s = 0.88, v = 1 },
	Trails = { h = 0.13, s = 0.82, v = 1 },
	Particles = { h = 0.13, s = 0.88, v = 1 },
}
local function initPickerFromCurrentColors()
	local ch, cs, cv = Config.Chams.FillColor:ToHSV()
	pickerState.Chams = { h = ch, s = cs, v = cv }
	local th, ts, tv = Config.Trails.Color:ToHSV()
	pickerState.Trails = { h = th, s = ts, v = tv }
	local ph, ps, pv = Particles.color:ToHSV()
	pickerState.Particles = { h = ph, s = ps, v = pv }
end
initPickerFromCurrentColors()

local function syncPickerVisuals()
	local st = pickerState[activePickerTarget]
	local finalColor = Color3.fromHSV(st.h, st.s, st.v)
	colorPreview.BackgroundColor3 = finalColor
	svCursor.Position = UDim2.fromScale(math.clamp(st.h, 0, 1), math.clamp(1 - st.s, 0, 1))
	valCursor.Position = UDim2.new(math.clamp(st.v, 0, 1), 0, 0.5, 0)

	local isChams = (activePickerTarget == "Chams")
	local isTrails = (activePickerTarget == "Trails")
	local isParts = (activePickerTarget == "Particles")
	pickChamsBtn.BackgroundColor3 = isChams and M.Accent or M.SurfaceAlt
	pickChamsBtn.TextColor3 = isChams and M.TextOnAccent or M.Text
	pickTrailsBtn.BackgroundColor3 = isTrails and M.Accent or M.SurfaceAlt
	pickTrailsBtn.TextColor3 = isTrails and M.TextOnAccent or M.Text
	pickPartBtn.BackgroundColor3 = isParts and M.Accent or M.SurfaceAlt
	pickPartBtn.TextColor3 = isParts and M.TextOnAccent or M.Text

	if isChams then Chams.SetColor(finalColor)
	elseif isTrails then Trails.SetColor(finalColor)
	else Particles.SetColor(finalColor) end
end

local function updateSVFromPos(pos)
	local st = pickerState[activePickerTarget]
	local rx = math.clamp((pos.X - svBox.AbsolutePosition.X) / math.max(svBox.AbsoluteSize.X, 1), 0, 1)
	local ry = math.clamp((pos.Y - svBox.AbsolutePosition.Y) / math.max(svBox.AbsoluteSize.Y, 1), 0, 1)
	st.h = rx; st.s = 1 - ry; syncPickerVisuals()
end
local function updateValFromX(x)
	local st = pickerState[activePickerTarget]
	local rx = math.clamp((x - valBar.AbsolutePosition.X) / math.max(valBar.AbsoluteSize.X, 1), 0, 1)
	st.v = rx; syncPickerVisuals()
end
do
	local svConn
	svHit.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		updateSVFromPos(input.Position)
		if svConn then svConn:Disconnect() end
		svConn = UserInputService.InputChanged:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then updateSVFromPos(i.Position) end
		end)
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End and svConn then svConn:Disconnect(); svConn = nil end end)
	end)
	local valConn
	valHit.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		updateValFromX(input.Position.X)
		if valConn then valConn:Disconnect() end
		valConn = UserInputService.InputChanged:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then updateValFromX(i.Position.X) end
		end)
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End and valConn then valConn:Disconnect(); valConn = nil end end)
	end)
end
pickChamsBtn.Activated:Connect(function() activePickerTarget = "Chams"; syncPickerVisuals() end)
pickTrailsBtn.Activated:Connect(function() activePickerTarget = "Trails"; syncPickerVisuals() end)
pickPartBtn.Activated:Connect(function() activePickerTarget = "Particles"; syncPickerVisuals() end)
syncPickerVisuals()

-- Правая колонка: чамсы
new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "ЦЕЛЬ ДЛЯ ЧАМСОВ", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = colRight })
local chamsTopRow = new("Frame", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = 2, Parent = colRight })
local modeBtn = new("TextButton", { Size = UDim2.new(0.48, -2, 1, 0), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Все", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.Text, Parent = chamsTopRow })
corner(modeBtn, 5)
local refreshPlayersBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.52, -2, 1, 0), BackgroundColor3 = M.Accent, AutoButtonColor = false, Text = "Обновить", Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.TextOnAccent, Parent = chamsTopRow })
corner(refreshPlayersBtn, 5)
local playerScroll = new("ScrollingFrame", { Size = UDim2.new(1, 0, 0, 134), BackgroundColor3 = M.Background, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = M.Accent, CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, LayoutOrder = 3, Parent = colRight })
corner(playerScroll, 6)
new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = playerScroll })
new("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), Parent = playerScroll })
new("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder, Parent = playerScroll })

local function rebuildPlayerList()
	for _, child in ipairs(playerScroll:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
	end
	modeBtn.Text = Chams.singleTarget and "1 игрок" or "Все"
	modeBtn.BackgroundColor3 = Chams.singleTarget and M.Accent or M.SurfaceAlt
	modeBtn.TextColor3 = Chams.singleTarget and M.TextOnAccent or M.Text
	local list = Players:GetPlayers()
	local idx = 0
	for _, p in ipairs(list) do
		if p ~= LocalPlayer or Config.Chams.IncludeLocalPlayer then
			idx += 1
			local isPicked = Chams.singleTarget and (Chams.targetName == p.Name)
			local labelText = (p.DisplayName ~= p.Name) and (p.DisplayName .. " (@" .. p.Name .. ")") or p.Name
			local row = new("TextButton", {
				Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = isPicked and M.Accent or M.SurfaceAlt,
				AutoButtonColor = false, Text = (isPicked and "▶ " or "") .. labelText,
				Font = isPicked and Enum.Font.GothamBold or Enum.Font.GothamMedium,
				TextSize = 10, TextColor3 = isPicked and M.TextOnAccent or M.Text,
				TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = idx, Parent = playerScroll,
			})
			corner(row, 5)
			new("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), Parent = row })
			row.Activated:Connect(function()
				Chams.SetTarget(p.Name)
				if not Chams.enabled then toggles.Chams.Set(true) end
				rebuildPlayerList()
			end)
		end
	end
	if idx == 0 then
		new("TextLabel", { Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, Text = "Других игроков нет", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = M.TextMuted, Parent = playerScroll })
	end
end

Chams.onChanged = rebuildPlayerList
modeBtn.Activated:Connect(function()
	Chams.SetSingleMode(not Chams.singleTarget)
	if not Chams.enabled then toggles.Chams.Set(true) end
	rebuildPlayerList()
end)
refreshPlayersBtn.Activated:Connect(function() rebuildPlayerList(); refreshAllChams() end)
rebuildPlayerList()

-- Вкладка "Мир и шейдеры"
local worldSplit = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, Parent = tabPages.World })
local worldLeft = new("Frame", { Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = worldSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = worldLeft })
local worldRight = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = worldSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = worldRight })

for _, feature in ipairs(Features) do
	if feature.tab == "World" then
		local targetCol = (feature.id == "World") and worldLeft or worldRight
		createToggleCard(targetCol, 1, feature)
		if feature.defaultOn then toggles[feature.id].Set(true, true) end
	end
end

local presetUI = createPresetGrid(worldLeft, 2, Config.World.Order, Config.World.Presets, 6, 25, function() return World.preset end, function(name)
	World.SetPreset(name)
	if not World.enabled then toggles.World.Set(true) end
	markDirty()
end)
local shaderUI = createPresetGrid(worldRight, 2, Config.Shaders.Order, Config.Shaders.Presets, 4, 25, function() return Shaders.preset end, function(name)
	Shaders.SetPreset(name)
	if not Shaders.enabled then toggles.Shaders.Set(true) end
	markDirty()
end)

local function createSlider(parent, order, title, min, max, step, initial, suffix, onChanged, fmt)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = M.Surface, LayoutOrder = order, Parent = parent })
	corner(row, 8)
	new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = row })
	new("TextLabel", { Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -80, 0, 16), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
	local valueLabel = new("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 7), Size = UDim2.fromOffset(64, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Right, Parent = row })
	local hit = new("TextButton", { Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -24, 0, 20), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = row })
	local bar = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = M.SwitchOff, Parent = hit })
	corner(bar, 2)
	local fill = new("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = M.Accent, Parent = bar })
	corner(fill, 2)
	local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = M.Text, ZIndex = 2, Parent = bar })
	corner(knob, 7)
	local value = math.clamp(initial, min, max)
	local function render()
		local rel = math.clamp((value - min) / math.max(max - min, 1), 0, 1)
		fill.Size = UDim2.new(rel, 0, 1, 0)
		knob.Position = UDim2.new(rel, 0, 0.5, 0)
		local prefix = (min < 0 and value > 0) and "+" or ""
		valueLabel.Text = fmt and fmt(value) or (prefix .. tostring(value) .. (suffix or ""))
	end
	render()
	local function updateFromX(x)
		local rel = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local v = min + math.floor(rel * (max - min) / step + 0.5) * step
		v = math.clamp(v, min, max)
		if v ~= value then value = v; render(); onChanged(v) end
	end
	local moveConn
	hit.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		updateFromX(input.Position.X)
		if moveConn then moveConn:Disconnect() end
		moveConn = UserInputService.InputChanged:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then updateFromX(i.Position.X) end
		end)
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End and moveConn then moveConn:Disconnect(); moveConn = nil end end)
	end)
	local api = {}
	function api.Set(v) value = math.clamp(v, min, max); render() end
	return api
end

local satSlider = createSlider(tabPages.World, 2, "Насыщенность цветов на карте", Config.MapSaturation.Min, Config.MapSaturation.Max, Config.MapSaturation.Step, MapSat.percent, "%", function(v) MapSat.SetPercent(v); markDirty() end)

-- Вкладка "Атмосфера"
local loadAtmo
do
	local split = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, Parent = tabPages.Atmo })
	local left = new("Frame", { Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = split })
	new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = left })
	local right = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = split })
	new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = right })

	for _, f in ipairs(Features) do
		if f.tab == "Atmo" then createToggleCard(f.col == "R" and right or left, f.order, f) end
	end

	local H = {}
	local function ensure(id) if not toggles[id].Get() then toggles[id].Set(true) end end
	local function f2(v) return string.format("%.2f", v / 100) end
	local function fTime(v) v = v % 1440; return string.format("%02d:%02d", math.floor(v / 60), v % 60) end

	H.time = createSlider(left, 2, "Время", 0, 1440, 10, Atmo.time.v, "", function(v) Atmo.time.v = v; ensure("AtmoTime"); markDirty() end, fTime)
	H.bi = createSlider(left, 11, "Блум: сила", 0, 300, 5, Atmo.bloom.i, "", function(v) Atmo.bloom.i = v; ensure("AtmoBloom"); Atmo.ApplyStatic("bloom"); markDirty() end, f2)
	H.bs = createSlider(left, 12, "Блум: размер", 0, 56, 1, Atmo.bloom.size, "", function(v) Atmo.bloom.size = v; ensure("AtmoBloom"); Atmo.ApplyStatic("bloom"); markDirty() end)
	H.bt = createSlider(left, 13, "Блум: порог", 0, 200, 5, Atmo.bloom.th, "", function(v) Atmo.bloom.th = v; ensure("AtmoBloom"); Atmo.ApplyStatic("bloom"); markDirty() end, f2)
	H.ri = createSlider(left, 21, "Лучи: сила", 0, 100, 1, Atmo.rays.i, "%", function(v) Atmo.rays.i = v; ensure("AtmoRays"); Atmo.ApplyStatic("rays"); markDirty() end)
	H.rs = createSlider(left, 22, "Лучи: разброс", 0, 100, 1, Atmo.rays.spread, "%", function(v) Atmo.rays.spread = v; ensure("AtmoRays"); Atmo.ApplyStatic("rays"); markDirty() end)

	H.fd = createSlider(right, 2, "Плотность тумана", 0, 100, 1, Atmo.fog.d, "%", function(v) Atmo.fog.d = v; ensure("AtmoFog"); markDirty() end)
	H.fh = createSlider(right, 3, "Дымка неба", 0, 100, 1, Atmo.fog.haze, "%", function(v) Atmo.fog.haze = v; ensure("AtmoFog"); markDirty() end)

	local colorCard = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, LayoutOrder = 4, Parent = right })
	corner(colorCard, 8)
	new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = colorCard })
	new("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = colorCard })
	new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = colorCard })
	new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "ЦВЕТ ТУМАНА", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = colorCard })
	local grid = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = colorCard })
	new("UIGridLayout", { CellSize = UDim2.fromOffset(62, 26), CellPadding = UDim2.fromOffset(5, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = grid })
	local fogColors = {
		{ "Серый", 170, 175, 185 }, { "Белый", 235, 238, 245 }, { "Голубой", 150, 190, 235 }, { "Розовый", 240, 170, 210 },
		{ "Фиолет", 150, 120, 210 }, { "Рассвет", 240, 170, 120 }, { "Чёрный", 18, 18, 22 },
	}
	for i, c in ipairs(fogColors) do
		local col = Color3.fromRGB(c[2], c[3], c[4])
		local lum = 0.299 * col.R + 0.587 * col.G + 0.114 * col.B
		local btn = new("TextButton", { BackgroundColor3 = col, AutoButtonColor = false, Text = c[1], Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = lum > 0.5 and Color3.fromRGB(16, 16, 18) or Color3.new(1, 1, 1), LayoutOrder = i, Parent = grid })
		btn:SetAttribute("NoTheme", true)
		corner(btn, 5)
		btn.Activated:Connect(function() Atmo.fog.color = col; ensure("AtmoFog"); markDirty() end)
	end

	H.ws = createSlider(right, 21, "Блеск земли", 0, 60, 1, Atmo.wet.shine, "%", function(v) Atmo.wet.shine = v; ensure("AtmoWet"); Atmo.WetDirty(); markDirty() end)
	H.wd = createSlider(right, 22, "Затемнение", 0, 40, 1, Atmo.wet.dark, "%", function(v) Atmo.wet.dark = v; ensure("AtmoWet"); Atmo.WetDirty(); markDirty() end)

	function loadAtmo(d)
		local function num(t, k, lo, hi) if type(t) == "table" and type(t[k]) == "number" then return math.clamp(t[k], lo, hi) end end
		Atmo.time.v = num(d, "time", 0, 1440) or Atmo.time.v
		Atmo.bloom.i = num(d.bloom, "i", 0, 300) or Atmo.bloom.i
		Atmo.bloom.size = num(d.bloom, "size", 0, 56) or Atmo.bloom.size
		Atmo.bloom.th = num(d.bloom, "th", 0, 200) or Atmo.bloom.th
		Atmo.rays.i = num(d.rays, "i", 0, 100) or Atmo.rays.i
		Atmo.rays.spread = num(d.rays, "spread", 0, 100) or Atmo.rays.spread
		Atmo.fog.d = num(d.fog, "d", 0, 100) or Atmo.fog.d
		Atmo.fog.haze = num(d.fog, "haze", 0, 100) or Atmo.fog.haze
		if type(d.fog) == "table" and type(d.fog.r) == "number" and type(d.fog.g) == "number" and type(d.fog.b) == "number" then
			Atmo.fog.color = Color3.new(math.clamp(d.fog.r, 0, 1), math.clamp(d.fog.g, 0, 1), math.clamp(d.fog.b, 0, 1))
		end
		Atmo.wet.shine = num(d.wet, "shine", 0, 60) or Atmo.wet.shine
		Atmo.wet.dark = num(d.wet, "dark", 0, 40) or Atmo.wet.dark
		H.time.Set(Atmo.time.v); H.bi.Set(Atmo.bloom.i); H.bs.Set(Atmo.bloom.size); H.bt.Set(Atmo.bloom.th)
		H.ri.Set(Atmo.rays.i); H.rs.Set(Atmo.rays.spread); H.fd.Set(Atmo.fog.d); H.fh.Set(Atmo.fog.haze)
		H.ws.Set(Atmo.wet.shine); H.wd.Set(Atmo.wet.dark)
		if Atmo.bloom.on then Atmo.ApplyStatic("bloom") end
		if Atmo.rays.on then Atmo.ApplyStatic("rays") end
		if Atmo.wet.on then Atmo.WetDirty() end
	end
end

-- Вкладка "Визуал": партиклы настройки
local loadParticles
do
local partShapeMap = { Star = { Label = "Звёзды" }, Heart = { Label = "Сердца" }, Diamond = { Label = "Ромбы" }, Circle = { Label = "Круги" }, Mix = { Label = "Микс" } }
local partShapeOrder = { "Star", "Heart", "Diamond", "Circle", "Mix" }
local partMotionMap = { Rise = { Label = "Вверх" }, Fall = { Label = "Вниз" }, Swirl = { Label = "Вихрь" }, Float = { Label = "Парение" } }
local partMotionOrder = { "Rise", "Fall", "Swirl", "Float" }

local partSplit = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = tabPages.Visual })
local partLeft = new("Frame", { Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = partSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = partLeft })
local partRight = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = partSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = partRight })

local function partLabel(parent, order, text)
	new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = order, Parent = parent })
end
local function partEnsureOn() if not Particles.enabled then toggles.Particles.Set(true) end end

partLabel(partLeft, 1, "ПАРТИКЛЫ: ФОРМА")
local partShapeUI = createPresetGrid(partLeft, 2, partShapeOrder, partShapeMap, 5, 26, function() return Particles.shape end, function(name) Particles.SetShape(name); partEnsureOn(); markDirty() end)
partLabel(partLeft, 3, "ДВИЖЕНИЕ")
local partMotionUI = createPresetGrid(partLeft, 4, partMotionOrder, partMotionMap, 4, 26, function() return Particles.motion end, function(name) Particles.SetMotion(name); partEnsureOn(); markDirty() end)
local rainbowBtn = new("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, LayoutOrder = 5, Parent = partLeft })
corner(rainbowBtn, 8)
local function refreshRainbow()
	rainbowBtn.Text = Particles.rainbow and "Радуга: ВКЛ" or "Радуга: выкл"
	rainbowBtn.BackgroundColor3 = Particles.rainbow and M.Accent or M.SurfaceAlt
	rainbowBtn.TextColor3 = Particles.rainbow and M.TextOnAccent or M.Text
end
rainbowBtn.Activated:Connect(function() Particles.SetRainbow(not Particles.rainbow); refreshRainbow(); partEnsureOn(); markDirty() end)
new("TextLabel", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "Цвет партиклов меняется в колор-пикере (кнопка «Партиклы» над спектром)", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = M.TextMuted, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 6, Parent = partLeft })

local partDistSlider = createSlider(partRight, 1, "Дистанция спавна", 5, 100, 1, Particles.distance, " ст", function(v) Particles.SetDistance(v); markDirty() end)
local partCountSlider = createSlider(partRight, 2, "Количество", 10, 150, 5, Particles.count, "", function(v) Particles.SetCount(v); markDirty() end)
local partSizeSlider = createSlider(partRight, 3, "Размер", 1, 10, 1, Particles.size, "", function(v) Particles.SetSize(v); markDirty() end)
local partSpeedSlider = createSlider(partRight, 4, "Скорость", 1, 10, 1, Particles.speed, "", function(v) Particles.SetSpeed(v); markDirty() end)
refreshRainbow()

local function syncParticlesUI()
	partShapeUI.Refresh(); partMotionUI.Refresh(); refreshRainbow()
	partDistSlider.Set(Particles.distance); partCountSlider.Set(Particles.count)
	partSizeSlider.Set(Particles.size); partSpeedSlider.Set(Particles.speed)
	local h, sat, v = Particles.color:ToHSV()
	pickerState.Particles = { h = h, s = sat, v = v }
	if activePickerTarget == "Particles" then syncPickerVisuals() end
end
function loadParticles(d)
	if partShapeMap[d.shape] then Particles.shape = d.shape end
	if partMotionMap[d.motion] then Particles.motion = d.motion end
	if type(d.rainbow) == "boolean" then Particles.rainbow = d.rainbow end
	if type(d.distance) == "number" then Particles.distance = math.clamp(d.distance, 5, 100) end
	if type(d.count) == "number" then Particles.count = math.clamp(d.count, 10, 150) end
	if type(d.size) == "number" then Particles.size = math.clamp(d.size, 1, 10) end
	if type(d.speed) == "number" then Particles.speed = math.clamp(d.speed, 1, 10) end
	if type(d.r) == "number" and type(d.g) == "number" and type(d.b) == "number" then
		Particles.color = Color3.new(math.clamp(d.r, 0, 1), math.clamp(d.g, 0, 1), math.clamp(d.b, 0, 1))
	end
	if Particles.enabled then Particles.Rebuild() end
	syncParticlesUI()
end
end

-- Вкладка "Разное"
local miscSplit = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, Parent = tabPages.Misc })
local miscLeft = new("Frame", { Size = UDim2.new(0.55, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = miscSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = miscLeft })
local miscRight = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0.45, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = miscSplit })
new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = miscRight })

for _, feature in ipairs(Features) do
	if feature.tab == "Misc" then
		local targetCol = (feature.id == "Fov") and miscLeft or miscRight
		createToggleCard(targetCol, feature.order, feature)
		if feature.defaultOn then toggles[feature.id].Set(true, true) end
	end
end

local fovSlider = createSlider(miscLeft, 2, "Угол обзора (FOV)", Config.Fov.Min, Config.Fov.Max, Config.Fov.Step, Fov.value, "°", function(v)
	Fov.SetValue(v)
	if not Fov.enabled then toggles.Fov.Set(true) end
	markDirty()
end)

-- Вкладка "Настройки"
local Theme = { h = 0.1309, s = 0.8824 }
local function near(a, b) return math.abs(a.R - b.R) < 0.004 and math.abs(a.G - b.G) < 0.004 and math.abs(a.B - b.B) < 0.004 end
local function applyTheme(h, s)
	h = h % 1; s = math.clamp(s, 0, 1)
	Theme.h, Theme.s = h, s
	local oldA, oldD = M.Accent, M.AccentDim
	local newA = Color3.fromHSV(h, s, 1)
	local newD = Color3.fromHSV(h, math.clamp(s + 0.02, 0, 1), 0.74)
	M.Accent, M.AccentDim = newA, newD
	local function swap(c)
		if near(c, oldA) then return newA elseif near(c, oldD) then return newD end
		return nil
	end
	for _, inst in ipairs(gui:GetDescendants()) do
		if inst ~= colorPreview and not inst:GetAttribute("NoTheme") then
			pcall(function()
				if inst:IsA("GuiObject") then local c = swap(inst.BackgroundColor3); if c then inst.BackgroundColor3 = c end end
				if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then local c = swap(inst.TextColor3); if c then inst.TextColor3 = c end end
				if inst:IsA("ScrollingFrame") then local c = swap(inst.ScrollBarImageColor3); if c then inst.ScrollBarImageColor3 = c end end
				if inst:IsA("UIStroke") then local c = swap(inst.Color); if c then inst.Color = c end end
			end)
		end
	end
end

local themeCard = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, LayoutOrder = 1, Parent = tabPages.Settings })
corner(themeCard, 8)
new("UIStroke", { Color = M.SurfaceAlt, Thickness = 1, Parent = themeCard })
new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = themeCard })
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = themeCard })
new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "ЦВЕТ ИНТЕРФЕЙСА", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1, Parent = themeCard })
local swatchGrid = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = themeCard })
new("UIGridLayout", { CellSize = UDim2.fromOffset(78, 30), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = swatchGrid })

local hueSlider, satThemeSlider
local swatches = {
	{ "Жёлтый", 255, 210, 30 }, { "Красный", 255, 70, 80 }, { "Оранжевый", 255, 140, 30 },
	{ "Зелёный", 70, 230, 120 }, { "Мята", 120, 255, 215 }, { "Голубой", 60, 200, 255 },
	{ "Синий", 100, 130, 255 }, { "Фиолет", 175, 95, 255 }, { "Розовый", 255, 95, 185 },
}
for i, sw in ipairs(swatches) do
	local h, sat = Color3.fromRGB(sw[2], sw[3], sw[4]):ToHSV()
	local btn = new("TextButton", { BackgroundColor3 = Color3.fromHSV(h, sat, 1), AutoButtonColor = false, Text = sw[1], Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = M.TextOnAccent, LayoutOrder = i, Parent = swatchGrid })
	btn:SetAttribute("NoTheme", true)
	corner(btn, 6)
	btn.Activated:Connect(function()
		applyTheme(h, sat)
		hueSlider.Set(math.floor(h * 360 + 0.5)); satThemeSlider.Set(math.floor(sat * 100 + 0.5))
		markDirty()
	end)
end

hueSlider = createSlider(tabPages.Settings, 2, "Оттенок", 0, 360, 1, math.floor(Theme.h * 360 + 0.5), "°", function(v) applyTheme(v / 360, Theme.s); markDirty() end)
satThemeSlider = createSlider(tabPages.Settings, 3, "Насыщенность цвета", 30, 100, 1, math.floor(Theme.s * 100 + 0.5), "%", function(v) applyTheme(Theme.h, v / 100); markDirty() end)

switchTab("Visual")

local Persist = { available = false, loading = true, token = 0 }
local saveRemote, loadRemote

local function collectSettings()
	local f = {}
	for _, feature in ipairs(Features) do f[feature.id] = toggles[feature.id].Get() end
	return {
		features = f,
		studsPreset = Studs.preset,
		preset = World.preset,
		shader = Shaders.preset,
		mapSaturation = MapSat.percent,
		fov = Fov.value,
		particles = { shape = Particles.shape, motion = Particles.motion, rainbow = Particles.rainbow, distance = Particles.distance, count = Particles.count, size = Particles.size, speed = Particles.speed, r = Particles.color.R, g = Particles.color.G, b = Particles.color.B },
		atmo = {
			time = Atmo.time.v,
			bloom = { i = Atmo.bloom.i, size = Atmo.bloom.size, th = Atmo.bloom.th },
			rays = { i = Atmo.rays.i, spread = Atmo.rays.spread },
			fog = { d = Atmo.fog.d, haze = Atmo.fog.haze, r = Atmo.fog.color.R, g = Atmo.fog.color.G, b = Atmo.fog.color.B },
			wet = { shine = Atmo.wet.shine, dark = Atmo.wet.dark },
		},
		themeH = Theme.h,
		themeS = Theme.s,
		antiLagBind = AntiLag.bindKey and AntiLag.bindKey.Name or "",
	}
end

markDirty = function()
	if not Config.Save.Enabled or not Persist.available or Persist.loading then return end
	Persist.token += 1
	local t = Persist.token
	task.delay(Config.Save.Debounce, function()
		if t == Persist.token and saveRemote then saveRemote:FireServer(collectSettings()) end
	end)
end

local function applySettings(data)
	if type(data.particles) == "table" then loadParticles(data.particles) end
	if type(data.atmo) == "table" then loadAtmo(data.atmo) end
	if type(data.themeH) == "number" and type(data.themeS) == "number" then
		applyTheme(data.themeH, data.themeS); hueSlider.Set(math.floor(Theme.h * 360 + 0.5)); satThemeSlider.Set(math.floor(Theme.s * 100 + 0.5))
	end
	if type(data.mapSaturation) == "number" then MapSat.SetPercent(data.mapSaturation); satSlider.Set(MapSat.percent) end
	if type(data.fov) == "number" then Fov.SetValue(data.fov); fovSlider.Set(Fov.value) end
	if type(data.studsPreset) == "string" and Config.Studs.Presets[data.studsPreset] then Studs.SetPreset(data.studsPreset); studsUI.Refresh() end
	if type(data.preset) == "string" and Config.World.Presets[data.preset] then World.SetPreset(data.preset); presetUI.Refresh() end
	if type(data.shader) == "string" and Config.Shaders.Presets[data.shader] then Shaders.SetPreset(data.shader); shaderUI.Refresh() end
	if type(data.antiLagBind) == "string" then
		if data.antiLagBind == "" then AntiLag.bindKey = nil
		elseif Enum.KeyCode[data.antiLagBind] then AntiLag.bindKey = Enum.KeyCode[data.antiLagBind] end
		updateBindButtonText()
	end
	if type(data.features) == "table" then
		for _, feature in ipairs(Features) do
			if type(data.features[feature.id]) == "boolean" then toggles[feature.id].Set(data.features[feature.id]) end
		end
	end
end

local function resetAll(instant)
	MapSat.Reset()
	satSlider.Set(MapSat.percent)
	for _, feature in ipairs(Features) do
		pcall(feature.module.Disable, instant)
		if toggles[feature.id] then toggles[feature.id].Set(false, true) end
	end
end

local bottomRow = new("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = 90, Parent = body })
local resetBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(140, 32), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Сбросить всё", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Accent, Parent = bottomRow })
corner(resetBtn, 8)
new("UIStroke", { Color = M.AccentDim, Thickness = 1, Parent = resetBtn })
resetBtn.Activated:Connect(function() resetAll(false); markDirty() end)

local statusLabel = new("TextLabel", { Position = UDim2.fromOffset(4, 0), Size = UDim2.new(1, -152, 1, 0), BackgroundTransparency = 1, Text = "Автосохранение: подключение…", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = M.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = bottomRow })

local menuVisible = true
local function setMenuVisible(v)
	menuVisible = v
	if v then window.Visible = true end
	TweenService:Create(window, tweenInfo, { GroupTransparency = v and 0 or 1 }):Play()
	local tw = TweenService:Create(scale, tweenInfo, { Scale = v and 1 or 0.94 })
	tw:Play()
	if not v then tw.Completed:Once(function() if not menuVisible then window.Visible = false end end) end
end

UserInputService.InputBegan:Connect(function(input, processed)
	if waitingForBind and input.UserInputType == Enum.UserInputType.Keyboard then
		waitingForBind = false
		if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then AntiLag.bindKey = nil
		elseif input.KeyCode ~= Enum.KeyCode.Unknown then AntiLag.bindKey = input.KeyCode end
		updateBindButtonText(); markDirty()
		return
	end
	if processed then return end
	if input.KeyCode == Config.MenuKey then setMenuVisible(not menuVisible)
	elseif AntiLag.bindKey and input.KeyCode == AntiLag.bindKey then toggles.AntiLag.Set(not toggles.AntiLag.Get())
	elseif input.KeyCode == Config.Zoom.Key and Zoom.enabled then
		if Config.Zoom.HoldMode then Zoom.SetActive(true) else Zoom.SetActive(not Zoom.active) end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Config.Zoom.Key and Config.Zoom.HoldMode and Zoom.active then Zoom.SetActive(false) end
end)

-- Водяной знак
do
	local Stats = game:GetService("Stats")
	local wm = new("Frame", {
		Name = "Watermark", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 10),
		Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = M.HeaderBg, BackgroundTransparency = 0.1, BorderSizePixel = 0, Active = false, Parent = gui,
	})
	corner(wm, 8)
	new("UIStroke", { Color = M.AccentDim, Thickness = 1.2, Parent = wm })
	new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), Parent = wm })
	new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -6, 0.5, 0), Size = UDim2.fromOffset(3, 14), BackgroundColor3 = M.Accent, BorderSizePixel = 0, Parent = wm })
	local lbl = new("TextLabel", {
		Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1,
		Text = "Visual by:Neonka | ping: -- | FPS: --", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Accent, Parent = wm,
	})
	local frames, acc = 0, 0
	local conn
	conn = RunService.Heartbeat:Connect(function(dt)
		frames += 1; acc += dt
		if acc < 0.5 then return end
		local fps = math.floor(frames / acc + 0.5)
		frames, acc = 0, 0
		local ping = 0
		local ok, v = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
		if ok and type(v) == "number" then ping = math.floor(v + 0.5)
		else pcall(function() ping = math.floor(LocalPlayer:GetNetworkPing() * 1000 + 0.5) end) end
		lbl.Text = "Visual by:Neonka | ping: " .. ping .. " ms | FPS: " .. fps
	end)
	gui.Destroying:Connect(function() if conn then conn:Disconnect() end end)
end

gui.Destroying:Connect(function() resetAll(true) end)

task.spawn(function()
	if not Config.Save.Enabled then statusLabel.Text = "Автосохранение выключено"; Persist.loading = false; return end
	local RS = game:GetService("ReplicatedStorage")
	loadRemote = RS:WaitForChild(Config.Save.LoadRemote, Config.Save.WaitTime)
	saveRemote = RS:WaitForChild(Config.Save.SaveRemote, 2)
	if not (loadRemote and saveRemote) then statusLabel.Text = "Сохранение: нет серверного скрипта"; Persist.loading = false; return end
	local ok, data = pcall(function() return loadRemote:InvokeServer() end)
	if not ok or data == false then statusLabel.Text = "Сохранение: ошибка"; Persist.loading = false; return end
	Persist.available = true
	if type(data) == "table" then applySettings(data) end
	Persist.loading = false
	statusLabel.Text = "Настройки сохраняются"
end)
