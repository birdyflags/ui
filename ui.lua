local Viper = {}
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

-- Lucide Icons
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

-- Helper function to create gradient
local function createGradient(parent)
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 126, 220)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
    }
    gradient.Parent = parent
    return gradient
end

-- Helper function to create UI elements with viper theme
local function createViperTheme(element)
    -- Apply viper theme colors and gradients
    if element:IsA("TextLabel") or element:IsA("TextBox") then
        element.TextColor3 = Color3.fromRGB(255, 255, 255)
        createGradient(element)
    elseif element:IsA("Frame") or element:IsA("ScrollingFrame") then
        if element.BackgroundColor3 == Color3.fromRGB(255, 255, 255) then
            element.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
        end
    end
    
    return element
end

-- Main UI Library
local ViperUI = {
    ScreenGui = nil,
    MainFrame = nil,
    Tabs = {},
    Sections = {left = {}, right = {}},
    CurrentTab = nil,
    CurrentSection = nil,
    Keybinds = {},
    Notifications = {},
    Open = false
}

-- Create the main UI
function ViperUI:CreateWindow()
    -- Create ScreenGui
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "ViperUI"
    self.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    self.ScreenGui.Parent = game:GetService("CoreGui")
    
    -- Create MainFrame
    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Name = "MainFrame"
    self.MainFrame.ClipsDescendants = true
    self.MainFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    self.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    self.MainFrame.BackgroundTransparency = 0.05
    self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    self.MainFrame.Size = UDim2.new(0, 674, 0, 560)
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    self.MainFrame.Parent = self.ScreenGui
    
    -- Apply corner
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 4)
    UICorner.Parent = self.MainFrame
    
    -- Apply stroke
    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = Color3.fromRGB(21, 21, 25)
    UIStroke.Parent = self.MainFrame
    
    -- Create Header
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.AnchorPoint = Vector2.new(0.5, 0)
    Header.Position = UDim2.new(0.5, 0, 0, 0)
    Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Header.Size = UDim2.new(0, 674, 0, 32)
    Header.BorderSizePixel = 0
    Header.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Header.Parent = self.MainFrame
    
    -- Apply corner to header
    local HeaderCorner = Instance.new("UICorner")
    HeaderCorner.CornerRadius = UDim.new(0, 4)
    HeaderCorner.Parent = Header
    
    -- Create header gradient line
    local Liner = Instance.new("Frame")
    Liner.Name = "Liner"
    Liner.AnchorPoint = Vector2.new(0.5, 1)
    Liner.Position = UDim2.new(0.5, 0, 1, 0)
    Liner.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Liner.Size = UDim2.new(1, 1, 0, 1)
    Liner.BorderSizePixel = 0
    Liner.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
    Liner.Parent = Header
    
    -- Apply gradient to liner
    createGradient(Liner)
    
    -- Create game name label
    local Game_Name = Instance.new("TextLabel")
    Game_Name.Name = "Game_Name"
    Game_Name.RichText = true
    Game_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Game_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Game_Name.Text = "<font color=\"#E1C8EB\">VIPER</font><font color=\"#FFFFFF\">HUB</font>"
    Game_Name.Size = UDim2.new(0, 1, 0, 1)
    Game_Name.AnchorPoint = Vector2.new(0, 0.5)
    Game_Name.BorderSizePixel = 0
    Game_Name.BackgroundTransparency = 1
    Game_Name.Position = UDim2.new(0, 12, 0.5, 0)
    Game_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Game_Name.AutomaticSize = Enum.AutomaticSize.XY
    Game_Name.TextSize = 14
    Game_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Game_Name.Parent = Header
    
    -- Apply gradient to game name
    createGradient(Game_Name)
    
    -- Create build date label
    local Build_Date = Instance.new("TextLabel")
    Build_Date.Name = "Build_Date"
    Build_Date.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Build_Date.TextColor3 = Color3.fromRGB(255, 255, 255)
    Build_Date.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Build_Date.Text = "Build: " .. os.date("%A %m/%d/%Y")
    Build_Date.AnchorPoint = Vector2.new(1, 0.5)
    Build_Date.Size = UDim2.new(0, 1, 0, 1)
    Build_Date.BackgroundTransparency = 1
    Build_Date.Position = UDim2.new(1, -12, 0.5, 0)
    Build_Date.BorderSizePixel = 0
    Build_Date.AutomaticSize = Enum.AutomaticSize.XY
    Build_Date.TextSize = 14
    Build_Date.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Build_Date.Parent = Header
    
    -- Apply gradient to build date
    createGradient(Build_Date)
    
    -- Apply gradient to header
    createGradient(Header)
    
    -- Create Bottom_Bar
    local Bottom_Bar = Instance.new("Frame")
    Bottom_Bar.Name = "Bottom_Bar"
    Bottom_Bar.AnchorPoint = Vector2.new(0.5, 1)
    Bottom_Bar.Position = UDim2.new(0.5, 0, 1, 0)
    Bottom_Bar.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Bottom_Bar.Size = UDim2.new(0, 674, 0, 39)
    Bottom_Bar.BorderSizePixel = 0
    Bottom_Bar.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Bottom_Bar.Parent = self.MainFrame
    
    -- Apply corner to bottom bar
    local BottomBarCorner = Instance.new("UICorner")
    BottomBarCorner.CornerRadius = UDim.new(0, 4)
    BottomBarCorner.Parent = Bottom_Bar
    
    -- Create bottom bar gradient line
    local BottomLiner = Instance.new("Frame")
    BottomLiner.Name = "Liner"
    BottomLiner.AnchorPoint = Vector2.new(0.5, 0)
    BottomLiner.Position = UDim2.new(0.5, 0, 0, 0)
    BottomLiner.BorderColor3 = Color3.fromRGB(0, 0, 0)
    BottomLiner.Size = UDim2.new(1, 1, 0, 1)
    BottomLiner.BorderSizePixel = 0
    BottomLiner.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
    BottomLiner.Parent = Bottom_Bar
    
    -- Apply gradient to bottom liner
    createGradient(BottomLiner)
    
    -- Create library name label
    local Libary_Name = Instance.new("TextLabel")
    Libary_Name.Name = "Libary_Name"
    Libary_Name.RichText = true
    Libary_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Libary_Name.Text = "<font color=\"#C8A2C8\">VIPER</font><font color=\"#FFFFFF\">HUB</font>"
    Libary_Name.Size = UDim2.new(0, 1, 0, 1)
    Libary_Name.AnchorPoint = Vector2.new(1, 0.5)
    Libary_Name.BorderSizePixel = 0
    Libary_Name.BackgroundTransparency = 1
    Libary_Name.Position = UDim2.new(1, -12, 0.5, 0)
    Libary_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    Libary_Name.AutomaticSize = Enum.AutomaticSize.XY
    Libary_Name.TextSize = 15
    Libary_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.Parent = Bottom_Bar
    
    -- Apply gradient to library name
    createGradient(Libary_Name)
    
    -- Create tab holder
    local Holder = Instance.new("Frame")
    Holder.Name = "Holder"
    Holder.BackgroundTransparency = 1
    Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Holder.Size = UDim2.new(0, 596, 0, 39)
    Holder.BorderSizePixel = 0
    Holder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Holder.Parent = Bottom_Bar
    
    -- Create UIListLayout for tabs
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 31)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    UIListLayout.Parent = Holder
    
    -- Apply padding to holder
    local UIPadding = Instance.new("UIPadding")
    UIPadding.PaddingTop = UDim.new(0, 11)
    UIPadding.PaddingLeft = UDim.new(0, 15)
    UIPadding.Parent = Holder
    
    -- Apply gradient to holder
    createGradient(Holder)
    
    -- Apply gradient to bottom bar
    createGradient(Bottom_Bar)
    
    -- Create Page
    local Page = Instance.new("Frame")
    Page.Name = "Page"
    Page.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Page.AnchorPoint = Vector2.new(0.5, 0.5)
    Page.BackgroundTransparency = 1
    Page.Position = UDim2.new(0.5, 0, 0.4937500059604645, 0)
    Page.Size = UDim2.new(0, 674, 0, 488)
    Page.BorderSizePixel = 0
    Page.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Page.Parent = self.MainFrame
    
    -- Create Container
    local Container = Instance.new("ScrollingFrame")
    Container.Name = "Container"
    Container.ScrollBarImageColor3 = Color3.fromRGB(231, 101, 99)
    Container.Active = true
    Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Container.ScrollBarThickness = 4
    Container.TopImage = ""
    Container.AnchorPoint = Vector2.new(0.5, 0.5)
    Container.Size = UDim2.new(0, 674, 0, 490)
    Container.Position = UDim2.new(0.5, 0, 0.5, 0)
    Container.BackgroundTransparency = 1
    Container.ZIndex = 50
    Container.BorderSizePixel = 0
    Container.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Container.Parent = Page
    
    -- Create UIListLayout for sections
    local SectionLayout = Instance.new("UIListLayout")
    SectionLayout.Wraps = true
    SectionLayout.Padding = UDim.new(0, 12)
    SectionLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SectionLayout.FillDirection = Enum.FillDirection.Horizontal
    SectionLayout.Parent = Container
    
    -- Apply padding to container
    local ContainerPadding = Instance.new("UIPadding")
    ContainerPadding.PaddingTop = UDim.new(0, 10)
    ContainerPadding.PaddingLeft = UDim.new(0, 16)
    ContainerPadding.Parent = Container
    
    -- Create Scroll_BG
    local Scroll_BG = Instance.new("Frame")
    Scroll_BG.Name = "Scroll_BG"
    Scroll_BG.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Scroll_BG.AnchorPoint = Vector2.new(1, 0)
    Scroll_BG.BackgroundTransparency = 0.75
    Scroll_BG.Position = UDim2.new(1, 0, 0, 0)
    Scroll_BG.Size = UDim2.new(0, 4, 1, 1)
    Scroll_BG.BorderSizePixel = 0
    Scroll_BG.BackgroundColor3 = Color3.fromRGB(170, 85, 255)
    Scroll_BG.Parent = Page
    
    -- Apply gradient to scroll bg
    createGradient(Scroll_BG)
    
    -- Apply gradient to page
    createGradient(Page)
    
    -- Apply gradient to main frame
    createGradient(self.MainFrame)
    
    -- Store references
    self.TabHolder = Holder
    self.Container = Container
    
    -- Make UI draggable
    self:MakeDraggable(self.MainFrame, Header)
    
    -- Initially hide the UI
    self.MainFrame.Visible = false
    
    return self
end

-- Function to make UI draggable
function ViperUI:MakeDraggable(frame, dragHandle)
    local UserInputService = game:GetService("UserInputService")
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    dragHandle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end

-- Function to toggle UI visibility
function ViperUI:ToggleUI()
    self.Open = not self.Open
    self.MainFrame.Visible = self.Open
    
    -- Play animation
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local goal = {}
    
    if self.Open then
        goal.Size = UDim2.new(0, 674, 0, 560)
        self.MainFrame.Size = UDim2.new(0, 0, 0, 0)
    else
        goal.Size = UDim2.new(0, 0, 0, 0)
    end
    
    local tween = TweenService:Create(self.MainFrame, tweenInfo, goal)
    tween:Play()
end

-- Function to create a new tab
function ViperUI:CreateTab(icon, label)
    local tabId = #self.Tabs + 1
    local tab = {}
    
    -- Create tab frame
    local Tab = Instance.new("Frame")
    Tab.Name = "Tab_" .. tabId
    Tab.BackgroundTransparency = 1
    Tab.Size = UDim2.new(0, 53, 0, 14)
    Tab.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Tab.BorderSizePixel = 0
    Tab.AutomaticSize = Enum.AutomaticSize.XY
    Tab.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Tab.Parent = self.TabHolder
    
    -- Create UIListLayout for tab content
    local TabLayout = Instance.new("UIListLayout")
    TabLayout.Padding = UDim.new(0, 6)
    TabLayout.FillDirection = Enum.FillDirection.Horizontal
    TabLayout.Parent = Tab
    
    -- Create tab icon
    local Tab_Icon = Instance.new("ImageLabel")
    Tab_Icon.Name = "Tab_Icon"
    Tab_Icon.ImageColor3 = Color3.fromRGB(202, 202, 207)
    Tab_Icon.ScaleType = Enum.ScaleType.Fit
    Tab_Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Tab_Icon.Image = Lucide[icon] or "rbxassetid://80246246481431"
    Tab_Icon.BackgroundTransparency = 1
    Tab_Icon.Position = UDim2.new(0, 5, 0.5, 0)
    Tab_Icon.Size = UDim2.new(0, 17, 0, 17)
    Tab_Icon.BorderSizePixel = 0
    Tab_Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Tab_Icon.Parent = Tab
    
    -- Apply gradient to tab icon
    createGradient(Tab_Icon)
    
    -- Create tab name
    local Tab_Name = Instance.new("TextLabel")
    Tab_Name.Name = "Tab_Name"
    Tab_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Tab_Name.TextColor3 = Color3.fromRGB(202, 202, 207)
    Tab_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Tab_Name.Text = label
    Tab_Name.AnchorPoint = Vector2.new(1, 0.5)
    Tab_Name.Size = UDim2.new(0, 1, 0, 1)
    Tab_Name.BackgroundTransparency = 1
    Tab_Name.Position = UDim2.new(1, -5, 0.5, 0)
    Tab_Name.BorderSizePixel = 0
    Tab_Name.AutomaticSize = Enum.AutomaticSize.XY
    Tab_Name.TextSize = 15
    Tab_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Tab_Name.Parent = Tab
    
    -- Apply gradient to tab name
    createGradient(Tab_Name)
    
    -- Apply gradient to tab
    createGradient(Tab)
    
    -- Create page for tab content
    local TabPage = Instance.new("Frame")
    TabPage.Name = "TabPage_" .. tabId
    TabPage.Visible = false
    TabPage.BackgroundTransparency = 1
    TabPage.Size = UDim2.new(1, 0, 1, 0)
    TabPage.Parent = self.Container
    
    -- Store tab information
    self.Tabs[tabId] = {
        Frame = Tab,
        Page = TabPage,
        Icon = Tab_Icon,
        Name = Tab_Name,
        Sections = {left = {}, right = {}}
    }
    
    -- Set first tab as active by default
    if tabId == 1 then
        self:SelectTab(tabId)
    end
    
    -- Create tab object with methods
    tab.CreateSection = function(side, name)
        return self:CreateSection(tabId, side, name)
    end
    
    -- Add click handler to tab
    Tab.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            self:SelectTab(tabId)
        end
    end)
    
    return tab
end

-- Function to select a tab
function ViperUI:SelectTab(tabId)
    -- Hide all tab pages
    for id, tab in pairs(self.Tabs) do
        tab.Page.Visible = false
        tab.Icon.ImageColor3 = Color3.fromRGB(202, 202, 207)
        tab.Name.TextColor3 = Color3.fromRGB(202, 202, 207)
    end
    
    -- Show selected tab page
    if self.Tabs[tabId] then
        self.Tabs[tabId].Page.Visible = true
        self.Tabs[tabId].Icon.ImageColor3 = Color3.fromRGB(255, 255, 255)
        self.Tabs[tabId].Name.TextColor3 = Color3.fromRGB(255, 255, 255)
        self.CurrentTab = tabId
    end
end

-- Function to create a section
function ViperUI:CreateSection(tabId, side, name)
    if not self.Tabs[tabId] then return nil end
    
    local sectionId = #self.Tabs[tabId].Sections[side] + 1
    local section = {}
    
    -- Create section frame
    local Section = Instance.new("Frame")
    Section.Name = "Section_" .. side .. "_" .. sectionId
    Section.ClipsDescendants = true
    Section.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Section.BackgroundTransparency = 0.45
    Section.Position = side == "left" and UDim2.new(0.035608310252428055, 0, 0.18352940678596497, 0) or UDim2.new(0.5149288773536682, 0, 0.18352940678596497, 0)
    Section.Size = UDim2.new(0, 312, 0, 70)
    Section.BorderSizePixel = 0
    Section.AutomaticSize = Enum.AutomaticSize.Y
    Section.BackgroundColor3 = Color3.fromRGB(19, 19, 23)
    Section.Parent = self.Tabs[tabId].Page
    
    -- Apply corner to section
    local SectionCorner = Instance.new("UICorner")
    SectionCorner.CornerRadius = UDim.new(0, 6)
    SectionCorner.Parent = Section
    
    -- Apply stroke to section
    local SectionStroke = Instance.new("UIStroke")
    SectionStroke.Color = Color3.fromRGB(32, 34, 45)
    SectionStroke.Parent = Section
    
    -- Apply gradient to section
    createGradient(Section)
    
    -- Create header
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.AnchorPoint = Vector2.new(0.5, 0)
    Header.Position = UDim2.new(0.5, 0, 0, 0)
    Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Header.Size = UDim2.new(0, 312, 0, 30)
    Header.BorderSizePixel = 0
    Header.BackgroundColor3 = Color3.fromRGB(23, 24, 30)
    Header.Parent = Section
    
    -- Apply corner to header
    local HeaderCorner = Instance.new("UICorner")
    HeaderCorner.CornerRadius = UDim.new(0, 6)
    HeaderCorner.Parent = Header
    
    -- Create header gradient line
    local Liner = Instance.new("Frame")
    Liner.Name = "Liner"
    Liner.AnchorPoint = Vector2.new(0.5, 1)
    Liner.Position = UDim2.new(0.5, 0, 1, 0)
    Liner.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Liner.Size = UDim2.new(1, 1, 0, 1)
    Liner.BorderSizePixel = 0
    Liner.BackgroundColor3 = Color3.fromRGB(21, 21, 25)
    Liner.Parent = Header
    
    -- Apply gradient to liner
    createGradient(Liner)
    
    -- Create section name label
    local Section_Name = Instance.new("TextLabel")
    Section_Name.Name = "Section_Name"
    Section_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Section_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Section_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Section_Name.Text = name
    Section_Name.AnchorPoint = Vector2.new(0, 0.5)
    Section_Name.Size = UDim2.new(0, 1, 0, 1)
    Section_Name.BackgroundTransparency = 1
    Section_Name.Position = UDim2.new(0, 9, 0.5, 0)
    Section_Name.BorderSizePixel = 0
    Section_Name.AutomaticSize = Enum.AutomaticSize.XY
    Section_Name.TextSize = 14
    Section_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Section_Name.Parent = Header
    
    -- Apply gradient to section name
    createGradient(Section_Name)
    
    -- Create arrow icon
    local Arrow_Icon = Instance.new("ImageLabel")
    Arrow_Icon.Name = "Arrow_Icon"
    Arrow_Icon.ScaleType = Enum.ScaleType.Fit
    Arrow_Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Arrow_Icon.Image = Lucide["lucide-chevron-down"] or "rbxassetid://133540734301865"
    Arrow_Icon.BackgroundTransparency = 1
    Arrow_Icon.Position = UDim2.new(1, -12, 0.5, 0)
    Arrow_Icon.Size = UDim2.new(0, 16, 0, 16)
    Arrow_Icon.BorderSizePixel = 0
    Arrow_Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Arrow_Icon.Parent = Header
    
    -- Apply gradient to arrow icon
    createGradient(Arrow_Icon)
    
    -- Apply gradient to header
    createGradient(Header)
    
    -- Create holder for section content
    local Holder = Instance.new("Frame")
    Holder.Name = "Holder"
    Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Holder.AnchorPoint = Vector2.new(0.5, 0)
    Holder.BackgroundTransparency = 1
    Holder.Position = UDim2.new(0.5, 0, 1, 0)
    Holder.Size = UDim2.new(0, 1, 0, 1)
    Holder.BorderSizePixel = 0
    Holder.AutomaticSize = Enum.AutomaticSize.XY
    Holder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Holder.Parent = Header
    
    -- Create UIListLayout for section content
    local HolderLayout = Instance.new("UIListLayout")
    HolderLayout.SortOrder = Enum.SortOrder.LayoutOrder
    HolderLayout.Parent = Holder
    
    -- Apply padding to holder
    local HolderPadding = Instance.new("UIPadding")
    HolderPadding.PaddingBottom = UDim.new(0, 45)
    HolderPadding.PaddingTop = UDim.new(0, 5)
    HolderPadding.Parent = Holder
    
    -- Apply gradient to holder
    createGradient(Holder)
    
    -- Store section information
    self.Tabs[tabId].Sections[side][sectionId] = {
        Frame = Section,
        Header = Header,
        Holder = Holder,
        Arrow = Arrow_Icon,
        Open = true
    }
    
    -- Create section object with methods
    section.CreateToggle = function(label, callback, default)
        return self:CreateToggle(tabId, side, sectionId, label, callback, default)
    end
    
    section.CreateButton = function(label, callback)
        return self:CreateButton(tabId, side, sectionId, label, callback)
    end
    
    section.CreateSlider = function(label, callback, min, max, default)
        return self:CreateSlider(tabId, side, sectionId, label, callback, min, max, default)
    end
    
    section.CreateTextbox = function(label, callback, placeholder)
        return self:CreateTextbox(tabId, side, sectionId, label, callback, placeholder)
    end
    
    section.CreateDropdown = function(label, options, callback, default)
        return self:CreateDropdown(tabId, side, sectionId, label, options, callback, default)
    end
    
    section.CreateKeybind = function(label, callback, default)
        return self:CreateKeybind(tabId, side, sectionId, label, callback, default)
    end
    
    section.CreateColorPicker = function(label, callback, default)
        return self:CreateColorPicker(tabId, side, sectionId, label, callback, default)
    end
    
    -- Add click handler to header for collapsing/expanding
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            self:ToggleSection(tabId, side, sectionId)
        end
    end)
    
    return section
end

-- Function to toggle section visibility
function ViperUI:ToggleSection(tabId, side, sectionId)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return end
    
    local section = self.Tabs[tabId].Sections[side][sectionId]
    section.Open = not section.Open
    
    -- Animate the arrow rotation
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local goal = {Rotation = section.Open and 0 or 180}
    local tween = TweenService:Create(section.Arrow, tweenInfo, goal)
    tween:Play()
    
    -- Animate the section size
    local sizeGoal = section.Open and UDim2.new(0, 312, 0, 70) or UDim2.new(0, 312, 0, 30)
    local sizeTween = TweenService:Create(section.Frame, tweenInfo, {Size = sizeGoal})
    sizeTween:Play()
    
    -- Toggle holder visibility
    section.Holder.Visible = section.Open
end

-- Function to create a toggle
function ViperUI:CreateToggle(tabId, side, sectionId, label, callback, default)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local toggle = {
        Value = default or false,
        Callback = callback or function() end
    }
    
    -- Create toggle component
    local Toggle_Component = Instance.new("Frame")
    Toggle_Component.Name = "Toggle_Component"
    Toggle_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Toggle_Component.AnchorPoint = Vector2.new(0.5, 0)
    Toggle_Component.BackgroundTransparency = 1
    Toggle_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Toggle_Component.Size = UDim2.new(0, 312, 0, 30)
    Toggle_Component.BorderSizePixel = 0
    Toggle_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Toggle_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create toggle button
    local Toggle = Instance.new("Frame")
    Toggle.Name = "Toggle"
    Toggle.AnchorPoint = Vector2.new(0, 0.5)
    Toggle.Position = UDim2.new(0, 19, 0.5, 0)
    Toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Toggle.Size = UDim2.new(0, 16, 0, 16)
    Toggle.BorderSizePixel = 0
    Toggle.BackgroundColor3 = toggle.Value and Color3.fromRGB(181, 126, 220) or Color3.fromRGB(26, 26, 33)
    Toggle.Parent = Toggle_Component
    
    -- Apply corner to toggle
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 3)
    ToggleCorner.Parent = Toggle
    
    -- Apply stroke to toggle
    local ToggleStroke = Instance.new("UIStroke")
    ToggleStroke.Color = Color3.fromRGB(34, 34, 41)
    ToggleStroke.Parent = Toggle
    
    -- Apply gradient to toggle
    createGradient(Toggle)
    
    -- Create check icon
    local Check_Icon = Instance.new("ImageLabel")
    Check_Icon.Name = "Check_Icon"
    Check_Icon.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Check_Icon.AnchorPoint = Vector2.new(0.5, 0.5)
    Check_Icon.Image = "rbxassetid://83899464799881"
    Check_Icon.BackgroundTransparency = 1
    Check_Icon.Position = UDim2.new(0.5, 0, 0.5, 0)
    Check_Icon.Size = UDim2.new(0, 8, 0, 7)
    Check_Icon.BorderSizePixel = 0
    Check_Icon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Check_Icon.Visible = toggle.Value
    Check_Icon.Parent = Toggle
    
    -- Apply gradient to check icon
    createGradient(Check_Icon)
    
    -- Create toggle name label
    local Toggle_Name = Instance.new("TextLabel")
    Toggle_Name.Name = "Toggle_Name"
    Toggle_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Toggle_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Toggle_Name.Text = label
    Toggle_Name.AnchorPoint = Vector2.new(0, 0.5)
    Toggle_Name.Size = UDim2.new(0, 1, 0, 1)
    Toggle_Name.BackgroundTransparency = 1
    Toggle_Name.Position = UDim2.new(0, 43, 0.5, 0)
    Toggle_Name.BorderSizePixel = 0
    Toggle_Name.AutomaticSize = Enum.AutomaticSize.XY
    Toggle_Name.TextSize = 14
    Toggle_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Toggle_Name.Parent = Toggle_Component
    
    -- Apply gradient to toggle name
    createGradient(Toggle_Name)
    
    -- Apply gradient to toggle component
    createGradient(Toggle_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Add click handler to toggle
    Toggle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            toggle.Value = not toggle.Value
            toggle.Callback(toggle.Value)
            
            -- Animate toggle
            local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local colorGoal = toggle.Value and Color3.fromRGB(181, 126, 220) or Color3.fromRGB(26, 26, 33)
            local colorTween = TweenService:Create(Toggle, tweenInfo, {BackgroundColor3 = colorGoal})
            colorTween:Play()
            
            Check_Icon.Visible = toggle.Value
        end
    end)
    
    -- Create toggle object with methods
    toggle.SetValue = function(value)
        toggle.Value = value
        toggle.Callback(value)
        
        Toggle.BackgroundColor3 = value and Color3.fromRGB(181, 126, 220) or Color3.fromRGB(26, 26, 33)
        Check_Icon.Visible = value
    end
    
    return toggle
end

-- Function to create a button
function ViperUI:CreateButton(tabId, side, sectionId, label, callback)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local button = {
        Callback = callback or function() end
    }
    
    -- Create button component
    local Button_Component = Instance.new("Frame")
    Button_Component.Name = "Button_Component"
    Button_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Button_Component.AnchorPoint = Vector2.new(0.5, 0)
    Button_Component.BackgroundTransparency = 1
    Button_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Button_Component.Size = UDim2.new(0, 312, 0, 40)
    Button_Component.BorderSizePixel = 0
    Button_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Button_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create button
    local Button = Instance.new("Frame")
    Button.Name = "Button"
    Button.AnchorPoint = Vector2.new(0.5, 0.5)
    Button.Position = UDim2.new(0.5, 0, 0.5, 0)
    Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Button.Size = UDim2.new(0, 275, 0, 30)
    Button.BorderSizePixel = 0
    Button.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    Button.Parent = Button_Component
    
    -- Apply corner to button
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 3)
    ButtonCorner.Parent = Button
    
    -- Apply stroke to button
    local ButtonStroke = Instance.new("UIStroke")
    ButtonStroke.Color = Color3.fromRGB(34, 34, 41)
    ButtonStroke.Parent = Button
    
    -- Apply gradient to button
    createGradient(Button)
    
    -- Create button text label
    local Button_Text = Instance.new("TextLabel")
    Button_Text.Name = "Button_Text"
    Button_Text.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Button_Text.TextColor3 = Color3.fromRGB(83, 83, 89)
    Button_Text.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Button_Text.Text = label
    Button_Text.AnchorPoint = Vector2.new(0.5, 0.5)
    Button_Text.Size = UDim2.new(0, 1, 0, 1)
    Button_Text.BackgroundTransparency = 1
    Button_Text.Position = UDim2.new(0.5, 0, 0.5, 0)
    Button_Text.BorderSizePixel = 0
    Button_Text.AutomaticSize = Enum.AutomaticSize.XY
    Button_Text.TextSize = 15
    Button_Text.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Button_Text.Parent = Button
    
    -- Apply gradient to button text
    createGradient(Button_Text)
    
    -- Apply gradient to button component
    createGradient(Button_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Add click handler to button
    Button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            button.Callback()
            
            -- Animate button
            local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local colorGoal = Color3.fromRGB(181, 126, 220)
            local colorTween = TweenService:Create(Button, tweenInfo, {BackgroundColor3 = colorGoal})
            colorTween:Play()
            
            local textColorGoal = Color3.fromRGB(255, 255, 255)
            local textColorTween = TweenService:Create(Button_Text, tweenInfo, {TextColor3 = textColorGoal})
            textColorTween:Play()
            
            -- Reset after animation
            task.wait(0.2)
            local resetColorTween = TweenService:Create(Button, tweenInfo, {BackgroundColor3 = Color3.fromRGB(24, 24, 30)})
            resetColorTween:Play()
            
            local resetTextColorTween = TweenService:Create(Button_Text, tweenInfo, {TextColor3 = Color3.fromRGB(83, 83, 89)})
            resetTextColorTween:Play()
        end
    end)
    
    return button
end

-- Function to create a slider
function ViperUI:CreateSlider(tabId, side, sectionId, label, callback, min, max, default)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local slider = {
        Value = default or min,
        Min = min or 0,
        Max = max or 100,
        Callback = callback or function() end,
        Dragging = false
    }
    
    -- Create slider component
    local Slider_Component = Instance.new("Frame")
    Slider_Component.Name = "Slider_Component"
    Slider_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Slider_Component.AnchorPoint = Vector2.new(0.5, 0)
    Slider_Component.BackgroundTransparency = 1
    Slider_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Slider_Component.Size = UDim2.new(0, 312, 0, 40)
    Slider_Component.BorderSizePixel = 0
    Slider_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Slider_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create slider text label
    local Slider_Text = Instance.new("TextLabel")
    Slider_Text.Name = "Slider_Text"
    Slider_Text.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Slider_Text.TextColor3 = Color3.fromRGB(83, 83, 89)
    Slider_Text.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Slider_Text.Text = label
    Slider_Text.AnchorPoint = Vector2.new(0, 0.5)
    Slider_Text.Size = UDim2.new(0, 1, 0, 1)
    Slider_Text.BackgroundTransparency = 1
    Slider_Text.Position = UDim2.new(0, 19, 0.5, -8)
    Slider_Text.BorderSizePixel = 0
    Slider_Text.AutomaticSize = Enum.AutomaticSize.XY
    Slider_Text.TextSize = 14
    Slider_Text.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Slider_Text.Parent = Slider_Component
    
    -- Apply gradient to slider text
    createGradient(Slider_Text)
    
    -- Create value label
    local Value = Instance.new("TextLabel")
    Value.Name = "Value"
    Value.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Value.TextColor3 = Color3.fromRGB(83, 83, 89)
    Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Value.Text = tostring(slider.Value)
    Value.AnchorPoint = Vector2.new(1, 0.5)
    Value.Size = UDim2.new(0, 1, 0, 1)
    Value.BackgroundTransparency = 1
    Value.Position = UDim2.new(1, -20, 0.5, -8)
    Value.BorderSizePixel = 0
    Value.AutomaticSize = Enum.AutomaticSize.XY
    Value.TextSize = 14
    Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Value.Parent = Slider_Component
    
    -- Apply gradient to value label
    createGradient(Value)
    
    -- Create progress background
    local Progress_BG = Instance.new("Frame")
    Progress_BG.Name = "Progress_BG"
    Progress_BG.AnchorPoint = Vector2.new(0, 0.5)
    Progress_BG.Position = UDim2.new(0, 19, 0.5, 13)
    Progress_BG.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Progress_BG.Size = UDim2.new(0, 272, 0, 7)
    Progress_BG.BorderSizePixel = 0
    Progress_BG.BackgroundColor3 = Color3.fromRGB(32, 32, 39)
    Progress_BG.Parent = Slider_Component
    
    -- Apply corner to progress background
    local ProgressBGCorner = Instance.new("UICorner")
    ProgressBGCorner.Parent = Progress_BG
    
    -- Apply stroke to progress background
    local ProgressBGStroke = Instance.new("UIStroke")
    ProgressBGStroke.Color = Color3.fromRGB(40, 40, 46)
    ProgressBGStroke.Parent = Progress_BG
    
    -- Apply gradient to progress background
    createGradient(Progress_BG)
    
    -- Create progress bar
    local Progress = Instance.new("Frame")
    Progress.Name = "Progress"
    Progress.AnchorPoint = Vector2.new(0, 0.5)
    Progress.Position = UDim2.new(0, 0, 0.5, 0)
    Progress.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Progress.Size = UDim2.new(0, (slider.Value - slider.Min) / (slider.Max - slider.Min) * 272, 0, 7)
    Progress.BorderSizePixel = 0
    Progress.BackgroundColor3 = Color3.fromRGB(181, 126, 220)
    Progress.Parent = Progress_BG
    
    -- Apply corner to progress
    local ProgressCorner = Instance.new("UICorner")
    ProgressCorner.Parent = Progress
    
    -- Apply gradient to progress
    createGradient(Progress)
    
    -- Create pointer
    local Pointer = Instance.new("Frame")
    Pointer.Name = "Pointer"
    Pointer.AnchorPoint = Vector2.new(0.5, 0.5)
    Pointer.Position = UDim2.new(0, (slider.Value - slider.Min) / (slider.Max - slider.Min) * 272, 0.5, 0)
    Pointer.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Pointer.Size = UDim2.new(0, 10, 0, 10)
    Pointer.BorderSizePixel = 0
    Pointer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Pointer.Parent = Progress_BG
    
    -- Apply corner to pointer
    local PointerCorner = Instance.new("UICorner")
    PointerCorner.CornerRadius = UDim.new(0, 50)
    PointerCorner.Parent = Pointer
    
    -- Apply stroke to pointer
    local PointerStroke = Instance.new("UIStroke")
    PointerStroke.Color = Color3.fromRGB(255, 255, 255)
    PointerStroke.Parent = Pointer
    
    -- Apply gradient to pointer
    createGradient(Pointer)
    
    -- Apply gradient to slider component
    createGradient(Slider_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Add input handlers to slider
    Progress_BG.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            slider.Dragging = true
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if slider.Dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local relativeX = math.clamp((input.Position.X - Progress_BG.AbsolutePosition.X) / Progress_BG.AbsoluteSize.X, 0, 1)
            local newValue = math.floor(slider.Min + relativeX * (slider.Max - slider.Min))
            
            if newValue ~= slider.Value then
                slider.Value = newValue
                slider.Callback(newValue)
                
                -- Update UI
                Value.Text = tostring(newValue)
                Progress.Size = UDim2.new(0, relativeX * 272, 0, 7)
                Pointer.Position = UDim2.new(0, relativeX * 272, 0.5, 0)
            end
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            slider.Dragging = false
        end
    end)
    
    -- Create slider object with methods
    slider.SetValue = function(value)
        slider.Value = math.clamp(value, slider.Min, slider.Max)
        slider.Callback(slider.Value)
        
        local relativeX = (slider.Value - slider.Min) / (slider.Max - slider.Min)
        Value.Text = tostring(slider.Value)
        Progress.Size = UDim2.new(0, relativeX * 272, 0, 7)
        Pointer.Position = UDim2.new(0, relativeX * 272, 0.5, 0)
    end
    
    return slider
end

-- Function to create a textbox
function ViperUI:CreateTextbox(tabId, side, sectionId, label, callback, placeholder)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local textbox = {
        Value = "",
        Callback = callback or function() end
    }
    
    -- Create textbox component
    local Textbox_Component = Instance.new("Frame")
    Textbox_Component.Name = "Textbox_Component"
    Textbox_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Textbox_Component.AnchorPoint = Vector2.new(0.5, 0)
    Textbox_Component.BackgroundTransparency = 1
    Textbox_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Textbox_Component.Size = UDim2.new(0, 312, 0, 40)
    Textbox_Component.BorderSizePixel = 0
    Textbox_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Textbox_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create textbox label
    local Textbox_Label = Instance.new("TextLabel")
    Textbox_Label.Name = "Textbox_Label"
    Textbox_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Textbox_Label.TextColor3 = Color3.fromRGB(83, 83, 89)
    Textbox_Label.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Textbox_Label.Text = label
    Textbox_Label.AnchorPoint = Vector2.new(0, 0.5)
    Textbox_Label.Size = UDim2.new(0, 1, 0, 1)
    Textbox_Label.BackgroundTransparency = 1
    Textbox_Label.Position = UDim2.new(0, 19, 0.5, -8)
    Textbox_Label.BorderSizePixel = 0
    Textbox_Label.AutomaticSize = Enum.AutomaticSize.XY
    Textbox_Label.TextSize = 14
    Textbox_Label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Textbox_Label.Parent = Textbox_Component
    
    -- Apply gradient to textbox label
    createGradient(Textbox_Label)
    
    -- Create textbox holder
    local Textbox_Holder = Instance.new("Frame")
    Textbox_Holder.Name = "Textbox_Holder"
    Textbox_Holder.AnchorPoint = Vector2.new(1, 0.5)
    Textbox_Holder.Position = UDim2.new(1, -19, 0.5, 0)
    Textbox_Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Textbox_Holder.Size = UDim2.new(0, 150, 0, 20)
    Textbox_Holder.BorderSizePixel = 0
    Textbox_Holder.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Textbox_Holder.Parent = Textbox_Component
    
    -- Apply corner to textbox holder
    local TextboxHolderCorner = Instance.new("UICorner")
    TextboxHolderCorner.CornerRadius = UDim.new(0, 3)
    TextboxHolderCorner.Parent = Textbox_Holder
    
    -- Apply stroke to textbox holder
    local TextboxHolderStroke = Instance.new("UIStroke")
    TextboxHolderStroke.Color = Color3.fromRGB(34, 34, 41)
    TextboxHolderStroke.Parent = Textbox_Holder
    
    -- Apply gradient to textbox holder
    createGradient(Textbox_Holder)
    
    -- Create textbox
    local Textbox = Instance.new("TextBox")
    Textbox.Name = "Textbox"
    Textbox.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Textbox.TextColor3 = Color3.fromRGB(255, 255, 255)
    Textbox.PlaceholderColor3 = Color3.fromRGB(83, 83, 89)
    Textbox.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Textbox.Text = ""
    Textbox.PlaceholderText = placeholder or "Enter text..."
    Textbox.BackgroundTransparency = 1
    Textbox.Position = UDim2.new(0, 5, 0, 0)
    Textbox.Size = UDim2.new(1, -10, 1, 0)
    Textbox.BorderSizePixel = 0
    Textbox.TextSize = 14
    Textbox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Textbox.Parent = Textbox_Holder
    
    -- Apply gradient to textbox
    createGradient(Textbox)
    
    -- Apply gradient to textbox component
    createGradient(Textbox_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Add input handlers to textbox
    Textbox.FocusLost:Connect(function(enterPressed)
        textbox.Value = Textbox.Text
        textbox.Callback(textbox.Value)
    end)
    
    -- Create textbox object with methods
    textbox.SetValue = function(value)
        textbox.Value = value
        Textbox.Text = value
        textbox.Callback(value)
    end
    
    textbox.GetValue = function()
        return textbox.Value
    end
    
    return textbox
end

-- Function to create a dropdown
-- Function to create a dropdown (updated with multi-select support)
function ViperUI:CreateDropdown(tabId, side, sectionId, label, options, callback, default, multiSelect)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    multiSelect = multiSelect or false
    local dropdown = {
        Value = multiSelect and (type(default) == "table" and default or {}) or (default or options[1] or ""),
        Options = options or {},
        Callback = callback or function() end,
        Open = false,
        MultiSelect = multiSelect
    }
    
    -- Create dropdown component
    local Dropdown_Component = Instance.new("Frame")
    Dropdown_Component.Name = "Dropdown_Component"
    Dropdown_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Dropdown_Component.AnchorPoint = Vector2.new(0.5, 0)
    Dropdown_Component.BackgroundTransparency = 1
    Dropdown_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Dropdown_Component.Size = UDim2.new(0, 312, 0, 55)
    Dropdown_Component.BorderSizePixel = 0
    Dropdown_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Dropdown_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create dropdown name label
    local Dropdown_Name = Instance.new("TextLabel")
    Dropdown_Name.Name = "Dropdown_Name"
    Dropdown_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Dropdown_Name.TextColor3 = Color3.fromRGB(204, 204, 209)
    Dropdown_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Dropdown_Name.Text = label
    Dropdown_Name.Size = UDim2.new(0, 1, 0, 1)
    Dropdown_Name.BackgroundTransparency = 1
    Dropdown_Name.Position = UDim2.new(0, 20, 0, 12)
    Dropdown_Name.BorderSizePixel = 0
    Dropdown_Name.AutomaticSize = Enum.AutomaticSize.XY
    Dropdown_Name.TextSize = 14
    Dropdown_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Dropdown_Name.Parent = Dropdown_Component
    
    -- Apply gradient to dropdown name
    createGradient(Dropdown_Name)
    
    -- Create dropdown holder
    local Holder = Instance.new("Frame")
    Holder.Name = "Holder"
    Holder.AnchorPoint = Vector2.new(0.5, 1)
    Holder.Position = UDim2.new(0.5, 0, 1, 0)
    Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Holder.Size = UDim2.new(0, 272, 0, 22)
    Holder.BorderSizePixel = 0
    Holder.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Holder.Parent = Dropdown_Component
    
    -- Apply corner to holder
    local HolderCorner = Instance.new("UICorner")
    HolderCorner.CornerRadius = UDim.new(0, 2)
    HolderCorner.Parent = Holder
    
    -- Apply stroke to holder
    local HolderStroke = Instance.new("UIStroke")
    HolderStroke.Color = Color3.fromRGB(34, 34, 41)
    HolderStroke.Parent = Holder
    
    -- Apply gradient to holder
    createGradient(Holder)
    
    -- Create options label
    local Options = Instance.new("TextLabel")
    Options.Name = "Options"
    Options.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Options.TextColor3 = Color3.fromRGB(204, 204, 209)
    Options.BorderColor3 = Color3.fromRGB(0, 0, 0)
    
    -- Format display text based on multi-select
    local function formatDisplayText()
        if multiSelect then
            if type(dropdown.Value) == "table" and #dropdown.Value > 0 then
                if #dropdown.Value <= 2 then
                    Options.Text = table.concat(dropdown.Value, ", ")
                else
                    Options.Text = table.concat(dropdown.Value, ", ", 1, 2) .. "..."
                end
            else
                Options.Text = "Select options..."
            end
        else
            Options.Text = tostring(dropdown.Value)
        end
    end
    
    formatDisplayText()
    Options.AnchorPoint = Vector2.new(0, 0.5)
    Options.Size = UDim2.new(0, 1, 0, 1)
    Options.BackgroundTransparency = 1
    Options.Position = UDim2.new(0, 8, 0.5, -1)
    Options.BorderSizePixel = 0
    Options.AutomaticSize = Enum.AutomaticSize.XY
    Options.TextSize = 14
    Options.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Options.Parent = Holder
    
    -- Apply gradient to options
    createGradient(Options)
    
    -- Create dropdown arrow
    local Arrow = Instance.new("ImageLabel")
    Arrow.Name = "Arrow"
    Arrow.ImageColor3 = Color3.fromRGB(204, 204, 209)
    Arrow.ScaleType = Enum.ScaleType.Fit
    Arrow.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Arrow.Image = Lucide["lucide-chevron-down"] or "rbxassetid://133540734301865"
    Arrow.BackgroundTransparency = 1
    Arrow.Position = UDim2.new(1, -20, 0.5, 0)
    Arrow.Size = UDim2.new(0, 16, 0, 16)
    Arrow.BorderSizePixel = 0
    Arrow.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Arrow.Parent = Holder
    
    -- Apply gradient to arrow
    createGradient(Arrow)
    
    -- Create dropdown options container
    local Options_Container = Instance.new("ScrollingFrame")
    Options_Container.Name = "Options_Container"
    Options_Container.Visible = false
    Options_Container.Active = true
    Options_Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Options_Container.ScrollBarThickness = 4
    Options_Container.AnchorPoint = Vector2.new(0.5, 1)
    Options_Container.Position = UDim2.new(0.5, 0, 0, -5)
    Options_Container.Size = UDim2.new(0, 272, 0, math.min(100, #dropdown.Options * 25))
    Options_Container.BorderSizePixel = 0
    Options_Container.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Options_Container.Parent = Holder
    
    -- Apply corner to options container
    local OptionsContainerCorner = Instance.new("UICorner")
    OptionsContainerCorner.CornerRadius = UDim.new(0, 2)
    OptionsContainerCorner.Parent = Options_Container
    
    -- Apply stroke to options container
    local OptionsContainerStroke = Instance.new("UIStroke")
    OptionsContainerStroke.Color = Color3.fromRGB(34, 34, 41)
    OptionsContainerStroke.Parent = Options_Container
    
    -- Apply gradient to options container
    createGradient(Options_Container)
    
    -- Create UIListLayout for options
    local OptionsLayout = Instance.new("UIListLayout")
    OptionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
    OptionsLayout.Parent = Options_Container
    
    -- Apply gradient to dropdown component
    createGradient(Dropdown_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Create option buttons
    for i, option in ipairs(dropdown.Options) do
        local Option_Button = Instance.new("Frame")
        Option_Button.Name = "Option_" .. i
        Option_Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Option_Button.BackgroundTransparency = 1
        Option_Button.Size = UDim2.new(1, 0, 0, 25)
        Option_Button.BorderSizePixel = 0
        Option_Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Option_Button.Parent = Options_Container
        
        -- Apply gradient to option button
        createGradient(Option_Button)
        
        if multiSelect then
            -- Create checkbox for multi-select
            local Checkbox = Instance.new("Frame")
            Checkbox.Name = "Checkbox"
            Checkbox.AnchorPoint = Vector2.new(0, 0.5)
            Checkbox.Position = UDim2.new(0, 8, 0.5, 0)
            Checkbox.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Checkbox.Size = UDim2.new(0, 12, 0, 12)
            Checkbox.BorderSizePixel = 0
            Checkbox.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
            Checkbox.Parent = Option_Button
            
            -- Apply corner to checkbox
            local CheckboxCorner = Instance.new("UICorner")
            CheckboxCorner.CornerRadius = UDim.new(0, 2)
            CheckboxCorner.Parent = Checkbox
            
            -- Apply stroke to checkbox
            local CheckboxStroke = Instance.new("UIStroke")
            CheckboxStroke.Color = Color3.fromRGB(34, 34, 41)
            CheckboxStroke.Parent = Checkbox
            
            -- Apply gradient to checkbox
            createGradient(Checkbox)
            
            -- Create checkmark
            local Checkmark = Instance.new("ImageLabel")
            Checkmark.Name = "Checkmark"
            Checkmark.ImageColor3 = Color3.fromRGB(255, 255, 255)
            Checkmark.ScaleType = Enum.ScaleType.Fit
            Checkmark.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Checkmark.Image = "rbxassetid://83899464799881"
            Checkmark.BackgroundTransparency = 1
            Checkmark.Position = UDim2.new(0.5, 0, 0.5, 0)
            Checkmark.Size = UDim2.new(0, 6, 0, 6)
            Checkmark.BorderSizePixel = 0
            Checkmark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Checkmark.Visible = false
            Checkmark.Parent = Checkbox
            
            -- Apply gradient to checkmark
            createGradient(Checkmark)
            
            -- Create option label
            local Option_Label = Instance.new("TextLabel")
            Option_Label.Name = "Option_Label"
            Option_Label.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            Option_Label.TextColor3 = Color3.fromRGB(204, 204, 209)
            Option_Label.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Option_Label.Text = option
            Option_Label.BackgroundTransparency = 1
            Option_Label.Position = UDim2.new(0, 30, 0, 0)
            Option_Label.Size = UDim2.new(1, -35, 1, 0)
            Option_Label.BorderSizePixel = 0
            Option_Label.TextSize = 14
            Option_Label.TextXAlignment = Enum.TextXAlignment.Left
            Option_Label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Option_Label.Parent = Option_Button
            
            -- Apply gradient to option label
            createGradient(Option_Label)
            
            -- Update checkbox visibility
            local function updateCheckbox()
                local isSelected = type(dropdown.Value) == "table" and table.find(dropdown.Value, option) ~= nil
                Checkmark.Visible = isSelected
                
                if isSelected then
                    Checkbox.BackgroundColor3 = Color3.fromRGB(181, 126, 220)
                else
                    Checkbox.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
                end
            end
            
            updateCheckbox()
            
            -- Add click handler to option button
            Option_Button.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if type(dropdown.Value) ~= "table" then
                        dropdown.Value = {}
                    end
                    
                    if table.find(dropdown.Value, option) then
                        -- Remove from selection
                        for j, v in ipairs(dropdown.Value) do
                            if v == option then
                                table.remove(dropdown.Value, j)
                                break
                            end
                        end
                    else
                        -- Add to selection
                        table.insert(dropdown.Value, option)
                    end
                    
                    dropdown.Callback(dropdown.Value)
                    formatDisplayText()
                    updateCheckbox()
                end
            end)
            
            -- Add hover effect
            Option_Button.MouseEnter:Connect(function()
                Option_Button.BackgroundTransparency = 0.8
                Option_Button.BackgroundColor3 = Color3.fromRGB(181, 126, 220)
            end)
            
            Option_Button.MouseLeave:Connect(function()
                Option_Button.BackgroundTransparency = 1
            end)
            
        else
            -- Single select mode
            local Option_Button_Button = Instance.new("TextButton")
            Option_Button_Button.Name = "Option_Button"
            Option_Button_Button.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
            Option_Button_Button.TextColor3 = Color3.fromRGB(204, 204, 209)
            Option_Button_Button.BorderColor3 = Color3.fromRGB(0, 0, 0)
            Option_Button_Button.Text = option
            Option_Button_Button.BackgroundTransparency = 1
            Option_Button_Button.Size = UDim2.new(1, 0, 1, 0)
            Option_Button_Button.BorderSizePixel = 0
            Option_Button_Button.TextSize = 14
            Option_Button_Button.TextXAlignment = Enum.TextXAlignment.Left
            Option_Button_Button.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Option_Button_Button.Parent = Option_Button
            
            -- Apply gradient to option button
            createGradient(Option_Button_Button)
            
            -- Add hover effect
            Option_Button_Button.MouseEnter:Connect(function()
                Option_Button_Button.BackgroundTransparency = 0.8
                Option_Button_Button.BackgroundColor3 = Color3.fromRGB(181, 126, 220)
            end)
            
            Option_Button_Button.MouseLeave:Connect(function()
                Option_Button_Button.BackgroundTransparency = 1
            end)
            
            -- Add click handler to option button
            Option_Button_Button.MouseButton1Click:Connect(function()
                dropdown.Value = option
                dropdown.Callback(option)
                Options.Text = option
                dropdown:Toggle()
            end)
        end
    end
    
    -- Update options container size
    Options_Container.CanvasSize = UDim2.new(0, 0, 0, #dropdown.Options * (multiSelect and 25 or 20))
    
    -- Add click handler to holder
    Holder.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dropdown:Toggle()
        end
    end)
    
    -- Create dropdown object with methods
    dropdown.Toggle = function()
        dropdown.Open = not dropdown.Open
        Options_Container.Visible = dropdown.Open
        
        -- Animate arrow rotation
        local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        local goal = {Rotation = dropdown.Open and 180 or 0}
        local tween = TweenService:Create(Arrow, tweenInfo, goal)
        tween:Play()
        
        -- Animate dropdown component size
        local containerHeight = math.min(100, #dropdown.Options * (multiSelect and 25 or 20))
        local sizeGoal = dropdown.Open and UDim2.new(0, 312, 0, 55 + containerHeight) or UDim2.new(0, 312, 0, 55)
        local sizeTween = TweenService:Create(Dropdown_Component, tweenInfo, {Size = sizeGoal})
        sizeTween:Play()
    end
    
    dropdown.SetValue = function(value)
        if multiSelect then
            if type(value) == "table" then
                dropdown.Value = value
            else
                dropdown.Value = {value}
            end
        else
            if table.find(dropdown.Options, value) then
                dropdown.Value = value
            end
        end
        
        dropdown.Callback(dropdown.Value)
        formatDisplayText()
        
        -- Update checkboxes if multi-select
        if multiSelect then
            for i, option in ipairs(dropdown.Options) do
                local optionFrame = Options_Container:FindFirstChild("Option_" .. i)
                if optionFrame then
                    local checkbox = optionFrame:FindFirstChild("Checkbox")
                    local checkmark = checkbox and checkbox:FindFirstChild("Checkmark")
                    
                    local isSelected = type(dropdown.Value) == "table" and table.find(dropdown.Value, option) ~= nil
                    
                    if checkmark then
                        checkmark.Visible = isSelected
                    end
                    
                    if checkbox then
                        if isSelected then
                            checkbox.BackgroundColor3 = Color3.fromRGB(181, 126, 220)
                        else
                            checkbox.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
                        end
                    end
                end
            end
        else
            Options.Text = tostring(dropdown.Value)
        end
    end
    
    dropdown.GetValue = function()
        return dropdown.Value
    end
    
    dropdown.ClearSelection = function()
        dropdown.Value = multiSelect and {} or ""
        dropdown.Callback(dropdown.Value)
        formatDisplayText()
        
        -- Update checkboxes if multi-select
        if multiSelect then
            for i, _ in ipairs(dropdown.Options) do
                local optionFrame = Options_Container:FindFirstChild("Option_" .. i)
                if optionFrame then
                    local checkbox = optionFrame:FindFirstChild("Checkbox")
                    local checkmark = checkbox and checkbox:FindFirstChild("Checkmark")
                    
                    if checkmark then
                        checkmark.Visible = false
                    end
                    
                    if checkbox then
                        checkbox.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
                    end
                end
            end
        else
            Options.Text = ""
        end
    end
    
    return dropdown
end

-- Function to create a keybind
function ViperUI:CreateKeybind(tabId, side, sectionId, label, callback, default)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local keybind = {
        Key = default or "None",
        Callback = callback or function() end,
        Binding = false
    }
    
    -- Create keybind component
    local Keybind_Component = Instance.new("Frame")
    Keybind_Component.Name = "Keybind_Component"
    Keybind_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Keybind_Component.AnchorPoint = Vector2.new(0.5, 0)
    Keybind_Component.BackgroundTransparency = 1
    Keybind_Component.Position = UDim2.new(0.5, 0, 0, 0)
    Keybind_Component.Size = UDim2.new(0, 312, 0, 50)
    Keybind_Component.BorderSizePixel = 0
    Keybind_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    Keybind_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create keybind name label
    local Toggle_Name = Instance.new("TextLabel")
    Toggle_Name.Name = "Toggle_Name"
    Toggle_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Toggle_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Toggle_Name.Text = label
    Toggle_Name.AnchorPoint = Vector2.new(0, 0.5)
    Toggle_Name.Size = UDim2.new(0, 1, 0, 1)
    Toggle_Name.BackgroundTransparency = 1
    Toggle_Name.Position = UDim2.new(0, 19, 0.5, 0)
    Toggle_Name.BorderSizePixel = 0
    Toggle_Name.AutomaticSize = Enum.AutomaticSize.XY
    Toggle_Name.TextSize = 14
    Toggle_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Toggle_Name.Parent = Keybind_Component
    
    -- Apply gradient to toggle name
    createGradient(Toggle_Name)
    
    -- Create keybind holder
    local Holder = Instance.new("Frame")
    Holder.Name = "Holder"
    Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Holder.AnchorPoint = Vector2.new(1, 0.5)
    Holder.Position = UDim2.new(1, -19, 0.5, 0)
    Holder.Size = UDim2.new(0, 16, 0, 16)
    Holder.BorderSizePixel = 0
    Holder.AutomaticSize = Enum.AutomaticSize.XY
    Holder.BackgroundColor3 = Color3.fromRGB(26, 26, 33)
    Holder.Parent = Keybind_Component
    
    -- Apply corner to holder
    local HolderCorner = Instance.new("UICorner")
    HolderCorner.CornerRadius = UDim.new(0, 3)
    HolderCorner.Parent = Holder
    
    -- Apply stroke to holder
    local HolderStroke = Instance.new("UIStroke")
    HolderStroke.Color = Color3.fromRGB(34, 34, 41)
    HolderStroke.Parent = Holder
    
    -- Apply gradient to holder
    createGradient(Holder)
    
    -- Create UIListLayout for holder
    local HolderLayout = Instance.new("UIListLayout")
    HolderLayout.FillDirection = Enum.FillDirection.Horizontal
    HolderLayout.Parent = Holder
    
    -- Create value label
    local Value = Instance.new("TextLabel")
    Value.Name = "Value"
    Value.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Value.TextColor3 = Color3.fromRGB(255, 255, 255)
    Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Value.Text = keybind.Key
    Value.AnchorPoint = Vector2.new(0, 0.5)
    Value.Size = UDim2.new(0, 1, 0, 1)
    Value.BackgroundTransparency = 1
    Value.Position = UDim2.new(0, 19, 0.5, 0)
    Value.BorderSizePixel = 0
    Value.AutomaticSize = Enum.AutomaticSize.XY
    Value.TextSize = 14
    Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Value.Parent = Holder
    
    -- Apply padding to value
    local ValuePadding = Instance.new("UIPadding")
    ValuePadding.PaddingTop = UDim.new(0, 4)
    ValuePadding.PaddingBottom = UDim.new(0, 4)
    ValuePadding.PaddingRight = UDim.new(0, 10)
    ValuePadding.PaddingLeft = UDim.new(0, 10)
    ValuePadding.Parent = Value
    
    -- Apply gradient to value
    createGradient(Value)
    
    -- Create icon holder
    local Icon_Holder = Instance.new("Frame")
    Icon_Holder.Name = "Icon_Holder"
    Icon_Holder.BackgroundTransparency = 1
    Icon_Holder.Position = UDim2.new(0.03999999910593033, 0, -0.32786884903907776, 0)
    Icon_Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Icon_Holder.Size = UDim2.new(0, 22, 0, 22)
    Icon_Holder.BorderSizePixel = 0
    Icon_Holder.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Icon_Holder.Parent = Holder
    
    -- Create icon
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.ImageColor3 = Color3.fromRGB(231, 112, 111)
    ImageLabel.ScaleType = Enum.ScaleType.Fit
    ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    ImageLabel.Image = "rbxassetid://112243474448065"
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Position = UDim2.new(0.5, 2, 0.5, 0)
    ImageLabel.Size = UDim2.new(0, 20, 0, 20)
    ImageLabel.BorderSizePixel = 0
    ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ImageLabel.Parent = Icon_Holder
    
    -- Apply gradient to icon
    createGradient(ImageLabel)
    
    -- Create inline
    local Inline = Instance.new("Frame")
    Inline.Name = "Inline"
    Inline.Active = true
    Inline.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Inline.AnchorPoint = Vector2.new(1, 0.5)
    Inline.Position = UDim2.new(1, 5, 0.5, 0)
    Inline.Size = UDim2.new(0.009999999776482582, 1, 0.6000000238418579, 1)
    Inline.BorderSizePixel = 0
    Inline.BackgroundColor3 = Color3.fromRGB(34, 34, 41)
    Inline.Parent = Icon_Holder
    
    -- Apply gradient to inline
    createGradient(Inline)
    
    -- Apply gradient to icon holder
    createGradient(Icon_Holder)
    
    -- Apply gradient to keybind component
    createGradient(Keybind_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Add click handler to holder
    Holder.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            keybind.Binding = true
            Value.Text = "..."
            
            -- Animate holder
            local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local colorGoal = Color3.fromRGB(181, 126, 220)
            local colorTween = TweenService:Create(Holder, tweenInfo, {BackgroundColor3 = colorGoal})
            colorTween:Play()
        end
    end)
    
    -- Handle keybind input
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if keybind.Binding and not gameProcessed then
            keybind.Binding = false
            
            local keyName = "Unknown"
            
            if input.UserInputType == Enum.UserInputType.Keyboard then
                keyName = input.KeyCode.Name
            elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
                keyName = "Mouse1"
            elseif input.UserInputType == Enum.UserInputType.MouseButton2 then
                keyName = "Mouse2"
            elseif input.UserInputType == Enum.UserInputType.MouseButton3 then
                keyName = "Mouse3"
            end
            
            keybind.Key = keyName
            Value.Text = keyName
            keybind.Callback(keyName)
            
            -- Reset holder color
            local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local colorGoal = Color3.fromRGB(26, 26, 33)
            local colorTween = TweenService:Create(Holder, tweenInfo, {BackgroundColor3 = colorGoal})
            colorTween:Play()
        end
    end)
    
    -- Create keybind object with methods
    keybind.SetValue = function(key)
        keybind.Key = key
        Value.Text = key
        keybind.Callback(key)
    end
    
    -- Add to keybinds list
    table.insert(self.Keybinds, {
        Key = keybind.Key,
        Callback = function()
            keybind.Callback(keybind.Key)
        end
    })
    
    return keybind
end

-- Function to create a color picker
function ViperUI:CreateColorPicker(tabId, side, sectionId, label, callback, default)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return nil end
    
    local colorpicker = {
        Color = default or Color3.fromRGB(255, 255, 255),
        Callback = callback or function() end,
        Open = false
    }
    
    -- Create color picker component
    local ColorPicker_Component = Instance.new("Frame")
    ColorPicker_Component.Name = "ColorPicker_Component"
    ColorPicker_Component.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ColorPicker_Component.AnchorPoint = Vector2.new(0.5, 0)
    ColorPicker_Component.BackgroundTransparency = 1
    ColorPicker_Component.Position = UDim2.new(0.5, 0, 0, 0)
    ColorPicker_Component.Size = UDim2.new(0, 312, 0, 30)
    ColorPicker_Component.BorderSizePixel = 0
    ColorPicker_Component.BackgroundColor3 = Color3.fromRGB(23, 25, 37)
    ColorPicker_Component.Parent = self.Tabs[tabId].Sections[side][sectionId].Holder
    
    -- Create color picker name label
    local ColorPicker_Name = Instance.new("TextLabel")
    ColorPicker_Name.Name = "ColorPicker_Name"
    ColorPicker_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    ColorPicker_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    ColorPicker_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ColorPicker_Name.Text = label
    ColorPicker_Name.AnchorPoint = Vector2.new(0, 0.5)
    ColorPicker_Name.Size = UDim2.new(0, 1, 0, 1)
    ColorPicker_Name.BackgroundTransparency = 1
    ColorPicker_Name.Position = UDim2.new(0, 19, 0.5, 0)
    ColorPicker_Name.BorderSizePixel = 0
    ColorPicker_Name.AutomaticSize = Enum.AutomaticSize.XY
    ColorPicker_Name.TextSize = 14
    ColorPicker_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ColorPicker_Name.Parent = ColorPicker_Component
    
    -- Apply gradient to color picker name
    createGradient(ColorPicker_Name)
    
    -- Create color frame
    local ColorFrame = Instance.new("Frame")
    ColorFrame.Name = "ColorFrame"
    ColorFrame.AnchorPoint = Vector2.new(1, 0.5)
    ColorFrame.Position = UDim2.new(1, -21, 0.5, 0)
    ColorFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ColorFrame.Size = UDim2.new(0, 24, 0, 13)
    ColorFrame.BorderSizePixel = 0
    ColorFrame.BackgroundColor3 = colorpicker.Color
    ColorFrame.Parent = ColorPicker_Component
    
    -- Apply corner to color frame
    local ColorFrameCorner = Instance.new("UICorner")
    ColorFrameCorner.CornerRadius = UDim.new(0, 4)
    ColorFrameCorner.Parent = ColorFrame
    
    -- Apply gradient to color frame
    createGradient(ColorFrame)
    
    -- Apply gradient to color picker component
    createGradient(ColorPicker_Component)
    
    -- Update section size
    self:UpdateSectionSize(tabId, side, sectionId)
    
    -- Create color picker window
    local ColorPicker_Window = Instance.new("Frame")
    ColorPicker_Window.Name = "ColorPicker_Window"
    ColorPicker_Window.Visible = false
    ColorPicker_Window.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ColorPicker_Window.AnchorPoint = Vector2.new(1, 0)
    ColorPicker_Window.Position = UDim2.new(1, -10, 0, 5)
    ColorPicker_Window.Size = UDim2.new(0, 197, 0, 143)
    ColorPicker_Window.BorderSizePixel = 0
    ColorPicker_Window.BackgroundColor3 = Color3.fromRGB(27, 27, 34)
    ColorPicker_Window.Parent = ColorFrame
    
    -- Apply corner to color picker window
    local ColorPickerWindowCorner = Instance.new("UICorner")
    ColorPickerWindowCorner.CornerRadius = UDim.new(0, 4)
    ColorPickerWindowCorner.Parent = ColorPicker_Window
    
    -- Apply stroke to color picker window
    local ColorPickerWindowStroke = Instance.new("UIStroke")
    ColorPickerWindowStroke.Color = Color3.fromRGB(36, 36, 43)
    ColorPickerWindowStroke.Parent = ColorPicker_Window
    
    -- Apply gradient to color picker window
    createGradient(ColorPicker_Window)
    
    -- Create color frame
    local Colorframe = Instance.new("Frame")
    Colorframe.Name = "Colorframe"
    Colorframe.Position = UDim2.new(0.03479499742388725, 0, 0.03896091878414154, 0)
    Colorframe.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Colorframe.Size = UDim2.new(0, 183, 0, 107)
    Colorframe.BorderSizePixel = 0
    Colorframe.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Colorframe.Parent = ColorPicker_Window
    
    -- Apply corner to color frame
    local ColorframeCorner = Instance.new("UICorner")
    ColorframeCorner.CornerRadius = UDim.new(0, 4)
    ColorframeCorner.Parent = Colorframe
    
    -- Apply gradient to color frame
    createGradient(Colorframe)
    
    -- Create hue slider
    local Hue = Instance.new("ImageButton")
    Hue.Name = "Hue"
    Hue.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Hue.Size = UDim2.new(0.061389729380607605, -1, 1.7670859098434448, -8)
    Hue.Rotation = 90
    Hue.Image = "http://www.roblox.com/asset/?id=14684557999"
    Hue.Name = "Hue"
    Hue.Position = UDim2.new(0.4697539210319519, 0, 1.128814935684204, 0)
    Hue.AnchorPoint = Vector2.new(0, 0.5)
    Hue.BorderSizePixel = 0
    Hue.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Hue.Parent = Colorframe
    
    -- Apply corner to hue
    local HueCorner = Instance.new("UICorner")
    HueCorner.CornerRadius = UDim.new(0, 30)
    HueCorner.Parent = Hue
    
    -- Apply gradient to hue
    createGradient(Hue)
    
    -- Create hue picker
    local HuePicker = Instance.new("Frame")
    HuePicker.Name = "Picker"
    HuePicker.AnchorPoint = Vector2.new(0.5, 0)
    HuePicker.Position = UDim2.new(0.5, 0, 0, 0)
    HuePicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
    HuePicker.Size = UDim2.new(0, 14, 0, 5)
    HuePicker.BorderSizePixel = 0
    HuePicker.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    HuePicker.Parent = Hue
    
    -- Apply corner to hue picker
    local HuePickerCorner = Instance.new("UICorner")
    HuePickerCorner.CornerRadius = UDim.new(0, 12)
    HuePickerCorner.Parent = HuePicker
    
    -- Apply stroke to hue picker
    local HuePickerStroke = Instance.new("UIStroke")
    HuePickerStroke.Color = Color3.fromRGB(255, 255, 255)
    HuePickerStroke.Parent = HuePicker
    
    -- Apply gradient to hue picker
    createGradient(HuePicker)
    
    -- Create color picker
    local ColorPicker = Instance.new("Frame")
    ColorPicker.Name = "Picker"
    ColorPicker.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ColorPicker.AnchorPoint = Vector2.new(0.5, 0.5)
    ColorPicker.BackgroundTransparency = 1
    ColorPicker.Position = UDim2.new(0.5, 0, 0.5, 0)
    ColorPicker.Size = UDim2.new(0, 10, 0, 10)
    ColorPicker.ZIndex = 50
    ColorPicker.BorderSizePixel = 0
    ColorPicker.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ColorPicker.Parent = Colorframe
    
    -- Apply corner to color picker
    local ColorPickerCorner = Instance.new("UICorner")
    ColorPickerCorner.CornerRadius = UDim.new(0, 50)
    ColorPickerCorner.Parent = ColorPicker
    
    -- Apply stroke to color picker
    local ColorPickerStroke = Instance.new("UIStroke")
    ColorPickerStroke.Color = Color3.fromRGB(255, 255, 255)
    ColorPickerStroke.Parent = ColorPicker
    
    -- Apply gradient to color picker
    createGradient(ColorPicker)
    
    -- Create value image
    local Value = Instance.new("ImageLabel")
    Value.Name = "Value"
    Value.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Value.AnchorPoint = Vector2.new(0.5, 0.5)
    Value.Image = "http://www.roblox.com/asset/?id=14684563800"
    Value.BackgroundTransparency = 1
    Value.Position = UDim2.new(0.5, 0, 0.5, 0)
    Value.Size = UDim2.new(0, 185, 0, 114)
    Value.BorderSizePixel = 0
    Value.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Value.Parent = Colorframe
    
    -- Apply corner to value
    local ValueCorner = Instance.new("UICorner")
    ValueCorner.CornerRadius = UDim.new(0, 4)
    ValueCorner.Parent = Value
    
    -- Apply gradient to value
    createGradient(Value)
    
    -- Add click handler to color frame
    ColorFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            colorpicker:Toggle()
        end
    end)
    
    -- Create color picker object with methods
    colorpicker.Toggle = function()
        colorpicker.Open = not colorpicker.Open
        ColorPicker_Window.Visible = colorpicker.Open
    end
    
    colorpicker.SetValue = function(color)
        colorpicker.Color = color
        ColorFrame.BackgroundColor3 = color
        colorpicker.Callback(color)
    end
    
    -- Handle color picker input
    ColorPicker.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local dragging = true
            
            local updateColor = function()
                if not dragging then return end
                
                local relativeX = math.clamp((UserInputService:GetMouseLocation().X - Colorframe.AbsolutePosition.X) / Colorframe.AbsoluteSize.X, 0, 1)
                local relativeY = math.clamp((UserInputService:GetMouseLocation().Y - Colorframe.AbsolutePosition.Y) / Colorframe.AbsoluteSize.Y, 0, 1)
                
                ColorPicker.Position = UDim2.new(0, relativeX * Colorframe.AbsoluteSize.X, 0, relativeY * Colorframe.AbsoluteSize.Y)
                
                -- Convert to RGB (simplified for this example)
                local r = math.floor(relativeX * 255)
                local g = math.floor((1 - relativeY) * 255)
                local b = 128 -- Simplified, should be based on hue slider
                
                colorpicker:Toggle()
                colorpicker:SetValue(Color3.fromRGB(r, g, b))
            end
            
            local moveConnection
            moveConnection = UserInputService.InputChanged:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseMovement then
                    updateColor()
                end
            end)
            
            local releaseConnection
            releaseConnection = UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                    moveConnection:Disconnect()
                    releaseConnection:Disconnect()
                end
            end)
            
            updateColor()
        end
    end)
    
    return colorpicker
end

-- Function to update section size
function ViperUI:UpdateSectionSize(tabId, side, sectionId)
    if not self.Tabs[tabId] or not self.Tabs[tabId].Sections[side][sectionId] then return end
    
    local section = self.Tabs[tabId].Sections[side][sectionId]
    local holder = section.Holder
    
    -- Calculate total height of all components
    local totalHeight = 30 -- Header height
    for _, child in ipairs(holder:GetChildren()) do
        if child:IsA("Frame") then
            totalHeight = totalHeight + child.AbsoluteSize.Y + 5
        end
    end
    
    -- Update section size
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local sizeGoal = UDim2.new(0, 312, 0, totalHeight)
    local sizeTween = TweenService:Create(section.Frame, tweenInfo, {Size = sizeGoal})
    sizeTween:Play()
end

-- Function to create a notification
function ViperUI:CreateNotification(title, text, duration)
    duration = duration or 5
    
    -- Create notification ScreenGui
    local NotificationGui = Instance.new("ScreenGui")
    NotificationGui.Name = "ViperNotification"
    NotificationGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    NotificationGui.Parent = game:GetService("CoreGui")
    
    -- Create notification frame
    local Notification_Frame = Instance.new("Frame")
    Notification_Frame.Name = "Notification_Frame"
    Notification_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Notification_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Notification_Frame.BackgroundTransparency = 0.05
    Notification_Frame.Position = UDim2.new(0.09953916817903519, 0, 0.9505021572113037, 0)
    Notification_Frame.Size = UDim2.new(0, 216, 0, 68)
    Notification_Frame.BorderSizePixel = 0
    Notification_Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Notification_Frame.Parent = NotificationGui
    
    -- Apply corner to notification frame
    local NotificationCorner = Instance.new("UICorner")
    NotificationCorner.CornerRadius = UDim.new(0, 4)
    NotificationCorner.Parent = Notification_Frame
    
    -- Apply gradient to notification frame
    createGradient(Notification_Frame)
    
    -- Create library name label
    local Libary_Name = Instance.new("TextLabel")
    Libary_Name.Name = "Libary_Name"
    Libary_Name.RichText = true
    Libary_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Libary_Name.Text = "<font color=\"#C8A2C8\">VIPER</font><font color=\"#FFFFFF\">HUB</font>"
    Libary_Name.Size = UDim2.new(0, 1, 0, 1)
    Libary_Name.AnchorPoint = Vector2.new(0, 0.5)
    Libary_Name.BorderSizePixel = 0
    Libary_Name.BackgroundTransparency = 1
    Libary_Name.Position = UDim2.new(0.1111111119389534, -12, 0.1764705926179886, 0)
    Libary_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    Libary_Name.AutomaticSize = Enum.AutomaticSize.XY
    Libary_Name.TextSize = 15
    Libary_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.Parent = Notification_Frame
    
    -- Apply gradient to library name
    createGradient(Libary_Name)
    
    -- Create notification text
    local Notification_Text = Instance.new("TextLabel")
    Notification_Text.Name = "Notification_Text"
    Notification_Text.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Notification_Text.TextColor3 = Color3.fromRGB(255, 255, 255)
    Notification_Text.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Notification_Text.Text = title .. ": " .. text
    Notification_Text.AnchorPoint = Vector2.new(0, 0.5)
    Notification_Text.Size = UDim2.new(0, 1, 0, 1)
    Notification_Text.BackgroundTransparency = 1
    Notification_Text.Position = UDim2.new(0.1111111119389534, -12, 0.5882353186607361, 0)
    Notification_Text.BorderSizePixel = 0
    Notification_Text.AutomaticSize = Enum.AutomaticSize.XY
    Notification_Text.TextSize = 14
    Notification_Text.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Notification_Text.Parent = Notification_Frame
    
    -- Apply gradient to notification text
    createGradient(Notification_Text)
    
    -- Animate notification in
    Notification_Frame.Size = UDim2.new(0, 0, 0, 68)
    Notification_Frame.Position = UDim2.new(0.09953916817903519, -108, 0.9505021572113037, 0)
    
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local sizeGoal = UDim2.new(0, 216, 0, 68)
    local positionGoal = UDim2.new(0.09953916817903519, 0, 0.9505021572113037, 0)
    
    local sizeTween = TweenService:Create(Notification_Frame, tweenInfo, {Size = sizeGoal})
    sizeTween:Play()
    
    local positionTween = TweenService:Create(Notification_Frame, tweenInfo, {Position = positionGoal})
    positionTween:Play()
    
    -- Remove notification after duration
    task.delay(duration, function()
        local fadeOutInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local fadeOutGoal = {Position = UDim2.new(0.09953916817903519, -108, 0.9505021572113037, 0)}
        local fadeOutTween = TweenService:Create(Notification_Frame, fadeOutInfo, fadeOutGoal)
        fadeOutTween:Play()
        
        fadeOutTween.Completed:Connect(function()
            NotificationGui:Destroy()
        end)
    end)
    
    return NotificationGui
end

-- Function to create a keybind list
function ViperUI:CreateKeybindList()
    -- Create keybind ScreenGui
    local KeybindGui = Instance.new("ScreenGui")
    KeybindGui.Name = "ViperKeybindList"
    KeybindGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    KeybindGui.Parent = game:GetService("CoreGui")
    
    -- Create keybind list frame
    local keybind_list = Instance.new("Frame")
    keybind_list.Name = "keybind_list"
    keybind_list.Position = UDim2.new(0.008294930681586266, 0, 0.3658536672592163, 0)
    keybind_list.BorderColor3 = Color3.fromRGB(0, 0, 0)
    keybind_list.Size = UDim2.new(0, 186, 0, 133)
    keybind_list.BorderSizePixel = 0
    keybind_list.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    keybind_list.Parent = KeybindGui
    
    -- Apply corner to keybind list
    local KeybindListCorner = Instance.new("UICorner")
    KeybindListCorner.Parent = keybind_list
    
    -- Apply gradient to keybind list
    createGradient(keybind_list)
    
    -- Create header
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.AnchorPoint = Vector2.new(0.5, 0)
    Header.Position = UDim2.new(0.5059331655502319, 0, 0.019406426697969437, 0)
    Header.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Header.Size = UDim2.new(0, 179, 0, 32)
    Header.BorderSizePixel = 0
    Header.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Header.Parent = keybind_list
    
    -- Apply corner to header
    local HeaderCorner = Instance.new("UICorner")
    HeaderCorner.Parent = Header
    
    -- Create header gradient line
    local Liner = Instance.new("Frame")
    Liner.Name = "Liner"
    Liner.AnchorPoint = Vector2.new(0.5, 1)
    Liner.Position = UDim2.new(0.49383482336997986, 0, 1, 0)
    Liner.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Liner.Size = UDim2.new(1.0335195064544678, 1, 0, 1)
    Liner.BorderSizePixel = 0
    Liner.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Liner.Parent = Header
    
    -- Apply gradient to liner
    createGradient(Liner)
    
    -- Create game name label
    local Game_Name = Instance.new("TextLabel")
    Game_Name.Name = "Game_Name"
    Game_Name.RichText = true
    Game_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Game_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Game_Name.Text = "<font color=\"#E1C8EB\">KEYBIND</font><font color=\"#FFFFFF\">LIST</font>"
    Game_Name.Size = UDim2.new(0, 1, 0, 1)
    Game_Name.AnchorPoint = Vector2.new(0, 0.5)
    Game_Name.BorderSizePixel = 0
    Game_Name.BackgroundTransparency = 1
    Game_Name.Position = UDim2.new(0.20731720328330994, 12, 0.4375, 0)
    Game_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    Game_Name.AutomaticSize = Enum.AutomaticSize.XY
    Game_Name.TextSize = 14
    Game_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Game_Name.Parent = Header
    
    -- Apply gradient to game name
    createGradient(Game_Name)
    
    -- Apply gradient to header
    createGradient(Header)
    
    -- Create keybind list container
    local Container = Instance.new("ScrollingFrame")
    Container.Name = "Container"
    Container.Active = true
    Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Container.ScrollBarThickness = 4
    Container.Position = UDim2.new(0, 10, 0, 40)
    Container.Size = UDim2.new(0, 166, 0, 83)
    Container.BorderSizePixel = 0
    Container.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Container.Parent = keybind_list
    
    -- Create UIListLayout for container
    local ContainerLayout = Instance.new("UIListLayout")
    ContainerLayout.SortOrder = Enum.SortOrder.LayoutOrder
    ContainerLayout.Parent = Container
    
    -- Apply gradient to container
    createGradient(Container)
    
    -- Store keybind list reference
    self.KeybindList = {
        Gui = KeybindGui,
        Frame = keybind_list,
        Container = Container
    }
    
    -- Update keybind list
    self:UpdateKeybindList()
    
    return self.KeybindList
end

-- Function to update keybind list
function ViperUI:UpdateKeybindList()
    if not self.KeybindList then return end
    
    -- Clear existing keybinds
    for _, child in ipairs(self.KeybindList.Container:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    -- Add keybinds to list
    for _, keybind in ipairs(self.Keybinds) do
        local Keybind_Entry = Instance.new("Frame")
        Keybind_Entry.Name = "Keybind_Entry"
        Keybind_Entry.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Keybind_Entry.Size = UDim2.new(0, 166, 0, 20)
        Keybind_Entry.BorderSizePixel = 0
        Keybind_Entry.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
        Keybind_Entry.Parent = self.KeybindList.Container
        
        -- Apply gradient to keybind entry
        createGradient(Keybind_Entry)
        
        -- Create keybind name label
        local Keybind_Name = Instance.new("TextLabel")
        Keybind_Name.Name = "Keybind_Name"
        Keybind_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        Keybind_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
        Keybind_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Keybind_Name.Text = keybind.Name or "Unknown"
        Keybind_Name.AnchorPoint = Vector2.new(0, 0.5)
        Keybind_Name.Size = UDim2.new(0, 1, 0, 1)
        Keybind_Name.BackgroundTransparency = 1
        Keybind_Name.Position = UDim2.new(0, 5, 0.5, 0)
        Keybind_Name.BorderSizePixel = 0
        Keybind_Name.AutomaticSize = Enum.AutomaticSize.XY
        Keybind_Name.TextSize = 14
        Keybind_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Keybind_Name.Parent = Keybind_Entry
        
        -- Apply gradient to keybind name
        createGradient(Keybind_Name)
        
        -- Create keybind key label
        local Keybind_Key = Instance.new("TextLabel")
        Keybind_Key.Name = "Keybind_Key"
        Keybind_Key.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        Keybind_Key.TextColor3 = Color3.fromRGB(181, 126, 220)
        Keybind_Key.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Keybind_Key.Text = keybind.Key or "None"
        Keybind_Key.AnchorPoint = Vector2.new(1, 0.5)
        Keybind_Key.Size = UDim2.new(0, 1, 0, 1)
        Keybind_Key.BackgroundTransparency = 1
        Keybind_Key.Position = UDim2.new(1, -5, 0.5, 0)
        Keybind_Key.BorderSizePixel = 0
        Keybind_Key.AutomaticSize = Enum.AutomaticSize.XY
        Keybind_Key.TextSize = 14
        Keybind_Key.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Keybind_Key.Parent = Keybind_Entry
        
        -- Apply gradient to keybind key
        createGradient(Keybind_Key)
    end
    
    -- Update container size
    self.KeybindList.Container.CanvasSize = UDim2.new(0, 0, 0, #self.Keybinds * 20)
end

-- Function to create a watermark
function ViperUI:CreateWatermark(displayFps)
    -- Create watermark ScreenGui
    local WatermarkGui = Instance.new("ScreenGui")
    WatermarkGui.Name = "ViperWatermark"
    WatermarkGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    WatermarkGui.Parent = game:GetService("CoreGui")
    
    -- Create watermark folder
    local Watermark = Instance.new("Folder")
    Watermark.Name = "Watermark"
    Watermark.Parent = WatermarkGui
    
    -- Create watermark holder
    local Holder = Instance.new("Frame")
    Holder.Name = "Holder"
    Holder.Size = UDim2.new(0, 142, 0, 34)
    Holder.Position = UDim2.new(0, 12, 0, 15)
    Holder.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Holder.BorderSizePixel = 0
    Holder.AutomaticSize = Enum.AutomaticSize.XY
    Holder.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Holder.Parent = Watermark
    
    -- Apply corner to holder
    local HolderCorner = Instance.new("UICorner")
    HolderCorner.CornerRadius = UDim.new(0, 4)
    HolderCorner.Parent = Holder
    
    -- Apply stroke to holder
    local HolderStroke = Instance.new("UIStroke")
    HolderStroke.Color = Color3.fromRGB(25, 25, 28)
    HolderStroke.Parent = Holder
    
    -- Apply gradient to holder
    createGradient(Holder)
    
    -- Create watermark container
    local Container = Instance.new("Frame")
    Container.Name = "Container"
    Container.BackgroundTransparency = 1
    Container.Size = UDim2.new(1, 1, 1, 1)
    Container.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Container.BorderSizePixel = 0
    Container.AutomaticSize = Enum.AutomaticSize.XY
    Container.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Container.Parent = Holder
    
    -- Create UIListLayout for container
    local ContainerLayout = Instance.new("UIListLayout")
    ContainerLayout.Padding = UDim.new(0, 4)
    ContainerLayout.FillDirection = Enum.FillDirection.Horizontal
    ContainerLayout.Parent = Container
    
    -- Apply padding to container
    local ContainerPadding = Instance.new("UIPadding")
    ContainerPadding.PaddingTop = UDim.new(0, 8)
    ContainerPadding.PaddingRight = UDim.new(0, 8)
    ContainerPadding.PaddingLeft = UDim.new(0, 8)
    ContainerPadding.Parent = Container
    
    -- Apply gradient to container
    createGradient(Container)
    
    -- Create library name label
    local Libary_Name = Instance.new("TextLabel")
    Libary_Name.Name = "Libary_Name"
    Libary_Name.RichText = true
    Libary_Name.TextColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Libary_Name.Text = "<font color=\"#C8A2C8\">VIPER</font><font color=\"#FFFFFF\">HUB</font>"
    Libary_Name.Size = UDim2.new(0, 1, 0, 1)
    Libary_Name.AnchorPoint = Vector2.new(0, 0.5)
    Libary_Name.BorderSizePixel = 0
    Libary_Name.BackgroundTransparency = 1
    Libary_Name.Position = UDim2.new(0, 0, 0.5, 0)
    Libary_Name.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    Libary_Name.AutomaticSize = Enum.AutomaticSize.XY
    Libary_Name.TextSize = 16
    Libary_Name.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Libary_Name.Parent = Container
    
    -- Apply gradient to library name
    createGradient(Libary_Name)
    
    -- Create line
    local Line = Instance.new("Frame")
    Line.Name = "Line"
    Line.BackgroundTransparency = 1
    Line.Position = UDim2.new(0.2847222089767456, 0, 0, 0)
    Line.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Line.Size = UDim2.new(0, 16, 0, 16)
    Line.BorderSizePixel = 0
    Line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Line.Parent = Container
    
    -- Create inline
    local Inline = Instance.new("Frame")
    Inline.Name = "Inline"
    Inline.Active = true
    Inline.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Inline.AnchorPoint = Vector2.new(0.5, 0.5)
    Inline.Position = UDim2.new(0.5, 0, 0.5, 0)
    Inline.Size = UDim2.new(0.009999999776482582, 1, 0.699999988079071, 1)
    Inline.BorderSizePixel = 0
    Inline.BackgroundColor3 = Color3.fromRGB(159, 159, 161)
    Inline.Parent = Line
    
    -- Apply gradient to inline
    createGradient(Inline)
    
    -- Apply padding to line
    local LinePadding = Instance.new("UIPadding")
    LinePadding.PaddingTop = UDim.new(0, 2)
    LinePadding.Parent = Line
    
    -- Apply gradient to line
    createGradient(Line)
    
    -- Create fps label if requested
    if displayFps then
        local Watermark_Fps = Instance.new("TextLabel")
        Watermark_Fps.Name = "Watermark_Fps"
        Watermark_Fps.RichText = true
        Watermark_Fps.TextColor3 = Color3.fromRGB(255, 255, 255)
        Watermark_Fps.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Watermark_Fps.Text = "<font color=\"#E1C8EB\">Fps:</font><font color=\"#FFFFFF\">60</font>"
        Watermark_Fps.Size = UDim2.new(0, 1, 0, 1)
        Watermark_Fps.AnchorPoint = Vector2.new(0, 0.5)
        Watermark_Fps.BorderSizePixel = 0
        Watermark_Fps.BackgroundTransparency = 1
        Watermark_Fps.Position = UDim2.new(0, 12, 0.5, 0)
        Watermark_Fps.FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
        Watermark_Fps.AutomaticSize = Enum.AutomaticSize.XY
        Watermark_Fps.TextSize = 14
        Watermark_Fps.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Watermark_Fps.Parent = Container
        
        -- Apply gradient to fps label
        createGradient(Watermark_Fps)
        
        -- Update FPS
        local lastTime = tick()
        local fps = 60
        
        RunService.Heartbeat:Connect(function()
            local currentTime = tick()
            local deltaTime = currentTime - lastTime
            fps = math.floor(1 / deltaTime)
            lastTime = currentTime
            
            Watermark_Fps.Text = "<font color=\"#E1C8EB\">Fps:</font><font color=\"#FFFFFF\">" .. fps .. "</font>"
        end)
    end
    
    -- Store watermark reference
    self.Watermark = {
        Gui = WatermarkGui,
        Frame = Holder
    }
    
    return self.Watermark
end

-- Function to handle keybinds
function ViperUI:HandleKeybinds()
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if not gameProcessed then
            for _, keybind in ipairs(self.Keybinds) do
                if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == keybind.Key then
                    keybind.Callback()
                elseif input.UserInputType == Enum.UserInputType.MouseButton1 and keybind.Key == "Mouse1" then
                    keybind.Callback()
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 and keybind.Key == "Mouse2" then
                    keybind.Callback()
                elseif input.UserInputType == Enum.UserInputType.MouseButton3 and keybind.Key == "Mouse3" then
                    keybind.Callback()
                end
            end
        end
    end)
end


return ViperUI
