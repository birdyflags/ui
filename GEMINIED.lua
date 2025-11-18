--================================================================================================--
--      ||                                                                                     ||
--      ||                      Viper | Refactored by Gemini                                   ||
--      ||                   (Addresses all user-requested fixes)                             ||
--      ||                                                                                     ||
--================================================================================================--

local Viper = {}
Viper.__index = Viper

--================================================================================================--
--      ||                                   SERVICES                                          ||
--================================================================================================--

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")

--================================================================================================--
--      ||                                    THEME                                            ||
--================================================================================================--

-- A centralized theme table to make changing colors easy.
-- I've implemented the "lavender" gradient you requested. 
local Theme = {
	-- Lavender Gradient 
	Primary = Color3.fromRGB(190, 170, 255), -- Light Lavender
	PrimaryDark = Color3.fromRGB(120, 100, 180), -- Darker Lavender/Purple

	-- Backgrounds
	Background = Color3.fromRGB(20, 20, 25), -- Main window background
	Header = Color3.fromRGB(25, 25, 30),
	Section = Color3.fromRGB(25, 25, 30),
	SectionHeader = Color3.fromRGB(30, 30, 35),
	Component = Color3.fromRGB(35, 35, 42), -- Buttons, toggles, etc.
	Input = Color3.fromRGB(45, 45, 55),

	-- Text
	Text = Color3.fromRGB(225, 225, 235),
	TextSecondary = Color3.fromRGB(150, 150, 160),
	TextOnPrimary = Color3.fromRGB(255, 255, 255),

	-- Borders
	Border = Color3.fromRGB(45, 45, 55),
	BorderLight = Color3.fromRGB(60, 60, 70),

	-- Other
	Notification = Color3.fromRGB(30, 30, 35),
	Scrollbar = Color3.fromRGB(190, 170, 255) -- Lavender scrollbar 
}

--================================================================================================--
--      ||                                ICONS (TRUNCATED)                                    ||
--================================================================================================--
--  As requested, I've only put a few icons. You can paste the full list back in.
local Lucide = {
	['lucide-mouse-2'] = "rbxassetid://10088146939",
	['lucide-internet'] = "rbxassetid://12785195438",
	['lucide-earth'] = "rbxassetid://115986292591138",
	['lucide-settings-3'] = "rbxassetid://14007344336",
	["lucide-accessibility"] = "rbxassetid://10709751939",
	["lucide-activity"] = "rbxassetid://10709752035",
	["lucide-air-vent"] = "rbxassetid://10709752131",
	["lucide-airplay"] = "rbxassetid://10709752254",
	["lucide-alarm-check"] = "rbxassetid://10709752405",
	["lucide-alarm-clock"] = "rbxassetid://10709752630",
	["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
	["lucide-alarm-minus"] = "rbxassetid://10709752732",
	["lucide-alarm-plus"] = "rbxassetid://10709752825",
	["lucide-album"] = "rbxassetid://10709752906",
	["lucide-alert-circle"] = "rbxassetid://10709752996",
	["lucide-alert-octagon"] = "rbxassetid://10709753064",
	["lucide-alert-triangle"] = "rbxassetid://10709753149",
	["lucide-align-center"] = "rbxassetid://10709753570",
	["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
	["lucide-align-center-vertical"] = "rbxassetid://10709753421",
	["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
	["lucide-align-end-vertical"] = "rbxassetid://10709753808",
	["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
	["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
	["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
	["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
	["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
	["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
	["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
	["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
	["lucide-align-justify"] = "rbxassetid://10709759610",
	["lucide-align-left"] = "rbxassetid://10709759764",
	["lucide-align-right"] = "rbxassetid://10709759895",
	["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
	["lucide-align-start-vertical"] = "rbxassetid://10709760244",
	["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
	["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
	["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
	["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
	["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
	["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
	["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
	["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
	["lucide-anchor"] = "rbxassetid://10709761530",
	["lucide-angry"] = "rbxassetid://10709761629",
	["lucide-annoyed"] = "rbxassetid://10709761722",
	["lucide-aperture"] = "rbxassetid://10709761813",
	["lucide-apple"] = "rbxassetid://10709761889",
	["lucide-archive"] = "rbxassetid://10709762233",
	["lucide-archive-restore"] = "rbxassetid://10709762058",
	["lucide-armchair"] = "rbxassetid://10709762327",
	["lucide-arrow-big-down"] = "rbxassetid://10747796644",
	["lucide-arrow-big-left"] = "rbxassetid://10709762574",
	["lucide-arrow-big-right"] = "rbxassetid://10709762727",
	["lucide-arrow-big-up"] = "rbxassetid://10709762879",
	["lucide-arrow-down"] = "rbxassetid://10709767827",
	["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
	["lucide-arrow-down-left"] = "rbxassetid://10709767656",
	["lucide-arrow-down-right"] = "rbxassetid://10709767750",
	["lucide-arrow-left"] = "rbxassetid://10709768114",
	["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
	["lucide-arrow-left-right"] = "rbxassetid://10709768019",
	["lucide-arrow-right"] = "rbxassetid://10709768347",
	["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
	["lucide-arrow-up"] = "rbxassetid://10709768939",
	["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
	["lucide-arrow-up-down"] = "rbxassetid://10709768538",
	["lucide-arrow-up-left"] = "rbxassetid://10709768661",
	["lucide-arrow-up-right"] = "rbxassetid://10709768787",
	["lucide-asterisk"] = "rbxassetid://10709769095",
	["lucide-at-sign"] = "rbxassetid://10709769286",
	["lucide-award"] = "rbxassetid://10709769406",
	["lucide-axe"] = "rbxassetid://10709769508",
	["lucide-axis-3d"] = "rbxassetid://10709769598",
	["lucide-baby"] = "rbxassetid://10709769732",
	["lucide-backpack"] = "rbxassetid://10709769841",
	["lucide-baggage-claim"] = "rbxassetid://10709769935",
	["lucide-banana"] = "rbxassetid://10709770005",
	["lucide-banknote"] = "rbxassetid://10709770178",
	["lucide-bar-chart"] = "rbxassetid://10709773755",
	["lucide-bar-chart-2"] = "rbxassetid://10709770317",
	["lucide-bar-chart-3"] = "rbxassetid://10709770431",
	["lucide-bar-chart-4"] = "rbxassetid://10709770560",
	["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
	["lucide-barcode"] = "rbxassetid://10747360675",
	["lucide-baseline"] = "rbxassetid://10709773863",
	["lucide-bath"] = "rbxassetid://10709773963",
	["lucide-battery"] = "rbxassetid://10709774640",
	["lucide-battery-charging"] = "rbxassetid://10709774068",
	["lucide-battery-full"] = "rbxassetid://10709774206",
	["lucide-battery-low"] = "rbxassetid://10709774370",
	["lucide-battery-medium"] = "rbxassetid://10709774513",
	["lucide-beaker"] = "rbxassetid://10709774756",
	["lucide-bed"] = "rbxassetid://10709775036",
	["lucide-bed-double"] = "rbxassetid://10709774864",
	["lucide-bed-single"] = "rbxassetid://10709774968",
	["lucide-beer"] = "rbxassetid://10709775167",
	["lucide-bell"] = "rbxassetid://10709775704",
	["lucide-bell-minus"] = "rbxassetid://10709775241",
	["lucide-bell-off"] = "rbxassetid://10709775320",
	["lucide-bell-plus"] = "rbxassetid://10709775448",
	["lucide-bell-ring"] = "rbxassetid://10709775560",
	["lucide-bike"] = "rbxassetid://10709775894",
	["lucide-binary"] = "rbxassetid://10709776050",
	["lucide-bitcoin"] = "rbxassetid://10709776126",
	["lucide-bluetooth"] = "rbxassetid://10709776655",
	["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
	["lucide-bluetooth-off"] = "rbxassetid://10709776344",
	["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
	["lucide-bold"] = "rbxassetid://10747813908",
	["lucide-bomb"] = "rbxassetid://10709781460",
	["lucide-bone"] = "rbxassetid://10709781605",
	["lucide-book"] = "rbxassetid://10709781824",
	["lucide-book-open"] = "rbxassetid://10709781717",
	["lucide-bookmark"] = "rbxassetid://10709782154",
	["lucide-bookmark-minus"] = "rbxassetid://10709781919",
	["lucide-bookmark-plus"] = "rbxassetid://10709782044",
	["lucide-bot"] = "rbxassetid://10709782230",
	["lucide-box"] = "rbxassetid://10709782497",
	["lucide-box-select"] = "rbxassetid://10709782342",
	["lucide-boxes"] = "rbxassetid://10709782582",
	["lucide-briefcase"] = "rbxassetid://10709782662",
	["lucide-brush"] = "rbxassetid://10709782758",
	["lucide-bug"] = "rbxassetid://10709782845",
	["lucide-building"] = "rbxassetid://10709783051",
	["lucide-building-2"] = "rbxassetid://10709782939",
	["lucide-bus"] = "rbxassetid://10709783137",
	["lucide-cake"] = "rbxassetid://10709783217",
	["lucide-calculator"] = "rbxassetid://10709783311",
	["lucide-calendar"] = "rbxassetid://10709789505",
	["lucide-calendar-check"] = "rbxassetid://10709783474",
	["lucide-calendar-check-2"] = "rbxassetid://10709783392",
	["lucide-calendar-clock"] = "rbxassetid://10709783577",
	["lucide-calendar-days"] = "rbxassetid://10709783673",
	["lucide-calendar-heart"] = "rbxassetid://10709783835",
	["lucide-calendar-minus"] = "rbxassetid://10709783959",
	["lucide-calendar-off"] = "rbxassetid://10709788784",
	["lucide-calendar-plus"] = "rbxassetid://10709788937",
	["lucide-calendar-range"] = "rbxassetid://10709789053",
	["lucide-calendar-search"] = "rbxassetid://10709789200",
	["lucide-calendar-x"] = "rbxassetid://10709789407",
	["lucide-calendar-x-2"] = "rbxassetid://10709789329",
	["lucide-camera"] = "rbxassetid://10709789686",
	["lucide-camera-off"] = "rbxassetid://10747822677",
	["lucide-car"] = "rbxassetid://10709789810",
	["lucide-carrot"] = "rbxassetid://10709789960",
	["lucide-cast"] = "rbxassetid://10709790097",
	["lucide-charge"] = "rbxassetid://10709790202",
	["lucide-check"] = "rbxassetid://10709790644",
	["lucide-check-circle"] = "rbxassetid://10709790387",
	["lucide-check-circle-2"] = "rbxassetid://10709790298",
	["lucide-check-square"] = "rbxassetid://10709790537",
	["lucide-chef-hat"] = "rbxassetid://10709790757",
	["lucide-cherry"] = "rbxassetid://10709790875",
	["lucide-chevron-down"] = "rbxassetid://10709790948",
	["lucide-chevron-first"] = "rbxassetid://10709791015",
	["lucide-chevron-last"] = "rbxassetid://10709791130",
	["lucide-chevron-left"] = "rbxassetid://10709791281",
	["lucide-chevron-right"] = "rbxassetid://10709791437",
	["lucide-chevron-up"] = "rbxassetid://10709791523",
	["lucide-chevrons-down"] = "rbxassetid://10709796864",
	["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
	["lucide-chevrons-left"] = "rbxassetid://10709797151",
	["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
	["lucide-chevrons-right"] = "rbxassetid://10709797382",
	["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
	["lucide-chevrons-up"] = "rbxassetid://10709797622",
	["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
	["lucide-chrome"] = "rbxassetid://10709797725",
	["lucide-circle"] = "rbxassetid://10709798174",
	["lucide-circle-dot"] = "rbxassetid://10709797837",
	["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
	["lucide-circle-slashed"] = "rbxassetid://10709798100",
	["lucide-citrus"] = "rbxassetid://10709798276",
	["lucide-clapperboard"] = "rbxassetid://10709798350",
	["lucide-clipboard"] = "rbxassetid://10709799288",
	["lucide-clipboard-check"] = "rbxassetid://10709798443",
	["lucide-clipboard-copy"] = "rbxassetid://10709798574",
	["lucide-clipboard-edit"] = "rbxassetid://10709798682",
	["lucide-clipboard-list"] = "rbxassetid://10709798792",
	["lucide-clipboard-signature"] = "rbxassetid://10709798890",
	["lucide-clipboard-type"] = "rbxassetid://10709798999",
	["lucide-clipboard-x"] = "rbxassetid://10709799124",
	["lucide-clock"] = "rbxassetid://10709805144",
	["lucide-clock-1"] = "rbxassetid://10709799535",
	["lucide-clock-10"] = "rbxassetid://10709799718",
	["lucide-clock-11"] = "rbxassetid://10709799818",
	["lucide-clock-12"] = "rbxassetid://10709799962",
	["lucide-clock-2"] = "rbxassetid://10709803876",
	["lucide-clock-3"] = "rbxassetid://10709803989",
	["lucide-clock-4"] = "rbxassetid://10709804164",
	["lucide-clock-5"] = "rbxassetid://10709804291",
	["lucide-clock-6"] = "rbxassetid://10709804435",
	["lucide-clock-7"] = "rbxassetid://10709804599",
	["lucide-clock-8"] = "rbxassetid://10709804784",
	["lucide-clock-9"] = "rbxassetid://10709804996",
	["lucide-cloud"] = "rbxassetid://10709806740",
	["lucide-cloud-cog"] = "rbxassetid://10709805262",
	["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
	["lucide-cloud-fog"] = "rbxassetid://10709805477",
	["lucide-cloud-hail"] = "rbxassetid://10709805596",
	["lucide-cloud-lightning"] = "rbxassetid://10709805727",
	["lucide-cloud-moon"] = "rbxassetid://10709805942",
	["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
	["lucide-cloud-off"] = "rbxassetid://10709806060",
	["lucide-cloud-rain"] = "rbxassetid://10709806277",
	["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
	["lucide-cloud-snow"] = "rbxassetid://10709806374",
	["lucide-cloud-sun"] = "rbxassetid://10709806631",
	["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
	["lucide-cloudy"] = "rbxassetid://10709806859",
	["lucide-clover"] = "rbxassetid://10709806995",
	["lucide-code"] = "rbxassetid://10709810463",
	["lucide-code-2"] = "rbxassetid://10709807111",
	["lucide-codepen"] = "rbxassetid://10709810534",
	["lucide-codesandbox"] = "rbxassetid://10709810676",
	["lucide-coffee"] = "rbxassetid://10709810814",
	["lucide-cog"] = "rbxassetid://10709810948",
	["lucide-coins"] = "rbxassetid://10709811110",
	["lucide-columns"] = "rbxassetid://10709811261",
	["lucide-command"] = "rbxassetid://10709811365",
	["lucide-compass"] = "rbxassetid://10709811445",
	["lucide-component"] = "rbxassetid://10709811595",
	["lucide-concierge-bell"] = "rbxassetid://10709811706",
	["lucide-connection"] = "rbxassetid://10747361219",
	["lucide-contact"] = "rbxassetid://10709811834",
	["lucide-contrast"] = "rbxassetid://10709811939",
	["lucide-cookie"] = "rbxassetid://10709812067",
	["lucide-copy"] = "rbxassetid://10709812159",
	["lucide-copyleft"] = "rbxassetid://10709812251",
	["lucide-copyright"] = "rbxassetid://10709812311",
	["lucide-corner-down-left"] = "rbxassetid://10709812396",
	["lucide-corner-down-right"] = "rbxassetid://10709812485",
	["lucide-corner-left-down"] = "rbxassetid://10709812632",
	["lucide-corner-left-up"] = "rbxassetid://10709812784",
	["lucide-corner-right-down"] = "rbxassetid://10709812939",
	["lucide-corner-right-up"] = "rbxassetid://10709813094",
	["lucide-corner-up-left"] = "rbxassetid://10709813185",
	["lucide-corner-up-right"] = "rbxassetid://10709813281",
	["lucide-cpu"] = "rbxassetid://10709813383",
	["lucide-croissant"] = "rbxassetid://10709818125",
	["lucide-crop"] = "rbxassetid://10709818245",
	["lucide-cross"] = "rbxassetid://10709818399",
	["lucide-crosshair"] = "rbxassetid://10709818534",
	["lucide-crown"] = "rbxassetid://10709818626",
	["lucide-cup-soda"] = "rbxassetid://10709818763",
	["lucide-curly-braces"] = "rbxassetid://10709818847",
	["lucide-currency"] = "rbxassetid://10709818931",
	["lucide-database"] = "rbxassetid://10709818996",
	["lucide-delete"] = "rbxassetid://10709819059",
	["lucide-diamond"] = "rbxassetid://10709819149",
	["lucide-dice-1"] = "rbxassetid://10709819266",
	["lucide-dice-2"] = "rbxassetid://10709819361",
	["lucide-dice-3"] = "rbxassetid://10709819508",
	["lucide-dice-4"] = "rbxassetid://10709819670",
	["lucide-dice-5"] = "rbxassetid://10709819801",
	["lucide-dice-6"] = "rbxassetid://10709819896",
	["lucide-dices"] = "rbxassetid://10723343321",
	["lucide-diff"] = "rbxassetid://10723343416",
	["lucide-disc"] = "rbxassetid://10723343537",
	["lucide-divide"] = "rbxassetid://10723343805",
	["lucide-divide-circle"] = "rbxassetid://10723343636",
	["lucide-divide-square"] = "rbxassetid://10723343737",
	["lucide-dollar-sign"] = "rbxassetid://10723343958",
	["lucide-download"] = "rbxassetid://10723344270",
	["lucide-download-cloud"] = "rbxassetid://10723344088",
	["lucide-droplet"] = "rbxassetid://10723344432",
	["lucide-droplets"] = "rbxassetid://10734883356",
	["lucide-drumstick"] = "rbxassetid://10723344737",
	["lucide-edit"] = "rbxassetid://10734883598",
	["lucide-edit-2"] = "rbxassetid://10723344885",
	["lucide-edit-3"] = "rbxassetid://10723345088",
	["lucide-egg"] = "rbxassetid://10723345518",
	["lucide-egg-fried"] = "rbxassetid://10723345347",
	["lucide-electricity"] = "rbxassetid://10723345749",
	["lucide-electricity-off"] = "rbxassetid://10723345643",
	["lucide-equal"] = "rbxassetid://10723345990",
	["lucide-equal-not"] = "rbxassetid://10723345866",
	["lucide-eraser"] = "rbxassetid://10723346158",
	["lucide-euro"] = "rbxassetid://10723346372",
	["lucide-expand"] = "rbxassetid://10723346553",
	["lucide-external-link"] = "rbxassetid://10723346684",
	["lucide-eye"] = "rbxassetid://10723346959",
	["lucide-eye-off"] = "rbxassetid://10723346871",
	["lucide-factory"] = "rbxassetid://10723347051",
	["lucide-fan"] = "rbxassetid://10723354359",
	["lucide-fast-forward"] = "rbxassetid://10723354521",
	["lucide-feather"] = "rbxassetid://10723354671",
	["lucide-figma"] = "rbxassetid://10723354801",
	["lucide-file"] = "rbxassetid://10723374641",
	["lucide-file-archive"] = "rbxassetid://10723354921",
	["lucide-file-audio"] = "rbxassetid://10723355148",
	["lucide-file-audio-2"] = "rbxassetid://10723355026",
	["lucide-file-axis-3d"] = "rbxassetid://10723355272",
	["lucide-file-badge"] = "rbxassetid://10723355622",
	["lucide-file-badge-2"] = "rbxassetid://10723355451",
	["lucide-file-bar-chart"] = "rbxassetid://10723355887",
	["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
	["lucide-file-box"] = "rbxassetid://10723355989",
	["lucide-file-check"] = "rbxassetid://10723356210",
	["lucide-file-check-2"] = "rbxassetid://10723356100",
	["lucide-file-clock"] = "rbxassetid://10723356329",
	["lucide-file-code"] = "rbxassetid://10723356507",
	["lucide-file-cog"] = "rbxassetid://10723356830",
	["lucide-file-cog-2"] = "rbxassetid://10723356676",
	["lucide-file-diff"] = "rbxassetid://10723357039",
	["lucide-file-digit"] = "rbxassetid://10723357151",
	["lucide-file-down"] = "rbxassetid://10723357322",
	["lucide-file-edit"] = "rbxassetid://10723357495",
	["lucide-file-heart"] = "rbxassetid://10723357637",
	["lucide-file-image"] = "rbxassetid://10723357790",
	["lucide-file-input"] = "rbxassetid://10723357933",
	["lucide-file-json"] = "rbxassetid://10723364435",
	["lucide-file-json-2"] = "rbxassetid://10723364361",
	["lucide-file-key"] = "rbxassetid://10723364605",
	["lucide-file-key-2"] = "rbxassetid://10723364515",
	["lucide-file-line-chart"] = "rbxassetid://10723364725",
	["lucide-file-lock"] = "rbxassetid://10723364957",
	["lucide-file-lock-2"] = "rbxassetid://10723364861",
	["lucide-file-minus"] = "rbxassetid://10723365254",
	["lucide-file-minus-2"] = "rbxassetid://10723365086",
	["lucide-file-output"] = "rbxassetid://10723365457",
	["lucide-file-pie-chart"] = "rbxassetid://10723365598",
	["lucide-file-plus"] = "rbxassetid://10723365877",
	["lucide-file-plus-2"] = "rbxassetid://10723365766",
	["lucide-file-question"] = "rbxassetid://10723365987",
	["lucide-file-scan"] = "rbxassetid://10723366167",
	["lucide-file-search"] = "rbxassetid://10723366550",
	["lucide-file-search-2"] = "rbxassetid://10723366340",
	["lucide-file-signature"] = "rbxassetid://10723366741",
	["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
	["lucide-file-symlink"] = "rbxassetid://10723367098",
	["lucide-file-terminal"] = "rbxassetid://10723367244",
	["lucide-file-text"] = "rbxassetid://10723367380",
	["lucide-file-type"] = "rbxassetid://10723367606",
	["lucide-file-type-2"] = "rbxassetid://10723367509",
	["lucide-file-up"] = "rbxassetid://10723367734",
	["lucide-file-video"] = "rbxassetid://10723373884",
	["lucide-file-video-2"] = "rbxassetid://10723367834",
	["lucide-file-volume"] = "rbxassetid://10723374172",
	["lucide-file-volume-2"] = "rbxassetid://10723374030",
	["lucide-file-warning"] = "rbxassetid://10723374276",
	["lucide-file-x"] = "rbxassetid://10723374544",
	["lucide-file-x-2"] = "rbxassetid://10723374378",
	["lucide-files"] = "rbxassetid://10723374759",
	["lucide-film"] = "rbxassetid://10723374981",
	["lucide-filter"] = "rbxassetid://10723375128",
	["lucide-fingerprint"] = "rbxassetid://10723375250",
	["lucide-flag"] = "rbxassetid://10723375890",
	["lucide-flag-off"] = "rbxassetid://10723375443",
	["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
	["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
	["lucide-flame"] = "rbxassetid://10723376114",
	["lucide-flashlight"] = "rbxassetid://10723376471",
	["lucide-flashlight-off"] = "rbxassetid://10723376365",
	["lucide-flask-conical"] = "rbxassetid://10734883986",
	["lucide-flask-round"] = "rbxassetid://10723376614",
	["lucide-flip-horizontal"] = "rbxassetid://10723376884",
	["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
	["lucide-flip-vertical"] = "rbxassetid://10723377138",
	["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
	["lucide-flower"] = "rbxassetid://10747830374",
	["lucide-flower-2"] = "rbxassetid://10723377305",
	["lucide-focus"] = "rbxassetid://10723377537",
	["lucide-folder"] = "rbxassetid://10723387563",
	["lucide-folder-archive"] = "rbxassetid://10723384478",
	["lucide-folder-check"] = "rbxassetid://10723384605",
	["lucide-folder-clock"] = "rbxassetid://10723384731",
	["lucide-folder-closed"] = "rbxassetid://10723384893",
	["lucide-folder-cog"] = "rbxassetid://10723385213",
	["lucide-folder-cog-2"] = "rbxassetid://10723385036",
	["lucide-folder-down"] = "rbxassetid://10723385338",
	["lucide-folder-edit"] = "rbxassetid://10723385445",
	["lucide-folder-heart"] = "rbxassetid://10723385545",
	["lucide-folder-input"] = "rbxassetid://10723385721",
	["lucide-folder-key"] = "rbxassetid://10723385848",
	["lucide-folder-lock"] = "rbxassetid://10723386005",
	["lucide-folder-minus"] = "rbxassetid://10723386127",
	["lucide-folder-open"] = "rbxassetid://10723386277",
	["lucide-folder-output"] = "rbxassetid://10723386386",
	["lucide-folder-plus"] = "rbxassetid://10723386531",
	["lucide-folder-search"] = "rbxassetid://10723386787",
	["lucide-folder-search-2"] = "rbxassetid://10723386674",
	["lucide-folder-symlink"] = "rbxassetid://10723386930",
	["lucide-folder-tree"] = "rbxassetid://10723387085",
	["lucide-folder-up"] = "rbxassetid://10723387265",
	["lucide-folder-x"] = "rbxassetid://10723387448",
	["lucide-folders"] = "rbxassetid://10723387721",
	["lucide-form-input"] = "rbxassetid://10723387841",
	["lucide-forward"] = "rbxassetid://10723388016",
	["lucide-frame"] = "rbxassetid://10723394389",
	["lucide-framer"] = "rbxassetid://10723394565",
	["lucide-frown"] = "rbxassetid://10723394681",
	["lucide-fuel"] = "rbxassetid://10723394846",
	["lucide-function-square"] = "rbxassetid://10723395041",
	["lucide-gamepad"] = "rbxassetid://10723395457",
	["lucide-gamepad-2"] = "rbxassetid://10723395215",
	["lucide-gauge"] = "rbxassetid://10723395708",
	["lucide-gavel"] = "rbxassetid://10723395896",
	["lucide-gem"] = "rbxassetid://10723396000",
	["lucide-ghost"] = "rbxassetid://10723396107",
	["lucide-gift"] = "rbxassetid://10723396402",
	["lucide-gift-card"] = "rbxassetid://10723396225",
	["lucide-git-branch"] = "rbxassetid://10723396676",
	["lucide-git-branch-plus"] = "rbxassetid://10723396542",
	["lucide-git-commit"] = "rbxassetid://10723396812",
	["lucide-git-compare"] = "rbxassetid://10723396954",
	["lucide-git-fork"] = "rbxassetid://10723397049",
	["lucide-git-merge"] = "rbxassetid://10723397165",
	["lucide-git-pull-request"] = "rbxassetid://10723397431",
	["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
	["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
	["lucide-glass"] = "rbxassetid://10723397788",
	["lucide-glass-2"] = "rbxassetid://10723397529",
	["lucide-glass-water"] = "rbxassetid://10723397678",
	["lucide-glasses"] = "rbxassetid://10723397895",
	["lucide-globe"] = "rbxassetid://10723404337",
	["lucide-globe-2"] = "rbxassetid://10723398002",
	["lucide-grab"] = "rbxassetid://10723404472",
	["lucide-graduation-cap"] = "rbxassetid://10723404691",
	["lucide-grape"] = "rbxassetid://10723404822",
	["lucide-grid"] = "rbxassetid://10723404936",
	["lucide-grip-horizontal"] = "rbxassetid://10723405089",
	["lucide-grip-vertical"] = "rbxassetid://10723405236",
	["lucide-hammer"] = "rbxassetid://10723405360",
	["lucide-hand"] = "rbxassetid://10723405649",
	["lucide-hand-metal"] = "rbxassetid://10723405508",
	["lucide-hard-drive"] = "rbxassetid://10723405749",
	["lucide-hard-hat"] = "rbxassetid://10723405859",
	["lucide-hash"] = "rbxassetid://10723405975",
	["lucide-haze"] = "rbxassetid://10723406078",
	["lucide-headphones"] = "rbxassetid://10723406165",
	["lucide-heart"] = "rbxassetid://10723406885",
	["lucide-heart-crack"] = "rbxassetid://10723406299",
	["lucide-heart-handshake"] = "rbxassetid://10723406480",
	["lucide-heart-off"] = "rbxassetid://10723406662",
	["lucide-heart-pulse"] = "rbxassetid://10723406795",
	["lucide-help-circle"] = "rbxassetid://10723406988",
	["lucide-hexagon"] = "rbxassetid://10723407092",
	["lucide-highlighter"] = "rbxassetid://10723407192",
	["lucide-history"] = "rbxassetid://10723407335",
	["lucide-home"] = "rbxassetid://10723407389",
	["lucide-hourglass"] = "rbxassetid://10723407498",
	["lucide-ice-cream"] = "rbxassetid://10723414308",
	["lucide-image"] = "rbxassetid://10723415040",
	["lucide-image-minus"] = "rbxassetid://10723414487",
	["lucide-image-off"] = "rbxassetid://10723414677",
	["lucide-image-plus"] = "rbxassetid://10723414827",
	["lucide-import"] = "rbxassetid://10723415205",
	["lucide-inbox"] = "rbxassetid://10723415335",
	["lucide-indent"] = "rbxassetid://10723415494",
	["lucide-indian-rupee"] = "rbxassetid://10723415642",
	["lucide-infinity"] = "rbxassetid://10723415766",
	["lucide-info"] = "rbxassetid://10723415903",
	["lucide-inspect"] = "rbxassetid://10723416057",
	["lucide-italic"] = "rbxassetid://10723416195",
	["lucide-japanese-yen"] = "rbxassetid://10723416363",
	["lucide-joystick"] = "rbxassetid://10723416527",
	["lucide-key"] = "rbxassetid://10723416652",
	["lucide-keyboard"] = "rbxassetid://10723416765",
	["lucide-lamp"] = "rbxassetid://10723417513",
	["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
	["lucide-lamp-desk"] = "rbxassetid://10723417016",
	["lucide-lamp-floor"] = "rbxassetid://10723417131",
	["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
	["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
	["lucide-landmark"] = "rbxassetid://10723417608",
	["lucide-languages"] = "rbxassetid://10723417703",
	["lucide-laptop"] = "rbxassetid://10723423881",
	["lucide-laptop-2"] = "rbxassetid://10723417797",
	["lucide-lasso"] = "rbxassetid://10723424235",
	["lucide-lasso-select"] = "rbxassetid://10723424058",
	["lucide-laugh"] = "rbxassetid://10723424372",
	["lucide-layers"] = "rbxassetid://10723424505",
	["lucide-layout"] = "rbxassetid://10723425376",
	["lucide-layout-dashboard"] = "rbxassetid://10723424646",
	["lucide-layout-grid"] = "rbxassetid://10723424838",
	["lucide-layout-list"] = "rbxassetid://10723424963",
	["lucide-layout-template"] = "rbxassetid://10723425187",
	["lucide-leaf"] = "rbxassetid://10723425539",
	["lucide-library"] = "rbxassetid://10723425615",
	["lucide-life-buoy"] = "rbxassetid://10723425685",
	["lucide-lightbulb"] = "rbxassetid://10723425852",
	["lucide-lightbulb-off"] = "rbxassetid://10723425762",
	["lucide-line-chart"] = "rbxassetid://10723426393",
	["lucide-link"] = "rbxassetid://10723426722",
	["lucide-link-2"] = "rbxassetid://10723426595",
	["lucide-link-2-off"] = "rbxassetid://10723426513",
	["lucide-list"] = "rbxassetid://10723433811",
	["lucide-list-checks"] = "rbxassetid://10734884548",
	["lucide-list-end"] = "rbxassetid://10723426886",
	["lucide-list-minus"] = "rbxassetid://10723426986",
	["lucide-list-music"] = "rbxassetid://10723427081",
	["lucide-list-ordered"] = "rbxassetid://10723427199",
	["lucide-list-plus"] = "rbxassetid://10723427334",
	["lucide-list-start"] = "rbxassetid://10723427494",
	["lucide-list-video"] = "rbxassetid://10723427619",
	["lucide-list-x"] = "rbxassetid://10723433655",
	["lucide-loader"] = "rbxassetid://10723434070",
	["lucide-loader-2"] = "rbxassetid://10723433935",
	["lucide-locate"] = "rbxassetid://10723434557",
	["lucide-locate-fixed"] = "rbxassetid://10723434236",
	["lucide-locate-off"] = "rbxassetid://10723434379",
	["lucide-lock"] = "rbxassetid://10723434711",
	["lucide-log-in"] = "rbxassetid://10723434830",
	["lucide-log-out"] = "rbxassetid://10723434906",
	["lucide-luggage"] = "rbxassetid://10723434993",
	["lucide-magnet"] = "rbxassetid://10723435069",
	["lucide-mail"] = "rbxassetid://10734885430",
	["lucide-mail-check"] = "rbxassetid://10723435182",
	["lucide-mail-minus"] = "rbxassetid://10723435261",
	["lucide-mail-open"] = "rbxassetid://10723435342",
	["lucide-mail-plus"] = "rbxassetid://10723435443",
	["lucide-mail-question"] = "rbxassetid://10723435515",
	["lucide-mail-search"] = "rbxassetid://10734884739",
	["lucide-mail-warning"] = "rbxassetid://10734885015",
	["lucide-mail-x"] = "rbxassetid://10734885247",
	["lucide-mails"] = "rbxassetid://10734885614",
	["lucide-map"] = "rbxassetid://10734886202",
	["lucide-map-pin"] = "rbxassetid://10734886004",
	["lucide-map-pin-off"] = "rbxassetid://10734885803",
	["lucide-maximize"] = "rbxassetid://10734886735",
	["lucide-maximize-2"] = "rbxassetid://10734886496",
	["lucide-medal"] = "rbxassetid://10734887072",
	["lucide-megaphone"] = "rbxassetid://10734887454",
	["lucide-megaphone-off"] = "rbxassetid://10734887311",
	["lucide-meh"] = "rbxassetid://10734887603",
	["lucide-menu"] = "rbxassetid://10734887784",
	["lucide-message-circle"] = "rbxassetid://10734888000",
	["lucide-message-square"] = "rbxassetid://10734888228",
	["lucide-mic"] = "rbxassetid://10734888864",
	["lucide-mic-2"] = "rbxassetid://10734888430",
	["lucide-mic-off"] = "rbxassetid://10734888646",
	["lucide-microscope"] = "rbxassetid://10734889106",
	["lucide-microwave"] = "rbxassetid://10734895076",
	["lucide-milestone"] = "rbxassetid://10734895310",
	["lucide-minimize"] = "rbxassetid://10734895698",
	["lucide-minimize-2"] = "rbxassetid://10734895530",
	["lucide-minus"] = "rbxassetid://10734896206",
	["lucide-minus-circle"] = "rbxassetid://10734895856",
	["lucide-minus-square"] = "rbxassetid://10734896029",
	["lucide-monitor"] = "rbxassetid://10734896881",
	["lucide-monitor-off"] = "rbxassetid://10734896360",
	["lucide-monitor-speaker"] = "rbxassetid://10734896512",
	["lucide-moon"] = "rbxassetid://10734897102",
	["lucide-more-horizontal"] = "rbxassetid://10734897250",
	["lucide-more-vertical"] = "rbxassetid://10734897387",
	["lucide-mountain"] = "rbxassetid://10734897956",
	["lucide-mountain-snow"] = "rbxassetid://10734897665",
	["lucide-mouse"] = "rbxassetid://10734898592",
	["lucide-mouse-pointer"] = "rbxassetid://10734898476",
	["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
	["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
	["lucide-move"] = "rbxassetid://10734900011",
	["lucide-move-3d"] = "rbxassetid://10734898756",
	["lucide-move-diagonal"] = "rbxassetid://10734899164",
	["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
	["lucide-move-horizontal"] = "rbxassetid://10734899414",
	["lucide-move-vertical"] = "rbxassetid://10734899821",
	["lucide-music"] = "rbxassetid://10734905958",
	["lucide-music-2"] = "rbxassetid://10734900215",
	["lucide-music-3"] = "rbxassetid://10734905665",
	["lucide-music-4"] = "rbxassetid://10734905823",
	["lucide-navigation"] = "rbxassetid://10734906744",
	["lucide-navigation-2"] = "rbxassetid://10734906332",
	["lucide-navigation-2-off"] = "rbxassetid://10734906144",
	["lucide-navigation-off"] = "rbxassetid://10734906580",
	["lucide-network"] = "rbxassetid://10734906975",
	["lucide-newspaper"] = "rbxassetid://10734907168",
	["lucide-octagon"] = "rbxassetid://10734907361",
	["lucide-option"] = "rbxassetid://10734907649",
	["lucide-outdent"] = "rbxassetid://10734907933",
	["lucide-package"] = "rbxassetid://10734909540",
	["lucide-package-2"] = "rbxassetid://10734908151",
	["lucide-package-check"] = "rbxassetid://10734908384",
	["lucide-package-minus"] = "rbxassetid://10734908626",
	["lucide-package-open"] = "rbxassetid://10734908793",
	["lucide-package-plus"] = "rbxassetid://10734909016",
	["lucide-package-search"] = "rbxassetid://10734909196",
	["lucide-package-x"] = "rbxassetid://10734909375",
	["lucide-paint-bucket"] = "rbxassetid://10734909847",
	["lucide-paintbrush"] = "rbxassetid://10734910187",
	["lucide-paintbrush-2"] = "rbxassetid://10734910030",
	["lucide-palette"] = "rbxassetid://10734910430",
	["lucide-palmtree"] = "rbxassetid://10734910680",
	["lucide-paperclip"] = "rbxassetid://10734910927",
	["lucide-party-popper"] = "rbxassetid://10734918735",
	["lucide-pause"] = "rbxassetid://10734919336",
	["lucide-pause-circle"] = "rbxassetid://10735024209",
	["lucide-pause-octagon"] = "rbxassetid://10734919143",
	["lucide-pen-tool"] = "rbxassetid://10734919503",
	["lucide-pencil"] = "rbxassetid://10734919691",
	["lucide-percent"] = "rbxassetid://10734919919",
	["lucide-person-standing"] = "rbxassetid://10734920149",
	["lucide-phone"] = "rbxassetid://10734921524",
	["lucide-phone-call"] = "rbxassetid://10734920305",
	["lucide-phone-forwarded"] = "rbxassetid://10734920508",
	["lucide-phone-incoming"] = "rbxassetid://10734920694",
	["lucide-phone-missed"] = "rbxassetid://10734920845",
	["lucide-phone-off"] = "rbxassetid://10734921077",
	["lucide-phone-outgoing"] = "rbxassetid://10734921288",
	["lucide-pie-chart"] = "rbxassetid://10734921727",
	["lucide-piggy-bank"] = "rbxassetid://10734921935",
	["lucide-pin"] = "rbxassetid://10734922324",
	["lucide-pin-off"] = "rbxassetid://10734922180",
	["lucide-pipette"] = "rbxassetid://10734922497",
	["lucide-pizza"] = "rbxassetid://10734922774",
	["lucide-plane"] = "rbxassetid://10734922971",
	["lucide-play"] = "rbxassetid://10734923549",
	["lucide-play-circle"] = "rbxassetid://10734923214",
	["lucide-plus"] = "rbxassetid://10734924532",
	["lucide-plus-circle"] = "rbxassetid://10734923868",
	["lucide-plus-square"] = "rbxassetid://10734924219",
	["lucide-podcast"] = "rbxassetid://10734929553",
	["lucide-pointer"] = "rbxassetid://10734929723",
	["lucide-pound-sterling"] = "rbxassetid://10734929981",
	["lucide-power"] = "rbxassetid://10734930466",
	["lucide-power-off"] = "rbxassetid://10734930257",
	["lucide-printer"] = "rbxassetid://10734930632",
	["lucide-puzzle"] = "rbxassetid://10734930886",
	["lucide-quote"] = "rbxassetid://10734931234",
	["lucide-radio"] = "rbxassetid://10734931596",
	["lucide-radio-receiver"] = "rbxassetid://10734931402",
	["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
	["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
	["lucide-recycle"] = "rbxassetid://10734932295",
	["lucide-redo"] = "rbxassetid://10734932822",
	["lucide-redo-2"] = "rbxassetid://10734932586",
	["lucide-refresh-ccw"] = "rbxassetid://10734933056",
	["lucide-refresh-cw"] = "rbxassetid://10734933222",
	["lucide-refrigerator"] = "rbxassetid://10734933465",
	["lucide-regex"] = "rbxassetid://10734933655",
	["lucide-repeat"] = "rbxassetid://10734933966",
	["lucide-repeat-1"] = "rbxassetid://10734933826",
	["lucide-reply"] = "rbxassetid://10734934252",
	["lucide-reply-all"] = "rbxassetid://10734934132",
	["lucide-rewind"] = "rbxassetid://10734934347",
	["lucide-rocket"] = "rbxassetid://10734934585",
	["lucide-rocking-chair"] = "rbxassetid://10734939942",
	["lucide-rotate-3d"] = "rbxassetid://10734940107",
	["lucide-rotate-ccw"] = "rbxassetid://10734940376",
	["lucide-rotate-cw"] = "rbxassetid://10734940654",
	["lucide-rss"] = "rbxassetid://10734940825",
	["lucide-ruler"] = "rbxassetid://10734941018",
	["lucide-russian-ruble"] = "rbxassetid://10734941199",
	["lucide-sailboat"] = "rbxassetid://10734941354",
	["lucide-save"] = "rbxassetid://10734941499",
	["lucide-scale"] = "rbxassetid://10734941912",
	["lucide-scale-3d"] = "rbxassetid://10734941739",
	["lucide-scaling"] = "rbxassetid://10734942072",
	["lucide-scan"] = "rbxassetid://10734942565",
	["lucide-scan-face"] = "rbxassetid://10734942198",
	["lucide-scan-line"] = "rbxassetid://10734942351",
	["lucide-scissors"] = "rbxassetid://10734942778",
	["lucide-screen-share"] = "rbxassetid://10734943193",
	["lucide-screen-share-off"] = "rbxassetid://10734942967",
	["lucide-scroll"] = "rbxassetid://10734943448",
	["lucide-search"] = "rbxassetid://10734943674",
	["lucide-send"] = "rbxassetid://10734943902",
	["lucide-separator-horizontal"] = "rbxassetid://10734944115",
	["lucide-separator-vertical"] = "rbxassetid://10734944326",
	["lucide-server"] = "rbxassetid://10734949856",
	["lucide-server-cog"] = "rbxassetid://10734944444",
	["lucide-server-crash"] = "rbxassetid://10734944554",
	["lucide-server-off"] = "rbxassetid://10734944668",
	["lucide-settings"] = "rbxassetid://10734950309",
	["lucide-settings-2"] = "rbxassetid://10734950020",
	["lucide-share"] = "rbxassetid://10734950813",
	["lucide-share-2"] = "rbxassetid://10734950553",
	["lucide-sheet"] = "rbxassetid://10734951038",
	["lucide-shield"] = "rbxassetid://10734951847",
	["lucide-shield-alert"] = "rbxassetid://10734951173",
	["lucide-shield-check"] = "rbxassetid://10734951367",
	["lucide-shield-close"] = "rbxassetid://10734951535",
	["lucide-shield-off"] = "rbxassetid://10734951684",
	["lucide-shirt"] = "rbxassetid://10734952036",
	["lucide-shopping-bag"] = "rbxassetid://10734952273",
	["lucide-shopping-cart"] = "rbxassetid://10734952479",
	["lucide-shovel"] = "rbxassetid://10734952773",
	["lucide-shower-head"] = "rbxassetid://10734952942",
	["lucide-shrink"] = "rbxassetid://10734953073",
	["lucide-shrub"] = "rbxassetid://10734953241",
	["lucide-shuffle"] = "rbxassetid://10734953451",
	["lucide-sidebar"] = "rbxassetid://10734954301",
	["lucide-sidebar-close"] = "rbxassetid://10734953715",
	["lucide-sidebar-open"] = "rbxassetid://10734954000",
	["lucide-sigma"] = "rbxassetid://10734954538",
	["lucide-signal"] = "rbxassetid://10734961133",
	["lucide-signal-high"] = "rbxassetid://10734954807",
	["lucide-signal-low"] = "rbxassetid://10734955080",
	["lucide-signal-medium"] = "rbxassetid://10734955336",
	["lucide-signal-zero"] = "rbxassetid://10734960878",
	["lucide-siren"] = "rbxassetid://10734961284",
	["lucide-skip-back"] = "rbxassetid://10734961526",
	["lucide-skip-forward"] = "rbxassetid://10734961809",
	["lucide-skull"] = "rbxassetid://10734962068",
	["lucide-slack"] = "rbxassetid://10734962339",
	["lucide-slash"] = "rbxassetid://10734962600",
	["lucide-slice"] = "rbxassetid://10734963024",
	["lucide-sliders"] = "rbxassetid://10734963400",
	["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
	["lucide-smartphone"] = "rbxassetid://10734963940",
	["lucide-smartphone-charging"] = "rbxassetid://10734963671",
	["lucide-smile"] = "rbxassetid://10734964441",
	["lucide-smile-plus"] = "rbxassetid://10734964188",
	["lucide-snowflake"] = "rbxassetid://10734964600",
	["lucide-sofa"] = "rbxassetid://10734964852",
	["lucide-sort-asc"] = "rbxassetid://10734965115",
	["lucide-sort-desc"] = "rbxassetid://10734965287",
	["lucide-speaker"] = "rbxassetid://10734965419",
	["lucide-sprout"] = "rbxassetid://10734965572",
	["lucide-square"] = "rbxassetid://10734965702",
	["lucide-star"] = "rbxassetid://10734966248",
	["lucide-star-half"] = "rbxassetid://10734965897",
	["lucide-star-off"] = "rbxassetid://10734966097",
	["lucide-stethoscope"] = "rbxassetid://10734966384",
	["lucide-sticker"] = "rbxassetid://10734972234",
	["lucide-sticky-note"] = "rbxassetid://10734972463",
	["lucide-stop-circle"] = "rbxassetid://10734972621",
	["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
	["lucide-stretch-vertical"] = "rbxassetid://10734973130",
	["lucide-strikethrough"] = "rbxassetid://10734973290",
	["lucide-subscript"] = "rbxassetid://10734973457",
	["lucide-sun"] = "rbxassetid://10734974297",
	["lucide-sun-dim"] = "rbxassetid://10734973645",
	["lucide-sun-medium"] = "rbxassetid://10734973778",
	["lucide-sun-moon"] = "rbxassetid://10734973999",
	["lucide-sun-snow"] = "rbxassetid://10734974130",
	["lucide-sunrise"] = "rbxassetid://10734974522",
	["lucide-sunset"] = "rbxassetid://10734974689",
	["lucide-superscript"] = "rbxassetid://10734974850",
	["lucide-swiss-franc"] = "rbxassetid://10734975024",
	["lucide-switch-camera"] = "rbxassetid://10734975214",
	["lucide-sword"] = "rbxassetid://10734975486",
	["lucide-swords"] = "rbxassetid://10734975692",
	["lucide-syringe"] = "rbxassetid://10734975932",
	["lucide-table"] = "rbxassetid://10734976230",
	["lucide-table-2"] = "rbxassetid://10734976097",
	["lucide-tablet"] = "rbxassetid://10734976394",
	["lucide-tag"] = "rbxassetid://10734976528",
	["lucide-tags"] = "rbxassetid://10734976739",
	["lucide-target"] = "rbxassetid://10734977012",
	["lucide-tent"] = "rbxassetid://10734981750",
	["lucide-terminal"] = "rbxassetid://10734982144",
	["lucide-terminal-square"] = "rbxassetid://10734981995",
	["lucide-text-cursor"] = "rbxassetid://10734982395",
	["lucide-text-cursor-input"] = "rbxassetid://10734982297",
	["lucide-thermometer"] = "rbxassetid://10734983134",
	["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
	["lucide-thermometer-sun"] = "rbxassetid://10734982771",
	["lucide-thumbs-down"] = "rbxassetid://10734983359",
	["lucide-thumbs-up"] = "rbxassetid://10734983629",
	["lucide-ticket"] = "rbxassetid://10734983868",
	["lucide-timer"] = "rbxassetid://10734984606",
	["lucide-timer-off"] = "rbxassetid://10734984138",
	["lucide-timer-reset"] = "rbxassetid://10734984355",
	["lucide-toggle-left"] = "rbxassetid://10734984834",
	["lucide-toggle-right"] = "rbxassetid://10734985040",
	["lucide-tornado"] = "rbxassetid://10734985247",
	["lucide-toy-brick"] = "rbxassetid://10747361919",
	["lucide-train"] = "rbxassetid://10747362105",
	["lucide-trash"] = "rbxassetid://10747362393",
	["lucide-trash-2"] = "rbxassetid://10747362241",
	["lucide-tree-deciduous"] = "rbxassetid://10747362534",
	["lucide-tree-pine"] = "rbxassetid://10747362748",
	["lucide-trees"] = "rbxassetid://10747363016",
	["lucide-trending-down"] = "rbxassetid://10747363205",
	["lucide-trending-up"] = "rbxassetid://10747363465",
	["lucide-triangle"] = "rbxassetid://10747363621",
	["lucide-trophy"] = "rbxassetid://10747363809",
	["lucide-truck"] = "rbxassetid://10747364031",
	["lucide-tv"] = "rbxassetid://10747364593",
	["lucide-tv-2"] = "rbxassetid://10747364302",
	["lucide-type"] = "rbxassetid://10747364761",
	["lucide-umbrella"] = "rbxassetid://10747364971",
	["lucide-underline"] = "rbxassetid://10747365191",
	["lucide-undo"] = "rbxassetid://10747365484",
	["lucide-undo-2"] = "rbxassetid://10747365359",
	["lucide-unlink"] = "rbxassetid://10747365771",
	["lucide-unlink-2"] = "rbxassetid://10747397871",
	["lucide-unlock"] = "rbxassetid://10747366027",
	["lucide-upload"] = "rbxassetid://10747366434",
	["lucide-upload-cloud"] = "rbxassetid://10747366266",
	["lucide-usb"] = "rbxassetid://10747366606",
	["lucide-user"] = "rbxassetid://10747373176",
	["lucide-user-check"] = "rbxassetid://10747371901",
	["lucide-user-cog"] = "rbxassetid://10747372167",
	["lucide-user-minus"] = "rbxassetid://10747372346",
	["lucide-user-plus"] = "rbxassetid://10747372702",
	["lucide-user-x"] = "rbxassetid://10747372992",
	["lucide-users"] = "rbxassetid://10747373426",
	["lucide-utensils"] = "rbxassetid://10747373821",
	["lucide-utensils-crossed"] = "rbxassetid://10747373629",
	["lucide-venetian-mask"] = "rbxassetid://10747374003",
	["lucide-verified"] = "rbxassetid://10747374131",
	["lucide-vibrate"] = "rbxassetid://10747374489",
	["lucide-vibrate-off"] = "rbxassetid://10747374269",
	["lucide-video"] = "rbxassetid://10747374938",
	["lucide-video-off"] = "rbxassetid://10747374721",
	["lucide-view"] = "rbxassetid://10747375132",
	["lucide-voicemail"] = "rbxassetid://10747375281",
	["lucide-volume"] = "rbxassetid://10747376008",
	["lucide-volume-1"] = "rbxassetid://10747375450",
	["lucide-volume-2"] = "rbxassetid://10747375679",
	["lucide-volume-x"] = "rbxassetid://10747375880",
	["lucide-wallet"] = "rbxassetid://10747376205",
	["lucide-wand"] = "rbxassetid://10747376565",
	["lucide-wand-2"] = "rbxassetid://10747376349",
	["lucide-watch"] = "rbxassetid://10747376722",
	["lucide-waves"] = "rbxassetid://10747376931",
	["lucide-webcam"] = "rbxassetid://10747381992",
	["lucide-wifi"] = "rbxassetid://10747382504",
	["lucide-wifi-off"] = "rbxassetid://10747382268",
	["lucide-wind"] = "rbxassetid://10747382750",
	["lucide-wrap-text"] = "rbxassetid://10747383065",
	["lucide-wrench"] = "rbxassetid://10747383470",
	["lucide-x"] = "rbxassetid://10747384394",
	["lucide-x-circle"] = "rbxassetid://10747383819",
	["lucide-x-octagon"] = "rbxassetid://10747384037",
	["lucide-x-square"] = "rbxassetid://10747384217",
	["lucide-zoom-in"] = "rbxassetid://10747384552",
	["lucide-zoom-out"] = "rbxassetid://10747384679",
}

local FontAwesome = {
a = "rbxassetid://74244459944328",
	['accessible-icon'] = "rbxassetid://135242143909610",
	accusoft = "rbxassetid://94057545767519",
	['address-book'] = "rbxassetid://129578640498728",
	['address-card'] = 'rbxassetid://102106715141928',
	['align-center'] = "rbxassetid://84408132800466",
	['align-justify'] = "rbxassetid://125569339749500",
	['align-left'] = "rbxassetid://110008004178539",
	['align-right'] = "rbxassetid://79774893981710",
	alipay = "rbxassetid://134274199490629",
	anchor = "rbxassetid://94979524088900",
	['anchor-circle-check'] = "rbxassetid://91871463373335",
	['anchor-circle-exclamation'] = "rbxassetid://72303311082053",
	['anchor-circle-xmark'] = "rbxassetid://106917001300524",
	['anchor-lock'] = "rbxassetid://109198662645391",
	android = "rbxassetid://93605821179752",
	['angle-down'] = "rbxassetid://122395101934469",
	['angle-left'] = "rbxassetid://132632410309959",
	['angle-right'] = "rbxassetid://105971664068240",
	['angles-down'] = "rbxassetid://96703500127872",
	['angles-left'] = "rbxassetid://70595546989447",
	['angles-right'] = "rbxassetid://131176182882747",
	['angles-up'] = "rbxassetid://96847020381396",
	['angle-up'] = "rbxassetid://136517226470297",
	['arrow-down'] = "rbxassetid://100174052036797",
	['arrow-left'] = "rbxassetid://133922718486450",
	['arrow-pointer'] = "rbxassetid://128639550333559",
	['arrow-right'] = 'rbxassetid://105166519175969',
	['arrow-right-arrow-left'] = "rbxassetid://87405428139040",
	['arrow-right-from-bracket'] = "rbxassetid://111722018253482",
	['arrow-right-to-bracket'] = "rbxassetid://79400903745367",
	['arrow-rotate-left'] = "rbxassetid://127876635051023",
	['arrow-rotate-right'] = "rbxassetid://82773599534347",
	['arrows-left-right'] = "rbxassetid://85625938291926",
	['arrows-rotate'] = "rbxassetid://109882153776270",
	['arrows-up-down'] = "rbxassetid://88240470530518",
	['arrows-up-down-left-right'] = "rbxassetid://136830364721572",
	['arrow-trend-down'] = "rbxassetid://138593805214121",
	['arrow-trend-up'] = "rbxassetid://121301107868410",
	['arrow-up'] = "rbxassetid://116473498857626",
	['arrow-up-from-bracket'] = "rbxassetid://77716847027695",
	['arrow-up-right-from-square'] = "rbxassetid://101883941536459",
	at = "rbxassetid://116468402170315",
	atom = "rbxassetid://136905279132440",
	['audio-description'] = 'rbxassetid://137490376195308',
	award = "rbxassetid://134322732056464",
	backward = "rbxassetid://115437448962693",
	['backward-fast'] = "rbxassetid://133478473989228",
	['backward-step'] = "rbxassetid://118301206125870",
	ban = "rbxassetid://89004310664420",
	bandage = "rbxassetid://109104902535966",
	bars = "rbxassetid://127661324755454",
	['bars-progress'] = "rbxassetid://77774174241071",
	['bars-staggered'] = "rbxassetid://97337529919486",
	baseball = "rbxassetid://87677782809968",
	basketball = "rbxassetid://71403045563776",
	['basket-shopping'] = "rbxassetid://129578273645224",
	['battery-empty'] = "rbxassetid://99777750808099",
	['battery-full'] = "rbxassetid://93999278270214",
	['battery-half'] = "rbxassetid://87762099115036",
	['battery-quarter'] = "rbxassetid://96680551535938",
	['battery-three-quarters'] = "rbxassetid://130840615974067",
	bell = "rbxassetid://109971903438934",
	['bell-slash'] = "rbxassetid://101758939103378",
	bilibili = "rbxassetid://85834752961243",
	biohazard = "rbxassetid://102610067899783",
	bitcoin = "rbxassetid://131632152157382",
	['bitcoin-sign'] = "rbxassetid://127809070259506",
	['bluetooth-b'] = "rbxassetid://96522278309021",
	bluetooth = "rbxassetid://113081372628241",
	bolt = "rbxassetid://89858717966393",
	bomb = "rbxassetid://113184250292244",
	book = "rbxassetid://134006112957521",
	['book-open'] = "rbxassetid://109774137257967",
	bug = "rbxassetid://105314179657552",
	['bug-slash'] = "rbxassetid://133973969610093",
	broom = "rbxassetid://95267009545395",
	bullhorn = "rbxassetid://87251830910561",
	['bullseye'] = "rbxassetid://83080500555400",
	bus = "rbxassetid://126579638968493",
	calculator = "rbxassetid://119527046782470",
	camera = "rbxassetid://133029797251962",
	['cc-amazon-pay'] = "rbxassetid://108859760370504",
	['cc-amex'] = "rbxassetid://138233598058785",
	['cc-apple-pay'] = "rbxassetid://133747941882534",
	['cc-diners-club'] = "rbxassetid://99626539664553",
	['cc-mastercard'] = "rbxassetid://118541621561504",
	['cc-visa'] = "rbxassetid://120055576031063",
	['cc-paypal'] = "rbxassetid://87250418163030",
	check = "rbxassetid://129443092324752",
	['chevron-down'] = "rbxassetid://109535175596957",
	['chevron-left'] = "rbxassetid://129113930144228",
	['chevron-right'] = "rbxassetid://105723602996553",
	['chevron-up'] = "rbxassetid://117264500851637",
	chromecast = "rbxassetid://71543589030583",
	circle = "rbxassetid://131274957777266",
	['circle-check'] = "rbxassetid://98678528147000",
	['circle-info'] = "rbxassetid://97519285421665",
	clipboard = 'rbxassetid://111512950362265',
	['clipboard-check'] = "rbxassetid://118535733506457",
	clock = "rbxassetid://98767608471295",
	code = "rbxassetid://91882036126433",
	['computer-mouse'] = "rbxassetid://114752565381440",
	cookie = "rbxassetid://101854685117513",
	copy = "rbxassetid://76996819137437",
	copyright = "rbxassetid://131736117717053",
	['credit-card'] = "rbxassetid://85213342061383",
	['crosshairs'] = "rbxassetid://133441774847498",
	database = "rbxassetid://109882554524389",
	discord = "rbxassetid://75871011309830",
	display = "rbxassetid://101851152220134",
	download = "rbxassetid://122321311031549",
	['earth-africa'] = "rbxassetid://107029199584204",
	['earth-americas'] = "rbxassetid://105574352653407",
	['earth-asia'] = "rbxassetid://138155660327900",
	['earth-europe'] = "rbxassetid://134638370907021",
	['earth-oceania'] = "rbxassetid://121780690380624",
	envelope = "rbxassetid://136184483524922",
	['envelope-open'] = "rbxassetid://132492127839357",
	envira = "rbxassetid://75781570526788",
	equals = "rbxassetid://134271902308970",
	eraser = "rbxassetid://128970640154301",
	ethereum = "rbxassetid://103421769879532",
	exclamation = "rbxassetid://125718656366676",
	eye = "rbxassetid://95235861336970",
	feather = "rbxassetid://135995843954302",
	fingerprint = "rbxassetid://125379360015007",
	fire = "rbxassetid://122498238725085",
	['floppy-disk'] = "rbxassetid://101374426361499",
	folder = "rbxassetid://131374292202389",
	['folder-open'] = "rbxassetid://78238714442180",
	forward = "rbxassetid://107937467448020",
	['forward-fast'] = "rbxassetid://83735840669276",
	['forward-step'] = "rbxassetid://104040171143566",
	gear = "rbxassetid://137945854328407",
	gift = "rbxassetid://129718366414314",
	git = "rbxassetid://117711060446092",
	github = "rbxassetid://123783733365919",
	globe = "rbxassetid://102861769355196",
	['hand-holding-hand'] = "rbxassetid://120797412134954",
	headphones = "rbxassetid://86076153665072",
	headset = "rbxassetid://108070801288944",
	['headphones-simple'] = "rbxassetid://97516570978183",
	house = "rbxassetid://86540166012974",
	['house-chimney'] = "rbxassetid://90066192203346",
	image = "rbxassetid://107205506080751",
	infinity = "rbxassetid://129024756905166",
	info = "rbxassetid://113157514619684",
	keyboard = "rbxassetid://97417417526948",
	list = "rbxassetid://87155993544457",
	['location-arrow'] = "rbxassetid://72621673664457",
	['location-crosshairs'] = "rbxassetid://93887450723164",
	lock = 'rbxassetid://80031239225283',
	palette = "rbxassetid://81372281623830",
	paste = "rbxassetid://88846256867074",
	paw = "rbxassetid://80005916079930",
	pen = "rbxassetid://97404859124912",
	pencil = "rbxassetid://76590960968733",
	['pen-nib'] = "rbxassetid://91232219924341",
	['pen-ruler'] = "rbxassetid://138407458813207",
	phone = "rbxassetid://72814141651992",
	plane = "rbxassetid://136248807279679",
	plus = "rbxassetid://133137619535544",
	['right-left'] = "rbxassetid://91273051324368",
	['right-to-bracket'] = "rbxassetid://137132451900886",
	rotate = "rbxassetid://95883878890200",
	['rotate-right'] = "rbxassetid://93357988077552",
	['rotate-left'] = "rbxassetid://96753646113822",
	shield = "rbxassetid://73441026473893",
	['shield-halved'] = "rbxassetid://114554606211174",
	user = "rbxassetid://98376828270066",
	unlock = "rbxassetid://99060354229117",
	trash = "rbxassetid://82859108629080",
	['trash-can'] = "rbxassetid://81463703129214",
	skull = "rbxassetid://99276754296574",
	robot = "rbxassetid://134497060038109",
	tag = "rbxassetid://129024358125754",
	thumbtack = "rbxassetid://119847869089109",
	['thumbs-up'] = "rbxassetid://74340984021785",
	['thumbs-down'] = "rbxassetid://86090492737223",
	['user-gear'] = "rbxassetid://137604201056497",
	video = "rbxassetid://112274059143251",
	virus = "rbxassetid://91843339206686",
	volleyball = "rbxassetid://73870192536894",
	['magnifying-glass'] = "rbxassetid://74387839235930",
}

--================================================================================================--
--      ||                                 HELPER FUNCTIONS                                    ||
--================================================================================================--

-- Animation preset
local TWEEN_INFO = {
	Short = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
	Medium = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
	Fast = TweenInfo.new(0.1, Enum.EasingStyle.Linear),
}

-- Create the new lavender gradient 
local function createGradient(parent)
	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.Primary),
		ColorSequenceKeypoint.new(1, Theme.PrimaryDark)
	})
	gradient.Rotation = 45 -- Diagonal gradient
	gradient.Parent = parent
	return gradient
end

-- Create a stroke
local function createStroke(parent, color)
	local stroke = Instance.new("UIStroke")
	stroke.Color = color or Theme.Border
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Thickness = 1
	stroke.Parent = parent
	return stroke
end

-- Create a corner
local function createCorner(parent, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius or 6)
	corner.Parent = parent
	return corner
end

-- Create a standard hover animation effect for buttons, toggles, etc.
local function applyHover(element, hoverColor, defaultColor)
	element.MouseEnter:Connect(function()
		TweenService:Create(element, TWEEN_INFO.Short, { BackgroundColor3 = hoverColor }):Play()
	end)
	element.MouseLeave:Connect(function()
		TweenService:Create(element, TWEEN_INFO.Short, { BackgroundColor3 = defaultColor }):Play()
	end)
end

--================================================================================================--
--      ||                                MAIN UI LIBRARY                                      ||
--================================================================================================--
local ViperUI = {
	ScreenGui = nil,
	MainFrame = nil,
	NotificationHolder = nil, -- [FIX] Central holder for notifications 
	Tabs = {},
	Sections = { left = {}, right = {} },
	CurrentTab = nil,
	CurrentSection = nil,
	Keybinds = {},
	Notifications = {},
	Open = false
}

-- Create the main UI
function ViperUI:CreateWindow(title, keybind)
	title = title or "ViperHUB"
	keybind = keybind or Enum.KeyCode.RightControl

	-- Create ScreenGui
	self.ScreenGui = Instance.new("ScreenGui") [cite: 25]
	self.ScreenGui.Name = "ViperUI"
	self.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	self.ScreenGui.ResetOnSpawn = false
	self.ScreenGui.Parent = CoreGui [cite: 25]

	-- [FIX] Create Notification Holder 
	self.NotificationHolder = Instance.new("Frame")
	self.NotificationHolder.Name = "NotificationHolder"
	self.NotificationHolder.BackgroundTransparency = 1
	self.NotificationHolder.Size = UDim2.new(0, 250, 0, 300) -- Max size
	self.NotificationHolder.Position = UDim2.new(1, -270, 1, -320) -- Bottom-right corner
	self.NotificationHolder.Parent = self.ScreenGui

	local notifLayout = Instance.new("UIListLayout")
	notifLayout.SortOrder = Enum.SortOrder.LayoutOrder
	notifLayout.Padding = UDim.new(0, 5)
	notifLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	notifLayout.Parent = self.NotificationHolder

	-- Create MainFrame
	self.MainFrame = Instance.new("Frame") [cite: 26]
	self.MainFrame.Name = "MainFrame"
	self.MainFrame.ClipsDescendants = true
	self.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 20) -- Start slightly lower for anim
	self.MainFrame.Size = UDim2.new(0, 674, 0, 560)
	self.MainFrame.BackgroundColor3 = Theme.Background [cite: 26]
	self.MainFrame.BackgroundTransparency = 1 -- Start transparent for anim
	self.MainFrame.Visible = false -- Start invisible
	self.MainFrame.Parent = self.ScreenGui [cite: 26]

	createCorner(self.MainFrame, 6) [cite: 26]
	createStroke(self.MainFrame, Theme.BorderLight) [cite: 27]

	-- Create Header
	local Header = Instance.new("Frame") [cite: 27]
	Header.Name = "Header"
	Header.Size = UDim2.new(1, 0, 0, 40)
	Header.BackgroundColor3 = Theme.Header [cite: 27]
	Header.Parent = self.MainFrame

	createCorner(Header, 6)
	local headerStroke = createStroke(Header, Theme.Border)
	headerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual

	-- Create header gradient line (Replaces old "Liner")
	local HeaderGradient = Instance.new("Frame")
	HeaderGradient.Name = "HeaderGradient"
	HeaderGradient.Size = UDim2.new(1, 0, 0, 2)
	HeaderGradient.Position = UDim2.new(0, 0, 1, -2)
	HeaderGradient.BorderSizePixel = 0
	HeaderGradient.BackgroundColor3 = Theme.Primary -- Fallback
	HeaderGradient.Parent = Header
	createGradient(HeaderGradient)

	-- Create game name label
	local Game_Name = Instance.new("TextLabel") [cite: 29]
	Game_Name.Name = "Game_Name"
	Game_Name.RichText = true
	Game_Name.Text = string.format("<font color='#%s'>%s</font>", Theme.Primary:ToHex(), title)
	Game_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal) [cite: 29]
	Game_Name.TextSize = 16
	Game_Name.TextColor3 = Theme.TextOnPrimary [cite: 29]
	Game_Name.BackgroundTransparency = 1
	Game_Name.Position = UDim2.new(0, 15, 0.5, 0)
	Game_Name.AnchorPoint = Vector2.new(0, 0.5)
	Game_Name.AutomaticSize = Enum.AutomaticSize.X
	Game_Name.Size = UDim2.new(0, 0, 1, 0)
	Game_Name.Parent = Header [cite: 29]

	-- Create build date label
	local Build_Date = Instance.new("TextLabel") [cite: 31]
	Build_Date.Name = "Build_Date"
	Build_Date.Text = os.date("build %m/%d/%Y") [cite: 31]
	Build_Date.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Build_Date.TextSize = 14
	Build_Date.TextColor3 = Theme.TextSecondary [cite: 31]
	Build_Date.BackgroundTransparency = 1
	Build_Date.Position = UDim2.new(1, -15, 0.5, 0)
	Build_Date.AnchorPoint = Vector2.new(1, 0.5)
	Build_Date.AutomaticSize = Enum.AutomaticSize.X
	Build_Date.Size = UDim2.new(0, 0, 1, 0)
	Build_Date.Parent = Header [cite: 31]

	-- Create Bottom_Bar (Tab Bar)
	local Bottom_Bar = Instance.new("Frame") [cite: 32]
	Bottom_Bar.Name = "Bottom_Bar"
	Bottom_Bar.Size = UDim2.new(1, 0, 0, 50)
	Bottom_Bar.AnchorPoint = Vector2.new(0.5, 1)
	Bottom_Bar.Position = UDim2.new(0.5, 0, 1, 0)
	Bottom_Bar.BackgroundColor3 = Theme.Header [cite: 32]
	Bottom_Bar.Parent = self.MainFrame

	createCorner(Bottom_Bar, 6)
	local bottomStroke = createStroke(Bottom_Bar, Theme.Border)
	bottomStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual

	-- Create tab holder
	local Holder = Instance.new("ScrollingFrame") [cite: 35]
	Holder.Name = "Holder"
	Holder.Size = UDim2.new(1, -150, 1, 0) -- Leave space for logo
	Holder.Position = UDim2.new(0, 0, 0, 0)
	Holder.BackgroundTransparency = 1
	Holder.BorderSizePixel = 0
	Holder.ScrollBarThickness = 0
	Holder.Parent = Bottom_Bar [cite: 35]

	local UIListLayout = Instance.new("UIListLayout") [cite: 36]
	UIListLayout.Padding = UDim.new(0, 20)
	UIListLayout.FillDirection = Enum.FillDirection.Horizontal
	UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	UIListLayout.Parent = Holder [cite: 36]

	local UIPadding = Instance.new("UIPadding") [cite: 37]
	UIPadding.PaddingLeft = UDim.new(0, 15)
	UIPadding.Parent = Holder [cite: 37]

	-- Create library name label (in bottom bar)
	local Libary_Name = Instance.new("TextLabel") [cite: 34]
	Libary_Name.Name = "Libary_Name"
	Libary_Name.RichText = true
	Libary_Name.Text = string.format("<font color='#%s'>VIPER</font><font color='#%s'>HUB</font>", Theme.Primary:ToHex(), Theme.Text:ToHex()) [cite: 34]
	Libary_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal) [cite: 34]
	Libary_Name.TextSize = 16
	Libary_Name.TextColor3 = Theme.Text [cite: 34]
	Libary_Name.BackgroundTransparency = 1
	Libary_Name.Position = UDim2.new(1, -15, 0.5, 0)
	Libary_Name.AnchorPoint = Vector2.new(1, 0.5)
	Libary_Name.AutomaticSize = Enum.AutomaticSize.X
	Libary_Name.Size = UDim2.new(0, 0, 1, 0)
	Libary_Name.Parent = Bottom_Bar [cite: 34]

	-- Create Page Container (Main content area)
	local Page = Instance.new("Frame") [cite: 37]
	Page.Name = "Page"
	Page.Size = UDim2.new(1, 0, 1, -90) -- (Header + Footer)
	Page.Position = UDim2.new(0, 0, 0, 40)
	Page.BackgroundTransparency = 1
	Page.ClipsDescendants = true
	Page.Parent = self.MainFrame [cite: 37]

	-- Create Container
	local Container = Instance.new("ScrollingFrame") [cite: 38]
	Container.Name = "Container"
	-- [FIX] Set scrollbar to lavender theme 
	Container.ScrollBarImageColor3 = Theme.Scrollbar [cite: 38]
	Container.ScrollBarThickness = 6 [cite: 38]
	Container.Size = UDim2.new(1, 0, 1, 0)
	Container.BackgroundTransparency = 1
	Container.BorderSizePixel = 0
	Container.ScrollingDirection = Enum.ScrollingDirection.Y
	Container.CanvasSize = UDim2.new(0, 0, 0, 0) -- Will be set by layout
	Container.Parent = Page [cite: 38]

	local SectionLayout = Instance.new("UIListLayout") [cite: 39]
	SectionLayout.Padding = UDim.new(0, 15)
	SectionLayout.FillDirection = Enum.FillDirection.Vertical
	SectionLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	SectionLayout.Parent = Container [cite: 39]

	local ContainerPadding = Instance.new("UIPadding") [cite: 39]
	ContainerPadding.PaddingTop = UDim.new(0, 15)
	ContainerPadding.PaddingBottom = UDim.new(0, 15)
	ContainerPadding.PaddingLeft = UDim.new(0, 15)
	ContainerPadding.PaddingRight = UDim.new(0, 15)
	ContainerPadding.Parent = Container [cite: 39]

	-- Store references
	self.TabHolder = Holder
	self.Container = Container

	-- Make UI draggable
	self:MakeDraggable(self.MainFrame, Header)

	-- Handle Toggle Keybind
	UserInputService.InputBegan:Connect(function(input, gpe)
		if gpe then return end
		if input.KeyCode == keybind then
			self:ToggleUI()
		end
	end)

	-- Add keybinds handler
	self:HandleKeybinds()

	return self
end

-- Function to make UI draggable
function ViperUI:MakeDraggable(frame, dragHandle)
	local dragging = false
	local dragStart = nil
	local startPos = nil

	dragHandle.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
		end
	end) [cite: 42]

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then [cite: 43]
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			) [cite: 44]
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end) [cite: 44]
end

-- Function to toggle UI visibility with animation
function ViperUI:ToggleUI()
	self.Open = not self.Open

	-- [FIX] Added smooth pop-up and fade animation 
	local goal = {}
	if self.Open then
		self.MainFrame.Visible = true
		goal.Position = UDim2.new(0.5, 0, 0.5, 0)
		goal.BackgroundTransparency = 0 -- Fully opaque
	else
		goal.Position = UDim2.new(0.5, 0, 0.5, 20)
		goal.BackgroundTransparency = 1 -- Fully transparent
	end

	local tween = TweenService:Create(self.MainFrame, TWEEN_INFO.Medium, goal)
	tween:Play()

	if not self.Open then
		tween.Completed:Wait()
		self.MainFrame.Visible = false
	end
end

-- Function to create a new tab
function ViperUI:CreateTab(icon, label)
	local tabId = #self.Tabs + 1
	local tab = {}

	-- Create tab button
	local TabButton = Instance.new("TextButton")
	TabButton.Name = label
	TabButton.BackgroundTransparency = 1
	TabButton.BorderSizePixel = 0
	TabButton.Size = UDim2.new(0, 100, 0, 30) -- Will be auto-sized
	TabButton.AutomaticSize = Enum.AutomaticSize.X
	TabButton.Text = "" -- We use custom labels
	TabButton.Parent = self.TabHolder

	local tabLayout = Instance.new("UIListLayout")
	tabLayout.Padding = UDim.new(0, 8)
	tabLayout.FillDirection = Enum.FillDirection.Horizontal
	tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	tabLayout.Parent = TabButton

	local tabPadding = Instance.new("UIPadding")
	tabPadding.PaddingLeft = UDim.new(0, 10)
	tabPadding.PaddingRight = UDim.new(0, 10)
	tabPadding.Parent = TabButton

	-- Create tab icon
	local Tab_Icon = Instance.new("ImageLabel") [cite: 48]
	Tab_Icon.Name = "Tab_Icon"
	Tab_Icon.ImageColor3 = Theme.TextSecondary -- Start inactive
	Tab_Icon.Image = Lucide[icon] or FontAwesome[icon] or "rbxassetid://10709752996" [cite: 48]
	Tab_Icon.BackgroundTransparency = 1
	Tab_Icon.Size = UDim2.new(0, 18, 0, 18)
	Tab_Icon.Parent = TabButton [cite: 48]

	-- Create tab name
	local Tab_Name = Instance.new("TextLabel") [cite: 49]
	Tab_Name.Name = "Tab_Name"
	Tab_Name.Text = label [cite: 49]
	Tab_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	Tab_Name.TextSize = 15
	Tab_Name.TextColor3 = Theme.TextSecondary -- Start inactive [cite: 49]
	Tab_Name.BackgroundTransparency = 1
	Tab_Name.Size = UDim2.new(0, 0, 0, 18) -- Auto-sizes X
	Tab_Name.AutomaticSize = Enum.AutomaticSize.X
	Tab_Name.Parent = TabButton [cite: 49]

	-- Create page for tab content
	local TabPage = Instance.new("Frame")
	TabPage.Name = "TabPage_" .. label
	TabPage.BackgroundTransparency = 1
	TabPage.Size = UDim2.new(1, 0, 1, 0)
	TabPage.Position = UDim2.new(0, 20, 0, 0) -- Start off-screen for anim
	TabPage.Visible = false -- Start invisible
	TabPage.ClipsDescendants = true
	TabPage.Parent = self.Container.Parent -- Parent to Page, not Container

	local pageLayout = Instance.new("UIListLayout")
	pageLayout.Padding = UDim.new(0, 12)
	pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
	pageLayout.FillDirection = Enum.FillDirection.Horizontal
	pageLayout.Parent = TabPage

	local pagePadding = Instance.new("UIPadding")
	pagePadding.PaddingTop = UDim.new(0, 15)
	pagePadding.PaddingBottom = UDim.new(0, 15)
	pagePadding.PaddingLeft = UDim2.new(0.5, -312-7, 0, 0) -- (Center - Width - HalfPadding)
	pagePadding.PaddingRight = UDim2.new(0.5, -312-7, 0, 0)
	pagePadding.Parent = TabPage

	-- Store tab information
	self.Tabs[tabId] = {
		Button = TabButton,
		Page = TabPage,
		Icon = Tab_Icon,
		Name = Tab_Name,
		Sections = { left = Instance.new("Frame"), right = Instance.new("Frame") }
	}

	-- Setup section holders
	for _, side in ipairs({ "left", "right" }) do
		local holder = self.Tabs[tabId].Sections[side]
		holder.Name = side
		holder.Size = UDim2.new(0, 312, 0, 0) -- Width
		holder.AutomaticSize = Enum.AutomaticSize.Y
		holder.BackgroundTransparency = 1
		holder.Parent = TabPage

		local holderLayout = Instance.new("UIListLayout")
		holderLayout.Padding = UDim.new(0, 15)
		holderLayout.SortOrder = Enum.SortOrder.LayoutOrder
		holderLayout.FillDirection = Enum.FillDirection.Vertical
		holderLayout.Parent = holder
	end

	-- Set first tab as active by default
	if tabId == 1 then
		self:SelectTab(tabId)
	end

	-- Create tab object with methods
	tab.CreateSection = function(side, name)
		assert(side == "left" or side == "right", "Section side must be 'left' or 'right'")
		return self:CreateSection(tabId, side, name)
	end

	-- Add click handler to tab
	TabButton.MouseButton1Click:Connect(function()
		self:SelectTab(tabId)
	end)

	return tab
end

-- Function to select a tab
function ViperUI:SelectTab(tabId)
	if self.CurrentTab == tabId then return end
	local oldTabId = self.CurrentTab

	-- [FIX] Animate tab switching 
	for id, tab in pairs(self.Tabs) do
		local isSelected = (id == tabId)
		local iconColor = isSelected and Theme.Primary or Theme.TextSecondary
		local textColor = isSelected and Theme.Text or Theme.TextSecondary
		local font = isSelected and Enum.FontWeight.Bold or Enum.FontWeight.Medium

		-- Animate tab button colors
		TweenService:Create(tab.Icon, TWEEN_INFO.Short, { ImageColor3 = iconColor }):Play()
		TweenService:Create(tab.Name, TWEEN_INFO.Short, { TextColor3 = textColor }):Play()
		tab.Name.FontFace = tab.Name.FontFace:WithWeight(font)

		-- Animate page visibility
		if isSelected then
			tab.Page.Visible = true
			tab.Page.Position = UDim2.new(0, 20, 0, 0) -- Start from right
			tab.Page.BackgroundTransparency = 1 -- Start transparent
			TweenService:Create(tab.Page, TWEEN_INFO.Medium, {
				Position = UDim2.new(0, 0, 0, 0),
				BackgroundTransparency = 0
			}):Play()
		elseif id == oldTabId then -- Only animate the old tab out
			local oldPage = tab.Page
			local tween = TweenService:Create(oldPage, TWEEN_INFO.Medium, {
				Position = UDim2.new(0, -20, 0, 0), -- Go to left
				BackgroundTransparency = 1
			})
			tween:Play()
			tween.Completed:Connect(function()
				if self.CurrentTab ~= id then -- Check if it's still the old tab
					oldPage.Visible = false
				end
			end)
		else
			tab.Page.Visible = false -- Hide all other pages instantly
		end
	end

	self.CurrentTab = tabId
	self:UpdateCanvasSize()
end

-- Function to update the canvas size
function ViperUI:UpdateCanvasSize()
	task.wait() -- Wait a frame for layout to update
	local leftHeight = self.Tabs[self.CurrentTab].Sections.left.AbsoluteSize.Y
	local rightHeight = self.Tabs[self.CurrentTab].Sections.right.AbsoluteSize.Y
	self.Container.CanvasSize = UDim2.new(0, 0, 0, math.max(leftHeight, rightHeight) + 30) -- +30 for padding
end

-- Function to create a section
function ViperUI:CreateSection(tabId, side, name)
	if not self.Tabs[tabId] then return nil end

	local section = {}
	local parentHolder = self.Tabs[tabId].Sections[side]

	-- Create section frame
	local Section = Instance.new("Frame") [cite: 55]
	Section.Name = name
	Section.ClipsDescendants = true
	Section.Size = UDim2.new(1, 0, 0, 30) -- Starts collapsed
	Section.AutomaticSize = Enum.AutomaticSize.Y
	Section.BackgroundColor3 = Theme.Section [cite: 55]
	Section.Parent = parentHolder [cite: 55]

	createCorner(Section, 6) [cite: 55]
	createStroke(Section, Theme.Border) [cite: 55]

	-- Create header
	local Header = Instance.new("TextButton") [cite: 56]
	Header.Name = "Header"
	Header.Size = UDim2.new(1, 0, 0, 30)
	Header.Text = ""
	Header.BackgroundColor3 = Theme.SectionHeader [cite: 56]
	Header.Parent = Section [cite: 56]

	-- Create section name label
	local Section_Name = Instance.new("TextLabel") [cite: 58]
	Section_Name.Name = "Section_Name"
	Section_Name.Text = name [cite: 58]
	Section_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	Section_Name.TextSize = 14
	Section_Name.TextColor3 = Theme.Text [cite: 58]
	Section_Name.BackgroundTransparency = 1
	Section_Name.Position = UDim2.new(0, 10, 0.5, 0)
	Section_Name.AnchorPoint = Vector2.new(0, 0.5)
	Section_Name.AutomaticSize = Enum.AutomaticSize.X
	Section_Name.Size = UDim2.new(0, 0, 1, 0)
	Section_Name.Parent = Header [cite: 58]

	-- Create arrow icon
	local Arrow_Icon = Instance.new("ImageLabel") [cite: 60]
	Arrow_Icon.Name = "Arrow_Icon"
	Arrow_Icon.ImageColor3 = Theme.TextSecondary
	Arrow_Icon.Image = Lucide["lucide-chevron-down"] [cite: 60]
	Arrow_Icon.BackgroundTransparency = 1
	Arrow_Icon.Position = UDim2.new(1, -10, 0.5, 0)
	Arrow_Icon.AnchorPoint = Vector2.new(1, 0.5)
	Arrow_Icon.Size = UDim2.new(0, 16, 0, 16)
	Arrow_Icon.Rotation = -90 -- Start closed
	Arrow_Icon.Parent = Header [cite: 60]

	-- Create holder for section content
	local Holder = Instance.new("Frame") [cite: 61]
	Holder.Name = "Holder"
	Holder.Size = UDim2.new(1, 0, 0, 0) -- Starts with 0 height
	Holder.AutomaticSize = Enum.AutomaticSize.Y
	Holder.BackgroundTransparency = 1
	Holder.ClipsDescendants = true
	Holder.Parent = Section [cite: 61]

	local HolderLayout = Instance.new("UIListLayout") [cite: 62]
	HolderLayout.SortOrder = Enum.SortOrder.LayoutOrder
	HolderLayout.Padding = UDim.new(0, 5)
	HolderLayout.Parent = Holder [cite: 62]

	local HolderPadding = Instance.new("UIPadding") [cite: 62]
	HolderPadding.PaddingTop = UDim.new(0, 10)
	HolderPadding.PaddingBottom = UDim.new(0, 10)
	HolderPadding.PaddingLeft = UDim.new(0, 10)
	HolderPadding.PaddingRight = UDim.new(0, 10)
	HolderPadding.Parent = Holder [cite: 62]

	-- Store section information
	local sectionData = {
		Frame = Section,
		Header = Header,
		Holder = Holder,
		Arrow = Arrow_Icon,
		Open = false -- Start closed
	}

	-- Add click handler to header for collapsing/expanding
	Header.MouseButton1Click:Connect(function()
		self:ToggleSection(sectionData)
	end) [cite: 66]

	-- Create section object with methods
	section.CreateToggle = function(...) return self:CreateToggle(Holder, ...) end
	section.CreateButton = function(...) return self:CreateButton(Holder, ...) end
	section.CreateSlider = function(...) return self:CreateSlider(Holder, ...) end
	section.CreateTextbox = function(...) return self:CreateTextbox(Holder, ...) end
	section.CreateDropdown = function(...) return self:CreateDropdown(Holder, ...) end
	section.CreateKeybind = function(...) return self:CreateKeybind(Holder, ...) end
	section.CreateColorPicker = function(...) return self:CreateColorPicker(Holder, ...) end

	-- Open the section by default
	self:ToggleSection(sectionData)

	return section
end

-- Function to toggle section visibility
function ViperUI:ToggleSection(sectionData)
	sectionData.Open = not sectionData.Open

	-- Animate the arrow rotation [cite: 66]
	local arrowGoal = { Rotation = sectionData.Open and 0 or -90 }
	TweenService:Create(sectionData.Arrow, TWEEN_INFO.Medium, arrowGoal):Play()

	-- Animate the holder size [cite: 67]
	local holderGoal = { Size = UDim2.new(1, 0, sectionData.Open and 1 or 0, 0) }
	if sectionData.Open then
		sectionData.Holder.AutomaticSize = Enum.AutomaticSize.Y
	else
		sectionData.Holder.AutomaticSize = Enum.AutomaticSize.None
	end
	TweenService:Create(sectionData.Holder, TWEEN_INFO.Medium, holderGoal):Play()

	-- Update canvas size after animation
	task.delay(TWEEN_INFO.Medium.Time, function()
		self:UpdateCanvasSize()
	end)
end

-- Function to create a toggle
function ViperUI:CreateToggle(parent, label, callback, default)
	default = default or false
	local toggle = {
		Value = default, [cite: 68]
		Callback = callback or function() end
	}

	-- Create toggle component
	local Toggle_Component = Instance.new("TextButton")
	Toggle_Component.Name = label
	Toggle_Component.Text = ""
	Toggle_Component.Size = UDim2.new(1, 0, 0, 28)
	Toggle_Component.BackgroundColor3 = Theme.Component
	Toggle_Component.AutoButtonColor = false
	Toggle_Component.Parent = parent [cite: 69]

	createCorner(Toggle_Component, 4)
	applyHover(Toggle_Component, Theme.Input, Theme.Component)

	-- Create toggle name label
	local Toggle_Name = Instance.new("TextLabel") [cite: 72]
	Toggle_Name.Name = "Toggle_Name"
	Toggle_Name.Text = label [cite: 72]
	Toggle_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Toggle_Name.TextSize = 14
	Toggle_Name.TextColor3 = Theme.Text [cite: 72]
	Toggle_Name.BackgroundTransparency = 1
	Toggle_Name.Position = UDim2.new(0, 10, 0.5, 0)
	Toggle_Name.AnchorPoint = Vector2.new(0, 0.5)
	Toggle_Name.Parent = Toggle_Component [cite: 72]

	-- Create toggle switch
	local Toggle_Switch = Instance.new("Frame")
	Toggle_Switch.Name = "Toggle_Switch"
	Toggle_Switch.Size = UDim2.new(0, 36, 0, 18)
	Toggle_Switch.Position = UDim2.new(1, -10, 0.5, 0)
	Toggle_Switch.AnchorPoint = Vector2.new(1, 0.5)
	Toggle_Switch.BackgroundColor3 = Theme.Input
	Toggle_Switch.Parent = Toggle_Component
	createCorner(Toggle_Switch, 9)

	-- Create toggle knob
	local Toggle_Knob = Instance.new("Frame")
	Toggle_Knob.Name = "Toggle_Knob"
	Toggle_Knob.Size = UDim2.new(0, 14, 0, 14)
	Toggle_Knob.Position = UDim2.new(0, 2, 0.5, 0) -- Start position (off)
	Toggle_Knob.AnchorPoint = Vector2.new(0, 0.5)
	Toggle_Knob.BackgroundColor3 = Theme.TextSecondary
	Toggle_Knob.Parent = Toggle_Switch
	createCorner(Toggle_Knob, 7)

	-- Update toggle visual state
	local function updateVisuals(isDefault)
		local switchColor = toggle.Value and Theme.Primary or Theme.Input
		local knobColor = toggle.Value and Theme.TextOnPrimary or Theme.TextSecondary
		local knobPos = toggle.Value and UDim2.new(1, -2, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
		local knobAnchor = toggle.Value and Vector2.new(1, 0.5) or Vector2.new(0, 0.5)

		if isDefault then -- No animation
			Toggle_Switch.BackgroundColor3 = switchColor
			Toggle_Knob.BackgroundColor3 = knobColor
			Toggle_Knob.Position = knobPos
			Toggle_Knob.AnchorPoint = knobAnchor
		else
			-- [FIX] Added smooth toggle animation 
			TweenService:Create(Toggle_Switch, TWEEN_INFO.Short, { BackgroundColor3 = switchColor }):Play()
			TweenService:Create(Toggle_Knob, TWEEN_INFO.Short, { BackgroundColor3 = knobColor, Position = knobPos, AnchorPoint = knobAnchor }):Play()
		end
	end

	-- Set default state
	updateVisuals(true)

	-- Add click handler
	Toggle_Component.MouseButton1Click:Connect(function()
		toggle.Value = not toggle.Value
		toggle.Callback(toggle.Value) [cite: 74]
		updateVisuals(false)
	end)

	-- Create toggle object with methods
	toggle.SetValue = function(value)
		toggle.Value = value
		toggle.Callback(value)
		updateVisuals(true)
	end

	return toggle
end

-- Function to create a button
function ViperUI:CreateButton(parent, label, callback)
	local button = {
		Callback = callback or function() end
	}

	-- Create button component
	local Button_Component = Instance.new("TextButton")
	Button_Component.Name = label
	Button_Component.Text = ""
	Button_Component.Size = UDim2.new(1, 0, 0, 30)
	Button_Component.BackgroundColor3 = Theme.Component
	Button_Component.AutoButtonColor = false
	Button_Component.Parent = parent [cite: 77]

	createCorner(Button_Component, 4)
	applyHover(Button_Component, Theme.Input, Theme.Component)

	-- Create button text label
	local Button_Text = Instance.new("TextLabel") [cite: 79]
	Button_Text.Name = "Button_Text"
	Button_Text.Text = label [cite: 79]
	Button_Text.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	Button_Text.TextSize = 14
	Button_Text.TextColor3 = Theme.Text [cite: 79]
	Button_Text.BackgroundTransparency = 1
	Button_Text.Size = UDim2.new(1, 0, 1, 0)
	Button_Text.Parent = Button_Component [cite: 80]

	-- [FIX] Add click animation 
	Button_Component.MouseButton1Click:Connect(function()
		-- Flash animation
		local flash = Instance.new("Frame")
		flash.BackgroundColor3 = Theme.Primary
		flash.BackgroundTransparency = 0.5
		flash.Size = UDim2.new(1, 0, 1, 0)
		flash.Parent = Button_Component
		createCorner(flash, 4)
		
		TweenService:Create(flash, TWEEN_INFO.Medium, { BackgroundTransparency = 1 }):Play()
		game.Debris:AddItem(flash, TWEEN_INFO.Medium.Time)

		button.Callback()
	end) [cite: 81]

	return button
end

-- Function to create a slider
function ViperUI:CreateSlider(parent, label, callback, min, max, default)
	min = min or 0
	max = max or 100
	default = math.clamp(default or min, min, max)

	local slider = {
		Value = default, [cite: 85]
		Min = min,
		Max = max,
		Callback = callback or function() end,
		Dragging = false
	}

	-- Create slider component
	local Slider_Component = Instance.new("Frame") [cite: 85]
	Slider_Component.Name = label
	Slider_Component.Size = UDim2.new(1, 0, 0, 45)
	Slider_Component.BackgroundColor3 = Theme.Component
	Slider_Component.Parent = parent [cite: 85]
	createCorner(Slider_Component, 4)

	-- Create slider text label
	local Slider_Text = Instance.new("TextLabel") [cite: 86]
	Slider_Text.Name = "Slider_Text"
	Slider_Text.Text = label [cite: 86]
	Slider_Text.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Slider_Text.TextSize = 14
	Slider_Text.TextColor3 = Theme.Text [cite: 86]
	Slider_Text.BackgroundTransparency = 1
	Slider_Text.Position = UDim2.new(0, 10, 0, 10)
	Slider_Text.Parent = Slider_Component [cite: 87]

	-- Create value label
	local Value_Label = Instance.new("TextLabel") [cite: 88]
	Value_Label.Name = "Value"
	Value_Label.Text = tostring(default) [cite: 88]
	Value_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Value_Label.TextSize = 14
	Value_Label.TextColor3 = Theme.TextSecondary [cite: 88]
	Value_Label.BackgroundTransparency = 1
	Value_Label.Position = UDim2.new(1, -10, 0, 10)
	Value_Label.AnchorPoint = Vector2.new(1, 0)
	Value_Label.Parent = Slider_Component [cite: 88]

	-- Create progress background
	local Progress_BG = Instance.new("TextButton") -- TextButton to capture input
	Progress_BG.Name = "Progress_BG"
	Progress_BG.Text = ""
	Progress_BG.AutoButtonColor = false
	Progress_BG.Size = UDim2.new(1, -20, 0, 6)
	Progress_BG.Position = UDim2.new(0.5, 0, 1, -13)
	Progress_BG.AnchorPoint = Vector2.new(0.5, 1)
	Progress_BG.BackgroundColor3 = Theme.Input [cite: 89]
	Progress_BG.Parent = Slider_Component [cite: 89]
	createCorner(Progress_BG, 3)

	-- Create progress bar
	local Progress = Instance.new("Frame") [cite: 91]
	Progress.Name = "Progress"
	Progress.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
	Progress.BackgroundColor3 = Theme.Primary [cite: 91]
	Progress.Parent = Progress_BG [cite: 91]
	createCorner(Progress, 3)
	-- createGradient(Progress) -- Optional: gradient on the bar

	-- Create pointer
	local Pointer = Instance.new("Frame") [cite: 92]
	Pointer.Name = "Pointer"
	Pointer.Size = UDim2.new(0, 12, 0, 12)
	Pointer.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
	Pointer.AnchorPoint = Vector2.new(0.5, 0.5)
	Pointer.BackgroundColor3 = Theme.TextOnPrimary [cite: 92]
	Pointer.Parent = Progress_BG [cite: 92]
	createCorner(Pointer, 6)

	-- Update function
	local function updateSlider(inputPos)
		local relativeX = (inputPos.X - Progress_BG.AbsolutePosition.X) / Progress_BG.AbsoluteSize.X
		relativeX = math.clamp(relativeX, 0, 1)
		
		local range = slider.Max - slider.Min
		local newValue = math.floor(slider.Min + relativeX * range + 0.5) -- Round to nearest int
		
		if newValue ~= slider.Value then
			slider.Value = newValue
			slider.Callback(newValue) [cite: 95]
			
			-- Update UI
			Value_Label.Text = tostring(newValue)
			local newPercent = (newValue - min) / (max - min)
			TweenService:Create(Progress, TWEEN_INFO.Fast, { Size = UDim2.new(newPercent, 0, 1, 0) }):Play()
			TweenService:Create(Pointer, TWEEN_INFO.Fast, { Position = UDim2.new(newPercent, 0, 0.5, 0) }):Play() [cite: 96]
		end
	end

	-- Add input handlers to slider
	Progress_BG.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			slider.Dragging = true
			updateSlider(input.Position)
		end
	end) [cite: 94]
	
	UserInputService.InputChanged:Connect(function(input)
		if slider.Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			updateSlider(input.Position) [cite: 94]
		end
	end)
	
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			slider.Dragging = false
		end
	end) [cite: 96]

	-- Create slider object with methods
	slider.SetValue = function(value)
		value = math.clamp(value, slider.Min, slider.Max)
		slider.Value = value
		slider.Callback(value)
		
		local relativeX = (value - slider.Min) / (slider.Max - slider.Min)
		Value_Label.Text = tostring(value)
		Progress.Size = UDim2.new(relativeX, 0, 1, 0)
		Pointer.Position = UDim2.new(relativeX, 0, 0.5, 0) [cite: 97]
	end

	return slider
end

-- Function to create a textbox
function ViperUI:CreateTextbox(parent, label, callback, placeholder)
	placeholder = placeholder or "Enter text..."
	local textbox = {
		Value = "", [cite: 99]
		Callback = callback or function() end
	}

	-- Create textbox component
	local Textbox_Component = Instance.new("Frame")
	Textbox_Component.Name = label
	Textbox_Component.Size = UDim2.new(1, 0, 0, 45)
	Textbox_Component.BackgroundColor3 = Theme.Component
	Textbox_Component.Parent = parent [cite: 99]
	createCorner(Textbox_Component, 4)

	-- Create textbox label
	local Textbox_Label = Instance.new("TextLabel") [cite: 100]
	Textbox_Label.Name = "Textbox_Label"
	Textbox_Label.Text = label [cite: 100]
	Textbox_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Textbox_Label.TextSize = 14
	Textbox_Label.TextColor3 = Theme.Text [cite: 100]
	Textbox_Label.BackgroundTransparency = 1
	Textbox_Label.Position = UDim2.new(0, 10, 0, 10)
	Textbox_Label.Parent = Textbox_Component [cite: 100]

	-- Create textbox holder
	local Textbox_Holder = Instance.new("Frame") [cite: 101]
	Textbox_Holder.Name = "Textbox_Holder"
	Textbox_Holder.Size = UDim2.new(1, -20, 0, 24)
	Textbox_Holder.Position = UDim2.new(0.5, 0, 1, -12)
	Textbox_Holder.AnchorPoint = Vector2.new(0.5, 1)
	Textbox_Holder.BackgroundColor3 = Theme.Input [cite: 101]
	Textbox_Holder.Parent = Textbox_Component
	createCorner(Textbox_Holder, 4) [cite: 101]
	local holderStroke = createStroke(Textbox_Holder, Theme.BorderLight) [cite: 102]

	-- Create textbox
	local Textbox = Instance.new("TextBox") [cite: 103]
	Textbox.Name = "Textbox"
	Textbox.Size = UDim2.new(1, -10, 1, 0)
	Textbox.Position = UDim2.new(0.5, 0, 0.5, 0)
	Textbox.AnchorPoint = Vector2.new(0.5, 0.5)
	Textbox.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Textbox.TextSize = 14
	Textbox.TextColor3 = Theme.Text
	Textbox.PlaceholderText = placeholder
	Textbox.PlaceholderColor3 = Theme.TextSecondary
	Textbox.BackgroundColor3 = Theme.Input
	Textbox.BackgroundTransparency = 1
	Textbox.ClearTextOnFocus = false
	Textbox.Parent = Textbox_Holder [cite: 103]

	Textbox.Focused:Connect(function()
		holderStroke.Color = Theme.Primary
	end)
	Textbox.FocusLost:Connect(function(enterPressed)
		holderStroke.Color = Theme.BorderLight
		textbox.Value = Textbox.Text
		textbox.Callback(textbox.Value) [cite: 104]
	end)

	-- Create textbox object with methods
	textbox.SetValue = function(value)
		textbox.Value = value
		Textbox.Text = value
		textbox.Callback(value) [cite: 105]
	end
	textbox.GetValue = function() return textbox.Value end

	return textbox
end

-- Function to create a keybind
function ViperUI:CreateKeybind(parent, label, callback, default)
	default = default or "None"
	local keybind = {
		Key = default, [cite: 158]
		Callback = callback or function() end,
		Binding = false
	}
	
	-- Create keybind component
	local Keybind_Component = Instance.new("TextButton")
	Keybind_Component.Name = label
	Keybind_Component.Text = ""
	Keybind_Component.Size = UDim2.new(1, 0, 0, 28)
	Keybind_Component.BackgroundColor3 = Theme.Component
	Keybind_Component.AutoButtonColor = false
	Keybind_Component.Parent = parent [cite: 159]
	
	createCorner(Keybind_Component, 4)
	applyHover(Keybind_Component, Theme.Input, Theme.Component)
	
	-- Create keybind name label
	local Keybind_Name = Instance.new("TextLabel") [cite: 160]
	Keybind_Name.Name = "Keybind_Name"
	Keybind_Name.Text = label
	Keybind_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Keybind_Name.TextSize = 14
	Keybind_Name.TextColor3 = Theme.Text [cite: 160]
	Keybind_Name.BackgroundTransparency = 1
	Keybind_Name.Position = UDim2.new(0, 10, 0.5, 0)
	Keybind_Name.AnchorPoint = Vector2.new(0, 0.5)
	Keybind_Name.Parent = Keybind_Component [cite: 160]
	
	-- Create value label
	local Value_Label = Instance.new("TextLabel") [cite: 163]
	Value_Label.Name = "Value"
	Value_Label.Text = "[" .. default .. "]" [cite: 163]
	Value_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
	Value_Label.TextSize = 14
	Value_Label.TextColor3 = Theme.TextSecondary
	Value_Label.BackgroundTransparency = 1
	Value_Label.Position = UDim2.new(1, -10, 0.5, 0)
	Value_Label.AnchorPoint = Vector2.new(1, 0.5)
	Value_Label.Parent = Keybind_Component
	
	-- Add click handler
	Keybind_Component.MouseButton1Click:Connect(function()
		keybind.Binding = true
		Value_Label.Text = "[...]" [cite: 168]
		Value_Label.TextColor3 = Theme.Primary
	end)
	
	-- Handle keybind input
	local inputConn
	inputConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if keybind.Binding and not gameProcessed then
			keybind.Binding = false
			local keyName = "None"
			
			if input.UserInputType == Enum.UserInputType.Keyboard then
				keyName = input.KeyCode.Name [cite: 170]
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
				keyName = "Mouse1" [cite: 170]
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
				keyName = "Mouse2" [cite: 170]
			elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
				keyName = "Mouse3" [cite: 171]
			end
			
			-- Unbind Escape
			if input.KeyCode == Enum.KeyCode.Escape then
				keyName = "None"
			end
			
			keybind.Key = keyName
			Value_Label.Text = "[" .. keyName .. "]"
			Value_Label.TextColor3 = Theme.TextSecondary
			keybind.Callback(keyName) [cite: 171]
			self:UpdateKeybind(keybind, keyName)
		end
	end)
	
	-- Create keybind object with methods
	keybind.SetValue = function(key)
		keybind.Key = key
		Value_Label.Text = "[" .. key .. "]"
		keybind.Callback(key)
		self:UpdateKeybind(keybind, key)
	end
	
	-- Add to keybinds list
	table.insert(self.Keybinds, keybind)
	
	return keybind
end

-- Function to update a keybind in the central handler
function ViperUI:UpdateKeybind(keybindObj, newKey)
	for i, kb in ipairs(self.Keybinds) do
		if kb == keybindObj then
			self.Keybinds[i].Key = newKey
			break
		end
	end
end

-- Function to handle keybinds
function ViperUI:HandleKeybinds()
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		if self.Open then return end -- Don't run binds if UI is open (except for UI toggle)
		
		for _, keybind in ipairs(self.Keybinds) do
			if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == keybind.Key then
				keybind.Callback(keybind.Key) [cite: 174]
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 and keybind.Key == "Mouse1" then
				keybind.Callback(keybind.Key) [cite: 231]
			elseif input.UserInputType == Enum.UserInputType.MouseButton2 and keybind.Key == "Mouse2" then
				keybind.Callback(keybind.Key) [cite: 231]
			elseif input.UserInputType == Enum.UserInputType.MouseButton3 and keybind.Key == "Mouse3" then
				keybind.Callback(keybind.Key) [cite: 232]
			end
		end
	end)
end

-- Function to create a dropdown
function ViperUI:CreateDropdown(parent, label, options, callback, default)
	options = options or {}
	default = default or options[1] or ""
	
	local dropdown = {
		Value = default, [cite: 106]
		Options = options,
		Callback = callback or function() end,
		Open = false
	}
	
	-- Create dropdown component
	local Dropdown_Component = Instance.new("Frame")
	Dropdown_Component.Name = label
	Dropdown_Component.Size = UDim2.new(1, 0, 0, 45)
	Dropdown_Component.BackgroundColor3 = Theme.Component
	Dropdown_Component.ClipsDescendants = true -- Start clipped
	Dropdown_Component.ZIndex = 2
	Dropdown_Component.Parent = parent [cite: 107]
	createCorner(Dropdown_Component, 4)
	
	-- Create dropdown label
	local Dropdown_Label = Instance.new("TextLabel") [cite: 108]
	Dropdown_Label.Name = "Dropdown_Label"
	Dropdown_Label.Text = label
	Dropdown_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Dropdown_Label.TextSize = 14
	Dropdown_Label.TextColor3 = Theme.Text [cite: 108]
	Dropdown_Label.BackgroundTransparency = 1
	Dropdown_Label.Position = UDim2.new(0, 10, 0, 10)
	Dropdown_Label.Parent = Dropdown_Component [cite: 108]
	
	-- Create dropdown holder
	local Holder = Instance.new("TextButton") -- Clickable
	Holder.Name = "Holder"
	Holder.Text = ""
	Holder.AutoButtonColor = false
	Holder.Size = UDim2.new(1, -20, 0, 24)
	Holder.Position = UDim2.new(0.5, 0, 1, -12)
	Holder.AnchorPoint = Vector2.new(0.5, 1)
	Holder.BackgroundColor3 = Theme.Input [cite: 109]
	Holder.Parent = Dropdown_Component
	createCorner(Holder, 4) [cite: 109]
	createStroke(Holder, Theme.BorderLight) [cite: 110]
	
	-- Create options label
	local Options_Label = Instance.new("TextLabel") [cite: 111]
	Options_Label.Name = "Options"
	Options_Label.Text = tostring(dropdown.Value) [cite: 113]
	Options_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Options_Label.TextSize = 14
	Options_Label.TextColor3 = Theme.Text
	Options_Label.BackgroundTransparency = 1
	Options_Label.Position = UDim2.new(0, 8, 0.5, 0)
	Options_Label.AnchorPoint = Vector2.new(0, 0.5)
	Options_Label.Parent = Holder [cite: 113]
	
	-- Create dropdown arrow
	local Arrow = Instance.new("ImageLabel") [cite: 114]
	Arrow.Name = "Arrow"
	Arrow.ImageColor3 = Theme.TextSecondary
	Arrow.Image = Lucide["lucide-chevron-down"]
	Arrow.BackgroundTransparency = 1
	Arrow.Position = UDim2.new(1, -8, 0.5, 0)
	Arrow.AnchorPoint = Vector2.new(1, 0.5)
	Arrow.Size = UDim2.new(0, 16, 0, 16)
	Arrow.Parent = Holder [cite: 115]
	
	-- Create dropdown options container
	local Options_Container = Instance.new("ScrollingFrame") [cite: 116]
	Options_Container.Name = "Options_Container"
	Options_Container.Visible = false
	Options_Container.Size = UDim2.new(1, 0, 0, 0) -- Starts at 0 height
	Options_Container.Position = UDim2.new(0, 0, 1, 5) -- Below component
	Options_Container.BackgroundColor3 = Theme.Input
	Options_Container.BorderSizePixel = 0
	Options_Container.ScrollBarThickness = 4
	Options_Container.ScrollBarImageColor3 = Theme.Primary
	Options_Container.ZIndex = 3
	Options_Container.Parent = Dropdown_Component [cite: 116]
	
	createCorner(Options_Container, 4) [cite: 116]
	createStroke(Options_Container, Theme.BorderLight) [cite: 116]
	
	local OptionsLayout = Instance.new("UIListLayout") [cite: 117]
	OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	OptionsLayout.Padding = UDim.new(0, 2)
	OptionsLayout.Parent = Options_Container [cite: 117]
	
	local OptionsPadding = Instance.new("UIPadding")
	OptionsPadding.PaddingTop = UDim.new(0, 4)
	OptionsPadding.PaddingBottom = UDim.new(0, 4)
	OptionsPadding.PaddingLeft = UDim.new(0, 4)
	OptionsPadding.PaddingRight = UDim.new(0, 4)
	OptionsPadding.Parent = Options_Container
	
	-- Toggle function
	dropdown.Toggle = function()
		dropdown.Open = not dropdown.Open
		
		-- [FIX] Added smooth dropdown animation 
		local containerHeight = math.min(100, #dropdown.Options * 24 + 8) -- 24 height per option + 8 padding
		local componentHeight = 45 + (dropdown.Open and containerHeight + 5 or 0)
		
		Options_Container.Visible = true
		
		local arrowGoal = { Rotation = dropdown.Open and 180 or 0 }
		local containerGoal = { Size = UDim2.new(1, 0, 0, dropdown.Open and containerHeight or 0) }
		local componentGoal = { Size = UDim2.new(1, 0, 0, componentHeight) }
		
		TweenService:Create(Arrow, TWEEN_INFO.Short, arrowGoal):Play()
		TweenService:Create(Options_Container, TWEEN_INFO.Short, containerGoal):Play()
		TweenService:Create(Dropdown_Component, TWEEN_INFO.Short, componentGoal):Play()
		
		Dropdown_Component.ClipsDescendants = not dropdown.Open
		Dropdown_Component.ZIndex = dropdown.Open and 3 or 2
		
		task.delay(TWEEN_INFO.Short.Time, function()
			if not dropdown.Open then
				Options_Container.Visible = false
			end
			self:UpdateCanvasSize()
		end)
	end
	
	-- Create option buttons
	for _, option in ipairs(dropdown.Options) do
		local Option_Button = Instance.new("TextButton")
		Option_Button.Name = option
		Option_Button.Text = option
		Option_Button.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
		Option_Button.TextSize = 14
		Option_Button.TextColor3 = Theme.Text
		Option_Button.TextXAlignment = Enum.TextXAlignment.Left
		Option_Button.Size = UDim2.new(1, 0, 0, 24)
		Option_Button.BackgroundColor3 = Theme.Input
		Option_Button.AutoButtonColor = false
		Option_Button.Parent = Options_Container [cite: 138]
		
		local optPadding = Instance.new("UIPadding")
		optPadding.PaddingLeft = UDim.new(0, 4)
		optPadding.Parent = Option_Button
		
		createCorner(Option_Button, 4)
		applyHover(Option_Button, Theme.Component, Theme.Input)
		
		Option_Button.MouseButton1Click:Connect(function()
			dropdown.Value = option
			dropdown.Callback(option)
			Options_Label.Text = option
			dropdown:Toggle()
		end) [cite: 142]
	end
	
	Options_Container.CanvasSize = UDim2.new(0, 0, 0, OptionsLayout.AbsoluteContentSize.Y)
	
	-- Add click handler to holder
	Holder.MouseButton1Click:Connect(function()
		dropdown:Toggle()
	end) [cite: 143]
	
	-- Create dropdown object with methods
	dropdown.SetValue = function(value)
		if table.find(dropdown.Options, value) then
			dropdown.Value = value
			Options_Label.Text = value
			dropdown.Callback(value) [cite: 147]
		end
	end
	
	dropdown.GetValue = function() return dropdown.Value end
	
	return dropdown
end

-- Function to create a color picker
-- [FIX] This component has been completely rebuilt to be functional. 
function ViperUI:CreateColorPicker(parent, label, callback, default)
	default = default or Color3.fromRGB(255, 0, 0)
	
	local color, hue, sat, val = default, Color3.toHSV(default)
	
	local colorpicker = {
		Color = color,
		Callback = callback or function() end,
		Open = false
	}
	
	-- Create color picker component
	local ColorPicker_Component = Instance.new("Frame") [cite: 175]
	ColorPicker_Component.Name = label
	ColorPicker_Component.Size = UDim2.new(1, 0, 0, 28)
	ColorPicker_Component.BackgroundColor3 = Theme.Component
	ColorPicker_Component.ClipsDescendants = true -- Start clipped
	ColorPicker_Component.ZIndex = 2
	ColorPicker_Component.Parent = parent [cite: 175]
	createCorner(ColorPicker_Component, 4)
	
	-- Create color picker name label
	local ColorPicker_Name = Instance.new("TextLabel") [cite: 176]
	ColorPicker_Name.Name = "ColorPicker_Name"
	ColorPicker_Name.Text = label
	ColorPicker_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	ColorPicker_Name.TextSize = 14
	ColorPicker_Name.TextColor3 = Theme.Text
	ColorPicker_Name.BackgroundTransparency = 1
	ColorPicker_Name.Position = UDim2.new(0, 10, 0.5, 0)
	ColorPicker_Name.AnchorPoint = Vector2.new(0, 0.5)
	ColorPicker_Name.Parent = ColorPicker_Component [cite: 177]
	
	-- Create color frame
	local ColorFrameButton = Instance.new("TextButton") -- Clickable
	ColorFrameButton.Name = "ColorFrameButton"
	ColorFrameButton.Text = ""
	ColorFrameButton.AutoButtonColor = false
	ColorFrameButton.Size = UDim2.new(0, 30, 0, 18)
	ColorFrameButton.Position = UDim2.new(1, -10, 0.5, 0)
	ColorFrameButton.AnchorPoint = Vector2.new(1, 0.5)
	ColorFrameButton.BackgroundColor3 = colorpicker.Color [cite: 177]
	ColorFrameButton.Parent = ColorPicker_Component
	createCorner(ColorFrameButton, 4) [cite: 178]
	createStroke(ColorFrameButton, Theme.BorderLight)
	
	-- Create color picker window
	local ColorPicker_Window = Instance.new("Frame") [cite: 179]
	ColorPicker_Window.Name = "ColorPicker_Window"
	ColorPicker_Window.Visible = false
	ColorPicker_Window.Size = UDim2.new(0, 200, 0, 0) -- 0 height
	ColorPicker_Window.Position = UDim2.new(0.5, 0, 1, 5)
	ColorPicker_Window.AnchorPoint = Vector2.new(0.5, 0)
	ColorPicker_Window.BackgroundColor3 = Theme.Input
	ColorPicker_Window.ZIndex = 3
	ColorPicker_Window.Parent = ColorPicker_Component [cite: 179]
	createCorner(ColorPicker_Window, 4) [cite: 179]
	createStroke(ColorPicker_Window, Theme.BorderLight) [cite: 180]
	
	local windowPadding = Instance.new("UIPadding")
	windowPadding.PaddingTop = UDim.new(0, 10)
	windowPadding.PaddingBottom = UDim.new(0, 10)
	windowPadding.PaddingLeft = UDim.new(0, 10)
	windowPadding.PaddingRight = UDim.new(0, 10)
	windowPadding.Parent = ColorPicker_Window
	
	-- Create color picker (Saturation/Value)
	local ColorFrame = Instance.new("TextButton") -- Clickable
	ColorFrame.Name = "ColorFrame"
	ColorFrame.Text = ""
	ColorFrame.AutoButtonColor = false
	ColorFrame.Size = UDim2.new(1, 0, 0, 150)
	ColorFrame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1) -- Full hue
	ColorFrame.Parent = ColorPicker_Window
	createCorner(ColorFrame, 4)
	
	-- Saturation Gradient (White)
	local SatGradient = Instance.new("UIGradient")
	SatGradient.Transparency = ColorSequence.new(ColorSequenceKeypoint.new(0, 0), ColorSequenceKeypoint.new(1, 1))
	SatGradient.Color = ColorSequence.new(Color3.new(1, 1, 1))
	SatGradient.Rotation = 90
	SatGradient.Parent = ColorFrame
	
	-- Value Gradient (Black)
	local ValGradient = Instance.new("UIGradient")
	ValGradient.Transparency = ColorSequence.new(ColorSequenceKeypoint.new(0, 0), ColorSequenceKeypoint.new(1, 1))
	ValGradient.Color = ColorSequence.new(Color3.new(0, 0, 0))
	ValGradient.Rotation = 0
	ValGradient.Parent = ColorFrame
	
	-- Color Picker Knob
	local ColorKnob = Instance.new("Frame")
	ColorKnob.Name = "ColorKnob"
	ColorKnob.Size = UDim2.new(0, 10, 0, 10)
	ColorKnob.Position = UDim2.new(sat, 0, 1 - val, 0)
	ColorKnob.AnchorPoint = Vector2.new(0.5, 0.5)
	ColorKnob.BackgroundColor3 = Color3.new(1, 1, 1)
	ColorKnob.Parent = ColorFrame
	createCorner(ColorKnob, 5)
	createStroke(ColorKnob, Theme.Background)
	
	-- Create Hue Slider
	local HueSlider = Instance.new("TextButton") -- Clickable
	HueSlider.Name = "HueSlider"
	HueSlider.Text = ""
	HueSlider.AutoButtonColor = false
	HueSlider.Size = UDim2.new(1, 0, 0, 15)
	HueSlider.Position = UDim2.new(0, 0, 1, 10)
	HueSlider.BackgroundColor3 = Theme.Background
	HueSlider.Parent = ColorPicker_Window
	createCorner(HueSlider, 4)
	
	local HueGradient = Instance.new("UIGradient")
	HueGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.166, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.333, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.666, Color3.fromRGB(0, 0, 255)),
		ColorSequenceKeypoint.new(0.833, Color3.fromRGB(255, 0, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
	})
	HueGradient.Rotation = 90
	HueGradient.Parent = HueSlider
	
	-- Hue Picker Knob
	local HueKnob = Instance.new("Frame")
	HueKnob.Name = "HueKnob"
	HueKnob.Size = UDim2.new(0, 10, 0, 19) -- Taller
	HueKnob.Position = UDim2.new(hue, 0, 0.5, 0)
	HueKnob.AnchorPoint = Vector2.new(0.5, 0.5)
	HueKnob.BackgroundColor3 = Color3.new(1, 1, 1)
	HueKnob.Parent = HueSlider
	createCorner(HueKnob, 3)
	createStroke(HueKnob, Theme.Background)
	
	-- Update function
	local function updateColor()
		color = Color3.fromHSV(hue, sat, val)
		colorpicker.Color = color
		colorpicker.Callback(color)
		
		ColorFrameButton.BackgroundColor3 = color
		ColorFrame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		ColorKnob.Position = UDim2.new(sat, 0, 1 - val, 0)
		HueKnob.Position = UDim2.new(hue, 0, 0.5, 0)
	end
	
	-- ColorFrame input
	local function handleColorInput(input)
		local absPos = ColorFrame.AbsolutePosition
		local absSize = ColorFrame.AbsoluteSize
		sat = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
		val = 1 - math.clamp((input.Position.Y - absPos.Y) / absSize.Y, 0, 1)
		updateColor()
	end
	
	ColorFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			handleColorInput(input)
			local moveConn
			moveConn = UserInputService.InputChanged:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement then
					handleColorInput(input)
				end
			end)
			local releaseConn
			releaseConn = UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					moveConn:Disconnect()
					releaseConn:Disconnect()
				end
			end)
		end
	end)
	
	-- HueSlider input
	local function handleHueInput(input)
		local absPos = HueSlider.AbsolutePosition
		local absSize = HueSlider.AbsoluteSize
		hue = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
		updateColor()
	end
	
	HueSlider.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			handleHueInput(input)
			local moveConn
			moveConn = UserInputService.InputChanged:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseMovement then
					handleHueInput(input)
				end
			end)
			local releaseConn
			releaseConn = UserInputService.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					moveConn:Disconnect()
					releaseConn:Disconnect()
				end
			end)
		end
	end)
	
	-- Toggle function
	colorpicker.Toggle = function()
		colorpicker.Open = not colorpicker.Open
		
		-- [FIX] Added smooth animation 
		local windowHeight = 150 + 15 + 10 + 20 -- ColorFrame + HueSlider + Spacing + Padding
		local componentHeight = 28 + (colorpicker.Open and windowHeight + 5 or 0)
		
		ColorPicker_Window.Visible = true
		
		local windowGoal = { Size = UDim2.new(0, 200, 0, colorpicker.Open and windowHeight or 0) }
		local componentGoal = { Size = UDim2.new(1, 0, 0, componentHeight) }
		
		TweenService:Create(ColorPicker_Window, TWEEN_INFO.Short, windowGoal):Play()
		TweenService:Create(ColorPicker_Component, TWEEN_INFO.Short, componentGoal):Play()
		
		ColorPicker_Component.ClipsDescendants = not colorpicker.Open
		ColorPicker_Component.ZIndex = colorpicker.Open and 3 or 2
		
		task.delay(TWEEN_INFO.Short.Time, function()
			if not colorpicker.Open then
				ColorPicker_Window.Visible = false
			end
			self:UpdateCanvasSize()
		end)
	end
	
	-- Add click handler to color frame
	ColorFrameButton.MouseButton1Click:Connect(function()
		colorpicker:Toggle()
	end) [cite: 188]
	
	-- Create color picker object with methods
	colorpicker.SetValue = function(color)
		colorpicker.Color = color
		hue, sat, val = Color3.toHSV(color)
		updateColor()
	end
	
	return colorpicker
end

-- Function to create a notification
-- [FIX] This now stacks notifications properly 
function ViperUI:CreateNotification(title, text, duration)
	duration = duration or 5
	
	-- Create notification frame
	local Notification_Frame = Instance.new("Frame") [cite: 198]
	Notification_Frame.Name = title
	Notification_Frame.Size = UDim2.new(1, 0, 0, 60)
	Notification_Frame.BackgroundColor3 = Theme.Notification
	Notification_Frame.BackgroundTransparency = 0.1 -- Start slightly transparent
	Notification_Frame.Position = UDim2.new(1, 0, 0, 0) -- Start off-screen
	Notification_Frame.Parent = self.NotificationHolder -- [FIX] Parent to holder
	
	createCorner(Notification_Frame, 6) [cite: 199]
	createStroke(Notification_Frame, Theme.Border)
	
	-- Add gradient line
	local GradientLine = Instance.new("Frame")
	GradientLine.Name = "GradientLine"
	GradientLine.Size = UDim2.new(0, 4, 1, -16)
	GradientLine.Position = UDim2.new(0, 8, 0.5, 0)
	GradientLine.AnchorPoint = Vector2.new(0, 0.5)
	GradientLine.BorderSizePixel = 0
	GradientLine.Parent = Notification_Frame
	createGradient(GradientLine)
	createCorner(GradientLine, 2)
	
	-- Create title label
	local Title_Label = Instance.new("TextLabel") [cite: 200]
	Title_Label.Name = "Title"
	Title_Label.Text = title
	Title_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
	Title_Label.TextSize = 15
	Title_Label.TextColor3 = Theme.Primary
	Title_Label.BackgroundTransparency = 1
	Title_Label.Position = UDim2.new(0, 20, 0, 10)
	Title_Label.TextXAlignment = Enum.TextXAlignment.Left
	Title_Label.Parent = Notification_Frame [cite: 200]
	
	-- Create text label
	local Text_Label = Instance.new("TextLabel") [cite: 201]
	Text_Label.Name = "Text"
	Text_Label.Text = text
	Text_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	Text_Label.TextSize = 14
	Text_Label.TextColor3 = Theme.Text [cite: 201]
	Text_Label.BackgroundTransparency = 1
	Text_Label.Position = UDim2.new(0, 20, 1, -12)
	Text_Label.AnchorPoint = Vector2.new(0, 1)
	Text_Label.TextXAlignment = Enum.TextXAlignment.Left
	Text_Label.Parent = Notification_Frame [cite: 202]
	
	-- Animate notification in
	local tweenIn = TweenService:Create(Notification_Frame, TWEEN_INFO.Medium, {
		Position = UDim2.new(0, 0, 0, 0),
		BackgroundTransparency = 0.05
	})
	tweenIn:Play() [cite: 203]
	
	-- Remove notification after duration
	task.delay(duration, function()
		if not Notification_Frame or not Notification_Frame.Parent then return end
		
		local tweenOut = TweenService:Create(Notification_Frame, TWEEN_INFO.Medium, {
			Position = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1
		})
		tweenOut:Play() [cite: 204]
		
		tweenOut.Completed:Connect(function()
			Notification_Frame:Destroy()
		end) [cite: 204]
	end)
	
	return Notification_Frame
end

return Viper
