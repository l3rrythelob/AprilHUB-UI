
local AlertDialog = {}

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

local Colors = {
    card = Color3.fromRGB(24, 24, 27),
    border = Color3.fromRGB(39, 39, 42),
    foreground = Color3.fromRGB(250, 250, 250),
    mutedForeground = Color3.fromRGB(161, 161, 170)
}

local function CreateTween(obj, tweenInfo, props)
    return TweenService:Create(obj, tweenInfo, props)
end

local function CreateButton(config, Colors)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 100, 0, 40)
    Button.BackgroundColor3 = config.variant == "outline" and Colors.card or Colors.foreground
    Button.BorderSizePixel = 0
    Button.Text = config.text
    Button.TextColor3 = config.variant == "outline" and Colors.foreground or Colors.card
    Button.TextSize = 14
    Button.Font = Enum.Font.Gotham
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Button
    
    if config.variant == "outline" then
        local Stroke = Instance.new("UIStroke")
        Stroke.Color = Colors.border
        Stroke.Thickness = 1
        Stroke.Parent = Button
    end
    
    Button.MouseButton1Click:Connect(config.onClick)
    
    return Button
end

function AlertDialog.Create(config)
   config = config or {}
   
   local DialogGui = Instance.new("ScreenGui")
   DialogGui.Name = "AprilHUB_AlertDialog"
   DialogGui.ResetOnSpawn = false
   DialogGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
   
   if gethui then
       DialogGui.Parent = gethui()
   elseif syn and syn.protect_gui then
       syn.protect_gui(DialogGui)
       DialogGui.Parent = CoreGui
   else
       DialogGui.Parent = CoreGui
   end
   
   local DialogFrame = Instance.new("Frame")
   DialogFrame.Name = "AlertDialog"
   DialogFrame.Size = UDim2.new(0, 420, 0, 0)
   DialogFrame.Position = UDim2.new(0.5, -210, 0.5, 0)
   DialogFrame.BackgroundColor3 = Colors.card
   DialogFrame.BorderSizePixel = 0
   DialogFrame.Parent = DialogGui
   
   local DialogCorner = Instance.new("UICorner")
   DialogCorner.CornerRadius = UDim.new(0, 12)
   DialogCorner.Parent = DialogFrame
   
   local DialogStroke = Instance.new("UIStroke")
   DialogStroke.Color = Colors.border
   DialogStroke.Thickness = 1
   DialogStroke.Parent = DialogFrame
   
   local Shadow = Instance.new("Frame")
   Shadow.Name = "Shadow"
   Shadow.Size = UDim2.new(1, 16, 1, 16)
   Shadow.Position = UDim2.new(0, -8, 0, -8)
   Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
   Shadow.BackgroundTransparency = 0.3
   Shadow.BorderSizePixel = 0
   Shadow.ZIndex = DialogFrame.ZIndex - 1
   Shadow.Parent = DialogFrame
   
   local ShadowCorner = Instance.new("UICorner")
   ShadowCorner.CornerRadius = UDim.new(0, 16)
   ShadowCorner.Parent = Shadow
   
   local ContentContainer = Instance.new("Frame")
   ContentContainer.Name = "Content"
   ContentContainer.Size = UDim2.new(1, -48, 1, -48)
   ContentContainer.Position = UDim2.new(0, 24, 0, 24)
   ContentContainer.BackgroundTransparency = 1
   ContentContainer.Parent = DialogFrame
   
   local ContentLayout = Instance.new("UIListLayout")
   ContentLayout.FillDirection = Enum.FillDirection.Vertical
   ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
   ContentLayout.Padding = UDim.new(0, 20)
   ContentLayout.Parent = ContentContainer
   
   local totalHeight = 48
   
   local HeaderContainer = Instance.new("Frame")
   HeaderContainer.Name = "Header"
   HeaderContainer.Size = UDim2.new(1, 0, 0, 0)
   HeaderContainer.BackgroundTransparency = 1
   HeaderContainer.LayoutOrder = 1
   HeaderContainer.Parent = ContentContainer
   
   local HeaderLayout = Instance.new("UIListLayout")
   HeaderLayout.FillDirection = Enum.FillDirection.Vertical
   HeaderLayout.SortOrder = Enum.SortOrder.LayoutOrder
   HeaderLayout.Padding = UDim.new(0, 12)
   HeaderLayout.Parent = HeaderContainer
   
   local headerHeight = 0
   
   if config.title then
       local TitleLabel = Instance.new("TextLabel")
       TitleLabel.Name = "Title"
       TitleLabel.Size = UDim2.new(1, 0, 0, 28)
       TitleLabel.BackgroundTransparency = 1
       TitleLabel.Text = config.title
       TitleLabel.TextColor3 = Colors.foreground
       TitleLabel.TextSize = 20
       TitleLabel.Font = Enum.Font.GothamBold
       TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
       TitleLabel.TextYAlignment = Enum.TextYAlignment.Center
       TitleLabel.LayoutOrder = 1
       TitleLabel.Parent = HeaderContainer
       
       headerHeight = headerHeight + 28
   end
   
   if config.description then
       local DescriptionLabel = Instance.new("TextLabel")
       DescriptionLabel.Name = "Description"
       DescriptionLabel.Size = UDim2.new(1, 0, 0, 0)
       DescriptionLabel.BackgroundTransparency = 1
       DescriptionLabel.Text = config.description
       DescriptionLabel.TextColor3 = Colors.mutedForeground
       DescriptionLabel.TextSize = 14
       DescriptionLabel.Font = Enum.Font.Gotham
       DescriptionLabel.TextXAlignment = Enum.TextXAlignment.Left
       DescriptionLabel.TextYAlignment = Enum.TextYAlignment.Top
       DescriptionLabel.TextWrapped = true
       DescriptionLabel.AutomaticSize = Enum.AutomaticSize.Y
       DescriptionLabel.LayoutOrder = 2
       DescriptionLabel.Parent = HeaderContainer
       
       local textService = game:GetService("TextService")
       local descSize = textService:GetTextSize(
           config.description,
           14,
           Enum.Font.Gotham,
           Vector2.new(370, math.huge)
       )
       headerHeight = headerHeight + math.max(descSize.Y, 20) + 12
   end
   
   HeaderContainer.Size = UDim2.new(1, 0, 0, headerHeight)
   totalHeight = totalHeight + headerHeight + 20
   
   local FooterContainer = Instance.new("Frame")
   FooterContainer.Name = "Footer"
   FooterContainer.Size = UDim2.new(1, 0, 0, 40)
   FooterContainer.BackgroundTransparency = 1
   FooterContainer.LayoutOrder = 2
   FooterContainer.Parent = ContentContainer
   
   local FooterLayout = Instance.new("UIListLayout")
   FooterLayout.FillDirection = Enum.FillDirection.Horizontal
   FooterLayout.SortOrder = Enum.SortOrder.LayoutOrder
   FooterLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
   FooterLayout.VerticalAlignment = Enum.VerticalAlignment.Center
   FooterLayout.Padding = UDim.new(0, 12)
   FooterLayout.Parent = FooterContainer
   
   totalHeight = totalHeight + 40
   
   local CancelButton = CreateButton({
       text = config.cancelText or "Cancel",
       variant = "outline",
       onClick = function()
           CreateTween(DialogFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
               Size = UDim2.new(0, 0, 0, 0),
               BackgroundTransparency = 1
           }):Play()
           
           CreateTween(Shadow, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
               BackgroundTransparency = 1
           }):Play()
           
           task.wait(0.3)
           DialogGui:Destroy()
           
           if config.onCancel then
               config.onCancel()
           end
       end
   }, Colors)
   CancelButton.LayoutOrder = 1
   CancelButton.Parent = FooterContainer
   
   local ActionButton = CreateButton({
       text = config.actionText or "OK",
       variant = "default",
       onClick = function()
           if config.onAction then
               config.onAction()
           end
           
           CreateTween(DialogFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
               Size = UDim2.new(0, 0, 0, 0),
               BackgroundTransparency = 1
           }):Play()
           
           CreateTween(Shadow, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
               BackgroundTransparency = 1
           }):Play()
           
           task.wait(0.3)
           DialogGui:Destroy()
       end
   }, Colors)
   ActionButton.LayoutOrder = 2
   ActionButton.Parent = FooterContainer
   
   DialogFrame.Size = UDim2.new(0, 420, 0, totalHeight)
   DialogFrame.Position = UDim2.new(0.5, -210, 0.5, -(totalHeight/2))
   
   DialogFrame.Size = UDim2.new(0, 0, 0, 0)
   DialogFrame.BackgroundTransparency = 1
   Shadow.BackgroundTransparency = 1
   
   CreateTween(DialogFrame, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
       Size = UDim2.new(0, 420, 0, totalHeight)
   }):Play()
   
   CreateTween(DialogFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
       BackgroundTransparency = 0
   }):Play()
   
   CreateTween(Shadow, TweenInfo.new(0.25, Enum.EasingStyle.Quint), {
       BackgroundTransparency = 0.3
   }):Play()
   
   return DialogGui
end

return AlertDialog
