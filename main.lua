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
		Background = Color3.fromRGB(17, 17, 19),
		HeaderBg   = Color3.fromRGB(17, 17, 19),
		Surface    = Color3.fromRGB(27, 27, 30),
		SurfaceAlt = Color3.fromRGB(42, 42, 47),
		Accent     = Color3.fromRGB(222, 222, 230),
		AccentDim  = Color3.fromRGB(70, 70, 78),
		Text       = Color3.fromRGB(255, 255, 255),
		TextOnAccent = Color3.fromRGB(18, 18, 20),
		TextMuted  = Color3.fromRGB(155, 155, 163),
		SwitchOff  = Color3.fromRGB(55, 55, 62),
		Danger     = Color3.fromRGB(225, 65, 85),
		TweenTime  = 0.28,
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
local tweenInfo = TweenInfo.new(M.TweenTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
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
 
local topBar = new("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = M.HeaderBg, BorderSizePixel = 0, Parent = window })
new("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 12), Parent = topBar })
new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(0, 26), Size = UDim2.fromOffset(4, 18), BackgroundColor3 = M.Accent, BorderSizePixel = 0, Parent = topBar })
new("TextLabel", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(0.45, 0, 1, 0), BackgroundTransparency = 1, Text = "Visual by:Neonkaaa", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = M.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = topBar })
local closeBtn = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = M.Danger, AutoButtonColor = false, Text = "X", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, Parent = topBar })
corner(closeBtn, 6)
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
				TweenService:Create(window, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) }):Play()
			end
		end)
		input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End and moveConn then moveConn:Disconnect(); moveConn = nil end end)
	end)
end
 
local SIDEBAR_W = 190
local body = new("ScrollingFrame", {
	Position = UDim2.fromOffset(SIDEBAR_W, 52),
	Size = UDim2.new(1, -SIDEBAR_W, 1, -52),
	BackgroundTransparency = 1, BorderSizePixel = 0,
	CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 4, ScrollBarImageColor3 = M.Accent,
	Parent = window,
})
new("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14), Parent = body })
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = body })
 
local tabBar = new("ScrollingFrame", { ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Position = UDim2.fromOffset(0, 52), Size = UDim2.new(0, SIDEBAR_W, 1, -52), BackgroundColor3 = M.Surface, BorderSizePixel = 0, Parent = window })
new("Frame", { Position = UDim2.new(0, SIDEBAR_W - 1, 0, 52), Size = UDim2.new(0, 1, 1, -52), BackgroundColor3 = M.SurfaceAlt, BorderSizePixel = 0, Parent = window })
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
			BackgroundColor3 = isCur and M.SurfaceAlt or M.Background,
			TextColor3 = isCur and M.Text or M.TextMuted,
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
		TweenService:Create(knob, tweenInfo, { Position = value and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = value and M.TextOnAccent or M.Text }):Play()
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
		local glide = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		TweenService:Create(fill, glide, { Size = UDim2.new(rel, 0, 1, 0) }):Play()
		TweenService:Create(knob, glide, { Position = UDim2.new(rel, 0, 0.5, 0) }):Play()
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
local Theme = { h = 0.667, s = 0.035 }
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
local baseScale = 1
local function setMenuVisible(v)
	menuVisible = v
	if v then window.Visible = true end
	TweenService:Create(window, tweenInfo, { GroupTransparency = v and 0 or 1 }):Play()
	local tw = TweenService:Create(scale, v and TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out) or tweenInfo, { Scale = baseScale * (v and 1 or 0.86) })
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
 
----------------------------------------------------------------------
-- ДОПОЛНЕНИЕ: чёрные дыры, оптимизация, дальность текстур досок
-- Вставить В САМЫЙ КОНЕЦ скрипта Visual by:Neonkaaa
----------------------------------------------------------------------
;(function()
 
local Http = game:GetService("HttpService")
local FILE, cfg = "neon_addon.json", {}
pcall(function()
	if isfile and isfile(FILE) then
		local data = Http:JSONDecode(readfile(FILE))
		if type(data) == "table" then cfg = data end
	end
end)
local touch = function() end
 
-- 1. Дальность текстур досок: дальние остаются с обычной текстурой -------
local boardDist, HYST = math.clamp(tonumber(cfg.boardDist) or 120, 30, 500), 20
local boards, near = {}, {}
 
local function isNear(part)
	local cam = Workspace.CurrentCamera
	if not cam then return true end
	return (part.Position - cam.CFrame.Position).Magnitude <= boardDist + (near[part] and HYST or 0)
end
 
-- 2. Оптимизация (лёгкая: без перезагрузки мешей, порциями) --------------
local Optimize = { enabled = false }
local saved = {}
local queue, head, conns = {}, 1, {}
local shadows = nil
local small, water = {}, nil
local CULL = 220
 
local function ours(d)
	local cur = d
	while cur and cur ~= Workspace and cur ~= Lighting do
		if string.sub(cur.Name, 1, 4) == "VFX_" then return true end
		cur = cur.Parent
	end
	return false
end
local function setSaved(d, prop, value)
	if d[prop] == value then return end
	saved[d] = saved[d] or {}
	if saved[d][prop] == nil then saved[d][prop] = d[prop] end
	d[prop] = value
end
local function simplify(d)
	if d:IsA("BasePart") then
		if d:IsA("Terrain") or MapFx.modified[d] or ours(d) or isCharacterPart(d) then return end
		setSaved(d, "CastShadow", false)
		if d.Anchored and not string.find(d:GetFullName(), "SpawnedInToys", 1, true) and math.max(d.Size.X, d.Size.Y, d.Size.Z) <= 3 then table.insert(small, d) end
		local m = d.Material
		if m ~= Enum.Material.Neon and m ~= Enum.Material.ForceField and m ~= Enum.Material.Glass then
			setSaved(d, "Material", Enum.Material.SmoothPlastic)
		end
	elseif d:IsA("Decal") then
		if not ours(d) and not isCharacterPart(d) then setSaved(d, "Transparency", 1) end
	elseif d:IsA("ParticleEmitter") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") or d:IsA("PostEffect") then
		if not d:IsA("ColorCorrectionEffect") and not ours(d) and not isCharacterPart(d) then setSaved(d, "Enabled", false) end
	end
end
local function restoreProps(d)
	local props = saved[d]
	if not props then return end
	for prop, old in pairs(props) do pcall(function() d[prop] = old end) end
	saved[d] = nil
end
 
function Optimize.Enable()
	if Optimize.enabled then return end
	Optimize.enabled = true
	shadows = Lighting.GlobalShadows
	Lighting.GlobalShadows = false
	queue, head = Workspace:GetDescendants(), 1
	pcall(function()
		local t = Workspace.Terrain
		water = { WaterWaveSize = t.WaterWaveSize, WaterWaveSpeed = t.WaterWaveSpeed, WaterReflectance = t.WaterReflectance }
		for k in pairs(water) do t[k] = 0 end
	end)
	-- мелкие детали вдали скрываются (по 300 штук за кадр)
	local index = 1
	table.insert(conns, RunService.Heartbeat:Connect(function()
		local cam = Workspace.CurrentCamera
		if not cam or #small == 0 then return end
		local pos = cam.CFrame.Position
		for _ = 1, math.min(300, #small) do
			if index > #small then index = 1 end
			local part = small[index]
			if not part then break end
			if not part.Parent then
				small[index] = small[#small]
				table.remove(small)
			else
				local want = (part.Position - pos).Magnitude > CULL and 1 or 0
				if part.LocalTransparencyModifier ~= want then part.LocalTransparencyModifier = want end
				index += 1
			end
		end
	end))
	for _, d in ipairs(Lighting:GetChildren()) do table.insert(queue, d) end
	table.insert(conns, Workspace.DescendantAdded:Connect(function(d) table.insert(queue, d) end))
	table.insert(conns, Workspace.DescendantRemoving:Connect(function(d) saved[d] = nil end))
	-- не больше 2 мс за кадр, чтобы не было лагов
	table.insert(conns, RunService.Heartbeat:Connect(function()
		local start = os.clock()
		while head <= #queue and os.clock() - start < 0.002 do
			local d = queue[head]
			queue[head] = false
			head += 1
			if d and d.Parent then pcall(simplify, d) end
		end
		if head > #queue and head > 1 then table.clear(queue); head = 1 end
	end))
end
function Optimize.Disable()
	if not Optimize.enabled then return end
	Optimize.enabled = false
	for _, c in ipairs(conns) do c:Disconnect() end
	table.clear(conns)
	table.clear(queue); head = 1
	for d in pairs(saved) do restoreProps(d) end
	for _, part in ipairs(small) do part.LocalTransparencyModifier = 0 end
	table.clear(small)
	if water then for k, v in pairs(water) do pcall(function() Workspace.Terrain[k] = v end) end; water = nil end
	if shadows ~= nil then Lighting.GlobalShadows = shadows end
end
 
-- Обёртка над MapFx: учитывает дальность и оптимизацию
local baseApply = MapFx.applyPart
function MapFx.applyPart(part)
	restoreProps(part) -- сначала вернуть оригинал, чтобы MapFx запомнил настоящий
	local paint = MapFx.paint
	if paint and part.Parent and isBoardPart(part) then
		boards[part] = true
		near[part] = isNear(part)
		if not near[part] then MapFx.paint = false end
	end
	local ok, err = pcall(baseApply, part)
	MapFx.paint = paint
	if Optimize.enabled and part.Parent then pcall(simplify, part) end
	if not ok then warn(err) end
end
 
local acc = 0
local lodConn = RunService.Heartbeat:Connect(function(dt)
	acc += dt
	if acc < 0.5 then return end
	acc = 0
	if not MapFx.paint then return end
	local changed = 0
	for part in pairs(boards) do
		if not part.Parent then
			boards[part], near[part] = nil, nil
		elseif isNear(part) ~= near[part] then
			MapFx.applyPart(part)
			changed += 1
			if changed >= 40 then break end
		end
	end
end)
 
-- 3. Чёрные дыры (из BoardVisual) ----------------------------------------
local Holes = { enabled = false, style = math.clamp(tonumber(cfg.holeStyle) or 1, 1, 28) }
do
	local folder
	local positions, holes, conns, hidden = {}, {}, {}, {}
	local rgb = Color3.fromRGB
	-- { свечение, яркое кольцо, диск внутри, диск снаружи, тип движения }
	local function theme(glow, bright, d1, d2, motion) return { glow = Color3.fromHex(glow), bright = Color3.fromHex(bright), d1 = Color3.fromHex(d1), d2 = Color3.fromHex(d2), motion = motion } end
	local function purple(motion) return theme("6E1EFF", "F5E1FF", "F0DCFF", "640ADC", motion) end
	local THEMES = { purple(1), purple(2), purple(3), purple(4), purple(5), purple(6),
		theme("FF3C00", "FFF0B4", "FFE678", "B41400", 1), theme("1E8CFF", "F0FFFF", "DCFFFF", "1446B4", 3),
		theme("C80014", "FFC8C8", "FF5050", "3C0000", 4), theme("FFAA00", "FFFAD2", "FFF096", "965A00", 6),
		theme("00C864", "DCFFE6", "A0FFBE", "005032", 3), theme("3C78FF", "FFFFFF", "C8E6FF", "5028C8", "quasar"),
		theme("8C3CFF", "FFE6FF", "FFB4F0", "3C1EB4", "sphere"), theme("5050C8", "FFF5DC", "FFE6BE", "325ADC", "galaxy"),
		theme("FF1E96", "FFE6F5", "FF78C8", "1EE6FF", 6), theme("FFFFFF", "FFFFFF", "DCDCDC", "282828", 1),
		theme("FFC878", "FFF5E6", "FFDCA0", "8C5A32", "saturn"), theme("00E6FF", "E6FFFF", "78F0FF", "0050A0", "atom"),
		theme("7800FF", "DCC8FF", "B478FF", "1E005A", "vortex"), theme("FF0050", "FFD2E1", "FF5A8C", "64001E", "pulse"),
		theme("32FF64", "EBFFF0", "96FF64", "0A6428", "helix"), theme("FF8200", "FFF0C8", "FFBE46", "A01E00", "cross"),
		theme("AAE6FF", "FFFFFF", "E6FAFF", "5A96C8", "vortex"), theme("FF64DC", "FFF0FA", "FFAAE6", "7828A0", "atom"),
		theme("FF1400", "FFB478", "FF5A14", "280000", "pulse"), theme("FFD700", "FFFFE6", "FFE664", "8C6400", "saturn"),
		theme("2850FF", "D2E1FF", "6496FF", "0A1450", "helix"), theme("B4FFFA", "FFFFFF", "FF96FF", "3264FF", "cross") }
 
	local function destroyHole(hole)
		hole.anchor:Destroy()
		for _, list in ipairs({ hole.disk, hole.dust, hole.jets }) do
			for _, d in ipairs(list) do d.part:Destroy() end
		end
	end
 
	local function neon(shape, c)
		return new("Part", { Shape = shape, Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false,
			CastShadow = false, Material = Enum.Material.Neon, Color = c, Size = Vector3.one * 0.05, Parent = folder })
	end
 
	function Holes.Open(position)
		if not folder then return end
		while #holes >= 3 do destroyHole(table.remove(holes, 1)) end
		local look = THEMES[Holes.style] or THEMES[1]
		local style = look.motion
		local hole = { style = style, pos = position, start = os.clock(), disk = {}, dust = {}, jets = {} }
		hole.anchor = neon(Enum.PartType.Ball, rgb(0, 0, 0))
		hole.anchor.Transparency = 1
		hole.anchor.Position = position
		hole.board = new("BillboardGui", { LightInfluence = 0, Size = UDim2.fromScale(0.1, 0.1), Parent = hole.anchor })
		for z, info in ipairs({ { 1, look.glow, 0.9 }, { 0.8, look.glow, 0.75 }, { 0.66, look.glow:Lerp(look.bright, 0.35), 0.5 },
			{ 0.53, look.bright, 0 }, { 0.49, look.glow:Lerp(look.bright, 0.3), 0 }, { 0.46, rgb(0, 0, 0), 0 } }) do
			local o = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromScale(info[1], info[1]), BackgroundColor3 = info[2], BackgroundTransparency = info[3],
				BorderSizePixel = 0, ZIndex = z, Parent = hole.board })
			new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = o })
		end
		for ring = 1, 4 do
			local radius = 3.6 + ring * 1.1
			local c = look.d1:Lerp(look.d2, (ring - 1) / 3)
			local count = math.floor((30 + ring * 6) * (Optimize.enabled and 0.5 or 1))
			for i = 1, count do
				local part = neon(Enum.PartType.Block, style == 5 and Color3.fromHSV(i / count, 0.85, 1) or c:Lerp(rgb(0, 0, 0), math.random() * 0.3))
				part.Transparency = 0.1 + ring * 0.12
				table.insert(hole.disk, { part = part, ring = ring, radius = radius + math.random() * 0.5,
					tiltX = math.random() * math.pi * 2, tiltZ = math.random() * math.pi, arm = i % 3, frac = i / count,
					angle = style == 3 and (i % 4) * math.pi / 2 + i / count * 2.5 + ring * 0.6 or i / count * math.pi * 2,
					speed = 9 / radius ^ 1.3 * 2, length = radius * math.pi * 2 / count * 1.5 })
			end
		end
		for _ = 1, Optimize.enabled and 15 or 50 do
			table.insert(hole.dust, { part = neon(Enum.PartType.Ball, look.d1),
				angle = math.random() * math.pi * 2, phase = math.random(), height = math.random() * 6 - 3 })
		end
		if style == "quasar" then -- две струи вверх и вниз
			for i = 1, 40 do
				local part = neon(Enum.PartType.Ball, look.d1:Lerp(look.glow, math.random()))
				part.Transparency = 0.2
				table.insert(hole.jets, { part = part, side = i % 2 == 0 and 1 or -1, phase = i / 40 })
			end
		end
		table.insert(holes, hole)
	end
 
	local function step()
		for n = #holes, 1, -1 do
			local hole = holes[n]
			local t = os.clock() - hole.start
			local k = math.clamp(math.min(t / 0.8, 6 - t), 0, 1)
			if t >= 6 then
				destroyHole(hole)
				table.remove(holes, n)
			else
				local tilt = CFrame.new(hole.pos) * CFrame.Angles(math.rad(10), 0, math.rad(-8))
				hole.board.Size = UDim2.fromScale(13 * k + 0.01, 13 * k + 0.01)
				for _, d in ipairs(hole.disk) do
					local a = d.angle + t * d.speed
					local plane, radius = tilt, d.radius
					if hole.style == 2 then plane = CFrame.new(hole.pos) * CFrame.Angles(math.rad(90), 0, 0)
					elseif hole.style == 4 then radius = d.radius * (0.4 + (t * 0.9 + d.ring * 0.2) % 1.6)
					elseif hole.style == 6 and d.ring % 2 == 0 then plane = CFrame.new(hole.pos) * CFrame.Angles(math.rad(75), 0, math.rad(20)) end
					if hole.style == "sphere" then
						plane = CFrame.new(hole.pos) * CFrame.Angles(d.tiltX, 0, d.tiltZ)
					elseif hole.style == "galaxy" then
						a = d.arm * math.pi * 2 / 3 + d.frac * 1.4 + d.ring * 1.1 + t * 1.6
						radius = 3 + (d.ring - 1 + d.frac) * 2.4
						plane = tilt * CFrame.Angles(math.rad(20), 0, 0)
					elseif hole.style == "saturn" then
						plane = tilt * CFrame.Angles(math.rad(18), 0, math.rad(12))
						radius = 6 + d.ring * 0.7
					elseif hole.style == "atom" then
						plane = CFrame.new(hole.pos) * CFrame.Angles(0, d.ring * math.pi / 4, 0) * CFrame.Angles(math.rad(65), 0, 0)
						radius = 7
					elseif hole.style == "vortex" then
						radius = 3 + ((d.frac + d.ring * 0.25 - t * 0.4) % 1) * 8
						plane = tilt * CFrame.new(0, (radius - 3) * 0.6, 0)
					elseif hole.style == "pulse" then
						radius = d.radius * (1 + 0.35 * math.sin(t * 5 - d.ring))
					elseif hole.style == "helix" then
						plane = tilt * CFrame.new(0, math.sin(a * 3 + t * 3) * 1.4, 0)
					elseif hole.style == "cross" and d.ring % 2 == 0 then
						plane = tilt * CFrame.Angles(0, 0, math.rad(90))
					end
					d.part.CFrame = plane * CFrame.Angles(0, a, 0) * CFrame.new(radius * k, 0, 0)
					d.part.Size = Vector3.new(0.35, 0.08, d.length) * k + Vector3.one * 0.01
				end
				for _, d in ipairs(hole.jets) do
					local q = (t * 0.9 + d.phase) % 1
					d.part.CFrame = tilt * CFrame.new(math.cos(q * 14) * q * 1.6, d.side * (3 + q * 20) * k, math.sin(q * 14) * q * 1.6)
					d.part.Size = Vector3.one * (0.9 * (1 - q) * k + 0.05)
				end
				for _, d in ipairs(hole.dust) do
					local p = (t * 0.6 + d.phase) % 1
					local radius = (13 * (1 - p) + 2.5) * k
					local a = d.angle + p * p * 9
					d.part.CFrame = tilt * CFrame.new(math.cos(a) * radius, d.height * (1 - p), math.sin(a) * radius)
					d.part.Size = Vector3.one * (0.3 * (1 - p) * k + 0.02)
				end
			end
		end
	end
 
	-- прячем стандартную дыру игры (только у тебя)
	local function hideDefault(obj)
		if not Holes.enabled or (folder and obj:IsDescendantOf(folder)) then return end
		local name = obj:GetFullName():lower()
		if name:find("spawnedintoys") or not (name:find("blackhole") or name:find("black hole") or name:find("kickhole")) then return end
		local prop, value
		if obj:IsA("BasePart") then prop, value = "LocalTransparencyModifier", 1
		elseif obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail") or obj:IsA("BillboardGui") then prop, value = "Enabled", false
		elseif obj:IsA("Decal") then prop, value = "Transparency", 1
		else return end
		if hidden[obj] == nil then hidden[obj] = { prop, obj[prop] } end
		obj[prop] = value
	end
 
	function Holes.Enable()
		if Holes.enabled then return end
		Holes.enabled = true
		folder = new("Folder", { Name = "VFX_BlackHoles", Parent = Workspace.CurrentCamera })
		table.insert(conns, RunService.Heartbeat:Connect(function()
			for _, player in ipairs(Players:GetPlayers()) do
				local root = player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart")
				if root then positions[player] = root.Position end
			end
		end))
		table.insert(conns, Players.PlayerRemoving:Connect(function(player)
			if positions[player] then Holes.Open(positions[player]) end
			positions[player] = nil
		end))
		table.insert(conns, RunService.RenderStepped:Connect(step))
		table.insert(conns, Workspace.DescendantAdded:Connect(function(obj) task.delay(0.1, hideDefault, obj) end))
		for _, obj in ipairs(Workspace:GetDescendants()) do hideDefault(obj) end
	end
	function Holes.Disable()
		if not Holes.enabled then return end
		Holes.enabled = false
		for _, c in ipairs(conns) do c:Disconnect() end
		table.clear(conns)
		for obj, s in pairs(hidden) do pcall(function() obj[s[1]] = s[2] end) end
		for _, hole in ipairs(holes) do destroyHole(hole) end
		table.clear(hidden); table.clear(holes); table.clear(positions)
		if folder then folder:Destroy(); folder = nil end
	end
end
 
-- 4. Кнопки в меню -------------------------------------------------------
local holeFeature = { id = "Holes", title = "Чёрные дыры", desc = "Там, где игрок вышел/кикнут", module = Holes }
table.insert(Features, holeFeature)
createToggleCard(colLeft, 6, holeFeature)
 
local holeNames = { "Диск", "Стоя", "Спираль", "Волны", "Радуга", "Гиро", "Огонь", "Лёд", "Кровь", "Золото", "Изумруд", "Квазар", "Сфера", "Галактика", "Неон", "Пустота",
	"Сатурн", "Атом", "Воронка", "Пульсар", "Корона", "Крестовина", "Метель", "Сакура", "Ад", "Солнце", "Океан", "Призма" }
local styles, styleMap = {}, {}
for i, name in ipairs(holeNames) do styles[i] = tostring(i); styleMap[tostring(i)] = { Label = name } end
local holeUI = createPresetGrid(colLeft, 7, styles, styleMap, 3, 24, function() return tostring(Holes.style) end, function(name)
	Holes.style = tonumber(name)
	touch()
	if not Holes.enabled then toggles.Holes.Set(true) end
	task.delay(0.1, function()
		local cam = Workspace.CurrentCamera
		Holes.Open(cam.CFrame.Position + cam.CFrame.LookVector * 40) -- показать пример
	end)
end)
 
local optFeature = { id = "Optimize", title = "Оптимизация", desc = "Простые текстуры, без теней", module = Optimize }
table.insert(Features, optFeature)
createToggleCard(miscLeft, 3, optFeature)
local distSlider = createSlider(miscLeft, 4, "Дальность текстур досок", 30, 500, 10, boardDist, " ст", function(v) boardDist = v; touch() end)
 
-- 5. Бинд: чёрная дыра в прицел ------------------------------------------
local holeKey, waiting = Enum.KeyCode.V, false
pcall(function() if cfg.holeKey then holeKey = Enum.KeyCode[cfg.holeKey] end end)
local bindBtn = new("TextButton", { Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false,
	Text = "Бинд дыры: " .. holeKey.Name, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, LayoutOrder = 8, Parent = colLeft })
corner(bindBtn, 8)
bindBtn.Activated:Connect(function() waiting = true; bindBtn.Text = "Нажми клавишу..." end)
 
local function aimPoint()
	local cam = Workspace.CurrentCamera
	local mouse = UserInputService:GetMouseLocation()
	local ray = cam:ViewportPointToRay(mouse.X, mouse.Y)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LocalPlayer.Character, cam }
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
	return hit and (hit.Position + Vector3.new(0, 6, 0)) or (ray.Origin + ray.Direction * 150)
end
 
local lastHole = 0
local bindConn = UserInputService.InputBegan:Connect(function(input, processed)
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	if waiting then
		local k = input.KeyCode
		if k == Config.MenuKey or k == Config.Zoom.Key then return end
		waiting, holeKey = false, k
		bindBtn.Text = "Бинд дыры: " .. k.Name
		touch()
		return
	end
	if processed or input.KeyCode ~= holeKey or os.clock() - lastHole < 1.5 then return end
	lastHole = os.clock()
	if not Holes.enabled then toggles.Holes.Set(true) end
	task.defer(function() Holes.Open(aimPoint()) end)
end)
 
-- 6. Кастомные линии: 10 скинов и градиент до 8 цветов ---------------------
local skinOrder = { "dna", "chain", "solid", "energy", "crystal", "lightning", "wave", "beads", "triple", "stars",
	"rings", "hearts", "snake", "spikes", "plasma", "ladder", "orbit", "zigzag", "cubes", "comet" }
local skinMap = { dna = { Label = "ДНК" }, chain = { Label = "Цепь" }, solid = { Label = "Неон" }, energy = { Label = "Энергия" }, crystal = { Label = "Кристаллы" },
	lightning = { Label = "Молния" }, wave = { Label = "Волна" }, beads = { Label = "Бусы" }, triple = { Label = "Тройная" }, stars = { Label = "Звёзды" },
	rings = { Label = "Кольца" }, hearts = { Label = "Сердца" }, snake = { Label = "Змея" }, spikes = { Label = "Шипы" }, plasma = { Label = "Плазма" },
	ladder = { Label = "Рельсы" }, orbit = { Label = "Орбиты" }, zigzag = { Label = "Зигзаг" }, cubes = { Label = "Кубики" }, comet = { Label = "Кометы" } }
local Lines = { enabled = false, style = skinMap[cfg.style] and cfg.style or "dna", preview = false,
	count = math.clamp(tonumber(cfg.count) or 3, 1, 8), thick = math.clamp(tonumber(cfg.thick) or 100, 40, 250), colors = {} }
local DEFAULTS = { "3CE6FF", "8246FF", "FF50C8", "FF4650", "FF8C1E", "FFD21E", "46E678", "FFFFFF" }
for i = 1, 8 do
	local ok, c = pcall(Color3.fromHex, type(cfg.colors) == "table" and cfg.colors[i] or DEFAULTS[i])
	Lines.colors[i] = ok and c or Color3.fromHex(DEFAULTS[i])
end
local function grad(k)
	local n = Lines.count
	local x = (k % 1) * n
	local i = math.floor(x) % n + 1
	return Lines.colors[i]:Lerp(Lines.colors[i % n + 1], x % 1)
end
do
	local rgb, white = Color3.fromRGB, Color3.new(1, 1, 1)
	local folder, used, pool, originals, beams, conns = nil, 0, {}, {}, {}, {}
 
	local function part(shape, size, cf, c, alpha)
		used += 1
		local p = pool[used]
		if not p then
			p = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false, Material = Enum.Material.Neon, Parent = folder })
			pool[used] = p
		end
		p.Shape, p.Size, p.CFrame, p.Color, p.Transparency = shape, size, cf, c, alpha or 0
	end
	local function rod(a, b, thick, c, alpha)
		local length = (b - a).Magnitude
		if length < 0.01 then return end
		part(Enum.PartType.Block, Vector3.new(thick, thick, length + thick * 0.5), CFrame.lookAt((a + b) / 2, b), c, alpha)
	end
	local function orb(pos, size, c, alpha) part(Enum.PartType.Ball, Vector3.one * size, CFrame.new(pos), c, alpha) end
	local function sideOf(forward) return forward:Cross(math.abs(forward.Y) > 0.98 and Vector3.xAxis or Vector3.yAxis).Unit end
 
	local function draw(p0, p1, p2, p3, t)
		local SEG = Optimize.enabled and 20 or 40
		local key, w = Lines.style, Lines.thick / 100
		local function at(k)
			local m = 1 - k
			return p0 * m ^ 3 + p1 * (3 * m * m * k) + p2 * (3 * m * k * k) + p3 * k ^ 3
		end
		local points, sides, ups = {}, {}, {}
		for i = 0, SEG do points[i] = at(i / SEG) end
		for i = 0, SEG do
			local forward = points[math.min(i + 1, SEG)] - points[math.max(i - 1, 0)]
			forward = forward.Magnitude > 0.001 and forward.Unit or Vector3.zAxis
			sides[i] = sideOf(forward)
			ups[i] = sides[i]:Cross(forward).Unit
		end
		local function col(i, shift) return grad(i / SEG - t * 0.35 + (shift or 0)) end
		local function ring(i, a, r) return points[i] + (sides[i] * math.cos(a) + ups[i] * math.sin(a)) * r end
		local function spiral(i, r, turn) return ring(i, i / SEG * math.pi * 8 - t * 4 + turn, r) end
		local function strand(fn, thick, shift, alpha)
			local last = fn(0)
			for i = 1, SEG do
				local nxt = fn(i)
				rod(last, nxt, thick * w, col(i, shift), alpha)
				last = nxt
			end
		end
		local function straight(i) return points[i] end
		if key == "dna" then
			strand(function(i) return spiral(i, 0.45, 0) end, 0.1, 0)
			strand(function(i) return spiral(i, 0.45, math.pi) end, 0.1, 0.5)
			for i = 2, SEG, 2 do
				rod(spiral(i, 0.45, 0), spiral(i, 0.45, math.pi), 0.06 * w, col(i):Lerp(white, 0.4))
			end
		elseif key == "chain" then
			local length = 0
			for i = 1, SEG do length += (points[i] - points[i - 1]).Magnitude end
			local links = math.clamp(math.floor(length / 0.55), 2, SEG)
			for n = 0, links - 1 do
				local a, b = at(n / links), at((n + 1) / links)
				local forward = (b - a).Magnitude > 0.001 and (b - a).Unit or Vector3.zAxis
				local side = sideOf(forward)
				local wide = (n % 2 == 0 and side or side:Cross(forward)) * 0.19 * w
				local from, to = a - forward * 0.09, b + forward * 0.09
				local c = grad(n / links - t * 0.35)
				rod(from + wide, to + wide, 0.09 * w, c); rod(from - wide, to - wide, 0.09 * w, c)
				rod(from + wide, from - wide, 0.09 * w, c); rod(to + wide, to - wide, 0.09 * w, c)
			end
		elseif key == "lightning" then
			local frame = math.floor(t * 18)
			local function jag(i, seed)
				if i == 0 or i == SEG then return points[i] end
				return points[i] + sides[i] * math.noise(i * 0.47, frame * 0.73, seed) * 2 + ups[i] * math.noise(frame * 0.51, i * 0.39, seed) * 2
			end
			strand(function(i) return jag(i, 1.3) end, 0.13, 0)
			strand(function(i) return jag(i, 7.7) end, 0.05, 0.3, 0.25)
		elseif key == "wave" then
			local function wav(i, turn) return points[i] + ups[i] * math.sin(i / SEG * math.pi * 6 - t * 7 + turn) * 0.6 * math.sin(i / SEG * math.pi) end
			strand(function(i) return wav(i, 0) end, 0.15, 0)
			strand(function(i) return wav(i, math.pi) end, 0.08, 0.5)
		elseif key == "beads" then
			for i = 0, SEG do
				orb(points[i], (0.22 + 0.14 * math.max(math.sin(i * 0.8 - t * 8), 0)) * w, col(i))
			end
		elseif key == "triple" then
			for n = 0, 2 do
				strand(function(i) return spiral(i, 0.4, n * math.pi * 2 / 3) end, 0.09, n / 3)
			end
		elseif key == "stars" then
			strand(straight, 0.06, 0, 0.3)
			for n = 0, 9 do
				local i = math.floor(((t * 0.3 + n / 10) % 1) * SEG)
				local cf = CFrame.new(spiral(i, 0.3, n)) * CFrame.Angles(t * 2 + n, t * 3, n)
				local c, len = col(i):Lerp(white, 0.3), 0.6 * w
				part(Enum.PartType.Block, Vector3.new(len, 0.09, 0.09), cf, c)
				part(Enum.PartType.Block, Vector3.new(0.09, len, 0.09), cf, c)
				part(Enum.PartType.Block, Vector3.new(0.09, 0.09, len), cf, c)
			end
		elseif key == "rings" then
			strand(straight, 0.05, 0, 0.4)
			for i = 2, SEG - 2, 4 do
				local r = (0.45 + 0.18 * math.sin(t * 5 - i * 0.6)) * w
				for q = 0, 9 do
					rod(ring(i, q / 10 * math.pi * 2, r), ring(i, (q + 1) / 10 * math.pi * 2, r), 0.07 * w, col(i))
				end
			end
		elseif key == "hearts" then
			strand(straight, 0.05, 0, 0.35)
			for n = 0, 6 do
				local i = math.floor(((t * 0.25 + n / 7) % 1) * SEG)
				local cf = CFrame.lookAt(points[i], points[i] + sides[i])
				local size, c = 0.3 * w, col(i)
				orb((cf * CFrame.new(-size * 0.45, size * 0.3, 0)).Position, size * 1.1, c)
				orb((cf * CFrame.new(size * 0.45, size * 0.3, 0)).Position, size * 1.1, c)
				part(Enum.PartType.Block, Vector3.new(size, size, size * 0.6), cf * CFrame.new(0, -size * 0.1, 0) * CFrame.Angles(0, 0, math.pi / 4), c)
			end
		elseif key == "snake" then
			for i = 0, SEG do
				local pos = points[i] + sides[i] * math.sin(i * 0.5 - t * 6) * 0.45 * math.sin(i / SEG * math.pi)
				orb(pos, (0.16 + 0.22 * i / SEG) * w, col(i))
			end
		elseif key == "spikes" then
			strand(straight, 0.12, 0)
			for i = 1, SEG - 1, 2 do
				local a = i * 1.7 + t * 2
				rod(points[i], ring(i, a, 0.55 * w), 0.06 * w, col(i, 0.3))
				rod(points[i], ring(i, a + math.pi, 0.55 * w), 0.06 * w, col(i, 0.3))
			end
		elseif key == "plasma" then
			strand(straight, 0.1, 0)
			for i = 0, SEG do
				orb(points[i], (0.4 + 0.3 * math.noise(i * 0.3, t * 3)) * w, col(i), 0.7)
			end
		elseif key == "ladder" then
			strand(function(i) return ring(i, 0, 0.35 * w) end, 0.08, 0)
			strand(function(i) return ring(i, math.pi, 0.35 * w) end, 0.08, 0.5)
			for i = 1, SEG - 1, 2 do rod(ring(i, 0, 0.35 * w), ring(i, math.pi, 0.35 * w), 0.05 * w, col(i)) end
		elseif key == "orbit" then
			strand(straight, 0.08, 0)
			for n = 0, 11 do
				local i = math.floor((n + 0.5) / 12 * SEG)
				orb(ring(i, t * 6 + n, 0.7 * w), 0.2 * w, col(i))
				orb(ring(i, t * 6 + n + math.pi, 0.7 * w), 0.13 * w, col(i, 0.5))
			end
		elseif key == "zigzag" then
			strand(function(i)
				if i == 0 or i == SEG then return points[i] end
				return points[i] + ups[i] * (i % 2 == 0 and 0.35 or -0.35) * w
			end, 0.09, 0)
		elseif key == "cubes" then
			for i = 0, SEG, 2 do
				local cf = CFrame.new(points[i]) * CFrame.Angles(t * 2 + i, t * 1.5, i)
				part(Enum.PartType.Block, Vector3.one * 0.28 * w, cf, col(i))
			end
		elseif key == "comet" then
			strand(straight, 0.04, 0, 0.5)
			for n = 0, 2 do
				local head = (t * 0.6 + n / 3) % 1
				for q = 0, 9 do
					local k = head - q * 0.018
					if k >= 0 then orb(at(k), (0.5 - q * 0.04) * w, grad(k - t * 0.35), q * 0.09) end
				end
			end
		else
			strand(straight, 0.17, 0)
			strand(straight, 0.42, 0, 0.8)
		end
		if key == "energy" then
			for i = 0, SEG, 2 do orb(spiral(i, 0.55, 0), 0.17 * w, col(i, 0.5)) end
			for n = 0, 2 do
				local i = math.floor(((t * 0.45 + n / 3) % 1) * SEG)
				for q = 0, 9 do
					rod(ring(i, q / 10 * math.pi * 2, 0.75), ring(i, (q + 1) / 10 * math.pi * 2, 0.75), 0.07 * w, col(i), 0.2)
				end
			end
		elseif key == "crystal" then
			strand(function(i) return spiral(i, 0.5, 0) end, 0.07, 0.5, 0.15)
			for n = 0, 5 do
				local i = math.floor(((t * 0.35 + n / 6) % 1) * SEG)
				local cf = CFrame.new(points[i]) * CFrame.Angles(t * 3 + n, t * 2, math.pi / 4)
				part(Enum.PartType.Block, Vector3.one * 0.42 * w, cf, col(i))
				part(Enum.PartType.Block, Vector3.one * 0.68 * w, cf, col(i, 0.5), 0.75)
			end
		end
		orb(p0, 0.45 * w, col(0), 0.15)
		orb(p3, (0.55 + 0.1 * math.sin(t * 6)) * w, col(SEG), 0.15)
	end
 
	local function isOthers(obj)
		local model = obj and obj:FindFirstAncestorOfClass("Model")
		while model do
			local player = Players:GetPlayerFromCharacter(model)
			if player then return player ~= LocalPlayer end
			model = model:FindFirstAncestorOfClass("Model")
		end
		return false
	end
	local function isMine(obj)
		local char, grab = LocalPlayer.Character, Workspace:FindFirstChild("GrabParts")
		return (grab ~= nil and obj:IsDescendantOf(grab)) or (char ~= nil and obj:IsDescendantOf(char))
	end
	local function isMyBeam(beam)
		local a, b = beam.Attachment0, beam.Attachment1
		if not a or not b or isOthers(beam) or isOthers(a) or isOthers(b) then return false end
		return isMine(beam) or isMine(a) or isMine(b)
	end
 
	local function step()
		used = 0
		local p0, p1, p2, p3
		for beam in pairs(beams) do
			if beam.Parent and isMyBeam(beam) then
				if not originals[beam] then originals[beam] = beam.Transparency end
				beam.Transparency = NumberSequence.new(1)
				if not p0 then
					local a, b = beam.Attachment0, beam.Attachment1
					p0, p3 = a.WorldPosition, b.WorldPosition
					p1 = p0 + a.WorldCFrame.RightVector * beam.CurveSize0
					p2 = p3 - b.WorldCFrame.RightVector * beam.CurveSize1
				end
			end
		end
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not p0 and Lines.preview and root then
			p0 = root.CFrame:PointToWorldSpace(Vector3.new(1.5, 0.5, -1))
			p3 = root.CFrame:PointToWorldSpace(Vector3.new(-2, 2, -12))
			p1, p2 = p0:Lerp(p3, 0.33) + Vector3.new(0, 1.5, 0), p0:Lerp(p3, 0.66) + Vector3.new(0, 1.5, 0)
		end
		if p0 then draw(p0, p1, p2, p3, os.clock()) end
		for i = used + 1, #pool do pool[i].Transparency = 1 end
	end
 
	function Lines.Enable()
		if Lines.enabled then return end
		Lines.enabled = true
		folder = new("Folder", { Name = "VFX_Lines", Parent = Workspace.CurrentCamera })
		local function track(d) if d:IsA("Beam") then beams[d] = true end end
		for _, d in ipairs(Workspace:GetDescendants()) do track(d) end
		table.insert(conns, Workspace.DescendantAdded:Connect(track))
		table.insert(conns, Workspace.DescendantRemoving:Connect(function(d) beams[d], originals[d] = nil, nil end))
		table.insert(conns, RunService.RenderStepped:Connect(step))
	end
	function Lines.Disable()
		if not Lines.enabled then return end
		Lines.enabled = false
		for _, c in ipairs(conns) do c:Disconnect() end
		table.clear(conns)
		for beam, old in pairs(originals) do pcall(function() beam.Transparency = old end) end
		table.clear(originals); table.clear(beams); table.clear(pool)
		if folder then folder:Destroy(); folder = nil end
	end
end
 
-- 7. Прицел и разблокировка FPS (бонус) ----------------------------------
local saveC = type(cfg.cross) == "table" and cfg.cross or {}
local function num(v, default, lo, hi) return math.clamp(tonumber(v) or default, lo, hi) end
local CrossCfg = {
	style = tostring(saveC.style or "cross"), size = num(saveC.size, 7, 2, 30), gap = num(saveC.gap, 8, 0, 30),
	thick = num(saveC.thick, 2, 1, 8), spin = num(saveC.spin, 60, 0, 360), hue = num(saveC.hue, 50, 0, 360),
	gradient = saveC.gradient ~= false, hideGame = saveC.hideGame ~= false,
}
local Cross = { enabled = false }
do
	local screen, conn
	local hidden, iconBefore = {}, true
	local GuiService = game:GetService("GuiService")
 
	local function restoreGame()
		for obj in pairs(hidden) do pcall(function() obj.Visible = true end) end
		table.clear(hidden)
		UserInputService.MouseIconEnabled = iconBefore
	end
	-- прицел игры: по имени или маленький элемент ровно в центре экрана
	local function findGameCross()
		local cam = Workspace.CurrentCamera
		if not cam then return end
		local center = cam.ViewportSize / 2
		local inset = GuiService:GetGuiInset()
		for _, obj in ipairs(PlayerGui:GetDescendants()) do
			local sg = obj:IsA("GuiObject") and obj:FindFirstAncestorOfClass("ScreenGui")
			if sg and sg.Enabled and obj.Visible and sg ~= gui and string.sub(sg.Name, 1, 4) ~= "VFX_" then
				local name = string.lower(obj.Name)
				local named = name:find("crosshair") or name:find("reticle") or name:find("cursor")
				local size = obj.AbsoluteSize
				local mid = obj.AbsolutePosition + size / 2
				if not sg.IgnoreGuiInset then mid += inset end
				local centered = size.X > 0 and size.X <= 48 and size.Y <= 48 and (mid - center).Magnitude <= 6
				if named or centered then hidden[obj] = true end
			end
		end
	end
 
	function Cross.Build()
		if screen then screen:Destroy(); screen = nil end
		if not Cross.enabled then return end
		screen = new("ScreenGui", { Name = "VFX_Crosshair", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000, Parent = PlayerGui })
		local holder = new("Frame", { Name = "Holder", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Parent = screen })
		local parts = {}
		local C = CrossCfg
		local function bar(x, y, w, h, round)
			local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BorderSizePixel = 0, Parent = holder })
			if round then new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = f }) end
			table.insert(parts, { f, "BackgroundColor3" })
		end
		if C.style == "cross" or C.style == "both" then
			local d = C.gap + C.size / 2
			bar(0, -d, C.thick, C.size); bar(0, d, C.thick, C.size); bar(-d, 0, C.size, C.thick); bar(d, 0, C.size, C.thick)
		end
		if C.style == "dot" or C.style == "both" then bar(0, 0, C.thick * 2, C.thick * 2, true) end
		if C.style == "circle" then
			local r = C.gap + C.size
			local ring = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(r * 2, r * 2), BackgroundTransparency = 1, Parent = holder })
			new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = ring })
			local stroke = new("UIStroke", { Thickness = C.thick, Parent = ring })
			table.insert(parts, { stroke, "Color" })
			bar(0, 0, C.thick * 2, C.thick * 2, true)
		end
		local angle = 0
		if conn then conn:Disconnect() end
		conn = RunService.RenderStepped:Connect(function(dt)
			local m = UserInputService:GetMouseLocation()
			holder.Position = UDim2.fromOffset(m.X, m.Y)
			angle = (angle + C.spin * dt) % 360
			holder.Rotation = angle
			for i, item in ipairs(parts) do
				item[1][item[2]] = C.gradient and grad(os.clock() * 0.3 + i / 4) or Color3.fromHSV(C.hue / 360, 0.9, 1)
			end
			if C.hideGame then
				UserInputService.MouseIconEnabled = false
				for obj in pairs(hidden) do obj.Visible = false end
			end
		end)
	end
 
	local scanning = 0
	function Cross.Enable()
		if Cross.enabled then return end
		Cross.enabled = true
		iconBefore = UserInputService.MouseIconEnabled
		Cross.Build()
		scanning += 1
		local my = scanning
		task.spawn(function()
			while my == scanning and Cross.enabled do
				if CrossCfg.hideGame then pcall(findGameCross) end
				task.wait(1)
			end
		end)
	end
	function Cross.Disable()
		if not Cross.enabled then return end
		Cross.enabled = false
		scanning += 1
		if conn then conn:Disconnect(); conn = nil end
		Cross.Build()
		restoreGame()
	end
	function Cross.Changed()
		if not CrossCfg.hideGame and Cross.enabled then restoreGame() end
		Cross.Build()
		touch()
	end
end
 
local Unlock = { enabled = false }
function Unlock.Enable()
	if not setfpscap then warn("[Neon] setfpscap не поддерживается") return end
	Unlock.enabled = true; setfpscap(999)
end
function Unlock.Disable()
	if not Unlock.enabled then return end
	Unlock.enabled = false; setfpscap(60)
end
 
local function addToggle(id, parent, order, title, desc, module)
	local feature = { id = id, title = title, desc = desc, module = module }
	table.insert(Features, feature)
	createToggleCard(parent, order, feature)
end
 
-- 8. Вкладка «Линии» ------------------------------------------------------
local tab = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "ЛИНИИ", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = 4, Parent = tabBar })
corner(tab, 6)
local page = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = page })
tabButtons.Lines, tabPages.Lines = tab, page
tab.Activated:Connect(function() switchTab("Lines") end)
 
addToggle("Lines", page, 1, "Кастомная линия", "Скины линии захвата", Lines)
local skinUI = createPresetGrid(page, 2, skinOrder, skinMap, 5, 26, function() return Lines.style end, function(name)
	Lines.style = name
	touch()
	if not Lines.enabled then toggles.Lines.Set(true) end
end)
local function button(order, text, onClick)
	local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, LayoutOrder = order, Parent = page })
	corner(b, 8)
	b.Activated:Connect(function() onClick(b) end)
end
button(3, "Предпросмотр: выкл", function(b)
	Lines.preview = not Lines.preview
	b.Text = Lines.preview and "Предпросмотр: ВКЛ" or "Предпросмотр: выкл"
	if Lines.preview and not Lines.enabled then toggles.Lines.Set(true) end
end)
 
local row = new("Frame", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, LayoutOrder = 4, Parent = page })
new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = row })
local swatches, selected, sliders = {}, 1, {}
local function paintSwatches()
	for i, b in ipairs(swatches) do
		b.BackgroundColor3 = Lines.colors[i]
		b.BackgroundTransparency = i <= Lines.count and 0 or 0.7
		b.Text = i == selected and "●" or tostring(i)
	end
end
local function syncSliders()
	local h, sat, v = Lines.colors[selected]:ToHSV()
	sliders.h.Set(math.floor(h * 360 + 0.5)); sliders.s.Set(math.floor(sat * 100 + 0.5)); sliders.v.Set(math.floor(v * 100 + 0.5))
end
for i = 1, 8 do
	local b = new("TextButton", { Size = UDim2.new(1 / 8, -6, 1, 0), AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, TextStrokeTransparency = 0, LayoutOrder = i, Parent = row })
	b:SetAttribute("NoTheme", true)
	corner(b, 8)
	swatches[i] = b
	b.Activated:Connect(function() selected = i; paintSwatches(); syncSliders() end)
end
local countSlider = createSlider(page, 5, "Цветов в градиенте", 1, 8, 1, Lines.count, "", function(v) Lines.count = v; paintSwatches(); touch() end)
local function setHSV(index, value)
	local hsv = { Lines.colors[selected]:ToHSV() }
	hsv[index] = value
	Lines.colors[selected] = Color3.fromHSV(hsv[1], hsv[2], hsv[3])
	paintSwatches(); touch()
end
local h0, s0, v0 = Lines.colors[1]:ToHSV()
sliders.h = createSlider(page, 6, "Оттенок выбранного цвета", 0, 360, 1, math.floor(h0 * 360 + 0.5), "°", function(v) setHSV(1, v / 360) end)
sliders.s = createSlider(page, 7, "Насыщенность", 0, 100, 1, math.floor(s0 * 100 + 0.5), "%", function(v) setHSV(2, v / 100) end)
sliders.v = createSlider(page, 8, "Яркость", 0, 100, 1, math.floor(v0 * 100 + 0.5), "%", function(v) setHSV(3, v / 100) end)
local thickSlider = createSlider(page, 9, "Толщина линии", 40, 250, 10, Lines.thick, "%", function(v) Lines.thick = v; touch() end)
 
local gradients = {
	{ "Радуга", { "FF3C3C", "FF9A1E", "FFE61E", "3CE65A", "1EC8FF", "3C64FF", "A046FF", "FF46C8" } },
	{ "Огонь", { "FF1E1E", "FF781E", "FFD21E", "FF501E" } },
	{ "Лёд", { "FFFFFF", "96E6FF", "3CA0FF", "96E6FF" } },
	{ "Космос", { "14003C", "8246FF", "FF50C8", "3CE6FF" } },
}
for i, g in ipairs(gradients) do
	button(9 + i, "Градиент: " .. g[1], function()
		Lines.count = #g[2]
		for n, hex in ipairs(g[2]) do Lines.colors[n] = Color3.fromHex(hex) end
		countSlider.Set(Lines.count); paintSwatches(); syncSliders(); touch()
	end)
end
paintSwatches()
 
addToggle("Unlock", miscLeft, 5, "Разблокировать FPS", "Снимает лимит 60 кадров", Unlock)
 
local crossRefresh = {}
-- 9. Вкладка «Прицел» -----------------------------------------------------
do
	local tabC = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "ПРИЦЕЛ", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = 4, Parent = tabBar })
	corner(tabC, 6)
	local pageC = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pageC })
	tabButtons.Cross, tabPages.Cross = tabC, pageC
	tabC.Activated:Connect(function() switchTab("Cross") end)
 
	addToggle("Cross", pageC, 1, "Свой прицел", "Заменяет прицел игры", Cross)
	local styleMap = { cross = { Label = "Крест" }, dot = { Label = "Точка" }, circle = { Label = "Круг" }, both = { Label = "Крест + точка" } }
	local crossUI = createPresetGrid(pageC, 2, { "cross", "dot", "circle", "both" }, styleMap, 4, 28, function() return CrossCfg.style end, function(name)
		CrossCfg.style = name
		Cross.Changed()
		if not Cross.enabled then toggles.Cross.Set(true) end
	end)
	local sliderList = {
		{ "Длина / радиус", "size", 2, 30, 1 }, { "Отступ от центра", "gap", 0, 30, 1 }, { "Толщина", "thick", 1, 8, 1 },
		{ "Скорость вращения", "spin", 0, 360, 10 }, { "Свой цвет (оттенок)", "hue", 0, 360, 5 },
	}
	for i, d in ipairs(sliderList) do
		local slider = createSlider(pageC, 2 + i, d[1], d[3], d[4], d[5], CrossCfg[d[2]], "", function(v) CrossCfg[d[2]] = v; Cross.Changed() end)
		table.insert(crossRefresh, function() slider.Set(CrossCfg[d[2]]) end)
	end
	local function switchButton(order, title, key)
		local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, LayoutOrder = order, Parent = pageC })
		corner(b, 8)
		local function show() b.Text = title .. (CrossCfg[key] and ": ВКЛ" or ": выкл") end
		b.Activated:Connect(function() CrossCfg[key] = not CrossCfg[key]; show(); Cross.Changed() end)
		show()
		table.insert(crossRefresh, show)
	end
	switchButton(10, "Цвета из градиента линий", "gradient")
	switchButton(11, "Прятать прицел игры", "hideGame")
	table.insert(crossRefresh, crossUI.Refresh)
end
 
-- 10. Оптимизация: прячем игрушки, которые не видно ------------------------
do
	local TOY_DIST = 250
	local hiddenToys, conn = {}, nil
	local function show(model)
		for part in pairs(hiddenToys[model] or {}) do
			pcall(function() part.LocalTransparencyModifier = 0 end)
		end
		hiddenToys[model] = nil
	end
	local function hide(model)
		if hiddenToys[model] then return end
		local parts = {}
		for _, d in ipairs(model:GetDescendants()) do
			if d:IsA("BasePart") then
				parts[d] = true
				d.LocalTransparencyModifier = 1
			end
		end
		hiddenToys[model] = parts
	end
	local function visible(model)
		local cam = Workspace.CurrentCamera
		local pos = model:GetPivot().Position
		local from = cam.CFrame.Position
		local dist = (pos - from).Magnitude
		if dist < 40 then return true end
		if dist > TOY_DIST then return false end
		local point = cam:WorldToViewportPoint(pos)
		local view = cam.ViewportSize
		if point.Z < 0 or point.X < -150 or point.Y < -150 or point.X > view.X + 150 or point.Y > view.Y + 150 then return false end
		-- за непрозрачной стеной
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { model, LocalPlayer.Character, cam }
		local hit = Workspace:Raycast(from, pos - from, params)
		return not (hit and hit.Instance.Transparency < 0.1 and hit.Instance.Size.Magnitude > 12)
	end
 
	local list, index, acc, lastScan = {}, 1, 0, 0
	local function step(dt)
		acc += dt
		if acc < 0.1 then return end
		acc = 0
		if index > #list then index = 1 end
		if os.clock() - lastScan > 3 then
			lastScan = os.clock()
			list, index = {}, 1
			for _, folder in ipairs(Workspace:GetDescendants()) do
				if string.sub(folder.Name, -13) == "SpawnedInToys" then
					for _, model in ipairs(folder:GetChildren()) do
						if model:IsA("Model") then table.insert(list, model) end
					end
				end
			end
			for model in pairs(hiddenToys) do if not model.Parent then show(model) end end
		end
		for _ = 1, 30 do
			local model = list[index]
			index += 1
			if not model then break end
			if model.Parent then
				if visible(model) then show(model) else hide(model) end
			end
		end
	end
 
	local baseEnable, baseDisable = Optimize.Enable, Optimize.Disable
	function Optimize.Enable()
		baseEnable()
		if not conn then list, index, lastScan = {}, 1, 0; conn = RunService.Heartbeat:Connect(step) end
	end
	function Optimize.Disable()
		if conn then conn:Disconnect(); conn = nil end
		for model in pairs(hiddenToys) do show(model) end
		baseDisable()
	end
end
 
-- 11. Конфиги: сохранить, загрузить, удалить, автозагрузка -----------------
do
	local DIR, AUTO = "neon_configs", "neon_configs/_autoload.txt"
	local supported = writefile and readfile and isfile and listfiles and makefolder and isfolder
	if supported then pcall(function() if not isfolder(DIR) then makefolder(DIR) end end) end
 
	local tabK = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "КОНФИГИ", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = 4, Parent = tabBar })
	corner(tabK, 6)
	local pageK = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = pageK })
	tabButtons.Configs, tabPages.Configs = tabK, pageK
	tabK.Activated:Connect(function() switchTab("Configs") end)
 
	local box = new("TextBox", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = M.Surface, Text = "", PlaceholderText = "Имя конфига...", ClearTextOnFocus = false, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, LayoutOrder = 1, Parent = pageK })
	corner(box, 8)
	local function button(order, text, onClick)
		local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = text, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, LayoutOrder = order, Parent = pageK })
		corner(b, 8)
		b.Activated:Connect(onClick)
		return b
	end
	local status = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = supported and "" or "Executor не поддерживает файлы", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = 6, Parent = pageK })
	local listFrame = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 7, Parent = pageK })
	new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = listFrame })
 
	local function cleanName()
		local name = box.Text:gsub('[/\\:%*%?"<>|%.]', ""):match("^%s*(.-)%s*$")
		if name == "" or name == "_autoload" then status.Text = "Введи имя конфига"; return nil end
		return name
	end
	local function path(name) return DIR .. "/" .. name .. ".json" end
	local function autoName() return isfile(AUTO) and readfile(AUTO) or "" end
 
	local function refreshList()
		if not supported then return end
		for _, child in ipairs(listFrame:GetChildren()) do if child:IsA("TextButton") then child:Destroy() end end
		for _, file in ipairs(listfiles(DIR)) do
			local name = file:match("([^/\\]+)%.json$")
			if name then
				local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = M.Surface, AutoButtonColor = false, Text = name .. (autoName() == name and "  (авто)" or ""), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = M.Text, Parent = listFrame })
				corner(b, 6)
				b.Activated:Connect(function() box.Text = name; status.Text = "Выбран: " .. name end)
			end
		end
	end
 
	local function save()
		local name = cleanName()
		if not name then return end
		local hex = {}
		for i = 1, 8 do hex[i] = Lines.colors[i]:ToHex() end
		writefile(path(name), Http:JSONEncode({ base = collectSettings(), addon = { boardDist = boardDist, holeStyle = Holes.style, holeKey = holeKey.Name,
			style = Lines.style, count = Lines.count, thick = Lines.thick, colors = hex, cross = CrossCfg } }))
		status.Text = "Сохранено: " .. name
		refreshList()
	end
 
	local function load(name)
		if not isfile(path(name)) then status.Text = "Нет такого конфига"; return end
		local data = Http:JSONDecode(readfile(path(name)))
		local a = data.addon or {}
		boardDist = math.clamp(tonumber(a.boardDist) or boardDist, 30, 500); distSlider.Set(boardDist)
		Holes.style = math.clamp(tonumber(a.holeStyle) or Holes.style, 1, 28); holeUI.Refresh()
		pcall(function() holeKey = Enum.KeyCode[a.holeKey]; bindBtn.Text = "Бинд дыры: " .. holeKey.Name end)
		if skinMap[a.style] then Lines.style = a.style; skinUI.Refresh() end
		Lines.count = math.clamp(tonumber(a.count) or Lines.count, 1, 8); countSlider.Set(Lines.count)
		Lines.thick = math.clamp(tonumber(a.thick) or Lines.thick, 40, 250); thickSlider.Set(Lines.thick)
		for i = 1, 8 do pcall(function() Lines.colors[i] = Color3.fromHex(a.colors[i]) end) end
		paintSwatches(); syncSliders()
		if type(a.cross) == "table" then
			for k, v in pairs(a.cross) do if type(v) == type(CrossCfg[k]) then CrossCfg[k] = v end end
			for _, fn in ipairs(crossRefresh) do fn() end
			Cross.Changed()
		end
		if type(data.base) == "table" then applySettings(data.base) end
		touch()
		status.Text = "Загружено: " .. name
	end
 
	local function guard(fn)
		return function()
			if not supported then return end
			local ok, err = pcall(fn)
			if not ok then status.Text = "Ошибка, смотри F9"; warn(err) end
		end
	end
	button(2, "Сохранить", guard(save))
	button(3, "Загрузить", guard(function() local n = cleanName(); if n then load(n) end end))
	button(4, "Удалить", guard(function()
		local n = cleanName()
		if not n or not delfile or not isfile(path(n)) then return end
		if autoName() == n then writefile(AUTO, "") end
		delfile(path(n)); status.Text = "Удалён: " .. n; refreshList()
	end))
	button(5, "Автозагрузка: вкл / выкл для выбранного", guard(function()
		local n = cleanName()
		if not n or not isfile(path(n)) then status.Text = "Сначала сохрани конфиг"; return end
		local off = autoName() == n
		writefile(AUTO, off and "" or n)
		status.Text = off and "Автозагрузка выключена" or ("Автозагрузка: " .. n)
		refreshList()
	end))
 
	pcall(refreshList)
	task.delay(1, guard(function()
		local n = autoName()
		if n ~= "" then box.Text = n; load(n) end
	end))
end
 
-- сохранение в файл (Velocity: writefile)
local saveToken = 0
touch = function()
	saveToken += 1
	local my = saveToken
	task.delay(1, function()
		if my ~= saveToken or not writefile then return end
		local hex = {}
		for i = 1, 8 do hex[i] = Lines.colors[i]:ToHex() end
		pcall(writefile, FILE, Http:JSONEncode({ boardDist = boardDist, holeStyle = Holes.style, holeKey = holeKey.Name,
			style = Lines.style, count = Lines.count, thick = Lines.thick, colors = hex, cross = CrossCfg }))
	end)
end
 
gui.Destroying:Connect(function() lodConn:Disconnect(); bindConn:Disconnect() end)
 
end)()
 
----------------------------------------------------------------------
-- ИНТЕРФЕЙС Neon Hub (компактный тёмный хаб)
-- Заменяет прежний блок "ИНТЕРФЕЙС в стиле Hub" в самом конце скрипта
----------------------------------------------------------------------
;(function()
local Http = game:GetService("HttpService")
local FILE, saved = "neon_window.json", {}
pcall(function() if isfile and isfile(FILE) then saved = Http:JSONDecode(readfile(FILE)) end end)

local HEAD = 52
local LINE = Color3.fromRGB(48, 48, 54)
local ROW = Color3.fromRGB(58, 58, 64)

local function viewport() return Workspace.CurrentCamera.ViewportSize end
local width = math.clamp(tonumber(saved.w2) or 580, 500, 1100)
local height = math.clamp(tonumber(saved.h2) or 500, 300, 800)
local minimized, maximized, restore = false, false, nil

window.Size = UDim2.fromOffset(width, height)
baseScale = math.min(1, viewport().X * 0.94 / width, viewport().Y * 0.9 / height)
scale.Scale = baseScale
local function center()
	window.Position = UDim2.new(0.5, -window.Size.X.Offset * baseScale / 2, 0.5, -window.Size.Y.Offset * baseScale / 2)
end
center()

local windowCorner = window:FindFirstChildOfClass("UICorner")
if windowCorner then windowCorner.CornerRadius = UDim.new(0, 18) end
local stroke = window:FindFirstChildOfClass("UIStroke")
if stroke then stroke.Color, stroke.Thickness = LINE, 1 end
tabBar.BackgroundColor3 = M.Background
-- убираем вертикальную черту между меню и контентом
for _, child in ipairs(window:GetChildren()) do
	if child:IsA("Frame") and child.Size.X.Offset == 1 then child.Visible = false end
end

-- вкладка Welcome
local welcomePage
do
	local b = new("TextButton", { BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Welcome", Font = Enum.Font.GothamBold, TextColor3 = M.TextMuted, Parent = tabBar })
	corner(b, 10)
	welcomePage = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = welcomePage })
	tabButtons.Welcome, tabPages.Welcome = b, welcomePage
	b.Activated:Connect(function() switchTab("Welcome") end)
end

-- отдельные вкладки для самого важного
for _, id in ipairs({ "Boards", "Chams", "Holes", "Pets", "Binds" }) do
	local b = new("TextButton", { BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = id, Font = Enum.Font.GothamBold, TextColor3 = M.TextMuted, Parent = tabBar })
	corner(b, 10)
	local p = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 2, Parent = body })
	new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = p })
	tabButtons[id], tabPages[id] = b, p
	b.Activated:Connect(function() switchTab(id) end)
end

-- рисованные значки (шрифт Roblox не знает многие символы)
local function box(parent, x, y, w, h, fill, round, rot)
	local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Rotation = rot or 0,
		BackgroundColor3 = M.TextMuted, BackgroundTransparency = fill and 0 or 1, BorderSizePixel = 0, Parent = parent })
	if round then corner(f, round) end
	if not fill then new("UIStroke", { Color = M.TextMuted, Thickness = 1.3, Parent = f }) end
	return f
end
local ICONS = {
	Pets = function(h) box(h, 8, 11, 9, 7, true, 4); for _, p in ipairs({ { 2, 6 }, { 6, 2 }, { 11, 2 }, { 15, 6 } }) do box(h, p[1], p[2], 3, 4, true, 2) end end,
	Binds = function(h) box(h, 8, 8, 16, 11, false, 3); for x = 4, 12, 4 do box(h, x, 6, 2, 2, true) end; box(h, 8, 11, 8, 2, true) end,
	Boards = function(h) for i = 0, 2 do box(h, 8, 3 + i * 5, 15, 3, false, 1) end end,
	Chams = function(h) box(h, 8, 4, 7, 7, false, 4); box(h, 8, 13, 12, 6, false, 3) end,
	Holes = function(h) box(h, 8, 8, 7, 7, true, 4); box(h, 8, 8, 17, 6, false, 3, -20) end,
	Welcome = function(h) box(h, 8, 5, 7, 7, false, 4); box(h, 8, 13, 13, 5, false, 3) end,
	Visual = function(h) box(h, 8, 8, 14, 9, false, 6); box(h, 8, 8, 4, 4, true, 2) end,
	World = function(h) box(h, 8, 8, 14, 14, false, 7); box(h, 8, 8, 6, 14, false, 4) end,
	Atmo = function(h) box(h, 8, 8, 7, 7, false, 4); for _, p in ipairs({ { 8, 1 }, { 8, 15 }, { 1, 8 }, { 15, 8 } }) do box(h, p[1], p[2], 2, 2, true, 1) end end,
	Misc = function(h) for _, p in ipairs({ { 4, 4 }, { 12, 4 }, { 4, 12 }, { 12, 12 } }) do box(h, p[1], p[2], 6, 6, false, 2) end end,
	Lines = function(h) box(h, 8, 8, 16, 1, true, 1, -35); box(h, 2, 12, 4, 4, true, 2); box(h, 14, 4, 4, 4, true, 2) end,
	Cross = function(h) box(h, 8, 8, 11, 11, false, 6); box(h, 8, 8, 1, 16, true); box(h, 8, 8, 16, 1, true) end,
	Configs = function(h) box(h, 8, 9, 14, 11, false, 3); box(h, 5, 3, 7, 2, true, 1) end,
	Settings = function(h) for i, x in ipairs({ 11, 5, 9 }) do local y = i * 5 - 2; box(h, 8, y, 15, 1, true); box(h, x, y, 4, 4, true, 2) end end,
}
local NAMES = { Pets = "Питомцы и шапки", Binds = "Бинды", Boards = "Доски", Chams = "Чамсы", Holes = "Чёрные дыры", Welcome = "Welcome", Visual = "Эффекты", World = "Мир и шейдеры", Atmo = "Атмосфера", Misc = "Разное", Lines = "Линии", Cross = "Прицел", Configs = "Конфиги", Settings = "Настройки" }
local ORDER = { Welcome = 0, Boards = 1, Chams = 2, Visual = 3, Pets = 4, Holes = 5, Lines = 6, Cross = 7, World = 8, Atmo = 9, Binds = 10, Misc = 11, Configs = 12 }
for id, b in pairs(tabButtons) do
	b.Text = NAMES[id] or b.Text
	b.LayoutOrder = ORDER[id] or 9
	b.Size, b.TextSize, b.Font = UDim2.new(1, 0, 0, 32), 13, Enum.Font.GothamMedium
	b.TextXAlignment = Enum.TextXAlignment.Left
	local c = b:FindFirstChildOfClass("UICorner")
	if c then c.CornerRadius = UDim.new(0, 10) end
	new("UIPadding", { PaddingLeft = UDim.new(0, 38), Parent = b })
	local holder = new("Frame", { Position = UDim2.new(0, -28, 0.5, -8), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Parent = b })
	if ICONS[id] then ICONS[id](holder) end
end

-- шапка ----------------------------------------------------------------
keyBadge.Visible = false
for _, child in ipairs(topBar:GetChildren()) do
	if child:IsA("TextLabel") or child:IsA("Frame") then child.Visible = false end
end
new("Frame", { Position = UDim2.new(0, -14, 1, -1), Size = UDim2.new(1, 26, 0, 1), BackgroundColor3 = LINE, BorderSizePixel = 0, Parent = topBar })
local moon = new("Frame", { Position = UDim2.fromOffset(4, 16), Size = UDim2.fromOffset(20, 20), BackgroundColor3 = M.Text, BorderSizePixel = 0, Parent = topBar })
corner(moon, 10)
corner(new("Frame", { Position = UDim2.fromOffset(7, -3), Size = UDim2.fromOffset(17, 17), BackgroundColor3 = M.HeaderBg, BorderSizePixel = 0, Parent = moon }), 9)
new("TextLabel", { Position = UDim2.fromOffset(36, 9), Size = UDim2.fromOffset(90, 18), BackgroundTransparency = 1, Text = "Neon Hub", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = topBar })
new("TextLabel", { Position = UDim2.fromOffset(36, 28), Size = UDim2.fromOffset(90, 14), BackgroundTransparency = 1, Text = "v1.0 • Release", Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = M.TextMuted, TextXAlignment = Enum.TextXAlignment.Left, Parent = topBar })
-- анимация чёрной дыры на весь экран (кнопка v1.0 и луна в шапке)
local introPlaying = false
local function playIntro()
	if introPlaying then return end
	introPlaying = true
	local TextService = game:GetService("TextService")
	local screen = new("ScreenGui", { Name = "VFX_Intro", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1001, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = PlayerGui })
	-- клик по экрану пропускает анимацию
	local back = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(1, 1, 6), BackgroundTransparency = 1, AutoButtonColor = false, Text = "", Modal = true, ClipsDescendants = true, Parent = screen })
	local vp = viewport()
	local unit = math.min(vp.X, vp.Y)
	local rng = Random.new()
	local cx, cy, R = vp.X / 2, vp.Y * 0.42, unit * 0.115

	local function round(w, h, color, z)
		local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(cx, cy), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = z, Parent = back })
		new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = f })
		return f
	end
	local function smooth(x) x = math.clamp(x, 0, 1); return x * x * (3 - 2 * x) end
	local function outBack(x) x = math.clamp(x, 0, 1) - 1; return 1 + 2.7 * x * x * x + 1.7 * x * x end

	-- туманности из мягких кругов
	local soft = {} -- { кадр, x, y, диаметр, непрозрачность, фаза }
	local function glowBlob(x, y, d, color, strength, z, layers)
		for i = 1, layers do
			local k = i / layers
			table.insert(soft, { round(0, 0, color, z), x, y, d * k, strength, x * 0.01 })
		end
	end
	glowBlob(vp.X * 0.18, vp.Y * 0.25, unit * 0.9, Color3.fromRGB(50, 30, 150), 0.016, 1, 7)
	glowBlob(vp.X * 0.84, vp.Y * 0.7, unit * 1.0, Color3.fromRGB(130, 30, 130), 0.014, 1, 7)
	glowBlob(cx, cy, R * 8, Color3.fromRGB(100, 40, 230), 0.022, 2, 12)
	glowBlob(cx, cy, R * 3.6, Color3.fromRGB(255, 140, 90), 0.03, 2, 8)

	local stars = {}
	for i = 1, 220 do
		local size = i <= 14 and 4 or rng:NextInteger(1, 2)
		local x, y = rng:NextNumber() * vp.X, rng:NextNumber() * vp.Y
		stars[i] = { f = round(size, size, Color3.fromRGB(210, 220, 255):Lerp(Color3.fromRGB(255, 220, 190), rng:NextNumber()), 1), x = x, y = y, base = rng:NextNumber(0.35, 1), phase = rng:NextNumber(0, 6.28), depth = size * 0.012 }
	end
	local comets = {}
	for i = 1, 3 do
		local f = round(unit * 0.16, 2, Color3.new(1, 1, 1), 2)
		new("UIGradient", { Transparency = NumberSequence.new(1, 0), Parent = f })
		f.Rotation = 24
		comets[i] = { f = f, start = 0.8 + i * 1.5, x = rng:NextNumber(0.05, 0.75) * vp.X, y = rng:NextNumber(0.03, 0.3) * vp.Y }
	end

	-- диск и линзированное кольцо
	local white, orange, violet = Color3.fromRGB(255, 248, 235), Color3.fromRGB(255, 155, 80), Color3.fromRGB(130, 55, 255)
	local function heat(q) return q < 0.35 and white:Lerp(orange, q / 0.35) or orange:Lerp(violet, (q - 0.35) / 0.65) end
	local disk, halo = {}, {}
	for i = 1, 600 do
		local q = rng:NextNumber() ^ 1.5
		disk[i] = { f = round(2, 2, heat(q), 3), q = q, r = 1.25 + q * 2.5, a = rng:NextNumber(0, math.pi * 2), len = rng:NextNumber(0.1, 0.3), thick = rng:NextNumber(1, 3.2), lift = rng:NextNumber(-0.025, 0.025) }
	end
	for i = 1, 240 do
		local q = rng:NextNumber() ^ 1.8
		halo[i] = { f = round(2, 2, heat(q * 0.75), 4), q = q, r = 1.1 + q * 0.55, a = rng:NextNumber(0, math.pi * 2), len = rng:NextNumber(0.12, 0.32), thick = rng:NextNumber(1, 2.6) }
	end

	local hole = round(0, 0, Color3.new(0, 0, 0), 6)
	local function ring(z, color, thickness)
		local f = round(0, 0, color, z)
		local s = new("UIStroke", { Color = color, Thickness = thickness, Transparency = 1, Parent = f })
		return f, s
	end
	local photon, photonStroke = ring(7, Color3.fromRGB(255, 236, 215), 3)
	local aura, auraStroke = ring(7, Color3.fromRGB(255, 160, 100), 9)
	local wave, waveStroke = ring(9, Color3.fromRGB(190, 150, 255), 3)

	-- надпись по буквам
	local letters = {}
	local big = math.floor(math.clamp(unit * 0.09, 24, 80))
	local text, spacing = "NEONKAA VISUAL", big * 0.16
	local widths, total = {}, -spacing
	for i = 1, #text do
		local ch = text:sub(i, i)
		widths[i] = ch == " " and big * 0.45 or TextService:GetTextSize(ch, big, Enum.Font.GothamBlack, Vector2.new(1000, 1000)).X
		total = total + widths[i] + spacing
	end
	local fit = math.min(1, vp.X * 0.9 / total)
	local x = cx - total * fit / 2
	local textY = vp.Y * 0.76
	for i = 1, #text do
		local w = widths[i] * fit
		local l = new("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x + w / 2, textY), Size = UDim2.fromOffset(w + 8, big + 12), BackgroundTransparency = 1, Text = text:sub(i, i), Font = Enum.Font.GothamBlack, TextSize = math.floor(big * fit), TextColor3 = Color3.new(1, 1, 1), TextTransparency = 1, ZIndex = 12, Parent = back })
		local glow = new("UIStroke", { Color = violet, Thickness = 3, Transparency = 1, Parent = l })
		letters[i] = { l = l, glow = glow, x = x + w / 2 }
		x = x + w + spacing * fit
	end
	local line = round(0, 2, Color3.fromRGB(200, 170, 255), 12)
	line.Position = UDim2.fromOffset(cx, textY + big * 0.7)
	new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }), Parent = line })
	local sub = new("TextLabel", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(vp.X, 30), BackgroundTransparency = 1, Text = "R   E   L   E   A   S   E", Font = Enum.Font.GothamMedium, TextSize = math.floor(math.max(big * 0.3, 12)), TextColor3 = Color3.fromRGB(215, 195, 255), TextTransparency = 1, ZIndex = 12, Parent = back })

	local t, skipAt, conn = 0, 7.2, nil
	local function finish()
		if conn then conn:Disconnect(); conn = nil end
		screen:Destroy()
		introPlaying = false
	end
	back.Activated:Connect(function() skipAt = math.min(skipAt, t) end)

	local tilt = math.rad(-11)
	local cosT, sinT = math.cos(tilt), math.sin(tilt)
	conn = RunService.RenderStepped:Connect(function(dt)
		t = t + math.min(dt, 0.05)
		local leave = smooth((t - skipAt) / 1)
		if leave >= 1 then finish() return end
		local out = 1 - leave
		local fade = smooth(t / 0.9) * out
		local grow = outBack((t - 0.2) / 1.9) * (1 - leave * leave)
		back.BackgroundTransparency = 1 - smooth(t / 0.7) * out

		for _, s in ipairs(soft) do
			local d = s[4] * (0.6 + 0.4 * smooth(t / 2.5)) * (1 + 0.04 * math.sin(t * 2 + s[6]))
			s[1].Position, s[1].Size = UDim2.fromOffset(s[2], s[3]), UDim2.fromOffset(d, d)
			s[1].BackgroundTransparency = 1 - s[5] * fade
		end
		for _, st in ipairs(stars) do
			local zoom = 1 + t * st.depth
			st.f.Position = UDim2.fromOffset(cx + (st.x - cx) * zoom, cy + (st.y - cy) * zoom)
			st.f.BackgroundTransparency = 1 - fade * st.base * (0.7 + 0.3 * math.sin(t * 2.5 + st.phase))
		end
		for _, c in ipairs(comets) do
			local k = (t - c.start) / 1.1
			local visible = k > 0 and k < 1
			c.f.Position = UDim2.fromOffset(c.x + k * unit * 0.5, c.y + k * unit * 0.22)
			c.f.BackgroundTransparency = visible and 1 - math.sin(k * math.pi) * fade or 1
		end

		for _, p in ipairs(disk) do
			local a = p.a + t * 3.6 / p.r ^ 1.4
			local ca, sa = math.cos(a), math.sin(a)
			local rad = p.r * R * grow
			local px, py = ca * rad, (sa * 0.2 + p.lift) * rad
			local dx, dy = -sa, ca * 0.2
			p.f.Position = UDim2.fromOffset(cx + px * cosT - py * sinT, cy + px * sinT + py * cosT)
			p.f.Size = UDim2.fromOffset(math.max(p.len * rad * math.sqrt(dx * dx + dy * dy), 2), p.thick)
			p.f.Rotation = math.deg(math.atan2(dy, dx) + tilt)
			p.f.ZIndex = sa > 0 and 8 or 3
			-- сторона, летящая к нам, ярче
			p.f.BackgroundTransparency = 1 - fade * math.clamp((1 - p.q * 0.65) * (0.72 - 0.35 * ca), 0, 1)
		end
		for _, p in ipairs(halo) do
			local a = p.a + t * 2.2 / p.r
			local ca, sa = math.cos(a), math.sin(a)
			local rad = p.r * R * grow
			local px, py = ca * rad, sa * rad * (sa < 0 and 1 or 0.82)
			p.f.Position = UDim2.fromOffset(cx + px * cosT - py * sinT, cy + px * sinT + py * cosT)
			p.f.Size = UDim2.fromOffset(math.max(p.len * rad, 2), p.thick)
			p.f.Rotation = math.deg(a + math.pi / 2 + tilt)
			p.f.BackgroundTransparency = 1 - fade * (1 - p.q * 0.7) * (sa < 0 and 0.95 or 0.45)
		end

		local d = 2 * R * grow
		hole.Size = UDim2.fromOffset(d, d)
		hole.BackgroundTransparency = 1 - fade
		local pulse = 1 + 0.012 * math.sin(t * 5)
		photon.Size = UDim2.fromOffset(d * 1.02 * pulse, d * 1.02 * pulse)
		aura.Size = UDim2.fromOffset(d * 1.09 * pulse, d * 1.09 * pulse)
		photonStroke.Transparency, auraStroke.Transparency = 1 - fade, 1 - fade * 0.3

		local w = math.clamp((t - 1.5) / 1.4, 0, 1)
		local wd = 2 * R + unit * 1.9 * (1 - (1 - w) ^ 3)
		wave.Size = UDim2.fromOffset(wd, wd * 0.62)
		waveStroke.Transparency = w > 0 and 1 - (1 - w) * 0.8 * out or 1

		for i, item in ipairs(letters) do
			local k = math.clamp((t - 1.7 - i * 0.075) / 0.8, 0, 1)
			local shine = math.max(math.sin(t * 2.6 - i * 0.42), 0) ^ 4
			item.l.Position = UDim2.fromOffset(item.x, textY + (1 - outBack(k)) * 45 - leave * 30)
			item.l.Rotation = (1 - k) * (i % 2 == 0 and 14 or -14)
			item.l.TextTransparency = 1 - smooth(k) * out
			item.l.TextColor3 = Color3.fromRGB(205, 180, 255):Lerp(Color3.new(1, 1, 1), 0.35 + shine * 0.65)
			item.glow.Transparency = 1 - smooth(k) * out * (0.3 + shine * 0.45)
		end
		local lk = smooth((t - 2.9) / 1)
		line.Size = UDim2.fromOffset(total * fit * lk, 2)
		line.BackgroundTransparency = 1 - lk * out
		sub.Position = UDim2.fromOffset(cx, textY + big * 1.15 + (1 - lk) * 14)
		sub.TextTransparency = 1 - smooth((t - 3.2) / 1) * out
	end)
	gui.Destroying:Connect(function() if screen.Parent then finish() end end)
end
local introBtn = new("TextButton", { Position = UDim2.fromOffset(134, 13), Size = UDim2.fromOffset(62, 26), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "", Parent = topBar })
corner(introBtn, 13)
local dot = new("Frame", { Position = UDim2.fromOffset(9, 8), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Parent = introBtn })
corner(dot, 5)
new("UIStroke", { Color = Color3.fromRGB(175, 120, 255), Thickness = 1.6, Parent = dot })
new("TextLabel", { Position = UDim2.fromOffset(23, 0), Size = UDim2.new(1, -28, 1, 0), BackgroundTransparency = 1, Text = "v1.0", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = M.Text, Parent = introBtn })
introBtn.Activated:Connect(playIntro)
local moonHit = new("TextButton", { Position = UDim2.fromOffset(0, 12), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, Text = "", ZIndex = 5, Parent = topBar })
moonHit.Activated:Connect(playIntro)

local function headButton(offset, text)
	return new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, offset, 0.5, 0), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, AutoButtonColor = false, Text = text, Font = Enum.Font.Gotham, TextSize = 16, TextColor3 = M.TextMuted, Parent = topBar })
end
closeBtn.Size, closeBtn.BackgroundTransparency, closeBtn.Text, closeBtn.TextSize, closeBtn.TextColor3 = UDim2.fromOffset(30, 30), 1, "×", 22, M.TextMuted
closeBtn.Font = Enum.Font.Gotham
local maxBtn = headButton(-36, "")
local minBtn = headButton(-72, "—")
for _, c in ipairs({ { 9, 9, 1, 1 }, { 21, 9, -1, 1 }, { 9, 21, 1, -1 }, { 21, 21, -1, -1 } }) do
	box(maxBtn, c[1] + c[3] * 2, c[2], 5, 1, true)
	box(maxBtn, c[1], c[2] + c[4] * 2, 1, 5, true)
end

local grip = new("TextButton", { AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), Size = UDim2.fromOffset(24, 24), BackgroundTransparency = 1, Text = "◢", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = M.SwitchOff, ZIndex = 20, Parent = window })
local function glideWindow(goal)
	TweenService:Create(window, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), goal):Play()
end
local function setMinimized(v)
	minimized = v
	body.Visible, tabBar.Visible, grip.Visible = not v, not v, not v
	glideWindow({ Size = UDim2.fromOffset(window.Size.X.Offset, v and HEAD or (maximized and math.floor(viewport().Y * 0.92 / baseScale) or height)) })
end
minBtn.Activated:Connect(function() setMinimized(not minimized) end)
maxBtn.Activated:Connect(function()
	if minimized then setMinimized(false) end
	maximized = not maximized
	if maximized then
		restore = window.Position
		local w, h = math.floor(viewport().X * 0.94 / baseScale), math.floor(viewport().Y * 0.92 / baseScale)
		glideWindow({ Size = UDim2.fromOffset(w, h), Position = UDim2.new(0.5, -w * baseScale / 2, 0.5, -h * baseScale / 2) })
	else
		glideWindow({ Size = UDim2.fromOffset(width, height), Position = restore })
	end
end)
grip.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	local start, startW, startH = input.Position, window.Size.X.Offset, window.Size.Y.Offset
	maximized = false
	local move, ended
	move = UserInputService.InputChanged:Connect(function(i)
		if i == input or i.UserInputType == Enum.UserInputType.MouseMovement then
			local d = (i.Position - start) / baseScale
			width, height = math.clamp(startW + d.X, 500, 1100), math.clamp(startH + d.Y, 300, 800)
			window.Size = UDim2.fromOffset(width, height)
		end
	end)
	ended = UserInputService.InputEnded:Connect(function(i)
		if i == input or i.UserInputType == Enum.UserInputType.MouseButton1 then
			move:Disconnect(); ended:Disconnect()
			if writefile then pcall(writefile, FILE, Http:JSONEncode({ w2 = width, h2 = height, menuKey = saved.menuKey })) end
		end
	end)
end)

local openBtn = new("TextButton", {
	Position = UDim2.new(0, 12, 0.35, 0),
	Size = UDim2.fromOffset(48, 48),
	BackgroundColor3 = M.Background,
	AutoButtonColor = false,
	Text = "N",
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = M.Text,
	Visible = false,
	Parent = gui,
})
-- полностью круглая кнопка
local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(1, 0)
openCorner.Parent = openBtn
local openStroke = Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(150, 160, 255)
openStroke.Thickness = 1.5
openStroke.Transparency = 0.4
openStroke.Parent = openBtn

-- перетаскивание
do
	local dragging = false
	local dragStart, startPos
	local dragConn, endConn
	openBtn.InputBegan:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
		dragging = true
		dragStart = input.Position
		startPos = openBtn.Position
		if dragConn then dragConn:Disconnect() end
		if endConn then endConn:Disconnect() end
		dragConn = UserInputService.InputChanged:Connect(function(i)
			if not dragging then return end
			if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
				local delta = i.Position - dragStart
				openBtn.Position = UDim2.new(
					startPos.X.Scale,
					startPos.X.Offset + delta.X,
					startPos.Y.Scale,
					startPos.Y.Offset + delta.Y
				)
			end
		end)
		endConn = UserInputService.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging = false
				if dragConn then dragConn:Disconnect(); dragConn = nil end
				if endConn then endConn:Disconnect(); endConn = nil end
			end
		end)
	end)
end

closeBtn.Activated:Connect(function() setMenuVisible(false) end)
openBtn.Activated:Connect(function() setMenuVisible(true) end)
window:GetPropertyChangedSignal("Visible"):Connect(function() openBtn.Visible = not window.Visible end)

-- секции ---------------------------------------------------------------
local function sorted(parent)
	local list = {}
	for _, c in ipairs(parent:GetChildren()) do if c:IsA("GuiObject") then table.insert(list, c) end end
	table.sort(list, function(a, b)
		if a.LayoutOrder ~= b.LayoutOrder then return a.LayoutOrder < b.LayoutOrder end
		return a.Position.X.Scale < b.Position.X.Scale
	end)
	return list
end
local function isSplit(f)
	if not f:IsA("Frame") or f.BackgroundTransparency < 1 or f:FindFirstChildOfClass("UIListLayout") or f:FindFirstChildOfClass("UIGridLayout") then return false end
	local kids = sorted(f)
	for _, c in ipairs(kids) do if not c:IsA("Frame") then return false end end
	return #kids > 0
end
local function collect(page)
	local items = {}
	for _, child in ipairs(sorted(page)) do
		if isSplit(child) then
			local columns = sorted(child)
			table.sort(columns, function(a, b) return a.Position.X.Scale < b.Position.X.Scale end)
			for _, column in ipairs(columns) do
				if column.BackgroundTransparency >= 1 then
					for _, item in ipairs(sorted(column)) do table.insert(items, item) end
				else table.insert(items, column) end
			end
		else table.insert(items, child) end
	end
	return items
end
local function has(item, key)
	local prefix = key:sub(-1) == ":" or key == "Бинд дыры"
	local list = item:GetDescendants()
	table.insert(list, item)
	for _, d in ipairs(list) do
		if (d:IsA("TextLabel") or d:IsA("TextButton")) and (d.Text == key or (prefix and d.Text:sub(1, #key) == key)) then return true end
	end
	return false
end

-- строка с тумблером: крупный заголовок, описание в две строки, большой переключатель
local function styleToggle(row)
	row.Size = UDim2.new(1, 0, 0, 66)
	row.BackgroundTransparency = 1
	local labels, switch, bind = {}, nil, nil
	for _, c in ipairs(row:GetChildren()) do
		if c:IsA("TextLabel") then table.insert(labels, c)
		elseif c:IsA("Frame") then switch = c
		elseif c:IsA("TextButton") then bind = c end
	end
	table.sort(labels, function(a, b) return a.Position.Y.Offset < b.Position.Y.Offset end)
	local title, desc = labels[1], labels[2]
	local pad = bind and 148 or 84
	if title then
		title.Position, title.Size = UDim2.fromOffset(10, 10), UDim2.new(1, -pad, 0, 18)
		title.TextSize = 14
	end
	if desc then
		desc.Position, desc.Size = UDim2.fromOffset(10, 31), UDim2.new(1, -pad, 0, 30)
		desc.TextSize, desc.TextWrapped = 12, true
		desc.TextYAlignment = Enum.TextYAlignment.Top
	end
	if switch then
		switch.Position = UDim2.new(1, -10, 0, 22)
		new("UIScale", { Scale = 1.2, Parent = switch })
	end
	if bind then bind.Position = UDim2.new(1, -66, 0, 22) end
end

local function flatten(item)
	item.AnchorPoint, item.Position = Vector2.zero, UDim2.new()
	item.Size = UDim2.new(1, 0, item.Size.Y.Scale, item.Size.Y.Offset)
	local toggleRow = item:IsA("TextButton") and item.Text == ""
	if toggleRow then
		styleToggle(item)
	elseif item:IsA("Frame") then
		item.BackgroundTransparency = 1
	end
	if toggleRow or item:IsA("Frame") then
		local edge = item:FindFirstChildOfClass("UIStroke")
		if edge then edge:Destroy() end
	end
end

local DROPDOWNS = { ["Магма"] = "Материал досок", ["Мечта"] = "Небо и погода", ["Neon"] = "Пресет шейдера", ["Звёзды"] = "Форма партиклов",
	["Вверх"] = "Движение", ["Диск"] = "Стиль дыры", ["ДНК"] = "Скин линии", ["Крест"] = "Вид прицела" }
local dropdowns = {}

local function dropdown(grid, content, order)
	local layout = grid:FindFirstChildOfClass("UIGridLayout")
	if not layout then return false end
	local options = sorted(grid)
	local title = options[1] and options[1]:IsA("TextButton") and DROPDOWNS[options[1].Text]
	if not title then return false end

	-- список открывается в один столбик
	layout.CellSize = #options > 8 and UDim2.new(0.5, -3, 0, 30) or UDim2.new(1, 0, 0, 30)
	grid.BackgroundColor3, grid.BackgroundTransparency = M.Background, 0

	local row = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, LayoutOrder = order, Parent = content })
	new("TextLabel", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -180, 1, 0), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
	local value = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(150, 34), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "", Parent = row })
	corner(value, 9)
	local text = new("TextLabel", { Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -40, 1, 0), BackgroundTransparency = 1, Text = "...", Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = M.Text, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, Parent = value })
	-- стрелки вверх/вниз
	box(value, 132, 13, 6, 1, true, 1, -45); box(value, 136, 13, 6, 1, true, 1, 45)
	box(value, 132, 21, 6, 1, true, 1, 45); box(value, 136, 21, 6, 1, true, 1, -45)

	grid.Visible = false
	local function show()
		local current = "..."
		for _, b in ipairs(options) do
			local c = b.BackgroundColor3
			if math.abs(c.R - M.Accent.R) + math.abs(c.G - M.Accent.G) + math.abs(c.B - M.Accent.B) < 0.05 then current = b.Text end
		end
		text.Text = current
	end
	value.Activated:Connect(function() grid.Visible = not grid.Visible; show() end)
	for _, b in ipairs(options) do b.Activated:Connect(function() grid.Visible = false; task.delay(0.2, show) end) end
	table.insert(dropdowns, show)
	show()
	return true
end

local function card(page, order, title)
	local frame = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = M.Surface, BorderSizePixel = 0, LayoutOrder = order, Parent = page })
	corner(frame, 16)
	new("UIStroke", { Color = LINE, Thickness = 1, Parent = frame })
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = frame })
	local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, Text = "", LayoutOrder = 1, Parent = frame })
	new("TextLabel", { Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -50, 1, 0), BackgroundTransparency = 1, Text = title, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = head })
	local arrow = new("TextLabel", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Text = "^", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = M.TextMuted, Parent = head })
	local content = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2, Parent = frame })
	new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = content })
	new("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8), Parent = content })
	local open, token = true, 0
	local info = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
	-- поиск может раскрыть свёрнутую карточку
	content:GetPropertyChangedSignal("Visible"):Connect(function()
		if not content.Visible or open then return end
		open, token = true, token + 1
		content.ClipsDescendants = false
		content.Size = UDim2.new(1, 0, 0, 0)
		content.AutomaticSize = Enum.AutomaticSize.Y
		arrow.Rotation = 0
	end)
	head.Activated:Connect(function()
		open = not open
		token = token + 1
		local my = token
		local from = content.Visible and content.AbsoluteSize.Y / scale.Scale or 0
		content.ClipsDescendants = true
		content.AutomaticSize = Enum.AutomaticSize.None
		content.Size = UDim2.new(1, 0, 0, from)
		content.Visible = true
		local layout = content:FindFirstChildOfClass("UIListLayout")
		local target = open and (layout.AbsoluteContentSize.Y / scale.Scale + 8) or 0
		TweenService:Create(arrow, info, { Rotation = open and 0 or 180 }):Play()
		TweenService:Create(content, info, { Size = UDim2.new(1, 0, 0, target) }):Play()
		task.delay(0.34, function()
			if my ~= token then return end
			content.Visible = open
			if open then
				content.ClipsDescendants = false
				content.Size = UDim2.new(1, 0, 0, 0)
				content.AutomaticSize = Enum.AutomaticSize.Y
			end
		end)
	end)
	return content
end

local function divider(content, order)
	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundTransparency = 1, LayoutOrder = order, Parent = content })
	new("Frame", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 0, 1), BackgroundColor3 = ROW, BorderSizePixel = 0, Parent = holder })
end

local LAYOUT = {
	Visual = { { "Доски", { "Текстура досок", "Магма" } }, { "Трейсеры", { "Трейсер углов" } }, { "Чамсы", { "Чамсы игроков", "Трейсы", "ЦЕЛЬ ДЛЯ ЧАМСОВ" } },
		{ "Чёрные дыры", { "Чёрные дыры", "Диск", "Бинд дыры" } }, { "Партиклы" } },
	World = { { "Погода и небо", { "Погода и небо", "Мечта", "Насыщенность цветов на карте" } }, { "Шейдеры" } },
	Atmo = { { "Время суток", { "Время суток", "Время" } }, { "Свечение и лучи", { "Блум", "Блум: сила", "Блум: размер", "Блум: порог", "Лучи солнца", "Лучи: сила", "Лучи: разброс" } }, { "Туман и земля" } },
	Misc = { { "Камера", { "Свой FOV", "Угол обзора (FOV)", "Зум на C" } }, { "Производительность" } },
	Lines = { { "Линия захвата", { "Кастомная линия", "ДНК", "Предпросмотр:", "Толщина линии" } }, { "Цвета градиента" } },
	Cross = { { "Прицел" } }, Configs = { { "Конфиги" } }, Settings = { { "Интерфейс" } },
}
for id, page in pairs(tabPages) do
	local items, used = collect(page), {}
	local old = page:GetChildren()
	for n, section in ipairs(LAYOUT[id] or {}) do
		local content = card(page, n + 1, section[1])
		local picked = {}
		if section[2] then
			for _, key in ipairs(section[2]) do
				for _, item in ipairs(items) do
					if not used[item] and has(item, key) then used[item] = true; table.insert(picked, item); break end
				end
			end
		else
			for _, item in ipairs(items) do if not used[item] then used[item] = true; table.insert(picked, item) end end
		end
		local shown = 0
		for i, item in ipairs(picked) do
			flatten(item)
			item.LayoutOrder, item.Parent = i * 10, content
			if item:IsA("TextLabel") and (item.Text == "ДВИЖЕНИЕ" or item.Text == "ПАРТИКЛЫ: ФОРМА") then item.Visible = false end
			local isDrop = dropdown(item, content, i * 10 - 1)
			if isDrop or item.Visible then
				if shown > 0 then divider(content, i * 10 - 5) end
				shown = shown + 1
			end
		end
	end
	-- пустые колонки от старой раскладки
	for _, child in ipairs(old) do
		if child:IsA("Frame") and child.Parent == page and isSplit(child) then child.Visible = false end
	end
end

-- бинд открытия и закрытия меню
do
	pcall(function() if saved.menuKey then Config.MenuKey = Enum.KeyCode[saved.menuKey] end end)
	local controls = card(tabPages.Misc, 1, "Управление меню")
	local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "Открыть / закрыть: " .. Config.MenuKey.Name, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = M.Text, Parent = controls })
	corner(b, 10)
	local waiting = false
	b.Activated:Connect(function() waiting = true; b.Text = "Нажми клавишу... (Esc: отмена)" end)
	local conn = UserInputService.InputBegan:Connect(function(input)
		if not waiting or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		waiting = false
		local key = input.KeyCode
		if key == Enum.KeyCode.Escape or key == Enum.KeyCode.Unknown or key == Config.Zoom.Key then key = Config.MenuKey end
		b.Text = "Открыть / закрыть: " .. key.Name
		-- с задержкой, чтобы это же нажатие не закрыло меню
		task.delay(0.1, function()
			Config.MenuKey, saved.menuKey = key, key.Name
			if writefile then pcall(writefile, FILE, Http:JSONEncode({ w2 = width, h2 = height, menuKey = key.Name })) end
		end)
	end)
	gui.Destroying:Connect(function() conn:Disconnect() end)
end

-- вкладка настроек убрана
tabButtons.Settings:Destroy(); tabPages.Settings:Destroy()
tabButtons.Settings, tabPages.Settings = nil, nil

-- карточка статуса сверху
local status = card(tabPages.Visual, 1, "Статус и управление")
local info = new("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "", RichText = true, LineHeight = 1.15, Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = M.TextMuted, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = status })
new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = info })

-- содержимое Welcome
local startedAt = os.clock()
local function formatTime(sec)
	sec = math.floor(sec)
	return string.format("%02d:%02d:%02d", sec // 3600, sec // 60 % 60, sec % 60)
end
local function label(parent, order, text, size, font, color)
	return new("TextLabel", { Size = UDim2.new(1, 0, 0, size + 8), BackgroundTransparency = 1, Text = text, Font = font, TextSize = size, TextColor3 = color, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = order, Parent = parent })
end

local profile = card(welcomePage, 1, "Добро пожаловать")
local head = new("Frame", { Size = UDim2.new(1, 0, 0, 132), BackgroundTransparency = 1, Parent = profile })
local avatar = new("ImageLabel", { Position = UDim2.fromOffset(10, 4), Size = UDim2.fromOffset(120, 120), BackgroundColor3 = M.SurfaceAlt, BackgroundTransparency = 0.4, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Fit, Parent = head })
corner(avatar, 16)
local about = new("Frame", { Position = UDim2.fromOffset(144, 20), Size = UDim2.new(1, -154, 0, 96), BackgroundTransparency = 1, Parent = head })
new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = about })
label(about, 1, LocalPlayer.DisplayName, 18, Enum.Font.GothamBold, M.Text)
label(about, 2, "@" .. LocalPlayer.Name, 12, Enum.Font.Gotham, M.TextMuted)
label(about, 3, "ID: " .. LocalPlayer.UserId, 12, Enum.Font.Gotham, M.TextMuted)
label(about, 4, "Аккаунту " .. LocalPlayer.AccountAge .. " дн.", 12, Enum.Font.Gotham, M.TextMuted)
task.spawn(function()
	local ok, image = pcall(function()
		return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.AvatarThumbnail, Enum.ThumbnailSize.Size420x420)
	end)
	if ok then avatar.Image = image end
end)

local statsCard = card(welcomePage, 2, "Статистика")
local tiles = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = statsCard })
new("UIGridLayout", { CellSize = UDim2.new(1 / 3, -6, 0, 58), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = tiles })
new("UIPadding", { PaddingLeft = UDim.new(0, 6), Parent = tiles })
local function tile(order, title)
	local f = new("Frame", { BackgroundColor3 = M.SurfaceAlt, BackgroundTransparency = 0.5, BorderSizePixel = 0, LayoutOrder = order, Parent = tiles })
	corner(f, 12)
	new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 8), Parent = f })
	new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = f })
	label(f, 1, title, 11, Enum.Font.Gotham, M.TextMuted)
	return label(f, 2, "...", 15, Enum.Font.GothamBold, M.Text)
end
local robux = tile(1, "Robux")
local playersTile = tile(2, "Игроков на сервере")
local pingTile = tile(3, "Пинг")
local serverTile = tile(4, "Сервер работает")
local scriptTile = tile(5, "Скрипт запущен")
local fpsTile = tile(6, "FPS")

local activeCard = card(welcomePage, 3, "Запущенные визуалы")
local activeList = label(activeCard, 1, "Всё выключено", 12, Enum.Font.Gotham, M.TextMuted)
activeList.Size, activeList.AutomaticSize = UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.Y
activeList.TextWrapped, activeList.TextTruncate = true, Enum.TextTruncate.None
new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = activeList })

-- баланс доступен не в каждом executor
task.spawn(function()
	local ok, value = pcall(function() return game:GetService("MarketplaceService"):GetRobuxBalance() end)
	robux.Text = (ok and type(value) == "number") and tostring(value) or "Недоступно"
end)

local function updateWelcome(fps, on)
	local ok, ping = pcall(function() return LocalPlayer:GetNetworkPing() end)
	pingTile.Text = ok and (math.floor(ping * 1000 + 0.5) .. " ms") or "?"
	playersTile.Text = #Players:GetPlayers() .. " / " .. Players.MaxPlayers
	serverTile.Text = formatTime(Workspace.DistributedGameTime)
	scriptTile.Text = formatTime(os.clock() - startedAt)
	fpsTile.Text = tostring(fps)
	activeList.Text = #on > 0 and ("• " .. table.concat(on, "\n• ")) or "Всё выключено"
end

-- раскладываем карточки по своим вкладкам
do
	local moves = { ["Доски"] = "Boards", ["Чамсы"] = "Chams", ["Чёрные дыры"] = "Holes" }
	for _, frame in ipairs(tabPages.Visual:GetChildren()) do
		if not frame:IsA("Frame") then continue end
		local head = frame:FindFirstChildOfClass("TextButton")
		local title = head and head:FindFirstChildOfClass("TextLabel")
		if not title then continue end
		if title.Text == "Статус и управление" then frame:Destroy() -- то же самое есть в Welcome
		elseif moves[title.Text] then frame.Parent = tabPages[moves[title.Text]] end
	end

	-- колор-пикер общий: переезжает на открытую вкладку
	local chamsHome, chamsOrder = colMid.Parent, colMid.LayoutOrder
	local effectsColor = card(tabPages.Visual, 20, "Цвет трейсеров и партиклов")
	local function usePicker(target, parent, order)
		colMid.Parent, colMid.LayoutOrder = parent, order
		pickChamsBtn.Visible = target == "Chams"
		pickTrailsBtn.Visible = target ~= "Chams"
		pickPartBtn.Visible = target ~= "Chams"
		activePickerTarget = target
		syncPickerVisuals()
	end
	tabPages.Chams:GetPropertyChangedSignal("Visible"):Connect(function()
		if tabPages.Chams.Visible then usePicker("Chams", chamsHome, chamsOrder) end
	end)
	tabPages.Visual:GetPropertyChangedSignal("Visible"):Connect(function()
		if tabPages.Visual.Visible then usePicker("Trails", effectsColor, 1) end
	end)
	-- чтобы кнопки пикера стояли ровно
	pickTrailsBtn.AnchorPoint, pickTrailsBtn.Position = Vector2.zero, UDim2.new()
	pickTrailsBtn.Size, pickPartBtn.Size = UDim2.new(0.5, -3, 1, 0), UDim2.new(0.5, -3, 1, 0)
	pickChamsBtn.Size = UDim2.new(1, 0, 1, 0)
	usePicker("Chams", chamsHome, chamsOrder)
end

-- красивый счётчик монет (меняется только вид, только у тебя)
do
	local Coins = { enabled = false }
	local screen, conn, target, pill, number, popup
	local hidden = {}
	local info -- строка состояния в карточке

	local function looksLikeAmount(text)
		return text:match("^%s*%d[%d%s,%.]*[KMBkmb]?%s*$") ~= nil
	end
	-- ищем число в правом верхнем углу экрана
	local function findCounter()
		local view = Workspace.CurrentCamera.ViewportSize
		local best, bestScore
		for _, d in ipairs(PlayerGui:GetDescendants()) do
			if d:IsA("TextLabel") or d:IsA("TextButton") then
				local sg = d:FindFirstAncestorOfClass("ScreenGui")
				if sg and sg.Enabled and sg ~= gui and sg.Name:sub(1, 4) ~= "VFX_" and looksLikeAmount(d.Text) then
					local shown, up = true, d
					while up and up ~= sg do
						if up:IsA("GuiObject") and not up.Visible then shown = false break end
						up = up.Parent
					end
					local pos, size = d.AbsolutePosition, d.AbsoluteSize
					if shown and size.X > 0 and pos.X + size.X / 2 > view.X * 0.55 and pos.Y < view.Y * 0.3 then
						local name = d:GetFullName():lower()
						local named = name:find("coin") or name:find("money") or name:find("cash")
						local score = size.Y + #d.Text * 4 + (named and 1000 or 0)
						if not bestScore or score > bestScore then best, bestScore = d, score end
					end
				end
			end
		end
		return best
	end

	local function hide(obj, prop, value)
		table.insert(hidden, { obj, prop, obj[prop] })
		obj[prop] = value
	end
	local function restore()
		for _, h in ipairs(hidden) do pcall(function() h[1][h[2]] = h[3] end) end
		table.clear(hidden)
		target = nil
		if pill then pill.Visible = false end
	end
	local function grab(label)
		target = label
		local box_ = label.Parent
		if box_:IsA("GuiObject") and box_.AbsoluteSize.X <= 420 and box_.AbsoluteSize.Y <= 110 then
			hide(box_, "Visible", false)
		else
			hide(label, "Visible", false)
			for _, c in ipairs(box_:GetChildren()) do
				if c:IsA("ImageLabel") or c:IsA("ImageButton") then hide(c, "Visible", false) end
			end
		end
	end
	local function grouped(n)
		local text = tostring(math.floor(n + 0.5))
		while true do
			local result, count = text:gsub("^(%d+)(%d%d%d)", "%1 %2")
			text = result
			if count == 0 then return text end
		end
	end

	local function build()
		screen = new("ScreenGui", { Name = "VFX_Coins", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = PlayerGui })
		pill = new("Frame", { AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(210, 46), BackgroundColor3 = Color3.fromRGB(8, 7, 20), BackgroundTransparency = 0.08, BorderSizePixel = 0, Visible = false, Parent = screen })
		corner(pill, 23)
		local edge = new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, Parent = pill })
		local shimmer = new("UIGradient", { Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 60, 255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 180, 110)), ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 120, 255)) }), Parent = edge })
		local scaler = new("UIScale", { Parent = pill })
		local rng = Random.new()
		local stars = {}
		for i = 1, 14 do
			local s = rng:NextInteger(1, 2)
			stars[i] = new("Frame", { Position = UDim2.fromScale(rng:NextNumber(0.08, 0.7), rng:NextNumber(0.12, 0.85)), Size = UDim2.fromOffset(s, s), BackgroundColor3 = Color3.fromRGB(210, 215, 255), BorderSizePixel = 0, Parent = pill })
		end
		-- значок: чёрная дыра с кольцом
		local icon = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -23, 0.5, 0), Size = UDim2.fromOffset(36, 36), BackgroundTransparency = 1, Parent = pill })
		local function circle(size, color, alpha, z)
			local f = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = alpha, BorderSizePixel = 0, ZIndex = z, Parent = icon })
			new("UICorner", { CornerRadius = UDim.new(0.5, 0), Parent = f })
			return f
		end
		circle(36, Color3.fromRGB(140, 70, 255), 0.75, 1)
		circle(28, Color3.fromRGB(255, 170, 100), 0.45, 2)
		circle(22, Color3.fromRGB(255, 240, 220), 0, 3)
		circle(19, Color3.new(0, 0, 0), 0, 4)
		local orbit = {}
		for i = 1, 12 do orbit[i] = circle(3, Color3.fromRGB(255, 205, 150), 0, 5) end

		number = new("TextLabel", { Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -64, 1, 0), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBlack, TextSize = 24, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 3, Parent = pill })
		new("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(255, 205, 140)), Parent = number })
		popup = new("TextLabel", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 1, 0), Size = UDim2.fromOffset(160, 20), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = Color3.fromRGB(140, 255, 180), TextStrokeTransparency = 0.5, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right, Parent = pill })

		local t, search, shown, last = 0, 1, nil, nil
		conn = RunService.RenderStepped:Connect(function(dt)
			t = t + dt
			search = search + dt
			if target and not target:IsDescendantOf(PlayerGui) then restore() end
			if not target then
				if search < 1 then return end
				search = 0
				local found = findCounter()
				if not found then info.Text = "Счётчик монет не найден, ищу..." return end
				local pos, size = found.AbsolutePosition, found.AbsoluteSize
				-- AbsolutePosition всегда отсчитывается ниже верхней панели Roblox
				local inset = game:GetService("GuiService"):GetGuiInset()
				local view = Workspace.CurrentCamera.ViewportSize
				pill.Position = UDim2.fromOffset(math.clamp(pos.X + inset.X + size.X + 46, 220, view.X - 6), math.clamp(pos.Y + inset.Y + size.Y / 2, 32, view.Y - 32))
				grab(found)
				pill.Visible = true
				info.Text = "Счётчик найден"
				shown, last = nil, nil
			end

			local raw = target.Text
			local value = not raw:match("[KMBkmb]") and tonumber((raw:gsub("%D", "")))
			if value then
				if last and value ~= last then
					local diff = value - last
					popup.Text = (diff > 0 and "+" or "-") .. grouped(math.abs(diff))
					popup.TextColor3 = diff > 0 and Color3.fromRGB(140, 255, 180) or Color3.fromRGB(255, 120, 140)
					popup.Position, popup.TextTransparency, popup.TextStrokeTransparency = UDim2.new(1, -48, 1, 0), 0, 0.5
					TweenService:Create(popup, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(1, -48, 1, 18), TextTransparency = 1, TextStrokeTransparency = 1 }):Play()
					scaler.Scale = 1.14
					TweenService:Create(scaler, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
				end
				last = value
				shown = shown and shown + (value - shown) * math.min(dt * 10, 1) or value
				if math.abs(shown - value) < 1 then shown = value end
				number.Text = grouped(shown)
			else
				number.Text = raw
			end

			shimmer.Rotation = (t * 60) % 360
			for i, s in ipairs(stars) do s.BackgroundTransparency = 0.45 + 0.45 * math.sin(t * 2 + i * 1.7) end
			for i, dot in ipairs(orbit) do
				local a = t * 2.4 + i / #orbit * math.pi * 2
				dot.Position = UDim2.new(0.5, math.cos(a) * 17, 0.5, math.sin(a) * 6 - math.cos(a) * 3)
				dot.ZIndex = math.sin(a) > 0 and 5 or 0
				dot.BackgroundTransparency = 0.15 + 0.5 * (i / #orbit)
			end
		end)
	end

	function Coins.Enable()
		if Coins.enabled then return end
		Coins.enabled = true
		build()
	end
	function Coins.Disable()
		if not Coins.enabled then return end
		Coins.enabled = false
		if conn then conn:Disconnect(); conn = nil end
		restore()
		if screen then screen:Destroy(); screen, pill = nil, nil end
	end

	local content = card(tabPages.Visual, 2, "Монеты")
	local feature = { id = "Coins", title = "Красивые монеты", desc = "Новый счётчик в стиле меню", module = Coins }
	table.insert(Features, feature)
	styleToggle(createToggleCard(content, 1, feature))
	info = new("TextLabel", { Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = M.TextMuted, LayoutOrder = 2, Parent = content })
	toggles.Coins.Set(true)
end

-- 3 лицо, питомцы, шапки и бинды
;(function()
local FILE_E, data = "neon_extra.json", {}
pcall(function() if isfile and isfile(FILE_E) then data = Http:JSONDecode(readfile(FILE_E)) end end)
if type(data) ~= "table" then data = {} end
data.binds = type(data.binds) == "table" and data.binds or {}
local function store() if writefile then pcall(writefile, FILE_E, Http:JSONEncode(data)) end end
local rgb = Color3.fromRGB

local function feature(parent, order, id, title, desc, module)
	local f = { id = id, title = title, desc = desc, module = module }
	table.insert(Features, f)
	styleToggle(createToggleCard(parent, order, f))
end

-- 3 лицо --------------------------------------------------------------
local Third = { enabled = false }
local distance = math.clamp(tonumber(data.distance) or 12, 4, 60)
local zoomSlider
do
	local old, current, saveToken = nil, distance, 0
	local conns = {}
	local function apply(dt)
		current = current + (distance - current) * math.min(dt * 10, 1)
		LocalPlayer.CameraMode = Enum.CameraMode.Classic
		-- сначала максимум выше, чтобы минимум не упирался в него
		LocalPlayer.CameraMaxZoomDistance = math.max(LocalPlayer.CameraMaxZoomDistance, current)
		LocalPlayer.CameraMinZoomDistance = current
		LocalPlayer.CameraMaxZoomDistance = current
	end
	local function zoom(delta)
		distance = math.clamp(math.floor(distance + delta + 0.5), 4, 60)
		data.distance = distance
		if zoomSlider then zoomSlider.Set(distance) end
		saveToken = saveToken + 1
		local my = saveToken
		task.delay(1, function() if my == saveToken then store() end end)
	end
	function Third.Enable()
		if Third.enabled then return end
		Third.enabled = true
		old = { LocalPlayer.CameraMode, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance }
		current = distance
		table.insert(conns, RunService.Heartbeat:Connect(apply))
		-- колесо мыши и щипок на телефоне
		table.insert(conns, UserInputService.InputChanged:Connect(function(input, processed)
			if not processed and input.UserInputType == Enum.UserInputType.MouseWheel then zoom(-input.Position.Z * 3) end
		end))
		local last = 1
		table.insert(conns, UserInputService.TouchPinch:Connect(function(_, pinch, _, state, processed)
			if processed then return end
			if state == Enum.UserInputState.Begin then last = pinch return end
			zoom((last - pinch) * 20)
			last = pinch
		end))
	end
	function Third.Disable()
		if not Third.enabled then return end
		Third.enabled = false
		for _, c in ipairs(conns) do c:Disconnect() end
		table.clear(conns)
		LocalPlayer.CameraMaxZoomDistance = old[3]
		LocalPlayer.CameraMinZoomDistance = old[2]
		LocalPlayer.CameraMode = old[1]
	end
end

-- конструктор моделей из деталей ---------------------------------------
local function make(folder, list, shape, size, cf, color, extra)
	local p = new("Part", { Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
		Material = Enum.Material.SmoothPlastic, Color = color, Size = size, Parent = folder })
	if shape == "ball" then
		new("SpecialMesh", { MeshType = Enum.MeshType.Sphere, Parent = p })
	elseif shape == "cyl" then
		p.Shape = Enum.PartType.Cylinder
	end
	local item = { part = p, cf = cf }
	for k, v in pairs(extra or {}) do item[k] = v end
	if item.neon then p.Material = Enum.Material.Neon end
	table.insert(list, item)
	return p
end
-- плоский диск: высота h, диаметр d
local function disc(folder, list, y, h, d, color, extra)
	make(folder, list, "cyl", Vector3.new(h, d, d), CFrame.new(0, y, 0) * CFrame.Angles(0, 0, math.pi / 2), color, extra)
end
local V, C = Vector3.new, CFrame.new

-- питомцы (свои, перед у модели смотрит в -Z) ---------------------------
local BLACK, WHITE, PINK = rgb(28, 22, 34), rgb(255, 255, 255), rgb(255, 140, 170)
-- эллипсоид в точке
local function orb(f, l, size, pos, color, extra) return make(f, l, "ball", size, C(pos), color, extra) end
-- мягкая "капсула" из точки a в точку b
local function limb(f, l, a, b, d, color, extra)
	local mid, len = (a + b) / 2, (b - a).Magnitude
	make(f, l, "cyl", V(len, d, d), CFrame.lookAt(mid, b) * CFrame.Angles(0, math.pi / 2, 0), color, extra)
	orb(f, l, V(d, d, d), a, color, extra)
	orb(f, l, V(d, d, d), b, color, extra)
end
-- заострённое ухо из уменьшающихся шариков
local function spike(f, l, from, to, width, color, extra)
	for i = 0, 7 do
		local k = i / 7
		local w = width * (1 - k * 0.86)
		orb(f, l, V(w, w, w * 0.6), from:Lerp(to, k), color, extra)
	end
end
-- большой блестящий глаз с бликами
local function eye(f, l, pos, size, iris)
	orb(f, l, V(size, size * 1.2, size * 0.5), pos, WHITE, { eye = true, head = true })
	orb(f, l, V(size * 0.82, size * 0.98, size * 0.45), pos + V(0, -0.01, -size * 0.1), iris, { eye = true, head = true })
	orb(f, l, V(size * 0.52, size * 0.66, size * 0.3), pos + V(0, -0.02, -size * 0.23), BLACK, { eye = true, head = true })
	orb(f, l, V(size * 0.27, size * 0.27, size * 0.14), pos + V(size * 0.16, size * 0.22, -size * 0.36), WHITE, { eye = true, head = true, neon = true })
	orb(f, l, V(size * 0.13, size * 0.13, size * 0.08), pos + V(-size * 0.17, -size * 0.2, -size * 0.36), WHITE, { eye = true, head = true, neon = true })
end
local H = { head = true }

-- общее тело щенка и котёнка
local function quadruped(f, l, fur, light)
	orb(f, l, V(1.05, 0.95, 1.35), V(0, 0.82, 0.12), fur)
	orb(f, l, V(0.78, 0.7, 0.9), V(0, 0.73, -0.19), light)
	for _, x in ipairs({ -1, 1 }) do
		for _, z in ipairs({ -0.3, 0.52 }) do
			local hip = V(x * 0.32, 0.7, z)
			local foot = V(x * 0.34, 0.17, z - 0.03)
			local swing = { swing = (x * z > 0 and 1 or -1), pivot = hip }
			limb(f, l, hip, foot, 0.3, fur, swing)
			orb(f, l, V(0.37, 0.24, 0.45), foot + V(0, -0.04, -0.07), light, swing)
		end
	end
end

local PETS = {
	dog = function(f, l)
		local fur, light, dark = rgb(232, 160, 82), rgb(255, 238, 214), rgb(150, 88, 48)
		quadruped(f, l, fur, light)
		orb(f, l, V(1.42, 1.26, 1.24), V(0, 1.72, -0.5), fur, H)
		orb(f, l, V(0.8, 0.56, 0.6), V(0, 1.47, -1.02), light, H)
		orb(f, l, V(0.28, 1.0, 0.3), V(0, 1.88, -1.01), light, H)
		orb(f, l, V(0.25, 0.18, 0.17), V(0, 1.62, -1.33), BLACK, H)
		orb(f, l, V(0.08, 0.05, 0.04), V(0.05, 1.66, -1.42), WHITE, H)
		orb(f, l, V(0.22, 0.26, 0.09), V(0, 1.27, -1.27), PINK, { head = true, tongue = true })
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.34, 1.83, -1.05), 0.34, rgb(110, 62, 30))
			orb(f, l, V(0.2, 0.1, 0.1), V(x * 0.34, 2.1, -1.02), light, H)
			orb(f, l, V(0.24, 0.14, 0.08), V(x * 0.53, 1.54, -1.02), PINK, H)
			limb(f, l, V(x * 0.58, 2.18, -0.42), V(x * 0.83, 1.55, -0.55), 0.38, dark, { head = true, ear = x, pivot = V(x * 0.55, 2.2, -0.42) })
		end
		-- ошейник с жетоном
		for i = 1, 18 do
			local a = i / 18 * math.pi * 2
			orb(f, l, V(0.17, 0.15, 0.17), V(math.cos(a) * 0.45, 1.18 + math.sin(a) * 0.04, -0.34 + math.sin(a) * 0.45), rgb(225, 55, 75))
		end
		orb(f, l, V(0.22, 0.24, 0.1), V(0, 1.02, -0.82), rgb(255, 205, 60), { neon = true })
		for i = 1, 8 do
			local d = 0.34 - i * 0.012
			orb(f, l, V(d, d, d), V(0, 0.95 + i * 0.11, 0.72 + math.sin(i / 8 * 2.4) * 0.3), i > 5 and light or fur, { tail = i })
		end
	end,
	cat = function(f, l)
		local fur, light, stripe = rgb(150, 150, 172), rgb(248, 246, 252), rgb(96, 94, 122)
		quadruped(f, l, fur, light)
		orb(f, l, V(1.45, 1.18, 1.18), V(0, 1.68, -0.48), fur, H)
		orb(f, l, V(0.66, 0.4, 0.42), V(0, 1.43, -0.98), light, H)
		orb(f, l, V(0.13, 0.09, 0.08), V(0, 1.54, -1.2), PINK, H)
		for i = -1, 1 do orb(f, l, V(0.09, 0.32, 0.5), V(i * 0.18, 2.17 - math.abs(i) * 0.05, -0.68), stripe, H) end
		for _, z in ipairs({ 0, 0.3, 0.56 }) do orb(f, l, V(0.85, 0.2, 0.13), V(0, 1.24 - z * 0.12, z), stripe) end
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.34, 1.76, -1.0), 0.37, rgb(80, 200, 140))
			orb(f, l, V(0.22, 0.13, 0.08), V(x * 0.54, 1.47, -0.93), PINK, H)
			local tw = { head = true, ear = x, pivot = V(x * 0.45, 2.1, -0.45) }
			spike(f, l, V(x * 0.45, 2.1, -0.45), V(x * 0.7, 2.68, -0.4), 0.52, fur, tw)
			spike(f, l, V(x * 0.46, 2.18, -0.58), V(x * 0.64, 2.52, -0.52), 0.27, PINK, tw)
			for k = -1, 1, 2 do limb(f, l, V(x * 0.32, 1.43 + k * 0.05, -1.08), V(x * 0.92, 1.45 + k * 0.13, -0.92), 0.025, WHITE, H) end
		end
		orb(f, l, V(0.3, 0.3, 0.2), V(0, 1.04, -0.66), rgb(255, 210, 70), { neon = true })
		for i = 1, 12 do
			orb(f, l, V(0.27, 0.27, 0.27), V(0, 0.9 + i * 0.1, 0.72 + math.sin(i / 12 * math.pi) * 0.42), (i % 3 == 0 or i > 10) and stripe or fur, { tail = i })
		end
	end,
	owl = function(f, l)
		local body_, face, wing = rgb(142, 102, 190), rgb(248, 236, 255), rgb(100, 68, 150)
		orb(f, l, V(1.38, 1.65, 1.18), V(0, 1.05, 0), body_)
		orb(f, l, V(0.95, 0.95, 0.4), V(0, 0.78, -0.46), face)
		for row = 0, 2 do
			for i = -1, 1 do orb(f, l, V(0.17, 0.11, 0.06), V(i * 0.22 + (row % 2) * 0.08, 0.98 - row * 0.2, -0.66), rgb(190, 155, 225)) end
		end
		for _, x in ipairs({ -1, 1 }) do
			orb(f, l, V(0.7, 0.72, 0.24), V(x * 0.3, 1.48, -0.48), face)
			eye(f, l, V(x * 0.3, 1.48, -0.61), 0.4, rgb(255, 180, 40))
			spike(f, l, V(x * 0.4, 1.8, -0.15), V(x * 0.78, 2.35, -0.05), 0.42, wing)
			local flap = { flap = x, pivot = V(x * 0.6, 1.35, 0.05) }
			for i = 0, 3 do
				orb(f, l, V(0.22, 0.9 - i * 0.1, 0.6 - i * 0.09), V(x * (0.7 + i * 0.13), 1.05 + i * 0.03, 0.08 + i * 0.07), i % 2 == 0 and wing or body_, flap)
			end
			for k = -1, 1 do orb(f, l, V(0.1, 0.11, 0.3), V(x * 0.27 + k * 0.09, 0.22, -0.2), rgb(255, 165, 45)) end
		end
		spike(f, l, V(0, 1.33, -0.68), V(0, 1.1, -0.77), 0.24, rgb(255, 175, 45))
		-- шапочка выпускника
		make(f, l, "cyl", V(0.22, 0.62, 0.62), C(0, 1.93, 0) * CFrame.Angles(0, 0, math.pi / 2), rgb(40, 30, 70))
		make(f, l, "block", V(0.9, 0.08, 0.9), C(0, 2.08, 0) * CFrame.Angles(0, math.pi / 4, 0), rgb(40, 30, 70))
		orb(f, l, V(0.14, 0.14, 0.14), V(0.45, 1.88, -0.1), rgb(255, 205, 60), { neon = true })
	end,
	cloud = function(f, l)
		local white, shade = rgb(245, 247, 255), rgb(200, 215, 255)
		orb(f, l, V(1.55, 1.25, 1.15), V(0, 1.15, 0), white)
		for _, p in ipairs({ { -0.72, 1.0, 0.92 }, { 0.72, 1.0, 0.92 }, { -0.42, 1.55, 0.82 }, { 0.3, 1.68, 0.94 }, { -0.35, 0.78, 0.75 }, { 0.38, 0.76, 0.76 } }) do
			orb(f, l, V(p[3], p[3] * 0.92, p[3] * 0.9), V(p[1], p[2], 0.08), p[2] < 0.9 and shade or white)
		end
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.29, 1.27, -0.57), 0.3, rgb(80, 110, 230))
			orb(f, l, V(0.25, 0.14, 0.07), V(x * 0.52, 1.02, -0.52), PINK, H)
		end
		orb(f, l, V(0.18, 0.11, 0.07), V(0, 1.0, -0.58), rgb(200, 70, 110), H)
		local colors = { rgb(255, 110, 130), rgb(255, 180, 80), rgb(255, 235, 100), rgb(110, 225, 140), rgb(100, 180, 255), rgb(170, 120, 255) }
		for c, color in ipairs(colors) do
			for i = 0, 12 do
				local a = i / 12 * math.pi
				orb(f, l, V(0.1, 0.1, 0.1), V(math.cos(a) * (1.3 - c * 0.085), 1.35 + math.sin(a) * (1.3 - c * 0.085), 0.45), color, { neon = true })
			end
		end
	end,
	cactus = function(f, l)
		local green, light, pot = rgb(92, 196, 118), rgb(150, 230, 160), rgb(225, 128, 88)
		for i = 0, 4 do make(f, l, "cyl", V(0.13, 0.82 + i * 0.07, 0.82 + i * 0.07), C(0, 0.35 + i * 0.12, 0) * CFrame.Angles(0, 0, math.pi / 2), pot) end
		make(f, l, "cyl", V(0.18, 1.24, 1.24), C(0, 0.96, 0) * CFrame.Angles(0, 0, math.pi / 2), rgb(245, 158, 112))
		limb(f, l, V(0, 1.15, 0), V(0, 2.05, 0), 0.92, green)
		for _, x in ipairs({ -0.27, 0, 0.27 }) do limb(f, l, V(x, 1.2, 0.4 - math.abs(x) * 0.25), V(x, 2.2 - math.abs(x) * 0.5, 0.4 - math.abs(x) * 0.25), 0.1, light) end
		for _, x in ipairs({ -1, 1 }) do
			local wave = { flap = x, pivot = V(x * 0.42, 1.45, 0) }
			limb(f, l, V(x * 0.42, 1.45, 0), V(x * 0.8, 1.48, 0), 0.3, green, wave)
			limb(f, l, V(x * 0.8, 1.48, 0), V(x * 0.83, 1.9, 0), 0.3, green, wave)
			eye(f, l, V(x * 0.21, 1.86, -0.43), 0.26, rgb(60, 140, 80))
			orb(f, l, V(0.18, 0.1, 0.06), V(x * 0.33, 1.63, -0.42), PINK, H)
			orb(f, l, V(0.3, 0.22, 0.42), V(x * 0.25, 0.14, -0.05), rgb(80, 60, 70), { swing = x, pivot = V(x * 0.25, 0.35, 0) })
		end
		orb(f, l, V(0.14, 0.08, 0.06), V(0, 1.6, -0.47), BLACK, H)
		for i = 1, 6 do
			local a = i / 6 * math.pi * 2
			orb(f, l, V(0.3, 0.14, 0.3), V(0.1 + math.cos(a) * 0.19, 2.52, math.sin(a) * 0.19), rgb(255, 130, 190))
		end
		orb(f, l, V(0.2, 0.2, 0.2), V(0.1, 2.57, 0), rgb(255, 225, 80), { neon = true })
	end,
	deer = function(f, l) -- новогодний оленёнок
		local fur, light, horn = rgb(176, 112, 68), rgb(250, 230, 204), rgb(232, 196, 128)
		quadruped(f, l, fur, light)
		orb(f, l, V(1.3, 1.2, 1.15), V(0, 1.72, -0.5), fur, H)
		orb(f, l, V(0.74, 0.52, 0.56), V(0, 1.45, -0.98), light, H)
		orb(f, l, V(0.26, 0.18, 0.16), V(0, 1.58, -1.27), BLACK, H)
		orb(f, l, V(0.08, 0.05, 0.04), V(0.05, 1.62, -1.36), WHITE, H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.32, 1.84, -0.99), 0.34, rgb(96, 56, 32))
			orb(f, l, V(0.22, 0.13, 0.08), V(x * 0.5, 1.55, -0.95), PINK, H)
			local ear = { head = true, ear = x, pivot = V(x * 0.55, 1.95, -0.4) }
			spike(f, l, V(x * 0.55, 1.95, -0.4), V(x * 1.12, 2.12, -0.35), 0.42, fur, ear)
			limb(f, l, V(x * 0.28, 2.2, -0.4), V(x * 0.5, 2.9, -0.35), 0.13, horn, H)
			limb(f, l, V(x * 0.38, 2.5, -0.38), V(x * 0.14, 2.82, -0.42), 0.1, horn, H)
			limb(f, l, V(x * 0.45, 2.72, -0.36), V(x * 0.82, 2.96, -0.36), 0.1, horn, H)
			orb(f, l, V(0.13, 0.13, 0.13), V(x * 0.82, 2.96, -0.36), x > 0 and rgb(255, 70, 90) or rgb(80, 255, 150), { head = true, neon = true })
		end
		-- красный шарф с колокольчиком
		for i = 1, 18 do
			local a = i / 18 * math.pi * 2
			orb(f, l, V(0.22, 0.2, 0.22), V(math.cos(a) * 0.44, 1.17, -0.34 + math.sin(a) * 0.44), i % 3 == 0 and WHITE or rgb(215, 40, 60))
		end
		orb(f, l, V(0.26, 0.26, 0.22), V(0, 0.97, -0.82), rgb(255, 205, 60), { neon = true })
		for i = 0, 6 do
			local a = i / 7 * math.pi * 2
			orb(f, l, V(0.1, 0.05, 0.1), V(math.cos(a) * 0.22, 1.3, 0.3 + math.sin(a) * 0.3), light)
		end
		orb(f, l, V(0.4, 0.45, 0.4), V(0, 1.1, 0.82), light, { tail = 2 })
	end,
	snowman = function(f, l) -- снеговичок
		local snow, coal, red = rgb(244, 249, 255), rgb(35, 32, 44), rgb(215, 40, 65)
		orb(f, l, V(1.45, 1.25, 1.35), V(0, 0.66, 0), snow)
		orb(f, l, V(1.12, 1.0, 1.05), V(0, 1.53, 0), snow)
		orb(f, l, V(1.0, 0.94, 0.95), V(0, 2.3, -0.03), snow, H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.22, 2.4, -0.46), 0.22, rgb(60, 90, 190))
			orb(f, l, V(0.18, 0.1, 0.06), V(x * 0.34, 2.16, -0.44), PINK, H)
			orb(f, l, V(0.45, 0.2, 0.62), V(x * 0.36, 0.11, -0.2), coal, { swing = x, pivot = V(x * 0.36, 0.4, 0) })
			local wave = { flap = x, pivot = V(x * 0.52, 1.65, 0) }
			limb(f, l, V(x * 0.52, 1.65, 0), V(x * 1.12, 1.95, -0.05), 0.1, rgb(125, 82, 52), wave)
			limb(f, l, V(x * 0.92, 1.85, -0.03), V(x * 1.0, 2.14, -0.08), 0.07, rgb(125, 82, 52), wave)
			orb(f, l, V(0.3, 0.3, 0.24), V(x * 1.12, 1.95, -0.05), red, wave)
		end
		spike(f, l, V(0, 2.27, -0.5), V(0, 2.22, -1.02), 0.2, rgb(255, 140, 40), H)
		for i = -2, 2 do orb(f, l, V(0.08, 0.08, 0.06), V(i * 0.09, 2.08 + math.abs(i) * 0.035, -0.46), coal, H) end
		for i = 0, 2 do orb(f, l, V(0.15, 0.15, 0.1), V(0, 1.7 - i * 0.28, -0.53 - (i == 2 and 0.02 or 0)), coal) end
		for i = 1, 20 do
			local a = i / 20 * math.pi * 2
			orb(f, l, V(0.22, 0.2, 0.22), V(math.cos(a) * 0.46, 1.94, math.sin(a) * 0.43), i % 2 == 0 and red or rgb(60, 170, 110))
		end
		limb(f, l, V(0.3, 1.9, -0.45), V(0.42, 1.35, -0.6), 0.2, red)
		disc(f, l, 2.74, 0.09, 1.0, coal, H)
		disc(f, l, 3.02, 0.5, 0.66, coal, H)
		disc(f, l, 2.85, 0.13, 0.7, red, H)
	end,
	penguin = function(f, l) -- пингвинёнок в колпаке
		local dark, white, orange, red = rgb(42, 56, 96), rgb(246, 249, 255), rgb(255, 165, 45), rgb(220, 40, 62)
		orb(f, l, V(1.35, 1.75, 1.2), V(0, 1.08, 0), dark)
		orb(f, l, V(0.98, 1.3, 0.5), V(0, 0.92, -0.42), white)
		for _, x in ipairs({ -1, 1 }) do
			orb(f, l, V(0.52, 0.6, 0.22), V(x * 0.22, 1.56, -0.49), white, H)
			eye(f, l, V(x * 0.24, 1.6, -0.6), 0.3, rgb(70, 110, 220))
			orb(f, l, V(0.18, 0.1, 0.06), V(x * 0.44, 1.35, -0.55), PINK, H)
			local flap = { flap = x, pivot = V(x * 0.6, 1.35, 0) }
			orb(f, l, V(0.24, 0.95, 0.5), V(x * 0.74, 1.02, 0), dark, flap)
			orb(f, l, V(0.42, 0.18, 0.62), V(x * 0.3, 0.14, -0.22), orange, { swing = x, pivot = V(x * 0.3, 0.4, 0) })
		end
		spike(f, l, V(0, 1.38, -0.62), V(0, 1.33, -0.95), 0.26, orange, H)
		-- колпак с помпоном и гирлянда
		for i = 0, 7 do
			local k = i / 7
			orb(f, l, V(0.86 - k * 0.66, 0.32, 0.86 - k * 0.66), V(k * k * 0.55, 1.98 + i * 0.13 - k * k * 0.3, 0), red, H)
		end
		for i = 1, 16 do
			local a = i / 16 * math.pi * 2
			orb(f, l, V(0.22, 0.2, 0.22), V(math.cos(a) * 0.44, 1.93, math.sin(a) * 0.42), white, H)
		end
		orb(f, l, V(0.3, 0.3, 0.3), V(0.62, 2.55, 0), white, H)
		local lights = { rgb(255, 80, 100), rgb(255, 220, 80), rgb(90, 255, 160), rgb(100, 180, 255) }
		for i = -4, 4 do
			orb(f, l, V(0.11, 0.11, 0.11), V(i * 0.14, 1.1 + i * i * 0.012, -0.7 + i * i * 0.014), lights[(i + 4) % 4 + 1], { neon = true })
		end
	end,
	ginger = function(f, l) -- пряничный человечек
		local dough, icing = rgb(188, 116, 58), rgb(255, 250, 240)
		orb(f, l, V(0.95, 1.05, 0.55), V(0, 1.05, 0), dough)
		orb(f, l, V(1.25, 1.18, 0.6), V(0, 2.0, 0), dough, H)
		for _, x in ipairs({ -1, 1 }) do
			local swing = { swing = x, pivot = V(x * 0.25, 0.75, 0) }
			limb(f, l, V(x * 0.25, 0.75, 0), V(x * 0.42, 0.22, 0), 0.4, dough, swing)
			limb(f, l, V(x * 0.3, 0.34, -0.21), V(x * 0.52, 0.34, -0.21), 0.07, icing, swing)
			local wave = { flap = x, pivot = V(x * 0.4, 1.3, 0) }
			limb(f, l, V(x * 0.4, 1.3, 0), V(x * 0.98, 1.2, 0), 0.34, dough, wave)
			limb(f, l, V(x * 0.83, 1.06, -0.17), V(x * 0.83, 1.38, -0.17), 0.07, icing, wave)
			eye(f, l, V(x * 0.24, 2.1, -0.29), 0.24, rgb(90, 50, 30))
			orb(f, l, V(0.18, 0.11, 0.06), V(x * 0.4, 1.83, -0.27), PINK, H)
		end
		for i = -3, 3 do orb(f, l, V(0.08, 0.08, 0.05), V(i * 0.07, 1.72 + i * i * 0.012, -0.31), icing, H) end
		for i = -4, 4 do orb(f, l, V(0.1, 0.1, 0.08), V(i * 0.12, 2.44 + (i % 2) * 0.08 - i * i * 0.012, -0.22), icing, H) end
		for i = 0, 2 do
			orb(f, l, V(0.17, 0.17, 0.12), V(0, 1.3 - i * 0.24, -0.29), i == 1 and rgb(60, 190, 110) or rgb(225, 45, 70), { neon = true })
		end
		-- бантик
		for _, x in ipairs({ -1, 1 }) do spike(f, l, V(0, 1.52, -0.3), V(x * 0.38, 1.56, -0.3), 0.24, rgb(215, 40, 60)) end
		orb(f, l, V(0.15, 0.15, 0.13), V(0, 1.52, -0.36), rgb(255, 205, 60))
	end,
	pelmen = function(f, l) -- пельмень в кроссовках
		local dough, fold = rgb(246, 226, 186), rgb(230, 204, 158)
		orb(f, l, V(1.65, 1.3, 0.95), V(0, 1.25, 0), dough)
		for i = 0, 12 do
			local a = i / 12 * math.pi
			orb(f, l, V(0.3, 0.3, 0.3), V(math.cos(a) * 0.82, 1.3 + math.sin(a) * 0.66, 0.05), fold)
		end
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.29, 1.42, -0.46), 0.34, rgb(80, 130, 90))
			orb(f, l, V(0.22, 0.13, 0.07), V(x * 0.54, 1.12, -0.41), PINK, H)
			local swing = { swing = x, pivot = V(x * 0.3, 0.7, 0) }
			limb(f, l, V(x * 0.3, 0.7, 0), V(x * 0.32, 0.28, 0), 0.17, dough, swing)
			orb(f, l, V(0.42, 0.28, 0.66), V(x * 0.32, 0.18, -0.14), rgb(225, 45, 70), swing)
			orb(f, l, V(0.46, 0.11, 0.72), V(x * 0.32, 0.055, -0.14), WHITE, swing)
		end
		orb(f, l, V(0.24, 0.13, 0.07), V(0, 1.1, -0.48), rgb(190, 70, 90), H)
		orb(f, l, V(0.62, 0.2, 0.5), V(0, 2.02, 0), WHITE) -- сметана
		orb(f, l, V(0.3, 0.26, 0.3), V(0.04, 2.14, 0), WHITE)
		for i = -1, 1 do orb(f, l, V(0.05, 0.3, 0.05), V(i * 0.14, 2.28, -0.05), rgb(90, 170, 70)) end
	end,
}

-- шапки: координаты от центра головы, перед в -Z -------------------------
local HATS = {
	cone = function(f, l) -- бамбуковая коническая
		for i = 0, 6 do disc(f, l, 0.6 + i * 0.11, 0.12, 3.1 - i * 0.44, i % 2 == 0 and rgb(215, 180, 110) or rgb(195, 158, 92)) end
	end,
	mandarin = function(f, l)
		disc(f, l, 0.68, 0.3, 1.45, rgb(25, 20, 30))
		make(f, l, "ball", V(1.3, 0.8, 1.3), C(0, 0.85, 0), rgb(160, 30, 40))
		make(f, l, "ball", V(0.3, 0.3, 0.3), C(0, 1.33, 0), rgb(255, 200, 60), { neon = true })
	end,
	kabuto = function(f, l) -- шлем самурая
		local red, gold = rgb(150, 25, 35), rgb(230, 180, 60)
		make(f, l, "ball", V(1.6, 1, 1.6), C(0, 0.7, 0), red)
		disc(f, l, 0.55, 0.12, 1.9, rgb(30, 25, 30))
		for _, x in ipairs({ -1, 1 }) do
			make(f, l, "block", V(0.14, 1, 0.1), C(x * 0.42, 1.4, -0.7) * CFrame.Angles(0, 0, -x * 0.6), gold)
			make(f, l, "block", V(0.14, 0.7, 1), C(x * 0.82, 0.25, 0.2) * CFrame.Angles(0, 0, x * 0.3), red)
		end
		make(f, l, "ball", V(0.3, 0.3, 0.12), C(0, 0.85, -0.82), gold)
	end,
	kitsune = function(f, l) -- маска лисы сбоку
		local white, red = rgb(245, 242, 235), rgb(200, 35, 45)
		local side = C(0.62, 0.45, -0.25) * CFrame.Angles(0, -1.1, 0)
		make(f, l, "ball", V(0.9, 0.95, 0.3), side, white)
		make(f, l, "ball", V(0.35, 0.3, 0.35), side * C(0, -0.2, -0.17), white)
		for _, x in ipairs({ -1, 1 }) do
			make(f, l, "block", V(0.24, 0.45, 0.1), side * C(x * 0.28, 0.55, 0) * CFrame.Angles(0, 0, -x * 0.35), white)
			make(f, l, "block", V(0.26, 0.07, 0.05), side * C(x * 0.2, 0.1, -0.17) * CFrame.Angles(0, 0, x * 0.35), red)
		end
	end,
	ears = function(f, l) -- аниме-ушки
		for _, x in ipairs({ -1, 1 }) do
			local base = C(x * 0.42, 0.9, 0) * CFrame.Angles(0, 0, -x * 0.35)
			make(f, l, "block", V(0.38, 0.55, 0.22), base, rgb(35, 30, 45))
			make(f, l, "block", V(0.2, 0.35, 0.05), base * C(0, -0.03, -0.13), rgb(255, 140, 190), { neon = true })
		end
	end,
	halo = function(f, l)
		for i = 1, 20 do
			local a = i / 20 * math.pi * 2
			make(f, l, "block", V(0.26, 0.1, 0.1), C(math.cos(a) * 0.75, 1.35, math.sin(a) * 0.75) * CFrame.Angles(0, -a + math.pi / 2, 0), rgb(255, 220, 110), { neon = true })
		end
	end,
	sakura = function(f, l) -- венок сакуры
		for i = 1, 10 do
			local a = i / 10 * math.pi * 2
			make(f, l, "ball", V(0.34, 0.24, 0.34), C(math.cos(a) * 0.68, 0.65, math.sin(a) * 0.68), i % 2 == 0 and rgb(255, 170, 205) or rgb(255, 205, 225))
			make(f, l, "ball", V(0.1, 0.1, 0.1), C(math.cos(a) * 0.68, 0.79, math.sin(a) * 0.68), rgb(255, 225, 100), { neon = true })
		end
	end,
	witch = function(f, l) -- шляпа мага
		disc(f, l, 0.6, 0.1, 2.3, rgb(45, 25, 80))
		for i = 0, 7 do disc(f, l, 0.72 + i * 0.18, 0.2, 1.35 - i * 0.16, rgb(60, 35, 110)) end
		disc(f, l, 0.75, 0.14, 1.4, rgb(255, 195, 70))
	end,
}

-- новогодние питомцы ----------------------------------------------------
-- отдельная функция, чтобы не упереться в лимит локальных переменных
;(function()
	local RED, DRED, GOLD = rgb(215, 45, 60), rgb(150, 25, 45), rgb(255, 200, 70)
	local SNOW, GREEN, BROWN = rgb(245, 248, 255), rgb(40, 140, 85), rgb(130, 85, 50)

	-- две ножки, шагают на бегу
	local function legs(f, l, x, top, color, boot)
		for _, s in ipairs({ -1, 1 }) do
			local hip = V(s * x, top, 0)
			local foot = V(s * x, 0.15, -0.02)
			local walk = { swing = s, pivot = hip }
			limb(f, l, hip, foot, 0.22, color, walk)
			orb(f, l, V(0.36, 0.26, 0.5), foot + V(0, -0.02, -0.09), boot, walk)
		end
	end
	-- колпак с меховой опушкой и помпоном
	local function hat(f, l, y, d, color)
		disc(f, l, y, d * 0.2, d * 1.08, SNOW, H)
		for i = 0, 8 do
			local k = i / 8
			local w = d * (0.92 - k * 0.72)
			orb(f, l, V(w, w * 0.7, w), V(k * k * d * 0.65, y + d * 0.1 + k * d * 0.75 - k * k * d * 0.2, 0), color, H)
		end
		orb(f, l, V(d * 0.32, d * 0.32, d * 0.32), V(d * 0.72, y + d * 0.6, 0), SNOW, H)
	end
	local function face(f, l, y, z, gap, size, iris)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * gap, y, z), size, iris)
			orb(f, l, V(0.2, 0.12, 0.07), V(x * (gap + size * 0.75), y - size * 0.7, z + 0.04), PINK, H)
		end
		orb(f, l, V(0.2, 0.09, 0.08), V(0, y - size * 0.85, z - 0.02), DRED, H)
	end

	PETS.elka = function(f, l)
		legs(f, l, 0.3, 0.55, BROWN, RED)
		disc(f, l, 0.55, 0.3, 0.5, BROWN)
		for t, tier in ipairs({ { 0.75, 1.75 }, { 1.3, 1.45 }, { 1.85, 1.05 } }) do
			local y, d = tier[1], tier[2]
			for i = 0, 3 do
				disc(f, l, y + i * 0.15, 0.16, d - i * d * 0.17, GREEN:Lerp(SNOW, t * 0.04))
			end
			for i = 1, 6 do
				local a = i / 6 * math.pi * 2 + t * 0.5
				local col = ({ RED, GOLD, rgb(80, 170, 255) })[(i + t) % 3 + 1]
				orb(f, l, V(0.18, 0.18, 0.18), V(math.cos(a) * d / 2, y - 0.04, math.sin(a) * d / 2), col, { neon = true })
			end
		end
		face(f, l, 1.42, -0.75, 0.22, 0.27, rgb(70, 50, 30))
		orb(f, l, V(0.3, 0.3, 0.2), V(0, 2.55, 0), GOLD, { neon = true })
		for i = 0, 4 do
			local a = i / 5 * math.pi * 2
			spike(f, l, V(0, 2.55, 0), V(math.sin(a) * 0.36, 2.55 + math.cos(a) * 0.36, 0), 0.18, GOLD, { neon = true })
		end
	end

	PETS.gift = function(f, l)
		legs(f, l, 0.34, 0.5, RED, DRED)
		make(f, l, "block", V(1.35, 1.2, 1.2), C(0, 1.05, 0), RED)
		make(f, l, "block", V(1.5, 0.28, 1.35), C(0, 1.72, 0), DRED)
		make(f, l, "block", V(0.24, 1.22, 1.23), C(0, 1.05, 0), GOLD)
		make(f, l, "block", V(1.38, 0.18, 1.23), C(0, 0.68, 0), GOLD)
		make(f, l, "block", V(0.26, 0.3, 1.38), C(0, 1.73, 0), GOLD)
		for _, x in ipairs({ -1, 1 }) do
			orb(f, l, V(0.62, 0.34, 0.3), V(x * 0.32, 2.05, 0), GOLD, H)
			orb(f, l, V(0.28, 0.14, 0.32), V(x * 0.34, 2.05, 0), rgb(255, 230, 150), H)
			limb(f, l, V(x * 0.7, 1.1, 0), V(x * 0.98, 0.85, -0.1), 0.18, DRED)
		end
		orb(f, l, V(0.28, 0.28, 0.28), V(0, 2.02, 0), GOLD, H)
		face(f, l, 1.25, -0.66, 0.35, 0.3, rgb(60, 90, 160))
	end

	PETS.bear = function(f, l)
		local shade = rgb(215, 228, 245)
		legs(f, l, 0.34, 0.65, SNOW, shade)
		orb(f, l, V(1.2, 1.15, 1.05), V(0, 0.95, 0), SNOW)
		orb(f, l, V(0.72, 0.72, 0.3), V(0, 0.88, -0.43), shade)
		orb(f, l, V(1.35, 1.18, 1.15), V(0, 1.92, -0.05), SNOW, H)
		orb(f, l, V(0.56, 0.4, 0.34), V(0, 1.7, -0.6), shade, H)
		orb(f, l, V(0.22, 0.16, 0.14), V(0, 1.8, -0.78), BLACK, H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.31, 2.02, -0.56), 0.27, rgb(50, 80, 140))
			orb(f, l, V(0.44, 0.44, 0.24), V(x * 0.55, 2.4, -0.05), SNOW, H)
			orb(f, l, V(0.24, 0.24, 0.1), V(x * 0.55, 2.4, -0.17), PINK, H)
			limb(f, l, V(x * 0.55, 1.2, -0.1), V(x * 0.76, 0.75, -0.25), 0.3, SNOW)
		end
		for i = 1, 14 do
			local a = i / 14 * math.pi * 2
			orb(f, l, V(0.3, 0.24, 0.3), V(math.cos(a) * 0.5, 1.4, math.sin(a) * 0.45), i % 2 == 0 and RED or SNOW)
		end
		limb(f, l, V(0.25, 1.32, -0.55), V(0.34, 0.85, -0.62), 0.22, RED)
		hat(f, l, 2.45, 0.8, RED)
	end

	-- козлик: символ 2027 года
	PETS.goat = function(f, l)
		local fur, horn = rgb(250, 242, 228), rgb(205, 160, 95)
		quadruped(f, l, fur, SNOW)
		orb(f, l, V(1.15, 1.1, 1.05), V(0, 1.68, -0.5), fur, H)
		orb(f, l, V(0.66, 0.5, 0.55), V(0, 1.45, -0.96), SNOW, H)
		orb(f, l, V(0.2, 0.12, 0.1), V(0, 1.55, -1.24), PINK, H)
		spike(f, l, V(0, 1.28, -1.0), V(0, 0.82, -1.02), 0.3, SNOW, H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.28, 1.82, -0.96), 0.27, rgb(150, 100, 30))
			spike(f, l, V(x * 0.25, 2.15, -0.45), V(x * 0.45, 2.75, -0.2), 0.28, horn, H)
			spike(f, l, V(x * 0.45, 2.75, -0.2), V(x * 0.68, 2.65, 0.15), 0.12, horn, H)
			limb(f, l, V(x * 0.52, 1.85, -0.45), V(x * 1.0, 1.6, -0.5), 0.24, fur, { head = true, ear = x, pivot = V(x * 0.5, 1.85, -0.45) })
		end
		disc(f, l, 1.12, 0.14, 0.82, RED)
		orb(f, l, V(0.3, 0.3, 0.3), V(0, 0.95, -0.56), GOLD)
		orb(f, l, V(0.08, 0.08, 0.06), V(0, 0.87, -0.7), BLACK)
		orb(f, l, V(0.3, 0.3, 0.3), V(0, 1.05, 0.85), SNOW, { tail = 3 })
	end

	PETS.moroz = function(f, l)
		local blue, deep, skin = rgb(60, 110, 220), rgb(40, 70, 160), rgb(255, 214, 185)
		legs(f, l, 0.25, 0.55, deep, BROWN)
		for i = 0, 6 do disc(f, l, 0.55 + i * 0.16, 0.18, 1.35 - i * 0.09, blue) end
		disc(f, l, 0.52, 0.14, 1.42, SNOW)
		disc(f, l, 1.1, 0.14, 1.04, GOLD)
		orb(f, l, V(1.0, 0.95, 0.95), V(0, 1.95, 0), skin, H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.2, 2.08, -0.44), 0.21, rgb(60, 120, 200))
			orb(f, l, V(0.3, 0.1, 0.12), V(x * 0.21, 2.29, -0.45), SNOW, H)
			orb(f, l, V(0.36, 0.18, 0.2), V(x * 0.16, 1.77, -0.5), SNOW, H)
			limb(f, l, V(x * 0.45, 1.45, 0), V(x * 0.78, 1.0, -0.15), 0.28, blue)
			orb(f, l, V(0.3, 0.3, 0.3), V(x * 0.82, 0.93, -0.17), RED)
		end
		orb(f, l, V(0.18, 0.18, 0.18), V(0, 1.88, -0.52), PINK, H)
		for i = 0, 4 do
			orb(f, l, V(0.82 - i * 0.14, 0.34, 0.34), V(0, 1.66 - i * 0.18, -0.43 - i * 0.04), SNOW, H)
		end
		hat(f, l, 2.38, 0.92, blue)
		limb(f, l, V(0.9, 0.2, -0.2), V(0.9, 2.1, -0.2), 0.11, GOLD)
		orb(f, l, V(0.34, 0.34, 0.34), V(0.9, 2.3, -0.2), rgb(150, 225, 255), { neon = true })
	end

	PETS.snegir = function(f, l)
		local back, belly = rgb(95, 110, 135), rgb(235, 60, 65)
		legs(f, l, 0.24, 0.45, BROWN, GOLD)
		orb(f, l, V(1.35, 1.35, 1.3), V(0, 1.05, 0), back)
		orb(f, l, V(1.15, 1.08, 0.7), V(0, 0.95, -0.38), belly)
		orb(f, l, V(1.0, 0.62, 0.95), V(0, 1.58, -0.08), BLACK, H)
		spike(f, l, V(0, 1.38, -0.68), V(0, 1.3, -0.98), 0.28, rgb(60, 55, 65), H)
		for _, x in ipairs({ -1, 1 }) do
			eye(f, l, V(x * 0.25, 1.55, -0.58), 0.25, rgb(90, 55, 30))
			orb(f, l, V(0.18, 0.11, 0.07), V(x * 0.44, 1.3, -0.62), PINK, H)
			local wing = { flap = x, pivot = V(x * 0.6, 1.25, 0) }
			orb(f, l, V(0.28, 0.75, 0.85), V(x * 0.72, 1.0, 0.05), rgb(45, 45, 60), wing)
			orb(f, l, V(0.3, 0.14, 0.7), V(x * 0.73, 0.98, 0.05), SNOW, wing)
		end
		spike(f, l, V(0, 1.0, 0.55), V(0, 1.2, 1.2), 0.42, BLACK, { tail = 2 })
		hat(f, l, 1.9, 0.7, RED)
	end
end)()

local function folderFor(name)
	return new("Folder", { Name = name, Parent = Workspace.CurrentCamera })
end

local Pet = { enabled = false, kind = PETS[data.pet] and data.pet or "dog" }
do
	local folder, list, conn, at
	local look = Vector3.new(0, 0, -1)
	local function rebuild()
		if folder then folder:Destroy() end
		folder, list = folderFor("VFX_Pet"), {}
		PETS[Pet.kind](folder, list)
		for _, item in ipairs(list) do item.size = item.part.Size end
		-- мультяшная обводка и мягкий свет
		new("Highlight", { Adornee = folder, FillTransparency = 1, OutlineColor = rgb(45, 30, 60), OutlineTransparency = 0.35, DepthMode = Enum.HighlightDepthMode.Occluded, Parent = folder })
		new("PointLight", { Color = rgb(255, 235, 220), Brightness = 0.6, Range = 7, Parent = list[1].part })
	end
	local function step(dt)
		if not folder.Parent then rebuild() end
		local char = LocalPlayer.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then return end
		local goal = (root.CFrame * C(3, 0, 3)).Position
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { char, Workspace.CurrentCamera }
		local hit = Workspace:Raycast(goal + V(0, 4, 0), V(0, -20, 0), params)
		goal = V(goal.X, hit and hit.Position.Y or goal.Y - 3, goal.Z)
		if not at or (at - goal).Magnitude > 60 then at = goal end
		local move = (goal - at) * math.min(dt * 5, 1)
		at = at + move
		local speed = move.Magnitude / math.max(dt, 0.001)
		local running = speed > 1.5
		local dir = running and V(move.X, 0, move.Z) or V(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
		if dir.Magnitude > 0.001 then
			local nextLook = look:Lerp(dir.Unit, math.min(dt * 8, 1))
			if nextLook.Magnitude > 0.01 then look = nextLook.Unit end
		end
		local t = os.clock()
		local hop = running and math.abs(math.sin(t * 11)) * 0.35 or math.sin(t * 2) * 0.04
		if Pet.kind == "owl" or Pet.kind == "cloud" then hop = 1.6 + math.sin(t * 3) * 0.25 end
		local base = CFrame.lookAt(at + V(0, hop, 0), at + V(0, hop, 0) + look)
		local blink = (t % 3.6) < 0.13
		local bob = C(0, math.sin(t * 2.4) * 0.035, 0)
		for _, item in ipairs(list) do
			local cf = item.cf
			if item.swing and running then cf = C(item.pivot) * CFrame.Angles(math.sin(t * 13) * 0.65 * item.swing, 0, 0) * C(-item.pivot) * cf end
			if item.tail then cf = C(math.sin(t * 7 - item.tail * 0.45) * 0.028 * item.tail, 0, 0) * cf end
			if item.ear then cf = C(item.pivot) * CFrame.Angles(0, 0, item.ear * (math.sin(t * 2.1) * 0.05 + (running and math.abs(math.sin(t * 11)) * 0.2 or 0))) * C(-item.pivot) * cf end
			if item.flap then
				local angle = (Pet.kind == "owl" and (math.sin(t * (running and 14 or 7)) * 0.55 + 0.25)) or (math.sin(t * 4) * 0.2)
				cf = C(item.pivot) * CFrame.Angles(0, 0, item.flap * angle) * C(-item.pivot) * cf
			end
			if item.tongue then cf = C(0, math.sin(t * 9) * 0.025, 0) * cf end
			if item.head then cf = bob * cf end
			if item.eye then item.part.Size = blink and V(item.size.X, item.size.Y * 0.12, item.size.Z) or item.size end
			item.part.CFrame = base * cf
		end
	end
	function Pet.Set(kind)
		Pet.kind = kind; data.pet = kind; store()
		if Pet.enabled then rebuild() end
	end
	function Pet.Enable()
		if Pet.enabled then return end
		Pet.enabled, at = true, nil
		rebuild()
		conn = RunService.RenderStepped:Connect(step)
	end
	function Pet.Disable()
		if not Pet.enabled then return end
		Pet.enabled = false
		if conn then conn:Disconnect(); conn = nil end
		if folder then folder:Destroy(); folder = nil end
	end
end

local Hat = { enabled = false, kind = HATS[data.hat] and data.hat or "cone" }
do
	local folder, list, conn
	local function rebuild()
		if folder then folder:Destroy() end
		folder, list = folderFor("VFX_Hat"), {}
		HATS[Hat.kind](folder, list)
	end
	local function step()
		if not folder.Parent then rebuild() end
		local char = LocalPlayer.Character
		local head = char and char:FindFirstChild("Head")
		local cam = Workspace.CurrentCamera
		-- в первом лице шапку прячем, чтобы не закрывала обзор
		local hide = not head or (cam.CFrame.Position - head.Position).Magnitude < 2
		for _, item in ipairs(list) do
			item.part.LocalTransparencyModifier = hide and 1 or 0
			if head then item.part.CFrame = head.CFrame * item.cf end
		end
	end
	function Hat.Set(kind)
		Hat.kind = kind; data.hat = kind; store()
		if Hat.enabled then rebuild() end
	end
	function Hat.Enable()
		if Hat.enabled then return end
		Hat.enabled = true
		rebuild()
		conn = RunService.RenderStepped:Connect(step)
	end
	function Hat.Disable()
		if not Hat.enabled then return end
		Hat.enabled = false
		if conn then conn:Disconnect(); conn = nil end
		if folder then folder:Destroy(); folder = nil end
	end
end

-- карточки ------------------------------------------------------------
local function choose(content, keys, labels, current, pick)
	local map = {}
	for i, key in ipairs(keys) do map[key] = { Label = labels[i] } end
	createPresetGrid(content, 2, keys, map, 3, 30, current, pick)
end
local pets = card(tabPages.Pets, 1, "Питомец")
feature(pets, 1, "Pet", "Питомец", "Бегает за тобой", Pet)
choose(pets, { "dog", "cat", "owl", "cloud", "cactus", "deer", "snowman", "penguin", "ginger", "pelmen", "elka", "gift", "bear", "goat", "moroz", "snegir" }, { "Щенок", "Котёнок", "Сова", "Облачко", "Кактусик", "Оленёнок", "Снеговик", "Пингвин", "Пряник", "Пельмень", "Ёлочка", "Подарок", "Мишка НГ", "Козлик 2027", "Дед Мороз", "Снегирь" }, function() return Pet.kind end, function(k)
	Pet.Set(k)
	if not Pet.enabled then toggles.Pet.Set(true) end
end)
local hats = card(tabPages.Pets, 2, "Шапки")
feature(hats, 1, "Hat", "Шапка", "Видна в 3 лице", Hat)
choose(hats, { "cone", "mandarin", "kabuto", "kitsune", "ears", "sakura", "halo", "witch" }, { "Бамбуковая", "Мандарин", "Самурай", "Кицунэ", "Ушки", "Сакура", "Нимб", "Маг" }, function() return Hat.kind end, function(k)
	Hat.Set(k)
	if not Hat.enabled then toggles.Hat.Set(true) end
end)

local camera = card(tabPages.Misc, 5, "3 лицо")
feature(camera, 1, "Third", "Вид от 3 лица", "Камера за спиной", Third)
zoomSlider = createSlider(camera, 2, "Дальность камеры (колесо мыши)", 4, 60, 1, distance, " ст", function(v) distance = v; data.distance = v; store() end)

-- бинды на все переключатели --------------------------------------------
local binds = card(tabPages.Binds, 1, "Бинды (Backspace убирает)")
local waiting, buttons = nil, {}
local function show(id)
	buttons[id].Text = data.binds[id] or "Нет"
end
for i, f in ipairs(Features) do
	if f.id ~= "AntiLag" then -- у анти-лага свой бинд
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = i, Parent = binds })
		new("TextLabel", { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -140, 1, 0), BackgroundTransparency = 1, Text = f.title, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = row })
		local b = new("TextButton", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(120, 28), BackgroundColor3 = M.SurfaceAlt, AutoButtonColor = false, Text = "", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = M.Text, Parent = row })
		corner(b, 8)
		buttons[f.id] = b
		show(f.id)
		b.Activated:Connect(function()
			if waiting then show(waiting) end
			waiting = f.id
			b.Text = "Нажми..."
		end)
	end
end
local conn = UserInputService.InputBegan:Connect(function(input, processed)
	if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
	local key = input.KeyCode
	if waiting then
		local id = waiting
		waiting = nil
		if key == Enum.KeyCode.Backspace then data.binds[id] = nil
		elseif key ~= Enum.KeyCode.Escape and key ~= Enum.KeyCode.Unknown and key ~= Config.MenuKey and key ~= Config.Zoom.Key then data.binds[id] = key.Name end
		show(id); store()
		return
	end
	if processed or UserInputService:GetFocusedTextBox() then return end
	for id, name in pairs(data.binds) do
		if name == key.Name and toggles[id] then toggles[id].Set(not toggles[id].Get()) end
	end
end)
gui.Destroying:Connect(function() conn:Disconnect() end)
end)()

-- космос: тёмное стекло и звёзды
local SPACE = Color3.fromRGB(5, 5, 12)
window.BackgroundColor3, window.BackgroundTransparency = SPACE, 0.06
topBar.BackgroundTransparency = 1
tabBar.BackgroundTransparency = 1
for _, d in ipairs(window:GetDescendants()) do
	if d:IsA("Frame") or d:IsA("TextButton") or d:IsA("TextLabel") then
		if d.BackgroundTransparency == 0 and d.BackgroundColor3 == M.Surface then
			d.BackgroundColor3, d.BackgroundTransparency = Color3.fromRGB(16, 16, 28), 0.35
		end
	end
end
moon:FindFirstChildOfClass("Frame").BackgroundColor3 = SPACE
if stroke then stroke.Color, stroke.Transparency = Color3.fromRGB(150, 160, 255), 0.7 end

local sky = new("Frame", { Name = "Stars", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 0, Parent = window })
-- лёгкая туманность сверху вниз
local nebula = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(70, 50, 150), BorderSizePixel = 0, Parent = sky })
corner(nebula, 18)
new("UIGradient", { Rotation = 55, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.82), NumberSequenceKeypoint.new(0.45, 1), NumberSequenceKeypoint.new(1, 0.86) }), Parent = nebula })

local rng = Random.new()
local starColors = { Color3.new(1, 1, 1), Color3.fromRGB(180, 200, 255), Color3.fromRGB(215, 190, 255), Color3.fromRGB(255, 235, 200) }
local stars = {}
for i = 1, 90 do
	local size = i <= 8 and 3 or rng:NextInteger(1, 2)
	local f = new("Frame", { Size = UDim2.fromOffset(size, size), BackgroundColor3 = starColors[rng:NextInteger(1, #starColors)], BorderSizePixel = 0, ZIndex = 2, Parent = sky })
	f:SetAttribute("NoTheme", true)
	corner(f, 2)
	stars[i] = { frame = f, x = rng:NextNumber(), y = rng:NextNumber(), phase = rng:NextNumber(0, 6.28), blink = rng:NextNumber(0.6, 2.2), drift = size * 0.002 }
end

local starTime = 0
local starConn = RunService.Heartbeat:Connect(function(dt)
	if not window.Visible then return end
	starTime = starTime + dt
	for _, st in ipairs(stars) do
		st.y = (st.y + st.drift * dt) % 1
		st.frame.Position = UDim2.fromScale(st.x, st.y)
		st.frame.BackgroundTransparency = 0.45 + 0.4 * math.sin(starTime * st.blink + st.phase)
	end
end)
gui.Destroying:Connect(function() starConn:Disconnect() end)

local frames, acc = 0, 0
local heartbeat = RunService.Heartbeat:Connect(function(dt)
	frames = frames + 1
	acc = acc + dt
	if acc < 0.5 then return end
	local fps = math.floor(frames / acc + 0.5)
	frames, acc = 0, 0
	if not window.Visible then return end
	local on = {}
	for _, f in ipairs(Features) do if toggles[f.id] and toggles[f.id].Get() then table.insert(on, f.title) end end
	updateWelcome(fps, on)
	info.Text = '<b><font color="#FFFFFF" size="14">Neon Status: ' .. (#on > 0 and "ACTIVE" or "IDLE") .. "</font></b>\nFPS: " .. fps .. " | Функций: " .. #on .. "/" .. #Features .. "\n" .. (#on > 0 and table.concat(on, ", ") or "Всё выключено")
	for _, show in ipairs(dropdowns) do show() end
end)

for _, d in ipairs(body:GetDescendants()) do
	if d:IsA("TextLabel") and d.Text:find("Сохранение", 1, true) then d.TextTransparency = 1 end
end

-- поиск
local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = M.Surface, LayoutOrder = -1, Parent = tabBar })
corner(holder, 12)
new("UIStroke", { Color = LINE, Thickness = 1, Parent = holder })
box(holder, 18, 18, 10, 10, false, 5); box(holder, 24, 24, 6, 1, true, 1, 45)
local search = new("TextBox", { Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -42, 1, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Поиск", ClearTextOnFocus = false, Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = M.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = holder })
local function lower(text)
	local out = {}
	for _, code in utf8.codes(string.lower(text)) do
		if code >= 0x410 and code <= 0x42F then code = code + 32 elseif code == 0x401 then code = 0x451 end
		table.insert(out, utf8.char(code))
	end
	return table.concat(out)
end
local marked
search:GetPropertyChangedSignal("Text"):Connect(function()
	if marked then marked:Destroy(); marked = nil end
	local query = lower(search.Text)
	if utf8.len(query) < 2 then return end
	for id, page in pairs(tabPages) do
		for _, d in ipairs(page:GetDescendants()) do
			if (d:IsA("TextLabel") or d:IsA("TextButton")) and lower(d.Text):find(query, 1, true) then
				switchTab(id)
				local up = d.Parent
				while up and up ~= page do up.Visible = true; up = up.Parent end
				marked = new("UIStroke", { Color = M.Text, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = d.Parent })
				task.defer(function()
					body.CanvasPosition = Vector2.new(0, math.max(body.CanvasPosition.Y + (d.AbsolutePosition.Y - body.AbsolutePosition.Y) - 40, 0))
				end)
				return
			end
		end
	end
end)

-- анимации: выезд страницы, подсветка и нажатие кнопок
local smooth = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local quick = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
for _, page in pairs(tabPages) do
	local pad = new("UIPadding", { Parent = page })
	page:GetPropertyChangedSignal("Visible"):Connect(function()
		if not page.Visible then return end
		body.CanvasPosition = Vector2.zero
		pad.PaddingTop, pad.PaddingLeft = UDim.new(0, 28), UDim.new(0, 14)
		TweenService:Create(pad, smooth, { PaddingTop = UDim.new(0, 0), PaddingLeft = UDim.new(0, 0) }):Play()
	end)
end
local function animate(b)
	if not b:IsA("TextButton") or b:FindFirstChildOfClass("UIScale") then return end
	local row = b.Text == "" and b.BackgroundTransparency == 1 and b.Size.Y.Offset >= 40
	local press = new("UIScale", { Parent = b })
	local function to(v) TweenService:Create(press, quick, { Scale = v }):Play() end
	local function glow(v)
		if row then TweenService:Create(b, quick, { BackgroundTransparency = v }):Play() end
	end
	if row then b.BackgroundColor3 = Color3.fromRGB(150, 150, 255) end
	b.MouseEnter:Connect(function() glow(0.92) end)
	b.MouseLeave:Connect(function() glow(1); to(1) end)
	b.MouseButton1Down:Connect(function() to(0.97) end)
	b.MouseButton1Up:Connect(function() to(1) end)
end
for _, d in ipairs(window:GetDescendants()) do animate(d) end
window.DescendantAdded:Connect(function(d) task.defer(animate, d) end)

switchTab("Welcome")
gui.Destroying:Connect(function() heartbeat:Disconnect() end)
end)()
