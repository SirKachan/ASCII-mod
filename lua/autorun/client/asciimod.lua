local CHARSET_PRESETS = {
	{ key = "cs_classic",  set = ".:-=+*#%@" },
	{ key = "cs_detailed", set = ".'`^,:Il!i><~+_-?][}{1)(|/tfjrxnuvczXYUJCLQ0OZmwqpdbkhao*#MW&8%B@$" },
	{ key = "cs_minimal",  set = ".:#@" },
	{ key = "cs_circles",  set = ".,:oO08@" },
	{ key = "cs_binary",   set = "10" },
	{ key = "cs_blocks",   set = "░▒▓█" },
	{ key = "cs_letters",  set = "iltfcoxzwmWM@" },
	{ key = "cs_digits",   set = "1742356908" },
	{ key = "cs_bars",     set = "▁▂▃▄▅▆▇█" },
	{ key = "cs_punct",    set = ".,:!?%&#@" },
	{ key = "cs_symbols",  set = "-~+=<>*x#&@" },
	{ key = "cs_strokes",  set = "'-_~=+*#%@" },
}
local DEFAULT_CHARSET = CHARSET_PRESETS[1].set

local FONT_CHOICES = {
	"Lucida Console",
	"Consolas",
	"Courier New",
	"DejaVu Sans Mono",
	"Cascadia Mono",
}

local STAB_MIX = 0.1

local LANG = {
	en = {
		desc = "The world is drawn with ASCII characters.",
		enable = "Enable",
		style = "Style",
		columns = "Characters per line",
		columns_help = "Values below 8 act as 8. Above ~250 heavily impacts FPS.",
		colored = "Colored characters",
		colored_help = "Disabled — monochrome using the color picked below.",
		colorlum = "Character color brightness",
		colorlum_help = "Lightness of the cell tint. Scene brightness is shown only by character density.",
		saturation = "Saturation",
		sharpen = "Sharpness",
		sharpen_help = "Boosts contrast between neighboring cells.",
		edges = "Object outlines",
		edges_help = "Object borders are drawn with | / - characters. 0 — off, 0.6-0.8 works well.",
		smooth = "Cell color averaging",
		smooth_help = "Cell color is averaged over its whole area: less noise and flicker.",
		mono_help = "Character color in monochrome mode.",
		bg_help = "Background color. Light background + inverted brightness = paper look.",
		charset = "Character set",
		charset_entry = "Custom characters (dark to light)",
		charset_reset = "Reset character set",
		font = "Font",
		gamma = "Brightness (gamma)",
		invert = "Invert brightness",
		bg_alpha = "Background opacity",
		bg_alpha_help = "Below 255 the real world shows through the characters.",
		rate = "Update rate (Hz)",
		rate_help = "0 — every frame. Limiting saves FPS and gives a retro feel.",
		reset_all = "Reset all settings",
		bind_hint = "Console: asciimod_toggle — quick toggle, e.g. bind F6 asciimod_toggle",
		style_none = "None",
		style_terminal = "Terminal",
		style_newspaper = "Newspaper",
		style_matrix = "Matrix",
		style_retro = "Retro PC",
		style_blueprint = "Blueprint",
		style_neon = "Neon",
		cs_classic = "Classic",
		cs_detailed = "Detailed",
		cs_minimal = "Minimal",
		cs_circles = "Circles",
		cs_binary = "Binary",
		cs_blocks = "Blocks",
		cs_letters = "Letters",
		cs_digits = "Digits",
		cs_bars = "Bars",
		cs_punct = "Punctuation",
		cs_symbols = "Symbols",
		cs_strokes = "Strokes",
		cs_custom = "Custom",
	},
	ru = {
		desc = "Мир рисуется ASCII-символами.",
		enable = "Включить",
		style = "Стиль",
		columns = "Количество символов в строке",
		columns_help = "Значения меньше 8 работают как 8. Больше ~250 заметно бьёт по FPS.",
		colored = "Цветные символы",
		colored_help = "Выключено — монохром с цветом, выбранным ниже.",
		colorlum = "Яркость цвета символов",
		colorlum_help = "Светлота оттенка ячейки. Яркость сцены передаётся только плотностью символов.",
		saturation = "Насыщенность",
		sharpen = "Резкость",
		sharpen_help = "Усиливает контраст между соседними ячейками.",
		edges = "Контуры объектов",
		edges_help = "Границы объектов рисуются символами | / -. 0 — выключено, 0.6-0.8 — оптимально.",
		smooth = "Усреднение цвета ячеек",
		smooth_help = "Цвет ячейки — среднее по всей её площади: меньше шума и мерцания.",
		mono_help = "Цвет символов в монохромном режиме.",
		bg_help = "Цвет фона. Светлый фон + инверсия яркости = режим «бумага».",
		charset = "Набор символов",
		charset_entry = "Свои символы (от тёмного к светлому)",
		charset_reset = "Сбросить набор символов",
		font = "Шрифт",
		gamma = "Яркость (гамма)",
		invert = "Инвертировать яркость",
		bg_alpha = "Непрозрачность фона",
		bg_alpha_help = "Меньше 255 — сквозь символы просвечивает обычный мир.",
		rate = "Частота обновления (Гц)",
		rate_help = "0 — каждый кадр. Ограничение экономит FPS и даёт «ретро»-рывки.",
		reset_all = "Сбросить все настройки",
		bind_hint = "Консоль: asciimod_toggle — быстрое переключение, например bind F6 asciimod_toggle",
		style_none = "Нет",
		style_terminal = "Терминал",
		style_newspaper = "Газета",
		style_matrix = "Матрица",
		style_retro = "Ретро ПК",
		style_blueprint = "Чертёж",
		style_neon = "Неон",
		cs_classic = "Классика",
		cs_detailed = "Подробный",
		cs_minimal = "Минимализм",
		cs_circles = "Кружки",
		cs_binary = "Бинарный",
		cs_blocks = "Блоки",
		cs_letters = "Буквы",
		cs_digits = "Цифры",
		cs_bars = "Столбики",
		cs_punct = "Пунктуация",
		cs_symbols = "Символы",
		cs_strokes = "Штрихи",
		cs_custom = "Свои символы",
	},
	de = {
		desc = "Die Welt wird aus ASCII-Zeichen gezeichnet.",
		enable = "Aktivieren",
		style = "Stil",
		columns = "Zeichen pro Zeile",
		columns_help = "Werte unter 8 wirken wie 8. Über ~250 kostet viel FPS.",
		colored = "Farbige Zeichen",
		colored_help = "Aus — Monochrom mit der unten gewählten Farbe.",
		colorlum = "Helligkeit der Zeichenfarbe",
		colorlum_help = "Helligkeit des Farbtons. Die Szenenhelligkeit zeigt nur die Zeichendichte.",
		saturation = "Sättigung",
		sharpen = "Schärfe",
		sharpen_help = "Erhöht den Kontrast zwischen Nachbarzellen.",
		edges = "Objektkonturen",
		edges_help = "Kanten werden mit | / - gezeichnet. 0 — aus, 0.6-0.8 empfohlen.",
		smooth = "Zellfarbe mitteln",
		smooth_help = "Zellfarbe ist der Durchschnitt der ganzen Zelle: weniger Rauschen und Flimmern.",
		mono_help = "Zeichenfarbe im Monochrom-Modus.",
		bg_help = "Hintergrundfarbe. Heller Hintergrund + invertierte Helligkeit = Papier-Look.",
		charset = "Zeichensatz",
		charset_entry = "Eigene Zeichen (dunkel nach hell)",
		charset_reset = "Zeichensatz zurücksetzen",
		font = "Schriftart",
		gamma = "Helligkeit (Gamma)",
		invert = "Helligkeit invertieren",
		bg_alpha = "Hintergrund-Deckkraft",
		bg_alpha_help = "Unter 255 scheint die echte Welt durch.",
		rate = "Aktualisierungsrate (Hz)",
		rate_help = "0 — jedes Frame. Begrenzen spart FPS.",
		reset_all = "Alle Einstellungen zurücksetzen",
		bind_hint = "Konsole: asciimod_toggle — z.B. bind F6 asciimod_toggle",
		style_none = "Kein",
		style_terminal = "Terminal",
		style_newspaper = "Zeitung",
		style_matrix = "Matrix",
		style_retro = "Retro-PC",
		style_blueprint = "Blaupause",
		style_neon = "Neon",
		cs_classic = "Klassisch",
		cs_detailed = "Detailliert",
		cs_minimal = "Minimal",
		cs_circles = "Kreise",
		cs_binary = "Binär",
		cs_blocks = "Blöcke",
		cs_letters = "Buchstaben",
		cs_digits = "Ziffern",
		cs_bars = "Balken",
		cs_punct = "Zeichensetzung",
		cs_symbols = "Symbole",
		cs_strokes = "Striche",
		cs_custom = "Eigene Zeichen",
	},
	fr = {
		desc = "Le monde est dessiné en caractères ASCII.",
		enable = "Activer",
		style = "Style",
		columns = "Caractères par ligne",
		columns_help = "Les valeurs sous 8 agissent comme 8. Au-dessus de ~250, gros impact sur les FPS.",
		colored = "Caractères colorés",
		colored_help = "Désactivé — monochrome avec la couleur choisie ci-dessous.",
		colorlum = "Luminosité des couleurs",
		colorlum_help = "Clarté de la teinte. La luminosité de la scène n'est montrée que par la densité des caractères.",
		saturation = "Saturation",
		sharpen = "Netteté",
		sharpen_help = "Renforce le contraste entre cellules voisines.",
		edges = "Contours des objets",
		edges_help = "Les bords sont dessinés avec | / -. 0 — désactivé, 0.6-0.8 recommandé.",
		smooth = "Moyenne des couleurs",
		smooth_help = "La couleur d'une cellule est moyennée sur toute sa surface : moins de bruit.",
		mono_help = "Couleur des caractères en mode monochrome.",
		bg_help = "Couleur de fond. Fond clair + luminosité inversée = effet papier.",
		charset = "Jeu de caractères",
		charset_entry = "Caractères personnalisés (sombre vers clair)",
		charset_reset = "Réinitialiser le jeu de caractères",
		font = "Police",
		gamma = "Luminosité (gamma)",
		invert = "Inverser la luminosité",
		bg_alpha = "Opacité du fond",
		bg_alpha_help = "Sous 255, le monde réel transparaît.",
		rate = "Fréquence de mise à jour (Hz)",
		rate_help = "0 — chaque image. Limiter économise des FPS.",
		reset_all = "Réinitialiser tous les réglages",
		bind_hint = "Console : asciimod_toggle — ex. bind F6 asciimod_toggle",
		style_none = "Aucun",
		style_terminal = "Terminal",
		style_newspaper = "Journal",
		style_matrix = "Matrice",
		style_retro = "PC rétro",
		style_blueprint = "Plan technique",
		style_neon = "Néon",
		cs_classic = "Classique",
		cs_detailed = "Détaillé",
		cs_minimal = "Minimal",
		cs_circles = "Cercles",
		cs_binary = "Binaire",
		cs_blocks = "Blocs",
		cs_letters = "Lettres",
		cs_digits = "Chiffres",
		cs_bars = "Barres",
		cs_punct = "Ponctuation",
		cs_symbols = "Symboles",
		cs_strokes = "Traits",
		cs_custom = "Personnalisé",
	},
	es = {
		desc = "El mundo se dibuja con caracteres ASCII.",
		enable = "Activar",
		style = "Estilo",
		columns = "Caracteres por línea",
		columns_help = "Los valores menores de 8 actúan como 8. Más de ~250 afecta mucho a los FPS.",
		colored = "Caracteres de colores",
		colored_help = "Desactivado — monocromo con el color elegido abajo.",
		colorlum = "Brillo del color",
		colorlum_help = "Claridad del tono. El brillo de la escena se muestra solo con la densidad de caracteres.",
		saturation = "Saturación",
		sharpen = "Nitidez",
		sharpen_help = "Aumenta el contraste entre celdas vecinas.",
		edges = "Contornos de objetos",
		edges_help = "Los bordes se dibujan con | / -. 0 — desactivado, 0.6-0.8 recomendado.",
		smooth = "Promediado de color",
		smooth_help = "El color de la celda es el promedio de toda su área: menos ruido.",
		mono_help = "Color de los caracteres en modo monocromo.",
		bg_help = "Color de fondo. Fondo claro + brillo invertido = efecto papel.",
		charset = "Juego de caracteres",
		charset_entry = "Caracteres propios (de oscuro a claro)",
		charset_reset = "Restablecer juego de caracteres",
		font = "Fuente",
		gamma = "Brillo (gamma)",
		invert = "Invertir brillo",
		bg_alpha = "Opacidad del fondo",
		bg_alpha_help = "Por debajo de 255 se transparenta el mundo real.",
		rate = "Frecuencia de actualización (Hz)",
		rate_help = "0 — cada fotograma. Limitar ahorra FPS.",
		reset_all = "Restablecer todos los ajustes",
		bind_hint = "Consola: asciimod_toggle — p. ej. bind F6 asciimod_toggle",
		style_none = "Ninguno",
		style_terminal = "Terminal",
		style_newspaper = "Periódico",
		style_matrix = "Matriz",
		style_retro = "PC retro",
		style_blueprint = "Plano técnico",
		style_neon = "Neón",
		cs_classic = "Clásico",
		cs_detailed = "Detallado",
		cs_minimal = "Mínimo",
		cs_circles = "Círculos",
		cs_binary = "Binario",
		cs_blocks = "Bloques",
		cs_letters = "Letras",
		cs_digits = "Dígitos",
		cs_bars = "Barras",
		cs_punct = "Puntuación",
		cs_symbols = "Símbolos",
		cs_strokes = "Trazos",
		cs_custom = "Personalizado",
	},
}

local function L(key)
	local cv = GetConVar("gmod_language")
	local lang = cv and cv:GetString() or "en"
	local t = LANG[lang] or LANG.en
	return t[key] or LANG.en[key] or key
end

local cvEnabled = CreateClientConVar("asciimod_enabled", "0", true, false, "Enable the ASCII post-processing effect")
local cvColumns = CreateClientConVar("asciimod_columns", "120", true, false, "Characters per line", 0, 500)
local cvColored = CreateClientConVar("asciimod_colored", "1", true, false, "Color characters with world colors (0 - monochrome)")
local cvMonoR   = CreateClientConVar("asciimod_mono_r", "120", true, false, "Monochrome color: red", 0, 255)
local cvMonoG   = CreateClientConVar("asciimod_mono_g", "255", true, false, "Monochrome color: green", 0, 255)
local cvMonoB   = CreateClientConVar("asciimod_mono_b", "120", true, false, "Monochrome color: blue", 0, 255)
local cvBgR     = CreateClientConVar("asciimod_bg_r", "0", true, false, "Background color: red", 0, 255)
local cvBgG     = CreateClientConVar("asciimod_bg_g", "0", true, false, "Background color: green", 0, 255)
local cvBgB     = CreateClientConVar("asciimod_bg_b", "0", true, false, "Background color: blue", 0, 255)
local cvCharset = CreateClientConVar("asciimod_charset", DEFAULT_CHARSET, true, false, "Character set from dark to light")
local cvFont    = CreateClientConVar("asciimod_font", FONT_CHOICES[1], true, false, "Monospace font")
local cvGamma   = CreateClientConVar("asciimod_gamma", "1", true, false, "Brightness curve: >1 lighter, <1 darker", 0.2, 2.5)
local cvInvert  = CreateClientConVar("asciimod_invert", "0", true, false, "Invert brightness")
local cvBgAlpha = CreateClientConVar("asciimod_background", "255", true, false, "Background opacity", 0, 255)
local cvRate    = CreateClientConVar("asciimod_rate", "0", true, false, "Grid update rate in Hz (0 - every frame)", 0, 144)
local cvColorLum = CreateClientConVar("asciimod_colorlum", "0.8", true, false, "Lightness of character colors", 0.2, 1)
local cvSat     = CreateClientConVar("asciimod_saturation", "1", true, false, "Saturation of colored characters", 0, 2)
local cvSmooth  = CreateClientConVar("asciimod_smooth", "1", true, false, "Average cell color over its whole area")
local cvSharpen = CreateClientConVar("asciimod_sharpen", "0.5", true, false, "Contrast boost between neighboring cells", 0, 3)
local cvEdges   = CreateClientConVar("asciimod_edges", "0", true, false, "Outline characters on object borders: 0 - off, 1 - max sensitivity", 0, 1)

local ALL_CONVARS = {
	cvEnabled, cvColumns, cvColored, cvMonoR, cvMonoG, cvMonoB,
	cvBgR, cvBgG, cvBgB, cvCharset, cvFont, cvGamma, cvInvert,
	cvBgAlpha, cvRate, cvColorLum, cvSat, cvSmooth, cvSharpen, cvEdges,
}

local RT_SIZE = 512
local rt = GetRenderTarget("ASCIImod_RT", RT_SIZE, RT_SIZE)
local rtBlur = GetRenderTarget("ASCIImod_RT_Blur", RT_SIZE, RT_SIZE)

local screenMat = CreateMaterial("ASCIImod_ScreenMat", "UnlitGeneric", {
	["$basetexture"] = "_rt_FullFrameFB",
	["$vertexcolor"] = 1,
	["$vertexalpha"] = 1,
	["$ignorez"] = 1,
})

local downMat = CreateMaterial("ASCIImod_DownMat", "UnlitGeneric", {
	["$basetexture"] = "_rt_FullFrameFB",
	["$vertexcolor"] = 1,
	["$vertexalpha"] = 1,
	["$ignorez"] = 1,
})

local TONEMAP_ONE = Vector(1, 1, 1)

local grid = { key = "", font = "", cols = 0, rows = 0, cw = 0, ch = 0 }
local fontsCreated = {}

local function UpdateGrid()
	local want = math.Clamp(cvColumns:GetInt(), 8, 500)
	local family = cvFont:GetString()
	if family == "" then family = FONT_CHOICES[1] end

	local key = want .. "|" .. family .. "|" .. ScrW() .. "x" .. ScrH()
	if key == grid.key then return end

	local cellW = ScrW() / want
	local size = math.max(math.Round(cellW * 1.6), 5)
	local fontId = string.gsub(family, "%W", "") .. "_" .. size
	local fontName = "ASCIImod_" .. fontId

	if not fontsCreated[fontId] then
		surface.CreateFont(fontName, {
			font = family,
			size = size,
			weight = 500,
			antialias = false,
		})
		fontsCreated[fontId] = true
	end

	surface.SetFont(fontName)
	local cw, ch = surface.GetTextSize("W")
	if cw < 1 then cw = 1 end
	if ch < 1 then ch = 1 end

	grid.key = key
	grid.font = fontName
	grid.cw = cw
	grid.ch = ch
	grid.cols = math.min(math.ceil(ScrW() / cw), RT_SIZE)
	grid.rows = math.min(math.ceil(ScrH() / ch), RT_SIZE)
end

local ramp, rampN, rampKey = {}, 0, nil

local function UpdateRamp()
	local set = cvCharset:GetString()
	if set == "" then set = DEFAULT_CHARSET end
	if set == rampKey then return end
	rampKey = set

	local full = " " .. set
	ramp = {}

	local ok = pcall(function()
		for _, cp in utf8.codes(full) do
			ramp[#ramp + 1] = utf8.char(cp)
		end
	end)
	if not ok then
		ramp = {}
		for i = 1, #full do
			ramp[i] = string.sub(full, i, i)
		end
	end

	rampN = #ramp
end

local rawR, rawG, rawB = {}, {}, {}
local emaR, emaG, emaB = {}, {}, {}
local bufR, bufG, bufB, bufL = {}, {}, {}, {}
local colR, colG, colB = {}, {}, {}
local floor = math.floor

local capturedKey = ""
local nextCapture = 0
local hasCapture = false
local shotKey, shotKeyNext = nil, 0

local function ScreenshotPending(now)
	if now >= shotKeyNext then
		shotKeyNext = now + 2
		local bind = input.LookupBinding("jpeg") or input.LookupBinding("screenshot")
		shotKey = bind and input.GetKeyCode(bind) or nil
	end

	if shotKey and shotKey > 0 and input.IsButtonDown(shotKey) then return true end

	local ply = LocalPlayer()
	if IsValid(ply) then
		local wep = ply:GetActiveWeapon()
		if IsValid(wep) and wep:GetClass() == "gmod_camera" and input.IsMouseDown(MOUSE_LEFT) then
			return true
		end
	end

	return false
end

local capLUT, capLUTgamma = {}, 0
local calGamma = 2.2
local calMedians, calCount = {}, 0
local CAL_SAMPLES = 8
local lastSmooth = nil
local probeIdxs, probeTrue = {}, {}

local function RebuildCaptureLUT(g)
	if math.abs(g - capLUTgamma) < 0.01 then return end
	capLUTgamma = g

	for v = 0, 255 do
		capLUT[v + 1] = 255 * ((v / 255) ^ g)
	end
end

hook.Add("RenderScreenspaceEffects", "ASCIImod", function()
	if not cvEnabled:GetBool() then return end
	if GAMEMODE and GAMEMODE.PostProcessPermitted and not GAMEMODE:PostProcessPermitted("asciimod") then return end

	UpdateGrid()
	UpdateRamp()

	local cols, rows = grid.cols, grid.rows
	if cols < 1 or rows < 1 or rampN < 2 then return end

	local rate = cvRate:GetInt()
	local now = RealTime()

	local smoothOn = cvSmooth:GetBool()
	if smoothOn ~= lastSmooth then
		lastSmooth = smoothOn
		calMedians, calCount = {}, 0
	end

	local skipCapture = ScreenshotPending(now)

	if not skipCapture and (capturedKey ~= grid.key or rate <= 0 or now >= nextCapture) then
		local freshGrid = capturedKey ~= grid.key
		capturedKey = grid.key
		if rate > 0 then nextCapture = now + 1 / rate end

		local probeCount = 0
		if calCount < CAL_SAMPLES then
			render.CapturePixels()
			for py = 1, 5 do
				local gy = floor(rows * py / 6)
				local sy = floor((gy + 0.5) * grid.ch)
				for px = 1, 8 do
					local gx = floor(cols * px / 9)
					local r, g, b = render.ReadPixel(floor((gx + 0.5) * grid.cw), sy)
					probeCount = probeCount + 1
					probeIdxs[probeCount] = gy * cols + gx + 1
					probeTrue[probeCount] = (r * 0.2126 + g * 0.7152 + b * 0.0722) / 255
				end
			end
		end

		render.UpdateScreenEffectTexture()
		screenMat:SetTexture("$basetexture", render.GetScreenEffectTexture())

		local oldToneMap = render.GetToneMappingScaleLinear()
		render.SetToneMappingScaleLinear(TONEMAP_ONE)

		local srcMat = screenMat
		if smoothOn then
			render.PushRenderTarget(rtBlur)
				cam.Start2D()
					surface.SetDrawColor(255, 255, 255, 255)
					surface.SetMaterial(screenMat)
					surface.DrawTexturedRect(0, 0, RT_SIZE, RT_SIZE)
				cam.End2D()

				local blurX = math.Clamp(RT_SIZE / cols * 0.5, 1, 8)
				local blurY = math.Clamp(RT_SIZE / rows * 0.5, 1, 8)
				render.BlurRenderTarget(rtBlur, blurX, blurY, 1)
			render.PopRenderTarget()

			downMat:SetTexture("$basetexture", rtBlur)
			srcMat = downMat
		end

		render.PushRenderTarget(rt)
			cam.Start2D()
				surface.SetDrawColor(255, 255, 255, 255)
				surface.SetMaterial(srcMat)
				surface.DrawTexturedRect(0, 0, cols, rows)

				render.CapturePixels()
				local i = 1
				for y = 0, rows - 1 do
					for x = 0, cols - 1 do
						local r, g, b = render.ReadPixel(x, y)
						rawR[i], rawG[i], rawB[i] = r, g, b
						i = i + 1
					end
				end
			cam.End2D()
		render.PopRenderTarget()

		render.SetToneMappingScaleLinear(oldToneMap)

		if probeCount > 0 then
			local fits, nf = {}, 0
			for k = 1, probeCount do
				local bi = probeIdxs[k]
				local rawL = (rawR[bi] * 0.2126 + rawG[bi] * 0.7152 + rawB[bi] * 0.0722) / 255
				local trueL = probeTrue[k]
				if rawL > 0.03 and rawL < 0.97 and trueL > 0.01 and trueL < 0.99 then
					local fit = math.log(trueL) / math.log(rawL)
					if fit > 0.5 and fit < 6 then
						nf = nf + 1
						fits[nf] = fit
					end
				end
			end
			if nf >= 8 then
				table.sort(fits)
				calCount = calCount + 1
				calMedians[calCount] = fits[floor(nf / 2) + 1]

				local sorted = {}
				for k = 1, calCount do sorted[k] = calMedians[k] end
				table.sort(sorted)
				calGamma = sorted[floor(calCount / 2) + 1]
			end
		end

		RebuildCaptureLUT(calGamma)

		local n = cols * rows
		for i = 1, n do
			local nr = capLUT[rawR[i] + 1]
			local ng = capLUT[rawG[i] + 1]
			local nb = capLUT[rawB[i] + 1]
			local pr = emaR[i]
			if freshGrid or pr == nil then
				emaR[i], emaG[i], emaB[i] = nr, ng, nb
			else
				local pg, pb = emaG[i], emaB[i]
				local dr = nr - pr
				local dg = ng - pg
				local db = nb - pb
				if dr < 0 then dr = -dr end
				if dg < 0 then dg = -dg end
				if db < 0 then db = -db end
				local dmax = dr
				if dg > dmax then dmax = dg end
				if db > dmax then dmax = db end

				local a = STAB_MIX + dmax * 0.033
				if a > 1 then a = 1 end
				emaR[i] = pr + (nr - pr) * a
				emaG[i] = pg + (ng - pg) * a
				emaB[i] = pb + (nb - pb) * a
			end
		end

		local sharpen = math.Clamp(cvSharpen:GetFloat(), 0, 3)
		if sharpen > 0 then
			local i = 1
			for y = 0, rows - 1 do
				for x = 0, cols - 1 do
					local il = x > 0 and i - 1 or i
					local ir = x < cols - 1 and i + 1 or i
					local iu = y > 0 and i - cols or i
					local id = y < rows - 1 and i + cols or i

					local v = emaR[i] + (emaR[i] - (emaR[il] + emaR[ir] + emaR[iu] + emaR[id]) * 0.25) * sharpen
					bufR[i] = v < 0 and 0 or (v > 255 and 255 or v)
					v = emaG[i] + (emaG[i] - (emaG[il] + emaG[ir] + emaG[iu] + emaG[id]) * 0.25) * sharpen
					bufG[i] = v < 0 and 0 or (v > 255 and 255 or v)
					v = emaB[i] + (emaB[i] - (emaB[il] + emaB[ir] + emaB[iu] + emaB[id]) * 0.25) * sharpen
					bufB[i] = v < 0 and 0 or (v > 255 and 255 or v)

					i = i + 1
				end
			end
		else
			for i = 1, n do
				bufR[i], bufG[i], bufB[i] = emaR[i], emaG[i], emaB[i]
			end
		end

		for i = 1, n do
			bufL[i] = (bufR[i] * 0.2126 + bufG[i] * 0.7152 + bufB[i] * 0.0722) / 255
		end

		local colorLum = math.Clamp(cvColorLum:GetFloat(), 0.2, 1) * 255
		local satMul = math.Clamp(cvSat:GetFloat(), 0, 2)
		for i = 1, n do
			local r, g, b = bufR[i], bufG[i], bufB[i]
			local maxc = r
			if g > maxc then maxc = g end
			if b > maxc then maxc = b end
			local minc = r
			if g < minc then minc = g end
			if b < minc then minc = b end
			local d = maxc - minc

			local s = 0
			if maxc > 1 then s = d / maxc end
			if s <= 0.02 then
				s = 0
			else
				s = (s - 0.02) / (s + 0.10)
			end
			s = s * satMul
			if s > 1 then s = 1 end

			if d < 0.5 or s <= 0 then
				colR[i], colG[i], colB[i] = colorLum, colorLum, colorLum
			else
				local h
				if maxc == r then
					h = (g - b) / d
					if h < 0 then h = h + 6 end
				elseif maxc == g then
					h = (b - r) / d + 2
				else
					h = (r - g) / d + 4
				end

				local c = colorLum * s
				local x = c * (1 - math.abs(h % 2 - 1))
				local m = colorLum - c
				local rr, gg, bb
				if h < 1 then rr, gg, bb = c, x, 0
				elseif h < 2 then rr, gg, bb = x, c, 0
				elseif h < 3 then rr, gg, bb = 0, c, x
				elseif h < 4 then rr, gg, bb = 0, x, c
				elseif h < 5 then rr, gg, bb = x, 0, c
				else rr, gg, bb = c, 0, x end
				colR[i], colG[i], colB[i] = rr + m, gg + m, bb + m
			end
		end

		hasCapture = true
	end

	if not hasCapture or capturedKey ~= grid.key then return end

	local cw, ch = grid.cw, grid.ch
	local rampMax = rampN - 1
	local exp = 1 / math.Clamp(cvGamma:GetFloat(), 0.2, 2.5)
	local invert = cvInvert:GetBool()
	local bgAlpha = cvBgAlpha:GetInt()

	local edgeSens = math.Clamp(cvEdges:GetFloat(), 0, 1)
	local edgeThr = edgeSens > 0 and math.max(0.05, 1 - edgeSens) or nil
	local colsM1, rowsM1 = cols - 1, rows - 1

	local drawToneMap = render.GetToneMappingScaleLinear()
	render.SetToneMappingScaleLinear(TONEMAP_ONE)

	cam.Start2D()
		if bgAlpha > 0 then
			surface.SetDrawColor(cvBgR:GetInt(), cvBgG:GetInt(), cvBgB:GetInt(), bgAlpha)
			surface.DrawRect(0, 0, ScrW(), ScrH())
		end
		surface.SetFont(grid.font)

		if cvColored:GetBool() then
			local i = 1
			for y = 0, rows - 1 do
				local py = y * ch
				for x = 0, cols - 1 do
					local adj = bufL[i]
					if exp ~= 1 then adj = adj ^ exp end
					if invert then adj = 1 - adj end

					local char

					if edgeThr and x > 0 and x < colsM1 and y > 0 and y < rowsM1 then
						local gx = bufL[i + 1] - bufL[i - 1]
						local gy = bufL[i + cols] - bufL[i - cols]
						local ax = gx >= 0 and gx or -gx
						local ay = gy >= 0 and gy or -gy
						if ax + ay > edgeThr then
							if ax > 2.414 * ay then
								char = "|"
							elseif ay > 2.414 * ax then
								char = "-"
							elseif (gx > 0) == (gy > 0) then
								char = "/"
							else
								char = "\\"
							end
						end
					end

					if not char then
						local didx = floor(adj * rampMax + 0.5)
						if didx > 0 then
							char = ramp[didx + 1]
						end
					end

					if char then
						surface.SetTextColor(colR[i], colG[i], colB[i], 255)
						surface.SetTextPos(x * cw, py)
						surface.DrawText(char)
					end

					i = i + 1
				end
			end
		else
			surface.SetTextColor(cvMonoR:GetInt(), cvMonoG:GetInt(), cvMonoB:GetInt(), 255)
			local line = {}
			local i = 1
			for y = 0, rows - 1 do
				for x = 0, cols - 1 do
					local adj = bufL[i]
					if exp ~= 1 then adj = adj ^ exp end
					if invert then adj = 1 - adj end

					local char

					if edgeThr and x > 0 and x < colsM1 and y > 0 and y < rowsM1 then
						local gx = bufL[i + 1] - bufL[i - 1]
						local gy = bufL[i + cols] - bufL[i - cols]
						local ax = gx >= 0 and gx or -gx
						local ay = gy >= 0 and gy or -gy
						if ax + ay > edgeThr then
							if ax > 2.414 * ay then
								char = "|"
							elseif ay > 2.414 * ax then
								char = "-"
							elseif (gx > 0) == (gy > 0) then
								char = "/"
							else
								char = "\\"
							end
						end
					end

					if not char then
						char = ramp[floor(adj * rampMax + 0.5) + 1]
					end

					line[x + 1] = char
					i = i + 1
				end
				surface.SetTextPos(0, y * ch)
				surface.DrawText(table.concat(line, "", 1, cols))
			end
		end
	cam.End2D()

	render.SetToneMappingScaleLinear(drawToneMap)
end)

local STYLES = {
	terminal = {
		asciimod_enabled = "1", asciimod_colored = "0", asciimod_invert = "0",
		asciimod_mono_r = "120", asciimod_mono_g = "255", asciimod_mono_b = "120",
		asciimod_bg_r = "0", asciimod_bg_g = "0", asciimod_bg_b = "0", asciimod_background = "255",
		asciimod_charset = CHARSET_PRESETS[1].set, asciimod_gamma = "1.2",
		asciimod_edges = "0", asciimod_rate = "0",
	},
	newspaper = {
		asciimod_enabled = "1", asciimod_colored = "0", asciimod_invert = "1",
		asciimod_mono_r = "40", asciimod_mono_g = "36", asciimod_mono_b = "30",
		asciimod_bg_r = "232", asciimod_bg_g = "226", asciimod_bg_b = "210", asciimod_background = "255",
		asciimod_charset = CHARSET_PRESETS[2].set, asciimod_gamma = "1",
		asciimod_edges = "0", asciimod_rate = "0",
	},
	matrix = {
		asciimod_enabled = "1", asciimod_colored = "0", asciimod_invert = "0",
		asciimod_mono_r = "0", asciimod_mono_g = "255", asciimod_mono_b = "70",
		asciimod_bg_r = "0", asciimod_bg_g = "12", asciimod_bg_b = "0", asciimod_background = "255",
		asciimod_charset = "10", asciimod_gamma = "1.3",
		asciimod_edges = "0", asciimod_rate = "15",
	},
	retro = {
		asciimod_enabled = "1", asciimod_colored = "0", asciimod_invert = "0",
		asciimod_mono_r = "255", asciimod_mono_g = "176", asciimod_mono_b = "0",
		asciimod_bg_r = "24", asciimod_bg_g = "12", asciimod_bg_b = "0", asciimod_background = "255",
		asciimod_charset = CHARSET_PRESETS[1].set, asciimod_gamma = "1.1",
		asciimod_edges = "0", asciimod_rate = "30",
	},
	blueprint = {
		asciimod_enabled = "1", asciimod_colored = "0", asciimod_invert = "1",
		asciimod_mono_r = "225", asciimod_mono_g = "235", asciimod_mono_b = "255",
		asciimod_bg_r = "18", asciimod_bg_g = "52", asciimod_bg_b = "110", asciimod_background = "255",
		asciimod_charset = CHARSET_PRESETS[3].set, asciimod_gamma = "1",
		asciimod_edges = "0.7", asciimod_rate = "0",
	},
	neon = {
		asciimod_enabled = "1", asciimod_colored = "1", asciimod_invert = "0",
		asciimod_colorlum = "0.95", asciimod_saturation = "1.7",
		asciimod_bg_r = "6", asciimod_bg_g = "0", asciimod_bg_b = "12", asciimod_background = "255",
		asciimod_charset = CHARSET_PRESETS[1].set, asciimod_gamma = "1.1",
		asciimod_edges = "0.65", asciimod_rate = "0",
	},
}

local STYLE_ORDER = { "terminal", "newspaper", "matrix", "retro", "blueprint", "neon" }

concommand.Add("asciimod_toggle", function()
	RunConsoleCommand("asciimod_enabled", cvEnabled:GetBool() and "0" or "1")
end, nil, "Toggle the ASCII effect")

concommand.Add("asciimod_reset_charset", function()
	RunConsoleCommand("asciimod_charset", DEFAULT_CHARSET)
end, nil, "Restore the default character set")

concommand.Add("asciimod_style", function(_, _, args)
	local style = STYLES[args[1] or ""]
	if not style then
		print("asciimod_style <terminal|newspaper|matrix|retro|blueprint|neon>")
		return
	end
	for cvName, value in pairs(style) do
		RunConsoleCommand(cvName, value)
	end
end, nil, "Apply a preset style")

concommand.Add("asciimod_reset", function()
	for _, cv in ipairs(ALL_CONVARS) do
		RunConsoleCommand(cv:GetName(), cv:GetDefault())
	end
end, nil, "Reset all ASCIImod settings")

list.Set("PostProcess", "ASCII", {
	icon = "gui/postprocess/asciimod.png",
	convar = "asciimod_enabled",
	category = "#shaders_pp",

	cpanel = function(CPanel)
		CPanel:Help(L("desc"))
		CPanel:CheckBox(L("enable"), "asciimod_enabled")

		local styleCombo = CPanel:ComboBox(L("style"))
		styleCombo:AddChoice(L("style_none"), "", true)
		for _, key in ipairs(STYLE_ORDER) do
			styleCombo:AddChoice(L("style_" .. key), key)
		end
		styleCombo.OnSelect = function(_, _, _, data)
			if data and data ~= "" then
				RunConsoleCommand("asciimod_style", data)
			end
		end

		CPanel:NumSlider(L("columns"), "asciimod_columns", 0, 500, 0)
		CPanel:ControlHelp(L("columns_help"))

		CPanel:CheckBox(L("colored"), "asciimod_colored")
		CPanel:ControlHelp(L("colored_help"))

		CPanel:NumSlider(L("colorlum"), "asciimod_colorlum", 0.2, 1, 2)
		CPanel:ControlHelp(L("colorlum_help"))

		CPanel:NumSlider(L("saturation"), "asciimod_saturation", 0, 2, 2)

		CPanel:NumSlider(L("sharpen"), "asciimod_sharpen", 0, 3, 1)
		CPanel:ControlHelp(L("sharpen_help"))

		CPanel:NumSlider(L("edges"), "asciimod_edges", 0, 1, 2)
		CPanel:ControlHelp(L("edges_help"))

		CPanel:CheckBox(L("smooth"), "asciimod_smooth")
		CPanel:ControlHelp(L("smooth_help"))

		local monoMixer = vgui.Create("DColorMixer")
		monoMixer:SetPalette(true)
		monoMixer:SetAlphaBar(false)
		monoMixer:SetWangs(true)
		monoMixer:SetConVarR("asciimod_mono_r")
		monoMixer:SetConVarG("asciimod_mono_g")
		monoMixer:SetConVarB("asciimod_mono_b")
		monoMixer:SetColor(Color(cvMonoR:GetInt(), cvMonoG:GetInt(), cvMonoB:GetInt()))
		monoMixer:SetTall(160)
		CPanel:AddItem(monoMixer)
		CPanel:ControlHelp(L("mono_help"))

		local bgMixer = vgui.Create("DColorMixer")
		bgMixer:SetPalette(true)
		bgMixer:SetAlphaBar(false)
		bgMixer:SetWangs(true)
		bgMixer:SetConVarR("asciimod_bg_r")
		bgMixer:SetConVarG("asciimod_bg_g")
		bgMixer:SetConVarB("asciimod_bg_b")
		bgMixer:SetColor(Color(cvBgR:GetInt(), cvBgG:GetInt(), cvBgB:GetInt()))
		bgMixer:SetTall(160)
		CPanel:AddItem(bgMixer)
		CPanel:ControlHelp(L("bg_help"))

		local charCombo = CPanel:ComboBox(L("charset"), "asciimod_charset")
		local current = cvCharset:GetString()
		local isPreset = false
		for _, preset in ipairs(CHARSET_PRESETS) do
			if preset.set == current then isPreset = true end
		end
		for _, preset in ipairs(CHARSET_PRESETS) do
			charCombo:AddChoice(L(preset.key), preset.set, preset.set == current)
		end
		charCombo:AddChoice(L("cs_custom"), "", not isPreset)

		CPanel:TextEntry(L("charset_entry"), "asciimod_charset")
		CPanel:Button(L("charset_reset"), "asciimod_reset_charset")

		local fontCombo = CPanel:ComboBox(L("font"), "asciimod_font")
		local currentFont = cvFont:GetString()
		for _, family in ipairs(FONT_CHOICES) do
			fontCombo:AddChoice(family, family, family == currentFont)
		end

		CPanel:NumSlider(L("gamma"), "asciimod_gamma", 0.2, 2.5, 2)
		CPanel:CheckBox(L("invert"), "asciimod_invert")

		CPanel:NumSlider(L("bg_alpha"), "asciimod_background", 0, 255, 0)
		CPanel:ControlHelp(L("bg_alpha_help"))

		CPanel:NumSlider(L("rate"), "asciimod_rate", 0, 60, 0)
		CPanel:ControlHelp(L("rate_help"))

		CPanel:Button(L("reset_all"), "asciimod_reset")

		CPanel:Help(L("bind_hint"))
	end
})
