-- ui.lua
-- Viper UI Library (fixed + extended)
-- Main global: Viper

local Viper = {}
Viper.__index = Viper

-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Palette (centralized so colors are consistent)
local Palette = {
	Background = Color3.fromRGB(16,16,19),
	Panel = Color3.fromRGB(19,19,23),
	PanelAlt = Color3.fromRGB(23,24,30),
	Accent = Color3.fromRGB(232,112,111), -- primary accent (red)
	AccentSoft = Color3.fromRGB(231,101,99),
	TextPrimary = Color3.fromRGB(255,255,255),
	TextSecondary = Color3.fromRGB(202,202,207),
	Muted = Color3.fromRGB(83,83,89),
	Stroke = Color3.fromRGB(21,21,25),
}

-- Lucide icons (you can add more asset ids here)
local Lucide = {
	['lucide-mouse-2'] = "rbxassetid://10088146939",
	['lucide-internet'] = "rbxassetid://12785195438",
	['lucide-earth'] = "rbxassetid://11598629259",
	['lucide-settings-3'] = "rbxassetid://14007344336",
	['lucide-accessibility'] = "rbxassetid://10709751939",
	['lucide-activity'] = "rbxassetid://10709752035",
	['lucide-home'] = "rbxassetid://10723407389",
	['lucide-user'] = "rbxassetid://10747373176",
	['lucide-settings'] = "rbxassetid://10734950309",
	['lucide-check'] = "rbxassetid://129443092324752",
	['lucide-x'] = "rbxassetid://10747384394",
	['lucide-globe'] = "rbxassetid://10723404337",
}

-- Utility: safe tween
local function tween(object, properties, duration)
	local tweenInfo = TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local t = TweenService:Create(object, tweenInfo, properties)
	t:Play()
	return t
end

-- Utility: make a frame draggable using a handle (fixed dragging bug)
local function makeDraggable(dragHandle, targetFrame)
	targetFrame = targetFrame or dragHandle -- default to same

	local dragging = false
	local dragStart = nil -- Vector2 screen
	local startPos = nil -- UDim2

	local function onInputBegan(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = targetFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end

	local dragInput

dragHandle.InputBegan:Connect(onInputBegan)

	UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	RunService.RenderStepped:Connect(function()
		if dragging and dragInput and dragStart and startPos then
			local delta = dragInput.Position - dragStart
			-- convert startPos to pixel offsets then add delta
			local screenW, screenH = targetFrame.Parent.AbsoluteSize.X, targetFrame.Parent.AbsoluteSize.Y
			local startXpix = startPos.X.Scale * screenW + startPos.X.Offset
			local startYpix = startPos.Y.Scale * screenH + startPos.Y.Offset
			local newX = startXpix + delta.X
			local newY = startYpix + delta.Y
			local newUDim = UDim2.new(0, newX, 0, newY)
			-- smooth set
			tween(targetFrame, {Position = newUDim}, 0.06)
		end
	end)
end

-- Main constructor
function Viper:New(opts)
	opts = opts or {}
	local library = setmetatable({}, Viper)

	-- create ScreenGui
	local sg = Instance.new("ScreenGui")
	sg.Name = opts.Name or "ViperUI"
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	-- prefer CoreGui when used as exploit script; otherwise StarterGui for testing
	local parent = (opts.CoreGui and game:GetService("CoreGui")) or game:GetService("StarterGui")
	sg.Parent = parent
	library.ScreenGui = sg

	-- Main frame
	local main = Instance.new("Frame")
	main.Name = "MainFrame"
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Position = UDim2.new(0.5, 0, 0.5, 0)
	main.Size = UDim2.new(0, 674, 0, 560)
	main.BackgroundColor3 = Palette.Background
	main.BackgroundTransparency = 0.03
	main.BorderSizePixel = 0
	main.ClipsDescendants = true
	main.Parent = sg
	library.MainFrame = main

	local mainCorner = Instance.new("UICorner"); mainCorner.CornerRadius = UDim.new(0,4); mainCorner.Parent = main
	local mainStroke = Instance.new("UIStroke"); mainStroke.Color = Palette.Stroke; mainStroke.Parent = main

	-- Header (drag handle)
	local header = Instance.new("Frame")
	header.Name = "Header"
	header.AnchorPoint = Vector2.new(0.5, 0)
	header.Position = UDim2.new(0.5, 0, 0, 0)
	header.Size = UDim2.new(1, 0, 0, 32)
	header.BackgroundColor3 = Palette.Background
	header.BorderSizePixel = 0
	header.Parent = main
	library.Header = header

	local headerCorner = Instance.new("UICorner"); headerCorner.CornerRadius = UDim.new(0,4); headerCorner.Parent = header

	local headerLiner = Instance.new("Frame"); headerLiner.Name = "Liner"; headerLiner.AnchorPoint = Vector2.new(0.5,1); headerLiner.Position = UDim2.new(0.5,0,1,0); headerLiner.Size = UDim2.new(1,1,0,1); headerLiner.BackgroundColor3 = Color3.fromRGB(24,24,27); headerLiner.BorderSizePixel = 0; headerLiner.Parent = header

	-- Game name and build date
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "Game_Name"
	nameLabel.RichText = true
	nameLabel.Text = '<font color="#E1C8EB'>VIPER</font><font color="#FFFFFF">HUB</font>'
	nameLabel.AnchorPoint = Vector2.new(0,0.5)
	nameLabel.Position = UDim2.new(0,12,0.5,0)
	nameLabel.AutomaticSize = Enum.AutomaticSize.XY
	nameLabel.BackgroundTransparency = 1
	nameLabel.TextColor3 = Palette.TextPrimary
	nameLabel.TextSize = 14
	nameLabel.Font = Enum.Font.GothamMedium
	nameLabel.Parent = header

	local buildDate = Instance.new("TextLabel")
	buildDate.Name = "Build_Date"
	buildDate.Text = "Build: " .. os.date("%A %m/%d/%Y")
	buildDate.AnchorPoint = Vector2.new(1,0.5)
	buildDate.Position = UDim2.new(1,-12,0.5,0)
	buildDate.AutomaticSize = Enum.AutomaticSize.XY
	buildDate.BackgroundTransparency = 1
	buildDate.TextColor3 = Palette.TextPrimary
	buildDate.TextSize = 14
	buildDate.Font = Enum.Font.Gotham
	buildDate.Parent = header

	-- Bottom bar with tabs holder
	local bottom = Instance.new("Frame")
	bottom.Name = "Bottom_Bar"
	bottom.AnchorPoint = Vector2.new(0.5,1)
	bottom.Position = UDim2.new(0.5,0,1,0)
	bottom.Size = UDim2.new(1,0,0,39)
	bottom.BackgroundColor3 = Palette.Background
	bottom.BorderSizePixel = 0
	bottom.Parent = main

	local bottomCorner = Instance.new("UICorner"); bottomCorner.CornerRadius = UDim.new(0,4); bottomCorner.Parent = bottom
	local bottomLiner = Instance.new("Frame"); bottomLiner.Name = "Liner"; bottomLiner.AnchorPoint = Vector2.new(0.5,0); bottomLiner.Position = UDim2.new(0.5,0,0,0); bottomLiner.Size = UDim2.new(1,1,0,1); bottomLiner.BackgroundColor3 = Color3.fromRGB(24,24,27); bottomLiner.BorderSizePixel = 0; bottomLiner.Parent = bottom

	local tabHolder = Instance.new("Frame"); tabHolder.Name = "Holder"; tabHolder.BackgroundTransparency = 1; tabHolder.Size = UDim2.new(0,596,0,39); tabHolder.Parent = bottom
	local tabList = Instance.new("UIListLayout"); tabList.Padding = UDim.new(0,31); tabList.FillDirection = Enum.FillDirection.Horizontal; tabList.Parent = tabHolder
	local tabPad = Instance.new("UIPadding"); tabPad.PaddingTop = UDim.new(0,11); tabPad.PaddingLeft = UDim.new(0,15); tabPad.Parent = tabHolder
	library.TabHolder = tabHolder

	local libName = Instance.new("TextLabel")
	libName.Name = "Libary_Name"
	libName.RichText = true
	libName.Text = '<font color="#C8A2C8">VIPER</font><font color="#FFFFFF">HUB</font>'
	libName.AnchorPoint = Vector2.new(1,0.5)
	libName.Position = UDim2.new(1,-12,0.5,0)
	libName.AutomaticSize = Enum.AutomaticSize.XY
	libName.BackgroundTransparency = 1
	libName.TextColor3 = Palette.TextPrimary
	libName.TextSize = 15
	libName.Font = Enum.Font.GothamBold
	libName.Parent = bottom

	-- Page container and scrolling content
	local page = Instance.new("Frame")
	page.Name = "Page"
	page.AnchorPoint = Vector2.new(0.5,0.5)
	page.Position = UDim2.new(0.5,0,0.5, -6)
	page.Size = UDim2.new(1,0,0,488)
	page.BackgroundTransparency = 1
	page.Parent = main
	library.PageContainer = page

	local container = Instance.new("ScrollingFrame")
	container.Name = "Container"
	container.Active = true
	container.AnchorPoint = Vector2.new(0.5,0.5)
	container.Position = UDim2.new(0.5,0,0.5,0)
	container.Size = UDim2.new(1,0,1,0)
	container.BackgroundTransparency = 1
	container.ScrollBarThickness = 4
	container.ScrollBarImageColor3 = Palette.Accent
	container.ZIndex = 50
	container.Parent = page

	local containerList = Instance.new("UIListLayout")
	containerList.Wraps = true
	containerList.Padding = UDim.new(0,12)
	containerList.FillDirection = Enum.FillDirection.Horizontal
	containerList.Parent = container

	local containerPad = Instance.new("UIPadding"); containerPad.PaddingTop = UDim.new(0,10); containerPad.PaddingLeft = UDim.new(0,16); containerPad.Parent = container
	library.Container = container

	-- make header draggable to move main frame (fixes header-only drag bug)
	makeDraggable(header, main)

	library.Tabs = {}
	library.CurrentTab = nil
	
	return library
end

-- Create a tab (returns tab object with .Page and helper functions)
function Viper:CreateTab(name, icon)
	local tab = {}
	local holder = self.TabHolder

	-- Tab button frame
	local btn = Instance.new("Frame")
	btn.Name = "Tab"
	btn.BackgroundTransparency = 1
	btn.Size = UDim2.new(0,53,0,14)
	btn.AutomaticSize = Enum.AutomaticSize.XY
	btn.Parent = holder

	local list = Instance.new("UIListLayout"); list.Padding = UDim.new(0,6); list.FillDirection = Enum.FillDirection.Horizontal; list.Parent = btn

	local iconLabel = Instance.new("ImageLabel")
	iconLabel.Name = "Tab_Icon"
	iconLabel.AnchorPoint = Vector2.new(0,0.5)
	iconLabel.Position = UDim2.new(0,5,0.5,0)
	iconLabel.Size = UDim2.new(0,17,0,17)
	iconLabel.BackgroundTransparency = 1
	iconLabel.Image = Lucide[icon] or (type(icon)=="string" and icon) or "rbxassetid://10723407389"
	iconLabel.ImageColor3 = Palette.TextSecondary
	iconLabel.ScaleType = Enum.ScaleType.Fit
	iconLabel.Parent = btn

	local label = Instance.new("TextLabel")
	label.Name = "Tab_Name"
	label.AnchorPoint = Vector2.new(1,0.5)
	label.Position = UDim2.new(1,-5,0.5,0)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = Palette.TextSecondary
	label.TextSize = 15
	label.Font = Enum.Font.Gotham
	label.Parent = btn

	-- page
	local page = Instance.new("Frame")
	page.Name = (name:gsub("%s+","")) .. "_Page"
	page.Size = UDim2.new(1,0,1,0)
	page.BackgroundTransparency = 1
	page.Visible = false
	page.Parent = self.Container

	local pageList = Instance.new("UIListLayout"); pageList.Wraps = true; pageList.Padding = UDim.new(0,12); pageList.FillDirection = Enum.FillDirection.Horizontal; pageList.Parent = page

	-- click area
	local clickDetector = Instance.new("TextButton")
	clickDetector.Size = UDim2.new(1,0,1,0)
	clickDetector.BackgroundTransparency = 1
	clickDetector.Text = ""
	clickDetector.Parent = btn

	clickDetector.MouseButton1Click:Connect(function()
		-- hide others
		for _, t in pairs(self.Tabs) do
			t.Page.Visible = false
			t.Icon.ImageColor3 = Palette.TextSecondary
			t.Label.TextColor3 = Palette.TextSecondary
		end

		page.Visible = true
		iconLabel.ImageColor3 = Color3.fromRGB(170,170,255)
		label.TextColor3 = Palette.TextPrimary
		self.CurrentTab = tab
	end)

	-- auto-select first tab
	if not self.CurrentTab then
		page.Visible = true
		iconLabel.ImageColor3 = Color3.fromRGB(170,170,255)
		label.TextColor3 = Palette.TextPrimary
		self.CurrentTab = tab
	end

	-- store
	tab.Button = btn
	tab.Icon = iconLabel
	tab.Label = label
	tab.Page = page
	tab.Sections = {left = {}, right = {}}

	table.insert(self.Tabs, tab)
	return tab
end

-- Create a section inside a tab (side = "left" or "right")
function Viper:CreateSection(tab, name, side)
	side = side or "left"
	local section = {}

	section.Container = Instance.new("Frame")
	section.Container.Name = "Section_" .. side
	section.Container.Size = UDim2.new(0,312,0,70)
	section.Container.AutomaticSize = Enum.AutomaticSize.Y
	section.Container.BackgroundColor3 = Palette.Panel
	section.Container.BackgroundTransparency = 0.45
	section.Container.BorderSizePixel = 0
	section.Container.ClipsDescendants = true
	section.Container.Parent = tab.Page

	local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,6); corner.Parent = section.Container
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(32,34,45); stroke.Parent = section.Container

	local header = Instance.new("Frame")
	header.Name = "Header"
	header.AnchorPoint = Vector2.new(0.5,0)
	header.Position = UDim2.new(0.5,0,0,0)
	header.Size = UDim2.new(0,312,0,30)
	header.BackgroundColor3 = Palette.PanelAlt
	header.BorderSizePixel = 0
	header.Parent = section.Container

	local headerCorner = Instance.new("UICorner"); headerCorner.CornerRadius = UDim.new(0,6); headerCorner.Parent = header

	section.Label = Instance.new("TextLabel")
	section.Label.Name = "Section_Name"
	section.Label.Text = name
	section.Label.AnchorPoint = Vector2.new(0,0.5)
	section.Label.Position = UDim2.new(0,9,0.5,0)
	section.Label.AutomaticSize = Enum.AutomaticSize.XY
	section.Label.BackgroundTransparency = 1
	section.Label.TextColor3 = Palette.TextPrimary
	section.Label.TextSize = 14
	section.Label.Font = Enum.Font.Gotham
	section.Label.Parent = header

	section.Arrow = Instance.new("ImageLabel")
	section.Arrow.Name = "Arrow_Icon"
	section.Arrow.AnchorPoint = Vector2.new(1,0.5)
	section.Arrow.Position = UDim2.new(1,-12,0.5,0)
	section.Arrow.Size = UDim2.new(0,16,0,16)
	section.Arrow.BackgroundTransparency = 1
	section.Arrow.Image = "rbxassetid://133540734301865"
	section.Arrow.Parent = header

	section.Holder = Instance.new("Frame")
	section.Holder.Name = "Holder"
	section.Holder.AnchorPoint = Vector2.new(0.5,0)
	section.Holder.Position = UDim2.new(0.5,0,1,0)
	section.Holder.AutomaticSize = Enum.AutomaticSize.XY
	section.Holder.BackgroundTransparency = 1
	section.Holder.Parent = section.Container

	local holderList = Instance.new("UIListLayout"); holderList.Parent = section.Holder
	local holderPad = Instance.new("UIPadding"); holderPad.PaddingTop = UDim.new(0,5); holderPad.PaddingBottom = UDim.new(0,45); holderPad.Parent = section.Holder

	-- collapse toggle
	section.Collapsed = false
	local collapseBtn = Instance.new("TextButton")
	collapseBtn.Size = UDim2.new(1,0,1,0)
	collapseBtn.BackgroundTransparency = 1
	collapseBtn.Text = ""
	collapseBtn.Parent = header
	collapseBtn.MouseButton1Click:Connect(function()
		section.Collapsed = not section.Collapsed
		section.Arrow.Rotation = section.Collapsed and 180 or 0
		section.Holder.Visible = not section.Collapsed
	end)

	table.insert(tab.Sections[side], section)
	return section
end

-- Toggle component
function Viper:CreateToggle(section, name, default, callback)
	local toggle = {}
	toggle.Value = default or false

	local cont = Instance.new("Frame")
	cont.Name = "Toggle_Component"
	cont.Size = UDim2.new(0,312,0,30)
	cont.BackgroundTransparency = 1
	cont.Parent = section.Holder

	local box = Instance.new("Frame")
	box.Name = "Toggle"
	box.AnchorPoint = Vector2.new(0,0.5)
	box.Position = UDim2.new(0,19,0.5,0)
	box.Size = UDim2.new(0,16,0,16)
	box.BackgroundColor3 = toggle.Value and Palette.AccentSoft or Color3.fromRGB(26,26,33)
	box.BorderSizePixel = 0
	box.Parent = cont

	local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,3); corner.Parent = box
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(34,34,41); stroke.Parent = box

	local check = Instance.new("ImageLabel")
	check.Name = "Check_Icon"
	check.AnchorPoint = Vector2.new(0.5,0.5)
	check.Position = UDim2.new(0.5,0,0.5,0)
	check.Size = UDim2.new(0,8,0,7)
	check.BackgroundTransparency = 1
	check.Image = "rbxassetid://83899464799881"
	check.Visible = toggle.Value
	check.Parent = box

	local label = Instance.new("TextLabel")
	label.Name = "Toggle_Name"
	label.Text = name
	label.AnchorPoint = Vector2.new(0,0.5)
	label.Position = UDim2.new(0,43,0.5,0)
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.BackgroundTransparency = 1
	label.TextColor3 = toggle.Value and Palette.TextPrimary or Palette.Muted
	label.TextSize = 14
	label.Font = Enum.Font.Gotham
	label.Parent = cont

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,1,0)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.Parent = cont
	btn.MouseButton1Click:Connect(function()
		toggle.Value = not toggle.Value
		check.Visible = toggle.Value
		box.BackgroundColor3 = toggle.Value and Palette.AccentSoft or Color3.fromRGB(26,26,33)
		label.TextColor3 = toggle.Value and Palette.TextPrimary or Palette.Muted
		if callback then
			pcall(callback, toggle.Value)
		end
	end)

	return toggle
end

-- Button component
function Viper:CreateButton(section, name, callback)
	local container = Instance.new("Frame")
	container.Name = "Button_Component"
	container.Size = UDim2.new(0,312,0,40)
	container.BackgroundTransparency = 1
	container.Parent = section.Holder

	local button = Instance.new("Frame")
	button.Name = "Button"
	button.AnchorPoint = Vector2.new(0.5,0.5)
	button.Position = UDim2.new(0.5,0,0.5,0)
	button.Size = UDim2.new(0,275,0,30)
	button.BackgroundColor3 = Palette.PanelAlt
	button.BorderSizePixel = 0
	button.Parent = container

	local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,3); corner.Parent = button
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(34,34,41); stroke.Parent = button

	local label = Instance.new("TextLabel")
	label.Name = "Button_Text"
	label.Text = name
	label.AnchorPoint = Vector2.new(0.5,0.5)
	label.Position = UDim2.new(0.5,0,0.5,0)
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.BackgroundTransparency = 1
	label.TextColor3 = Palette.Muted
	label.Font = Enum.Font.Gotham
	label.TextSize = 15
	label.Parent = button

	local click = Instance.new("TextButton")
	click.Size = UDim2.new(1,0,1,0)
	click.BackgroundTransparency = 1
	click.Text = ""
	click.Parent = button

	click.MouseButton1Click:Connect(function()
		tween(button, {BackgroundColor3 = Color3.fromRGB(32,32,38)}, 0.08)
		wait(0.08)
		tween(button, {BackgroundColor3 = Palette.PanelAlt}, 0.08)
		if callback then pcall(callback) end
	end)

	click.MouseEnter:Connect(function() tween(label, {TextColor3 = Palette.TextPrimary}, 0.12) end)
	click.MouseLeave:Connect(function() tween(label, {TextColor3 = Palette.Muted}, 0.12) end)

	return {Container = container, Button = button, Label = label}
end

-- Slider (integer slider)
function Viper:CreateSlider(section, name, min, max, default, callback)
	min = min or 0; max = max or 100; default = default or min
	local slider = {}
	slider.Value = math.clamp(default, min, max)

	local cont = Instance.new("Frame")
	cont.Name = "Slider_Component"
	cont.Size = UDim2.new(0,312,0,40)
	cont.BackgroundTransparency = 1
	cont.Parent = section.Holder

	local label = Instance.new("TextLabel")
	label.Name = "Slider_Text"
	label.Text = name
	label.AnchorPoint = Vector2.new(0,0.5)
	label.Position = UDim2.new(0,19,0.5,-8)
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.BackgroundTransparency = 1
	label.TextColor3 = Palette.Muted
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.Parent = cont

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Name = "Value"
	valueLabel.Text = tostring(slider.Value)
	valueLabel.AnchorPoint = Vector2.new(1,0.5)
	valueLabel.Position = UDim2.new(1,-20,0.5,-8)
	valueLabel.AutomaticSize = Enum.AutomaticSize.XY
	valueLabel.BackgroundTransparency = 1
	valueLabel.TextColor3 = Palette.Muted
	valueLabel.Font = Enum.Font.Gotham
	valueLabel.TextSize = 14
	valueLabel.Parent = cont

	local bg = Instance.new("Frame")
	bg.Name = "Progress_BG"
	bg.AnchorPoint = Vector2.new(0,0.5)
	bg.Position = UDim2.new(0,19,0.5,13)
	bg.Size = UDim2.new(0,272,0,7)
	bg.BackgroundColor3 = Color3.fromRGB(32,32,39)
	bg.BorderSizePixel = 0
	bg.Parent = cont

	local bgCorner = Instance.new("UICorner"); bgCorner.Parent = bg
	local bgStroke = Instance.new("UIStroke"); bgStroke.Color = Color3.fromRGB(40,40,46); bgStroke.Parent = bg

	local percent = (slider.Value - min) / math.max(1, (max-min))
	local progress = Instance.new("Frame")
	progress.Name = "Progress"
	progress.AnchorPoint = Vector2.new(0.5,0.5)
	progress.Position = UDim2.new(percent/2,0,0.5,0)
	progress.Size = UDim2.new(percent,0,1,0)
	progress.BackgroundColor3 = Palette.Accent
	progress.BorderSizePixel = 0
	progress.Parent = bg

	local pointer = Instance.new("Frame")
	pointer.Name = "Pointer"
	pointer.AnchorPoint = Vector2.new(1,0.5)
	pointer.Position = UDim2.new(1,0,0.5,0)
	pointer.Size = UDim2.new(0,10,0,10)
	pointer.BackgroundColor3 = Palette.TextPrimary
	pointer.BorderSizePixel = 0
	pointer.Parent = progress

	local dragging = false

	bg.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
	end)

	UserInputService.InputEnded:Connect(function(inp) if inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)

	UserInputService.InputChanged:Connect(function(inp)
		if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
			local mouse = UserInputService:GetMouseLocation()
			local percent = math.clamp((mouse.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
			slider.Value = math.floor(min + (max - min) * percent)
			valueLabel.Text = tostring(slider.Value)
			progress.Size = UDim2.new(percent,0,1,0)
			progress.Position = UDim2.new(percent/2,0,0.5,0)
			if callback then pcall(callback, slider.Value) end
		end
	end)

	return slider
end

-- Minimal dropdown (string list)
function Viper:CreateDropdown(section, name, options, default, callback)
	options = options or {}
	local current = default or options[1]

	local cont = Instance.new("Frame")
	cont.Name = "Dropdown_Component"
	cont.Size = UDim2.new(0,312,0,40)
	cont.BackgroundTransparency = 1
	cont.Parent = section.Holder

	local label = Instance.new("TextLabel")
	label.Text = name
	label.AnchorPoint = Vector2.new(0,0)
	label.Position = UDim2.new(0,20,0,6)
	label.BackgroundTransparency = 1
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.TextColor3 = Palette.TextSecondary
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.Parent = cont

	local holder = Instance.new("Frame")
	holder.Name = "Holder"
	holder.Position = UDim2.new(0.5,0,0.5,12)
	holder.Size = UDim2.new(0,272,0,22)
	holder.AnchorPoint = Vector2.new(0.5,0)
	holder.BackgroundColor3 = Color3.fromRGB(26,26,33)
	holder.Parent = cont

	local uic = Instance.new("UICorner"); uic.CornerRadius = UDim.new(0,2); uic.Parent = holder
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(34,34,41); stroke.Parent = holder

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Text = tostring(current or "")
	valueLabel.AnchorPoint = Vector2.new(0,0.5)
	valueLabel.Position = UDim2.new(0,8,0.5,0)
	valueLabel.BackgroundTransparency = 1
	valueLabel.AutomaticSize = Enum.AutomaticSize.XY
	valueLabel.TextColor3 = Palette.TextPrimary
	valueLabel.Font = Enum.Font.Gotham
	valueLabel.TextSize = 14
	valueLabel.Parent = holder

	local open = false
	local dropdownList

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,1,0)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.Parent = holder

	btn.MouseButton1Click:Connect(function()
		open = not open
		if open then
			dropdownList = Instance.new("Frame")
			dropdownList.Size = UDim2.new(0,272,0,math.clamp(#options*24,24,200))
			dropdownList.Position = UDim2.new(0,0,1,4)
			dropdownList.BackgroundColor3 = Color3.fromRGB(26,26,33)
			dropdownList.Parent = holder
			local list = Instance.new("UIListLayout"); list.Parent = dropdownList
			for i,opt in ipairs(options) do
				local optBtn = Instance.new("TextButton")
				optBtn.Text = opt
				optBtn.Size = UDim2.new(1,0,0,24)
				optBtn.BackgroundTransparency = 1
				optBtn.TextColor3 = Palette.TextPrimary
				optBtn.Parent = dropdownList
				optBtn.MouseButton1Click:Connect(function()
					current = opt
					valueLabel.Text = opt
					open = false
					dropdownList:Destroy()
					if callback then pcall(callback, opt) end
				end)
			end
		else
			if dropdownList then dropdownList:Destroy(); dropdownList = nil end
		end
	end)

	return {Get = function() return current end, Set = function(v) current = v; valueLabel.Text = tostring(v) end}
end

-- Simple textbox
function Viper:CreateTextBox(section, name, placeholder, callback)
	local cont = Instance.new("Frame")
	cont.Name = "TextBox_Component"
	cont.Size = UDim2.new(0,312,0,36)
	cont.BackgroundTransparency = 1
	cont.Parent = section.Holder

	local label = Instance.new("TextLabel")
	label.Text = name
	label.Position = UDim2.new(0,20,0,6)
	label.BackgroundTransparency = 1
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.TextColor3 = Palette.TextSecondary
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.Parent = cont

	local box = Instance.new("TextBox")
	box.PlaceholderText = placeholder or ""
	box.Position = UDim2.new(0.5,0,0.5,12)
	box.Size = UDim2.new(0,272,0,22)
	box.AnchorPoint = Vector2.new(0.5,0)
	box.BackgroundColor3 = Color3.fromRGB(26,26,33)
	box.TextColor3 = Palette.TextPrimary
	box.ClearTextOnFocus = false
	box.Parent = cont

	local uic = Instance.new("UICorner"); uic.CornerRadius = UDim.new(0,2); uic.Parent = box
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(34,34,41); stroke.Parent = box

	box.FocusLost:Connect(function(enter)
		if enter and callback then pcall(callback, box.Text) end
	end)

	return box
end

-- Very small colorpicker (returns Color3) -- basic palette swatches
function Viper:CreateColorpicker(section, defaultColor, callback)
	local cont = Instance.new("Frame")
	cont.Name = "Color_Component"
	cont.Size = UDim2.new(0,312,0,34)
	cont.BackgroundTransparency = 1
	cont.Parent = section.Holder

	local label = Instance.new("TextLabel")
	label.Text = "Color"
	label.Position = UDim2.new(0,20,0,6)
	label.BackgroundTransparency = 1
	label.AutomaticSize = Enum.AutomaticSize.XY
	label.TextColor3 = Palette.TextSecondary
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.Parent = cont

	local swatch = Instance.new("Frame")
	swatch.Size = UDim2.new(0,24,0,24)
	swatch.Position = UDim2.new(1,-36,0.5,0)
	swatch.AnchorPoint = Vector2.new(1,0.5)
	swatch.BackgroundColor3 = defaultColor or Palette.Accent
	swatch.Parent = cont
	local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,4); corner.Parent = swatch

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1,0,1,0)
	btn.BackgroundTransparency = 1
	btn.Text = ""
	btn.Parent = cont

	btn.MouseButton1Click:Connect(function()
		-- simple cycle through a few colors
		local cycle = {Palette.Accent, Color3.fromRGB(100,200,150), Color3.fromRGB(120,120,255), Color3.fromRGB(255,170,0)}
		local current = swatch.BackgroundColor3
		local idx = 1
		for i,c in ipairs(cycle) do if c == current then idx = i; break end end
		local nextColor = cycle[(idx % #cycle) + 1]
		swatch.BackgroundColor3 = nextColor
		if callback then pcall(callback, nextColor) end
	end)

	return {Get = function() return swatch.BackgroundColor3 end, Set = function(c) swatch.BackgroundColor3 = c end}
end

-- Watermark utility
function Viper:CreateWatermark(libraryName, showFps)
	local wm = {}
	wm.Container = Instance.new("Frame")
	wm.Container.Name = "Viper_Watermark"
	wm.Container.Position = UDim2.new(0,12,0,15)
	wm.Container.BackgroundColor3 = Palette.Background
	wm.Container.Size = UDim2.new(0,142,0,34)
	wm.Container.Parent = self.ScreenGui

	local corner = Instance.new("UICorner"); corner.CornerRadius = UDim.new(0,4); corner.Parent = wm.Container
	local stroke = Instance.new("UIStroke"); stroke.Color = Color3.fromRGB(25,25,28); stroke.Parent = wm.Container

	local cont = Instance.new("Frame"); cont.Size = UDim2.new(1,1,1,1); cont.BackgroundTransparency = 1; cont.Parent = wm.Container
	local list = Instance.new("UIListLayout"); list.Padding = UDim.new(0,4); list.FillDirection = Enum.FillDirection.Horizontal; list.Parent = cont

	local name = Instance.new("TextLabel")
	name.RichText = true
	name.Text = ('<font color="#C8A2C8">%s</font><font color="#FFFFFF">HUB</font>'):format(libraryName or "VIPER")
	name.BackgroundTransparency = 1
	name.AutomaticSize = Enum.AutomaticSize.XY
	name.TextColor3 = Palette.TextPrimary
	name.Font = Enum.Font.GothamBold
	name.TextSize = 16
	name.Parent = cont

	if showFps then
		local fpsLabel = Instance.new("TextLabel")
		fpsLabel.RichText = true
		fpsLabel.Text = '<font color="#E1C8EB">Fps:</font><font color="#FFFFFF">0</font>'
		fpsLabel.BackgroundTransparency = 1
		fpsLabel.AutomaticSize = Enum.AutomaticSize.XY
		fpsLabel.TextColor3 = Palette.TextPrimary
		fpsLabel.Font = Enum.Font.Gotham
		fpsLabel.TextSize = 14
		fpsLabel.Parent = cont

		local last = tick(); local frames = 0
		RunService.RenderStepped:Connect(function()
			frames = frames + 1
			if tick() - last >= 1 then
				fpsLabel.Text = ('<font color="#E1C8EB">Fps:</font><font color="#FFFFFF">%d</font>'):format(frames)
				frames = 0; last = tick()
			end
		end)
	end

	return wm
end

return Viper
