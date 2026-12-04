local _0x2C58 = function() end
local _0x4440 = function() end
local _0x4F29 ="monster hub"do
local _0xC9EF = game:GetService("HttpService")
local _0x06C6 ="monster hub"local _0xA55B
local function _0x46F5()
if _0xA55B then return _0xA55B end
_0xA55B = {}
if readfile then
pcall(function()
local _0xC73E = readfile(_0x06C6)
local _0xFDFA = _0xC9EF:JSONDecode(_0xC73E)
if type(_0xFDFA) =="table"then _0xA55B = _0xFDFA end
end)
end
return _0xA55B
end
_G.HubCfg = {
get = function(_0x4586)
local _0x7F59 = _0x46F5()
if type(_0x7F59[_0x4586]) ~="table"then _0x7F59[_0x4586] = {} end
return _0x7F59[_0x4586]
end,
save = function()
if not writefile then return end
pcall(function() writefile(_0x06C6, _0xC9EF:JSONEncode(_0x46F5())) end)
end,
}
end
_G.MonsterUI = nillocal _0x5F39 = {}
local _0xD4EA = game:GetService("Players")
local _0xA97A = game:GetService("UserInputService")
local _0xF579 = game:GetService("TweenService")_0x5F39.C = {
BG = Color3.fromRGB(10, 10, 10),
PANEL = Color3.fromRGB(17, 17, 17),
PANEL_2 = Color3.fromRGB(23, 23, 23),
_0x27F6 = Color3.fromRGB(24, 24, 24),
ROW_HI = Color3.fromRGB(31, 31, 31),
BTN = Color3.fromRGB(28, 28, 28),
BTN_HOVER = Color3.fromRGB(38, 38, 38),
BTN_ON = Color3.fromRGB(126, 87, 255),
_0x691C = Color3.fromRGB(126, 87, 255),
TEXT = Color3.fromRGB(235, 235, 235),
TEXT_DIM = Color3.fromRGB(160, 160, 160),
MUTED = Color3.fromRGB(115, 115, 115),
DIM = Color3.fromRGB(70, 70, 70),
STROKE = Color3.fromRGB(38, 38, 38),
STROKE_HI = Color3.fromRGB(126, 87, 255),
DANGER = Color3.fromRGB(239, 68, 68),
OK = Color3.fromRGB(34, 197, 94),
WARN = Color3.fromRGB(245, 158, 11),
}
_0x5F39.FONT = Enum.Font.GothamMedium
_0x5F39.FONTB = Enum.Font.GothamBold
_0x5F39.FONTK = Enum.Font.GothamBlack
_0x5F39.ROW_H = 44
_0x5F39.BTN_H = 36
_0x5F39.PAD = 14
_0x5F39.GAP = 10function _0x5F39.corner(_0x60B9, _0x0B51)
local _0x9A9D = Instance.new("UICorner")
_0x9A9D.CornerRadius = UDim.new(0, _0x0B51 or 8)
_0x9A9D.Parent = _0x60B9
return _0x9A9D
end
function _0x5F39.stroke(_0x60B9, _0x3AB9, _0xFDFA)
local _0x1244 = Instance.new("UIStroke")
_0x1244.Color = _0x3AB9 or _0x5F39.C.STROKE
_0x1244.Thickness = _0xFDFA or 1
_0x1244.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x1244.Parent = _0x60B9
return _0x1244
end
function _0x5F39.screen(_0x4130, displayOrder)
local _0xCF75 = (gethui and gethui()) or game:GetService("CoreGui") or _0xD4EA.LocalPlayer:WaitForChild("PlayerGui")
pcall(function()
local _0x388C = _0xCF75:FindFirstChild(_0x4130)
if _0x388C then _0x388C:Destroy() end
local _0xA673 = _0xD4EA.LocalPlayer:FindFirstChild("PlayerGui")
local _0x4CAB = _0xA673 and _0xA673:FindFirstChild(_0x4130)
if _0x4CAB then _0x4CAB:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name = _0x4130
_0xCAAA.ResetOnSpawn = false
_0xCAAA.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xCAAA.DisplayOrder = displayOrder or 999999
_0xCAAA.IgnoreGuiInset = true
pcall(function() _0xCAAA.Parent = _0xCF75 end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0xD4EA.LocalPlayer:WaitForChild("PlayerGui") end
return _0xCAAA
end
function _0x5F39.drag(handle, _0x1F95, onDrop)
local _0x809F, _0xE856, _0x10CF
handle.InputBegan:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0x809F = true
_0xE856 = _0xF83B.Position
_0x10CF = _0x1F95.Position
end
end)
handle.InputEnded:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
if _0x809F and onDrop then pcall(onDrop, _0x1F95) end
_0x809F = false
end
end)
_0xA97A.InputChanged:Connect(function(_0xF83B)
if not _0x809F then return end
if _0xF83B.UserInputType == Enum.UserInputType.MouseMovement or _0xF83B.UserInputType == Enum.UserInputType.Touch then
local _0x7F59 = _0xF83B.Position - _0xE856
_0x1F95.Position = UDim2.new(_0x10CF.X.Scale, _0x10CF.X.Offset + _0x7F59.X, _0x10CF.Y.Scale, _0x10CF.Y.Offset + _0x7F59.Y)
end
end)
end
function _0x5F39.flow(_0xCF75, _0x7596, padTop, padBottom)
local _0x9207 = Instance.new("UIListLayout")
_0x9207.SortOrder = Enum.SortOrder.LayoutOrder
_0x9207.Padding = UDim.new(0, _0x7596 or _0x5F39.GAP)
_0x9207.Parent = _0xCF75
local _0xC5B6 = Instance.new("UIPadding")
_0xC5B6.PaddingTop = UDim.new(0, padTop or _0x5F39.PAD)
_0xC5B6.PaddingBottom = UDim.new(0, padBottom or _0x5F39.PAD)
_0xC5B6.PaddingLeft = UDim.new(0, _0x5F39.PAD)
_0xC5B6.PaddingRight = UDim.new(0, _0x5F39.PAD)
_0xC5B6.Parent = _0xCF75
local _0x8FB2 = 0
return function(_0x60B9)
_0x8FB2 += 1
if _0x60B9 then
_0x60B9.LayoutOrder = _0x8FB2
if _0x60B9.Position then _0x60B9.Position = UDim2.fromOffset(0, 0) end
if _0x60B9.Size and _0x60B9.Size.X.Scale == 1 and _0x60B9.Size.X.Offset == -2 * _0x5F39.PAD then
_0x60B9.Size = UDim2.new(1, 0, _0x60B9.Size.Y.Scale, _0x60B9.Size.Y.Offset)
end
end
return _0x8FB2
end
endfunction _0x5F39.panel(opts)
local _0xF333 = Instance.new("Frame")
_0xF333.Name = opts.name or"Panel"_0xF333.Active = true
_0xF333.BorderSizePixel = 0
_0xF333.ClipsDescendants = true
local _0x53B7 = workspace.CurrentCamera
local _0x7C25 = _0x53B7 and _0x53B7.ViewportSize or Vector2.new(1280, 720)
local _0xC9F4 = math.min(opts.w or 280, math.max(300, _0x7C25.X - 28))
local _0x4AF6 = math.min(opts.h or 320, math.max(260, _0x7C25.Y - 36))
_0xF333.Size = UDim2.fromOffset(_0xC9F4, _0x4AF6)
_0xF333.Position = UDim2.fromOffset(
math.clamp(opts.x or 200, 8, math.max(8, _0x7C25.X - _0xC9F4 - 8)),
math.clamp(opts.y or 200, 8, math.max(8, _0x7C25.Y - _0x4AF6 - 8))
)
_0xF333.BackgroundColor3 = _0x5F39.C.PANEL
_0xF333.BackgroundTransparency = 0
_0x5F39.corner(_0xF333, 12)
_0x5F39.stroke(_0xF333, _0x5F39.C.STROKE, 1)
_0xF333.Parent = opts.parent
local _0xEA9E = Instance.new("Frame", _0xF333)
_0xEA9E.Name ="Header"_0xEA9E.Size = UDim2.new(1, 0, 0, 44)
_0xEA9E.BackgroundTransparency = 1
_0xEA9E.BorderSizePixel = 0
local _0xFDFA = Instance.new("TextButton", _0xEA9E)
_0xFDFA.Size = UDim2.new(1, opts.closable and -52 or 0, 1, 0)
_0xFDFA.Position = UDim2.fromOffset(opts.closable and 16 or 16, 0)
_0xFDFA.BackgroundTransparency = 1
_0xFDFA.Text = tostring(opts.title or opts.name or"Panel")
_0xFDFA.Font = _0x5F39.FONTK
_0xFDFA.TextSize = 15
_0xFDFA.TextColor3 = _0x5F39.C.TEXT
_0xFDFA.AutoButtonColor = false
_0xFDFA.Active = true
local _0x7432 = Instance.new("Frame", _0xEA9E)
_0x7432.Size = UDim2.new(0, 44, 0, 2)
_0x7432.Position = UDim2.new(0, 16, 0, 38)
_0x7432.BackgroundColor3 = _0x5F39.C.ACCENT
_0x7432.BorderSizePixel = 0
_0x5F39.corner(_0x7432, 1)
local _0x0972 = Instance.new("Frame", _0xEA9E)
_0x0972.Size = UDim2.new(1, 0, 0, 1)
_0x0972.Position = UDim2.fromOffset(0, 44)
_0x0972.BackgroundColor3 = _0x5F39.C.STROKE
_0x0972.BorderSizePixel = 0
if opts.closable then
local _0xB5EF = Instance.new("TextButton", _0xEA9E)
_0xB5EF.Size = UDim2.fromOffset(28, 28)
_0xB5EF.Position = UDim2.new(1, -40, 0, 8)
_0xB5EF.BackgroundColor3 = _0x5F39.C.BTN
_0xB5EF.Text ="x"_0xB5EF.Font = _0x5F39.FONTB
_0xB5EF.TextSize = 13
_0xB5EF.TextColor3 = _0x5F39.C.MUTED
_0xB5EF.AutoButtonColor = false
_0x5F39.corner(_0xB5EF, 7)
_0x5F39.stroke(_0xB5EF, _0x5F39.C.STROKE, 1)
_0xB5EF.MouseEnter:Connect(function()
_0xF579:Create(_0xB5EF, TweenInfo.new(0.08), { BackgroundColor3 = _0x5F39.C.DANGER, TextColor3 = _0x5F39.C.TEXT }):Play()
end)
_0xB5EF.MouseLeave:Connect(function()
_0xF579:Create(_0xB5EF, TweenInfo.new(0.08), { BackgroundColor3 = _0x5F39.C.BTN, TextColor3 = _0x5F39.C.MUTED }):Play()
end)
_0xB5EF.MouseButton1Click:Connect(function()
if opts.onClose then opts.onClose() else _0xF333.Visible = false end
end)
end
local _0xDEEB
if opts.scroll then
_0xDEEB = Instance.new("ScrollingFrame", _0xF333)
_0xDEEB.Name ="Body"_0xDEEB.BackgroundTransparency = 1
_0xDEEB.BorderSizePixel = 0
_0xDEEB.Position = UDim2.new(0, 0, 0, 48)
_0xDEEB.Size = UDim2.new(1, 0, 1, -48)
_0xDEEB.ScrollBarThickness = 4
_0xDEEB.ScrollBarImageColor3 = _0x5F39.C.ACCENT
_0xDEEB.ScrollBarImageTransparency = 0.35
_0xDEEB.CanvasSize = UDim2.new(0, 0, 0, 0)
_0xDEEB.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0xDEEB.ScrollingDirection = Enum.ScrollingDirection.Y
_0xDEEB.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
_0xDEEB.Active = true
else
_0xDEEB = Instance.new("Frame", _0xF333)
_0xDEEB.Name ="Body"_0xDEEB.BackgroundTransparency = 1
_0xDEEB.BorderSizePixel = 0
_0xDEEB.Position = UDim2.new(0, 0, 0, 48)
_0xDEEB.Size = UDim2.new(1, 0, 1, -48)
end
_0x5F39.drag(_0xFDFA, _0xF333, opts.onDrop)
return _0xF333, _0xDEEB, _0xFDFA
endfunction _0x5F39.section(opts)
local _0x36D5 = Instance.new("Frame")
_0x36D5.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, 16)
_0x36D5.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x36D5.BackgroundTransparency = 1
_0x36D5.BorderSizePixel = 0
_0x36D5.Parent = opts.parent
local _0xED21 = Instance.new("Frame", _0x36D5)
_0xED21.Size = UDim2.new(0.44, -12, 0, 1)
_0xED21.Position = UDim2.new(0, 0, 0.5, 0)
_0xED21.BackgroundColor3 = _0x5F39.C.STROKE
_0xED21.BorderSizePixel = 0
local _0x97D0 = Instance.new("Frame", _0x36D5)
_0x97D0.Size = UDim2.new(0.44, -12, 0, 1)
_0x97D0.Position = UDim2.new(0.56, 12, 0.5, 0)
_0x97D0.BackgroundColor3 = _0x5F39.C.STROKE
_0x97D0.BorderSizePixel = 0
local _0x7637 = Instance.new("TextLabel", _0x36D5)
_0x7637.Size = UDim2.new(0, 0, 1, 0)
_0x7637.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x7637.AnchorPoint = Vector2.new(0.5, 0.5)
_0x7637.BackgroundTransparency = 1
_0x7637.Font = _0x5F39.FONTB
_0x7637.TextSize = 10
_0x7637.TextColor3 = _0x5F39.C.MUTED
_0x7637.Text = string.upper(tostring(opts.text or""))
return _0x36D5, _0x7637
endfunction _0x5F39.toggle(opts)
local _0x4853 = Instance.new("TextButton")
_0x4853.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, opts.h or 40)
_0x4853.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x4853.BackgroundColor3 = _0x5F39.C.ROW
_0x4853.Text =""_0x4853.AutoButtonColor = false
_0x4853.Active = true
_0x4853.Selectable = true
_0x5F39.corner(_0x4853, 10)
_0x5F39.stroke(_0x4853, _0x5F39.C.STROKE, 1)
_0x4853.Parent = opts.parent
local _0x7637 = Instance.new("TextLabel", _0x4853)
_0x7637.BackgroundTransparency = 1
_0x7637.Position = UDim2.fromOffset(14, 0)
_0x7637.Size = UDim2.new(1, -90, 1, 0)
_0x7637.Font = _0x5F39.FONTB
_0x7637.TextSize = 12
_0x7637.TextColor3 = _0x5F39.C.TEXT
_0x7637.TextXAlignment = Enum.TextXAlignment.Left
_0x7637.TextTruncate = Enum.TextTruncate.AtEnd
_0x7637.Text = opts.text or""local _0x02EF = Instance.new("Frame", _0x4853)
_0x02EF.Size = UDim2.fromOffset(46, 22)
_0x02EF.AnchorPoint = Vector2.new(1, 0.5)
_0x02EF.Position = UDim2.new(1, -14, 0.5, 0)
_0x02EF.BackgroundColor3 = _0x5F39.C.BTN
_0x02EF.BorderSizePixel = 0
_0x5F39.corner(_0x02EF, 11)
_0x5F39.stroke(_0x02EF, _0x5F39.C.STROKE, 1)
local _0xE80E = Instance.new("Frame", _0x02EF)
_0xE80E.Size = UDim2.fromOffset(18, 18)
_0xE80E.AnchorPoint = Vector2.new(0, 0.5)
_0xE80E.Position = UDim2.new(0, 2, 0.5, 0)
_0xE80E.BackgroundColor3 = _0x5F39.C.MUTED
_0xE80E.BorderSizePixel = 0
_0x5F39.corner(_0xE80E, 9)
local _0x26C5 = false
local function _0x6388(_0x035A)
_0x26C5 = not not _0x035A
_0xF579:Create(_0x02EF, TweenInfo.new(0.16), { BackgroundColor3 = _0x26C5 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN }):Play()
_0xF579:Create(_0xE80E, TweenInfo.new(0.16), {
Position = _0x26C5 and UDim2.new(0, 26, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
BackgroundColor3 = _0x26C5 and _0x5F39.C.BG or _0x5F39.C.MUTED,
}):Play()
_0xF579:Create(_0x4853, TweenInfo.new(0.1), { BackgroundColor3 = _0x26C5 and _0x5F39.C.ROW_HI or _0x5F39.C.ROW }):Play()
end
if opts.on ~= nil then _0x6388(opts.on) end
_0x4853.MouseEnter:Connect(function()
if not _0x26C5 then _0xF579:Create(_0x4853, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.ROW_HI }):Play() end
end)
_0x4853.MouseLeave:Connect(function()
if not _0x26C5 then _0xF579:Create(_0x4853, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.ROW }):Play() end
end)
if opts.onClick then _0x4853.MouseButton1Click:Connect(opts.onClick) end
return _0x4853, _0x6388
endfunction _0x5F39.button(opts)
local _0xCCD6 = Instance.new("TextButton")
_0xCCD6.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, opts.h or _0x5F39.BTN_H)
_0xCCD6.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
local _0xAA93 = opts.accent
_0xCCD6.BackgroundColor3 = _0xAA93 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0xCCD6.Text = opts.text or""_0xCCD6.Font = _0x5F39.FONTB
_0xCCD6.TextSize = 13
_0xCCD6.TextColor3 = _0xAA93 and _0x5F39.C.BG or _0x5F39.C.TEXT
_0xCCD6.BorderSizePixel = 0
_0xCCD6.AutoButtonColor = false
_0xCCD6.Active = true
_0xCCD6.Selectable = true
_0x5F39.corner(_0xCCD6, 10)
_0x5F39.stroke(_0xCCD6, _0xAA93 and _0x5F39.C.STROKE_HI or _0x5F39.C.STROKE, 1)
_0xCCD6.Parent = opts.parent
local _0xF235 = false
local function _0x6388(_0x035A)
_0xF235 = not not _0x035A
_0xCCD6.BackgroundColor3 = _0xF235 and _0x5F39.C.BTN_ON or (_0xAA93 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN)
_0xCCD6.TextColor3 = _0xF235 and _0x5F39.C.BG or (_0xAA93 and _0x5F39.C.BG or _0x5F39.C.TEXT)
end
if opts.on ~= nil then _0x6388(opts.on) end
_0xCCD6.MouseEnter:Connect(function()
if not _0xF235 then
_0xF579:Create(_0xCCD6, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.BTN_HOVER }):Play()
end
end)
_0xCCD6.MouseLeave:Connect(function()
if not _0xF235 then
_0xF579:Create(_0xCCD6, TweenInfo.new(0.06), {
BackgroundColor3 = _0xAA93 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN,
}):Play()
end
end)
if opts.onClick then _0xCCD6.MouseButton1Click:Connect(opts.onClick) end
return _0xCCD6, _0x6388
endfunction _0x5F39.smallButton(opts)
local _0xCCD6 = Instance.new("TextButton")
_0xCCD6.Size = UDim2.fromOffset(opts.w or 36, opts.h or 28)
_0xCCD6.Position = opts.pos or UDim2.fromOffset(opts.x or 0, opts.y or 0)
_0xCCD6.BackgroundColor3 = _0x5F39.C.BTN
_0xCCD6.Text = opts.text or""_0xCCD6.Font = _0x5F39.FONTB
_0xCCD6.TextSize = opts.textSize or 12
_0xCCD6.TextColor3 = _0x5F39.C.TEXT
_0xCCD6.BorderSizePixel = 0
_0xCCD6.AutoButtonColor = false
_0xCCD6.Active = true
_0xCCD6.Selectable = true
_0x5F39.corner(_0xCCD6, 7)
_0x5F39.stroke(_0xCCD6, _0x5F39.C.STROKE, 1)
_0xCCD6.Parent = opts.parent
_0xCCD6.MouseEnter:Connect(function()
_0xF579:Create(_0xCCD6, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.BTN_HOVER }):Play()
end)
_0xCCD6.MouseLeave:Connect(function()
_0xF579:Create(_0xCCD6, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.BTN }):Play()
end)
if opts.onClick then _0xCCD6.MouseButton1Click:Connect(opts.onClick) end
return _0xCCD6
endfunction _0x5F39.chips(opts)
local _0x7432 = Instance.new("Frame")
_0x7432.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, opts.h or 30)
_0x7432.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x7432.BackgroundTransparency = 1
_0x7432.BorderSizePixel = 0
_0x7432.Parent = opts.parent
local _0x280F = opts.items or {}
local _0xA432 = math.max(#_0x280F, 1)
local _0x7596 = opts.gap or 8
local _0x145A = _0x7596 * (_0xA432 - 1)
local _0x5693 = {}
for _0xBAAF, item in ipairs(_0x280F) do
local _0x69E7 = (type(item) =="table") and item.value or item
local _0xBC91 = (type(item) =="table") and (item.label or tostring(_0x69E7)) or tostring(_0x69E7)
local _0x1384 = Instance.new("TextButton", _0x7432)
_0x1384.Size = UDim2.new(1 / _0xA432, -_0x145A / _0xA432, 1, 0)
_0x1384.Position = UDim2.new((_0xBAAF - 1) / _0xA432, (_0x7596 * (_0xBAAF - 1)) - (_0x145A * (_0xBAAF - 1)) / _0xA432, 0, 0)
_0x1384.BackgroundColor3 = _0x5F39.C.BTN
_0x1384.Font = _0x5F39.FONTB
_0x1384.TextSize = 11
_0x1384.TextColor3 = _0x5F39.C.TEXT
_0x1384.Text = _0xBC91
_0x1384.BorderSizePixel = 0
_0x1384.AutoButtonColor = false
_0x5F39.corner(_0x1384, 9)
local _0xF97E = _0x5F39.stroke(_0x1384, _0x5F39.C.STROKE, 1)
_0x1384.MouseButton1Click:Connect(function()
if opts.onSelect then opts.onSelect(_0x69E7, _0xBC91) end
end)
_0x5693[#_0x5693 + 1] = { _0x1384 = _0x1384, _0xF97E = _0xF97E, _0x69E7 = _0x69E7 }
end
local function _0xDE41()
local _0x277B = opts.get and opts.get()
for _0xEE2A, _0x2F01 in ipairs(_0x5693) do
local _0x7299 = false
if type(_0x277B) =="number"and type(_0x2F01.val) =="number"then
_0x7299 = math.abs(_0x277B - _0x2F01.val) < 0.01
else
_0x7299 = (_0x277B == _0x2F01.val)
end
_0x2F01.btn.BackgroundColor3 = _0x7299 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x2F01.btn.TextColor3 = _0x7299 and _0x5F39.C.BG or _0x5F39.C.TEXT
_0x2F01.st.Color = _0x7299 and _0x5F39.C.STROKE_HI or _0x5F39.C.STROKE
end
end
_0xDE41()
return _0x7432, _0xDE41
endfunction _0x5F39.label(opts)
local _0x1FCA = Instance.new("TextLabel")
_0x1FCA.BackgroundTransparency = 1
_0x1FCA.BorderSizePixel = 0
_0x1FCA.Size = opts.size2 or UDim2.new(1, -(opts.w and 0 or 2 * _0x5F39.PAD), 0, opts.h or 20)
if opts.w then _0x1FCA.Size = UDim2.fromOffset(opts.w, opts.h or 20) end
_0x1FCA.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x1FCA.Text = opts.text or""_0x1FCA.Font = opts.bold and _0x5F39.FONTB or _0x5F39.FONT
_0x1FCA.TextSize = opts.size or 12
_0x1FCA.TextColor3 = opts.color or (opts.muted and _0x5F39.C.MUTED or _0x5F39.C.TEXT)
_0x1FCA.TextXAlignment = opts.align or Enum.TextXAlignment.Left
_0x1FCA.TextTruncate = Enum.TextTruncate.AtEnd
_0x1FCA.Parent = opts.parent
return _0x1FCA
endfunction _0x5F39.row(opts)
local _0x0B51 = Instance.new("Frame")
_0x0B51.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, opts.h or _0x5F39.ROW_H)
_0x0B51.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x0B51.BackgroundColor3 = _0x5F39.C.ROW
_0x0B51.BorderSizePixel = 0
_0x5F39.corner(_0x0B51, 10)
local _0xF97E = _0x5F39.stroke(_0x0B51, _0x5F39.C.STROKE, 1)
_0x0B51.Parent = opts.parent
local function _0xA447(_0x035A)
_0x0B51.BackgroundColor3 = _0x035A and _0x5F39.C.ROW_HI or _0x5F39.C.ROW
_0xF97E.Color = _0x035A and _0x5F39.C.STROKE_HI or _0x5F39.C.STROKE
end
if opts.selected then _0xA447(true) end
_0x0B51.MouseEnter:Connect(function()
_0xF579:Create(_0x0B51, TweenInfo.new(0.06), { BackgroundColor3 = _0x5F39.C.ROW_HI }):Play()
end)
_0x0B51.MouseLeave:Connect(function()
_0xF579:Create(_0x0B51, TweenInfo.new(0.06), {
BackgroundColor3 = (opts.selected and _0x5F39.C.ROW_HI) or _0x5F39.C.ROW,
}):Play()
end)
return _0x0B51, _0xA447
endfunction _0x5F39.scroll(opts)
local _0x1244 = Instance.new("ScrollingFrame")
_0x1244.BackgroundColor3 = _0x5F39.C.PANEL_2
_0x1244.BorderSizePixel = 0
_0x1244.Position = UDim2.new(0, _0x5F39.PAD - 2, 0, opts.y or 0)
_0x1244.Size = UDim2.new(1, -2 * (_0x5F39.PAD - 2), 1, -((opts.y or 0) + (opts.bottom or 6)))
_0x1244.ScrollBarThickness = 4
_0x1244.ScrollBarImageColor3 = _0x5F39.C.ACCENT
_0x1244.ScrollBarImageTransparency = 0.35
_0x1244.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x1244.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x1244.ScrollingDirection = Enum.ScrollingDirection.Y
_0x1244.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
_0x1244.Active = true
_0x5F39.corner(_0x1244, 10)
_0x5F39.stroke(_0x1244, _0x5F39.C.STROKE, 1)
_0x1244.Parent = opts.parent
return _0x1244
endfunction _0x5F39.slider(opts)
local _0x8E8D, _0xC2E4, _0x6CEC = opts.min, opts.max, opts.step or 1
local _0x4853 = Instance.new("Frame")
_0x4853.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, 46)
_0x4853.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x4853.BackgroundTransparency = 1
_0x4853.BorderSizePixel = 0
_0x4853.Parent = opts.parent
local _0x7637 = _0x5F39.label({ _0xCF75 = _0x4853, _0xB5EF = 2, _0x995A = 0, _0x4BF4 = 20, bold = true, _0x0A45 = 12 })
_0x7637.Size = UDim2.new(1, -80, 0, 20)
local _0xD409 = Instance.new("TextButton", _0x4853)
_0xD409.Size = UDim2.new(1, -4, 0, 12)
_0xD409.Position = UDim2.fromOffset(2, 28)
_0xD409.BackgroundColor3 = _0x5F39.C.BTN
_0xD409.Text =""_0xD409.AutoButtonColor = false
_0xD409.BorderSizePixel = 0
_0xD409.Active = true
_0x5F39.corner(_0xD409, 6)
_0x5F39.stroke(_0xD409, _0x5F39.C.STROKE, 1)
local _0x01D8 = Instance.new("Frame", _0xD409)
_0x01D8.Size = UDim2.new(0, 0, 1, 0)
_0x01D8.BackgroundColor3 = _0x5F39.C.ACCENT
_0x01D8.BorderSizePixel = 0
_0x5F39.corner(_0x01D8, 6)
local _0xE80E = Instance.new("Frame", _0xD409)
_0xE80E.Size = UDim2.fromOffset(18, 18)
_0xE80E.AnchorPoint = Vector2.new(0.5, 0.5)
_0xE80E.BackgroundColor3 = _0x5F39.C.TEXT
_0xE80E.BorderSizePixel = 0
_0x5F39.corner(_0xE80E, 9)
_0x5F39.stroke(_0xE80E, _0x5F39.C.BG, 1)
local function _0xE48A(_0x4210)
if _0x6CEC < 1 then return string.format("%.2f", _0x4210) end
return tostring(math.floor(_0x4210 + 0.5))
end
local function _0xDE41()
local _0x4210 = math.clamp(tonumber(opts.get()) or _0x8E8D, _0x8E8D, _0xC2E4)
local _0x38C4 = (_0x4210 - _0x8E8D) / math.max(_0xC2E4 - _0x8E8D, 1e-6)
_0x01D8.Size = UDim2.new(_0x38C4, 0, 1, 0)
_0xE80E.Position = UDim2.new(_0x38C4, 0, 0.5, 0)
_0x7637.Text = (opts.label or"") .."  ".. _0xE48A(_0x4210)
end
local function _0x580F(_0xB5EF, final)
local _0x38C4 = math.clamp((_0xB5EF - _0xD409.AbsolutePosition.X) / math.max(_0xD409.AbsoluteSize.X, 1), 0, 1)
local _0x4210 = _0x8E8D + (_0xC2E4 - _0x8E8D) * _0x38C4
_0x4210 = math.clamp(math.floor(_0x4210 / _0x6CEC + 0.5) * _0x6CEC, _0x8E8D, _0xC2E4)
opts.set(_0x4210)
_0xDE41()
if opts.onChange then opts.onChange(_0x4210, final) end
end
local _0xA250 = false
_0xD409.InputBegan:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0xA250 = true
_0x580F(_0xF83B.Position.X, false)
end
end)
_0xA97A.InputChanged:Connect(function(_0xF83B)
if not _0xA250 then return end
if _0xF83B.UserInputType == Enum.UserInputType.MouseMovement or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0x580F(_0xF83B.Position.X, false)
end
end)
_0xA97A.InputEnded:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
if _0xA250 then
_0xA250 = false
if opts.onChange then opts.onChange(tonumber(opts.get()) or _0x8E8D, true) end
end
end
end)
local function _0xAD42(_0x0412)
local _0x4210 = math.clamp((tonumber(opts.get()) or _0x8E8D) + _0x0412 * _0x6CEC, _0x8E8D, _0xC2E4)
opts.set(_0x4210)
_0xDE41()
if opts.onChange then opts.onChange(_0x4210, true) end
end
_0x5F39.smallButton({ _0xCF75 = _0x4853, _0xB696 = UDim2.new(1, -68, 0, 14), _0x6926 = 26, _0x4BF4 = 20, text ="-", onClick = function() _0xAD42(-1) end })
_0x5F39.smallButton({ _0xCF75 = _0x4853, _0xB696 = UDim2.new(1, -34, 0, 14), _0x6926 = 26, _0x4BF4 = 20, text ="+", onClick = function() _0xAD42(1) end })
_0xDE41()
return _0x4853, _0xDE41
endfunction _0x5F39.textbox(opts)
local _0x7ECA = Instance.new("TextBox")
_0x7ECA.Size = opts.size2 or UDim2.new(1, -2 * _0x5F39.PAD, 0, 30)
_0x7ECA.Position = opts.pos or UDim2.fromOffset(opts.x or _0x5F39.PAD, opts.y or 0)
_0x7ECA.BackgroundColor3 = _0x5F39.C.BG
_0x7ECA.BorderSizePixel = 0
_0x7ECA.Font = _0x5F39.FONT
_0x7ECA.TextSize = 12
_0x7ECA.TextColor3 = _0x5F39.C.TEXT
_0x7ECA.PlaceholderText = opts.placeholder or""_0x7ECA.PlaceholderColor3 = _0x5F39.C.MUTED
_0x7ECA.Text = opts.text or""_0x7ECA.ClearTextOnFocus = false
_0x7ECA.TextXAlignment = Enum.TextXAlignment.Left
_0x5F39.corner(_0x7ECA, 8)
local _0xF97E = _0x5F39.stroke(_0x7ECA, _0x5F39.C.STROKE, 1)
local _0xC5B6 = Instance.new("UIPadding", _0x7ECA)
_0xC5B6.PaddingLeft = UDim.new(0, 10)
_0x7ECA.Parent = opts.parent
_0x7ECA.Focused:Connect(function()
_0xF579:Create(_0xF97E, TweenInfo.new(0.1), { Color = _0x5F39.C.ACCENT }):Play()
end)
_0x7ECA.FocusLost:Connect(function()
_0xF579:Create(_0xF97E, TweenInfo.new(0.1), { Color = _0x5F39.C.STROKE }):Play()
end)
return _0x7ECA
endfunction _0x5F39.modal(opts)
local _0x3477 = Instance.new("Frame", opts.parent)
_0x3477.Name = opts.name or"Modal"_0x3477.Size = UDim2.new(1, 0, 1, 0)
_0x3477.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0x3477.BackgroundTransparency = 0.45
_0x3477.BorderSizePixel = 0
_0x3477.ZIndex = 50
_0x3477.Active = true
local _0xF333 = Instance.new("Frame", _0x3477)
_0xF333.Name ="Body"_0xF333.Size = UDim2.fromOffset(opts.w or 320, opts.h or 200)
_0xF333.Position = UDim2.new(0.5, -(opts.w or 320) / 2, 0.5, -(opts.h or 200) / 2)
_0xF333.BackgroundColor3 = _0x5F39.C.PANEL
_0xF333.BorderSizePixel = 0
_0x5F39.corner(_0xF333, 12)
_0x5F39.stroke(_0xF333, _0x5F39.C.STROKE_HI, 1)
_0xF333.ZIndex = 51
local _0xFDFA = Instance.new("TextLabel", _0xF333)
_0xFDFA.Size = UDim2.new(1, 0, 0, 34)
_0xFDFA.BackgroundTransparency = 1
_0xFDFA.Font = _0x5F39.FONTB
_0xFDFA.TextSize = 14
_0xFDFA.TextColor3 = _0x5F39.C.TEXT
_0xFDFA.Text = opts.title or"Modal"_0xFDFA.ZIndex = 52
local _0x0972 = Instance.new("Frame", _0xF333)
_0x0972.Size = UDim2.new(1, 0, 0, 1)
_0x0972.Position = UDim2.fromOffset(0, 34)
_0x0972.BackgroundColor3 = _0x5F39.C.STROKE
_0x0972.BorderSizePixel = 0
_0x0972.ZIndex = 52
local _0xDEEB = Instance.new("Frame", _0xF333)
_0xDEEB.Name ="Body"_0xDEEB.BackgroundTransparency = 1
_0xDEEB.BorderSizePixel = 0
_0xDEEB.Position = UDim2.new(0, 0, 0, 40)
_0xDEEB.Size = UDim2.new(1, 0, 1, -40)
_0xDEEB.ZIndex = 51
local _0x3A4E
if opts.closable ~= false then
_0x3A4E = _0x5F39.button({
_0xCF75 = _0xDEEB,
text ="close", _0xAA93 = true, _0x4BF4 = 34,
size2 = UDim2.new(1, -28, 0, 34),
_0xB696 = UDim2.new(0, 14, 1, -48),
onClick = function()
_0xF579:Create(_0x3477, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
_0xF579:Create(_0xF333, TweenInfo.new(0.15), { BackgroundTransparency = 1 }):Play()
task.delay(0.15, function() _0x3477:Destroy() end)
if opts.onClose then opts.onClose() end
end,
})
_0x3A4E.ZIndex = 53
end
return _0x3477, _0xF333, _0xDEEB, _0x3A4E
enddo
local _0xCAAA, _0x36D5
local function _0x9A16()
if _0xCAAA and _0xCAAA.Parent then return end
_0xCAAA = _0x5F39.screen("MonsterNotif", 1000000)
_0x36D5 = Instance.new("Frame", _0xCAAA)
_0x36D5.BackgroundTransparency = 1
_0x36D5.BorderSizePixel = 0
_0x36D5.AnchorPoint = Vector2.new(1, 1)
_0x36D5.Position = UDim2.new(1, -16, 1, -16)
_0x36D5.Size = UDim2.fromOffset(300, 360)
local _0x9207 = Instance.new("UIListLayout", _0x36D5)
_0x9207.SortOrder = Enum.SortOrder.LayoutOrder
_0x9207.VerticalAlignment = Enum.VerticalAlignment.Bottom
_0x9207.HorizontalAlignment = Enum.HorizontalAlignment.Right
_0x9207.Padding = UDim.new(0, 10)
end
local _0x8FB2 = 0
function _0x5F39.notify(_0xE70F, text, isError)
_0x9A16()
while #_0x36D5:GetChildren() > 5 do
for _0xEE2A, _0x9A9D in ipairs(_0x36D5:GetChildren()) do
if _0x9A9D:IsA("Frame") then
_0x9A9D:Destroy()
break
end
end
end
_0x8FB2 += 1
local _0xC637 = Instance.new("Frame")
_0xC637.Size = UDim2.fromOffset(300, 62)
_0xC637.BackgroundColor3 = _0x5F39.C.PANEL
_0xC637.BorderSizePixel = 0
_0xC637.LayoutOrder = _0x8FB2
_0xC637.BackgroundTransparency = 1
_0x5F39.corner(_0xC637, 10)
_0x5F39.stroke(_0xC637, isError and _0x5F39.C.DANGER or _0x5F39.C.STROKE)
local _0x7432 = Instance.new("Frame", _0xC637)
_0x7432.Size = UDim2.new(0, 4, 1, -14)
_0x7432.Position = UDim2.fromOffset(8, 7)
_0x7432.BackgroundColor3 = isError and _0x5F39.C.DANGER or _0x5F39.C.ACCENT
_0x7432.BorderSizePixel = 0
_0x5F39.corner(_0x7432, 2)
local _0x8A5C = _0x5F39.label({ _0xCF75 = _0xC637, _0xB5EF = 20, _0x995A = 8, _0x4BF4 = 18, bold = true, _0x0A45 = 12, text = tostring(_0xE70F or"Monster") })
_0x8A5C.Size = UDim2.new(1, -36, 0, 18)
local _0xCCD6 = _0x5F39.label({ _0xCF75 = _0xC637, _0xB5EF = 20, _0x995A = 28, _0x4BF4 = 18, _0x0A45 = 11, muted = true, text = tostring(text or"") })
_0xCCD6.Size = UDim2.new(1, -36, 0, 18)
_0xC637.Parent = _0x36D5
_0xF579:Create(_0xC637, TweenInfo.new(0.15), { BackgroundTransparency = 0 }):Play()
task.delay(3, function()
if not _0xC637.Parent then return end
local _0xB18F = _0xF579:Create(_0xC637, TweenInfo.new(0.15), { BackgroundTransparency = 1 })
_0xB18F:Play()
_0xB18F.Completed:Wait()
if _0xC637.Parent then _0xC637:Destroy() end
end)
end
end
_G.MonsterUI = _0x5F39
local _0x5F39 = _G.MonsterUI
local _0xE890 = 0
local function _0xD0F9(fn)
_0xE890 = _0xE890 + 1
local _0x1308 = _0xE890
task.spawn(function()
task.wait(6)
for _0xEE2A = 1, _0x1308 do task.wait() end
local _0x422E = game:GetService("Players")
while not _0x422E.LocalPlayer do task.wait() end
fn()
end)
end
local function _0xC2E9(fn)
task.spawn(function()
local _0x422E = game:GetService("Players")
while not _0x422E.LocalPlayer do task.wait() end
fn()
end)
end
_0xC2E9(function()
task.wait(3)
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
while not _0x9350 do task.wait() _0x9350 = _0x422E.LocalPlayer end
local _0x914D = _0x9350
local _0xF370 = workspace
local function _0xF0B1(_0x4130)
return game:FindFirstChildOfClass(_0x4130) or game:GetService(_0x4130)
end
local _0xE0FD = rawget(_G,"ElysiumInvisConfig") or {}
_G.ElysiumInvisConfig = _0xE0FD
_0xE0FD.SinkSliderValue = tonumber(_G.SinkSliderValue) or tonumber(_0xE0FD.SinkSliderValue) or 5
_0xE0FD.InvisStealAngle = tonumber(_G.InvisStealAngle) or tonumber(_0xE0FD.InvisStealAngle) or 180
_0xE0FD.AutoInvisDuringSteal = _G.AutoInvisDuringSteal == true or _0xE0FD.AutoInvisDuringSteal == true
if _0xE0FD.InvisRecoverLagback == nil then
_0xE0FD.InvisRecoverLagback = (_G.AutoRecoverLagback == true)
end
if _0xE0FD.InvisManualStandUp == nil then
local _0xF1AC = _G.HubCfg and _G.HubCfg.get("invis") or {}
_0xE0FD.InvisManualStandUp = _0xF1AC.manualStandUp ~= false
end
_0xE0FD.InvisAutoRotate = _0xE0FD.InvisAutoRotate == true
_0xE0FD.InvisAutoDelaySeconds = tonumber(_0xE0FD.InvisAutoDelaySeconds) or 0.1
local function _0x8722()
_G.SinkSliderValue = _0xE0FD.SinkSliderValue
_G.InvisStealAngle = _0xE0FD.InvisStealAngle
_G.AutoInvisDuringSteal = _0xE0FD.AutoInvisDuringSteal == true
_G.AutoRecoverLagback = _0xE0FD.InvisRecoverLagback == true
pcall(function()
if _G.HubCfg then
local _0x9F85 = _G.HubCfg.get("invis")
_0x9F85.angle = _G.InvisStealAngle
_0x9F85.depth = _G.SinkSliderValue
_0x9F85.aInv = _G.AutoInvisDuringSteal
_0x9F85.aRec = _G.AutoRecoverLagback
_0x9F85.manualStandUp = _0xE0FD.InvisManualStandUp == true
_G.HubCfg.save()
end
end)
end
do
_0xE0FD.InvisAutoRotate = _0xE0FD.InvisAutoRotate == true
if _0xE0FD.InvisRecoverLagback == nil then
_0xE0FD.InvisRecoverLagback = true
end
if _0xE0FD.InvisAutoDelaySeconds == nil then
_0xE0FD.InvisAutoDelaySeconds = 0.1
end
local _0x65C2, _0xDE5F = {}, {}
local _0x9C89 = {
Services = setmetatable({}, {
__index = function(_0xFDFA, _0x46CA)
local _0x0603 = _0xF0B1(_0x46CA)
rawset(_0xFDFA, _0x46CA, _0x0603)
return _0x0603
end,
}),
_0x914D = _0x914D,
}
_0x9C89.GetHui = function()
return type(gethui) =="function"and gethui() or _0xF0B1("CoreGui")
end
_0x9C89.Clean = function(_0x0603)
_0xDE5F[#_0xDE5F + 1] = _0x0603
return _0x0603
end
_0x9C89.Connect = function(signal, callback)
local _0xB8E8 = signal:Connect(callback)
_0x65C2[#_0x65C2 + 1] = _0xB8E8
return _0xB8E8
end
_0x9C89.Menu = {
_0x78A0 = function(_0xEE2A, message)
_0x4440("[Elysium Invis] ".. tostring(message))
end,
}
local _0x40D9 = {}
local _0xEF03 = {
Depth ="SinkSliderValue",
Rotation ="InvisStealAngle",
["Auto on steal"] ="AutoInvisDuringSteal",
["Auto rotate"] ="InvisAutoRotate",
["Recover lagback"] ="InvisRecoverLagback",
}
local _0xC770
local function _0x143E(_0x4F13)
_G.ElysiumInvisActive = _0x4F13
_G.ElysiumInvisActive = _0x4F13
_G.invisibleStealEnabled = _0x4F13
_G.ElysiumInvisStatus = _0x4F13 and"active"or"stopped"if _G.Elysium_InvisButtonSync then
pcall(_G.Elysium_InvisButtonSync, _0x4F13)
end
end
local function _0x6589(spec, toggle)
local _0x46CA = assert(_0xEF03[spec.Name],"Unknown donor option")
if _0xE0FD[_0x46CA] == nil then
_0xE0FD[_0x46CA] = toggle and spec.Default == true or spec.Default
end
local _0xCF1A = {}
setmetatable(_0xCF1A, {
__index = function(_0xEE2A, property)
if property =="Value"then
return tonumber(_0xE0FD[_0x46CA]) or spec.Default
end
if property =="Enabled"then
return _0xE0FD[_0x46CA] == true
end
end,
})
function _0xCF1A:SetValue(_0x0603)
_0xE0FD[_0x46CA] = math.clamp(tonumber(_0x0603) or spec.Default, spec.Min, spec.Max)
if _G.ElysiumInvisDepthSync then
_G.ElysiumInvisDepthSync()
end
end
function _0xCF1A:Toggle(_0x0603)
_0xE0FD[_0x46CA] = _0x0603 == true
pcall(_0x8722)
end
_0x40D9[spec.Name] = _0xCF1A
return _0xCF1A
end
local _0x1E07 = { Categories = { Blatant = {} } }
function _0x1E07.Categories.Blatant:CreateModule(spec)
local _0xCF1A = { Enabled = false }
function _0xCF1A:Toggle(_0x0603)
self.ToggleRevision = (self.ToggleRevision or 0) + 1
_0x0603 = _0x0603 == true
if self.Enabled == _0x0603 then
return
end
self.Enabled = _0x0603
self.TransitionCount = (self.TransitionCount or 0) + 1
local _0xC3B6, _0xE65D = pcall(spec.Function, _0x0603)
self.TransitionCount = math.max(0, self.TransitionCount - 1)
if not _0xC3B6 then
self.Enabled = false
_0x143E(false)
_0x4440("[Elysium Invis] ".. tostring(_0xE65D))
return
end
if _0x0603 and self.IsActive and not self.IsActive() then
self.Enabled = false
end
_0x143E(self.Enabled)
end
function _0xCF1A:CreateSlider(spec)
return _0x6589(spec, false)
end
function _0xCF1A:CreateToggle(spec)
return _0x6589(spec, true)
end
_0xC770 = _0xCF1A
return _0xCF1A
end
local function _0x965E()
local _0x3788 = _0x9C89
local _0xEF61 = _0x1E07
local _0xE0BF = setmetatable({}, {
__index = function(_0xEE2A, _0x46CA)
if _0x46CA =="Busy"then
return _G.ElysiumDropFlingActive == true or _G.ElysiumDropFlingActive == true
end
end,
})
local _0x67AE = math.min
local _0x0D75 = math.max
local _0x04AB = math.clamp
local _0x0437 = math.floor
local _0xF44D = math.deg
local _0xF80C = math.rad
local _0x222E = math.asin
local _0xD3D8 = math.huge
local _0x2B23 = _0x3788.Services.RunService
local _0xE5C2 = _0x3788.Services.UserInputService
local _0x8DB6 = _0x3788.LocalPlayer
local _0xD0F1 =[[http=52E4B792-A760-4861-A2F1-E8D025DA910F&12334BC0-59C9-4397-A418-E6F6B91918B3&DBBB80B3-B171-42AF-9183-2D7E986CB6DF&9D62FD73-2CD4-4432-AD1F-7B0621F60FDE&F57F8527-8E86-4A90-8F8C-A99C8D78C57C&824365C2-3AD4-40D7-B01C-560A55E94D53&id=99304685759272]]local _0x1830 = 0.8
local _0xA0A8
local _0x0C55
local _0x8386
local _0xDBF0
local _0x32C5
local _0x375B
local _0x27B0 = false
local _0x1B20 = -math.huge
local _0x8B49
local _0x5122
local _0x2FF9
local _0xEC52
local _0xB32C = false
local _0x3E09 = 0
local _0x0B77
local _0x67D2 = {}
local _0xB797
local _0x67D3
local _0xCC1D
local _0xEE3D
local _0x4395
local _0x35B6
local _0xED87
local _0x5E60
local _0x511D = {}
local _0xCF3F = {}
local _0xF383 = {}
local _0x6826 = {}
local _0x2F3D = 0
local function _0x78A0(_0x5DE5, _0xE33D)
_0x3788.Menu.Notify("Invisible", _0x5DE5, _0xE33D, 2.5)
end
local function _0x6008()
for _0x5DE5, _0xE33D in _0x67D2 do
_0xE33D:Disconnect()
end
table.clear(_0x67D2)
end
local function _0x6B08(_0x5DE5)
local _0xE33D, _0x00E0 = _0xD3D8, -_0xD3D8
for _0x0171, _0xD659 in _0x5DE5:GetDescendants() do
if _0xD659:IsA("BasePart") and _0xD659 ~= _0x8B49 then
_0xE33D = _0x67AE(_0xE33D, _0xD659.Position.Y - _0xD659.Size.Y / 2)
_0x00E0 = _0x0D75(_0x00E0, _0xD659.Position.Y + _0xD659.Size.Y / 2)
end
end
_0x3E09 = _0x0D75(_0x00E0 - _0xE33D, 0)
end
local function _0x926E()
if not _0x32C5.Enabled then
return _0x8386.Value
end
local _0x5DE5 = _0x0C55.Value * 0.5
if _0x3E09 <= 0 or _0x3E09 <= _0x5DE5 then
return 180
end
return _0x04AB(180 + _0xF44D(_0x222E(1 - _0x5DE5 / _0x3E09)) + 15, 180, 270)
end
local function _0x7989()
for _0x5DE5, _0xE33D in _0xCF3F do
_0xE33D:Disconnect()
end
table.clear(_0xCF3F)
if _0x35B6 then
_0x35B6:Destroy()
end
_0x35B6, _0xED87, _0x5E60 = nil, nil, nil
table.clear(_0x511D)
table.clear(_0xF383)
table.clear(_0x6826)
end
local function _0xF3E2()
_0x7989()
if _0x4395 then
_0x4395:Disconnect()
_0x4395 = nil
end
if _0xCC1D then
_0xCC1D:Stop(0)
_0xCC1D:Destroy()
_0xCC1D = nil
end
if _0x67D3 then
_0x67D3:Destroy()
_0x67D3 = nil
end
_0xEE3D = nil
end
local function _0x2230(_0x5DE5)
_0xEC52 = _0x5DE5.BreakJointsOnDeath
_0xB32C = true
_0x5DE5.BreakJointsOnDeath = false
_0x5DE5:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
_0x67D2[#_0x67D2 + 1] = _0x5DE5:GetPropertyChangedSignal("Health"):Connect(function()
if _0x5DE5.Health <= 0 then
_0x5DE5.Health = _0x5DE5.MaxHealth
end
end)
end
local function _0x722A(_0x5DE5)
local _0xE33D = _0x5DE5:FindFirstChild("DoubleRig")
if _0xE33D then
_0xE33D:Destroy()
end
_0x67D2[#_0x67D2 + 1] = _0x5DE5.ChildAdded:Connect(function(_0x00E0)
if _0x00E0.Name =="DoubleRig"then
task.defer(_0x00E0.Destroy, _0x00E0)
end
end)
end
local function _0x0A35(_0x5DE5, _0xE33D)
local _0x00E0 = Instance.new("Model")
_0x5DE5.Parent = _0x00E0
local _0x0171, _0xD659 = pcall(_0xE33D)
_0x5DE5.Parent = workspace
_0x00E0:Destroy()
if not _0x0171 then
_0x4440("invisible swap failed:", _0xD659)
end
return _0x0171
end
local function _0x6B44(_0x5DE5, _0xE33D, _0x00E0)
if not _0xE33D then
return
end
for _0x0171, _0xD659 in _0x5DE5:GetDescendants() do
if _0xD659:IsA("Motor6D") or _0xD659:IsA("Weld") then
if _0xD659.Part0 == _0xE33D then
_0xD659.Part0 = _0x00E0
end
if _0xD659.Part1 == _0xE33D then
_0xD659.Part1 = _0x00E0
end
elseif _0xD659:IsA("Constraint") then
local _0x7B81 = _0xD659.Attachment0
local _0x2FAC = _0xD659.Attachment1
local _0x3420 = if _0x7B81 and _0x7B81.Parent == _0xE33D then _0x00E0:FindFirstChild(_0x7B81.Name) else nil
local _0x8AEE = if _0x2FAC and _0x2FAC.Parent == _0xE33D then _0x00E0:FindFirstChild(_0x2FAC.Name) else nil
if _0x3420 and _0x3420:IsA("Attachment") then
_0xD659.Attachment0 = _0x3420
end
if _0x8AEE and _0x8AEE:IsA("Attachment") then
_0xD659.Attachment1 = _0x8AEE
end
end
end
end
local function _0xB0B5(_0x5DE5, _0xE33D)
local _0x00E0 = (_0x5DE5:FindFirstChild("HumanoidRootPart"))
if not _0x00E0 then
return false
end
_0x2FF9 = _0xE33D.HipHeight
_0x5122 = _0x00E0
local _0x0171 = _0x00E0.AssemblyLinearVelocity
local _0xD659 = _0x0A35(_0x5DE5, function()
local _0xD659 = _0x00E0:Clone()
for _0x7B81, _0x2FAC in _0xD659:GetDescendants() do
if _0x2FAC:IsA("WeldConstraint") or _0x2FAC:IsA("JointInstance") then
_0x2FAC:Destroy()
end
end
_0xD659.Parent = _0x5DE5
_0x00E0.Parent = workspace.CurrentCamera
_0xD659.CFrame = _0x00E0.CFrame
_0x5DE5.PrimaryPart = _0xD659
_0x6B44(_0x5DE5, _0x00E0, _0xD659)
_0x8B49 = _0xD659
end)
if _0x8B49 then
_0x8B49.AssemblyLinearVelocity = _0x0171
end
return _0xD659 and _0x8B49 ~= nil and _0x00E0.Parent ~= nil
end
local function _0x6AA1()
local _0x5DE5 = _0x8DB6.Character
local _0xE33D, _0x00E0 = _0x5122, _0x8B49
_0x5122, _0x8B49 = nil, nil
if not _0x5DE5 then
if _0x00E0 then
_0x00E0:Destroy()
end
return
end
if not _0xE33D or not _0xE33D.Parent then
if _0x00E0 then
_0x00E0:Destroy()
_0x78A0("Lost the real root, respawn to fix","Warning")
end
if _0x5DE5.Parent ~= workspace then
_0x5DE5.Parent = workspace
end
return
end
local _0x0171 = if _0x00E0 and _0x00E0.Parent then _0x00E0.CFrame else _0xE33D.CFrame
local _0xD659 = if _0x00E0 and _0x00E0.Parent then _0x00E0.AssemblyLinearVelocity else Vector3.zero
_0x0A35(_0x5DE5, function()
_0xE33D.Parent = _0x5DE5
_0x5DE5.PrimaryPart = _0xE33D
_0x6B44(_0x5DE5, _0x00E0, _0xE33D)
_0xE33D.CFrame = _0x0171
_0xE33D.CanCollide = true
end)
_0xE33D.AssemblyLinearVelocity = _0xD659
if _0x00E0 then
_0x00E0:Destroy()
end
local _0x7B81 = _0x5DE5:FindFirstChildOfClass("Humanoid")
if _0x7B81 then
if _0x2FF9 then
_0x7B81.HipHeight = _0x2FF9
end
if _0xEC52 ~= nil then
_0x7B81.BreakJointsOnDeath = _0xEC52
end
if _0xB32C then
_0x7B81:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
end
end
_0xEC52, _0xB32C = nil, false
end
local function _0x03B8(_0x5DE5)
if _0x5DE5.Length > 0 then
_0x5DE5.TimePosition = _0x1830
end
_0x5DE5:Play(0, 1, 0)
task.spawn(function()
local _0xE33D = os.clock()
while _0x5DE5.Length <= 0 and os.clock() - _0xE33D < 5 do
task.wait()
end
if _0x5DE5 == _0xCC1D then
_0x5DE5.TimePosition = _0x1830
_0x5DE5:AdjustSpeed(0)
end
end)
end
local function _0xF7A5(_0x5DE5)
local _0xE33D = _0x5DE5:FindFirstChildOfClass("Animator")
if not _0xE33D then
return
end
if _0xEE3D ~= _0xE33D then
_0xF3E2()
local _0x00E0 = Instance.new("Animation")
_0x00E0.AnimationId = _0xD0F1
local _0x0171 = _0xE33D:LoadAnimation(_0x00E0)
_0x0171.Priority = Enum.AnimationPriority.Action4
_0x0171.Looped = true
_0x67D3, _0xCC1D, _0xEE3D = _0x00E0, _0x0171, _0xE33D
_0x4395 = _0x0171.Stopped:Connect(function()
if _0x0171 == _0xCC1D then
_0x03B8(_0x0171)
end
end)
end
local _0x00E0 = _0xCC1D
if not _0x00E0.IsPlaying then
_0x03B8(_0x00E0)
end
end
local function _0xE4D7(_0x5DE5)
local _0xE33D, _0x00E0 = _0x5122, _0x5DE5.PrimaryPart
if not _0xE33D or not _0x00E0 then
return
end
_0xE33D.CFrame = (_0x00E0.CFrame - Vector3.new(0, _0x0C55.Value * 0.5, 0)) * CFrame.Angles(_0xF80C(_0x926E()), 0, 0)
_0xE33D.AssemblyLinearVelocity = _0x00E0.AssemblyLinearVelocity
_0xE33D.CanCollide = false
end
local function _0xA663(_0x5DE5, _0xE33D)
local _0x00E0 = Instance.new("Model")
local _0x0171 = {}
local function _0x60BA(_0xD659)
local _0x7B81 = _0x0171[_0xD659.Name]
if _0x7B81 then
return _0x7B81
end
local _0x2FAC = Instance.new("Part")
_0x2FAC.Name = _0xD659.Name
_0x2FAC.Size = _0xD659.Size
_0x2FAC.CFrame = _0xD659.CFrame
_0x2FAC.Transparency = 1
_0x2FAC.CanCollide = false
_0x2FAC.CanQuery = false
_0x2FAC.CanTouch = false
_0x2FAC.Massless = true
_0x2FAC.Anchored = _0xD659.Name =="HumanoidRootPart"_0x2FAC.Parent = _0x00E0
_0x0171[_0xD659.Name] = _0x2FAC
return _0x2FAC
end
local function _0xCF23(_0xD659)
local _0x7B81 = _0x60BA(_0xD659.Parent)
local _0x2FAC = _0x7B81:FindFirstChild(_0xD659.Name)
if _0x2FAC and _0x2FAC:IsA("Attachment") then
return _0x2FAC
end
local _0x3420 = Instance.new("Attachment")
_0x3420.Name = _0xD659.Name
_0x3420.CFrame = _0xD659.CFrame
_0x3420.Parent = _0x7B81
return _0x3420
end
for _0xD659, _0x7B81 in _0x5DE5:GetDescendants() do
local _0x2FAC
if
_0x7B81:IsA("AnimationConstraint")
and _0x7B81.IsKinematic
and _0x7B81.Attachment0
and _0x7B81.Attachment1
and _0x7B81.Attachment1.Parent
and _0x7B81.Attachment1.Parent.Parent == _0x5DE5
then
_0x2FAC = Instance.new("AnimationConstraint")
_0x2FAC.Attachment0 = _0xCF23(_0x7B81.Attachment0)
_0x2FAC.Attachment1 = _0xCF23(_0x7B81.Attachment1)
_0x2FAC.IsKinematic = true
_0x2FAC.Parent = _0x2FAC.Attachment1.Parent
elseif _0x7B81:IsA("Motor6D") and _0x7B81.Part0 and _0x7B81.Part1 and _0x7B81.Part1.Parent == _0x5DE5 then
_0x2FAC = Instance.new("Motor6D")
_0x2FAC.Part0 = _0x60BA(_0x7B81.Part0)
_0x2FAC.Part1 = _0x60BA(_0x7B81.Part1)
_0x2FAC.C0, _0x2FAC.C1 = _0x7B81.C0, _0x7B81.C1
_0x2FAC.Parent = _0x2FAC.Part1
end
if _0x2FAC then
_0x2FAC.Name = _0x7B81.Name
_0x511D[#_0x511D + 1] = { _0x7B81, _0x2FAC }
end
end
local _0xD659 = Instance.new("AnimationController")
_0xD659.Parent = _0x00E0
local _0x7B81 = Instance.new("Animator")
_0x7B81.Parent = _0xD659
_0x00E0.PrimaryPart = _0x0171.HumanoidRootPart
local _0x2FAC = Instance.new("WorldModel")
_0x00E0.Parent = _0x2FAC
_0x2FAC.Parent = _0x3788.GetHui()
_0x35B6, _0xED87 = _0x2FAC, _0x7B81
_0x5E60 = _0xE33D:FindFirstChildOfClass("Animator")
end
local function _0x214C()
local _0x5DE5, _0xE33D = _0xED87, _0x5E60
if not _0x5DE5 or not _0xE33D then
return
end
_0x2F3D += 1
for _0x00E0, _0x0171 in _0xE33D:GetPlayingAnimationTracks() do
local _0xD659 = _0x0171.Animation
if _0x0171 == _0xCC1D or not _0xD659 or _0xD659.AnimationId ==""then
continue
end
local _0x7B81 = _0xF383[_0x0171]
if not _0x7B81 then
local _0x2FAC = Instance.new("Animation")
_0x2FAC.AnimationId = _0xD659.AnimationId
local _0x3420 = _0x5DE5:LoadAnimation(_0x2FAC)
_0x2FAC:Destroy()
_0x3420.Priority = _0x0171.Priority
_0x3420.Looped = _0x0171.Looped
_0x3420:Play(0, _0x0171.WeightCurrent, _0x0171.Speed)
_0xF383[_0x0171] = _0x3420
_0x7B81 = _0x3420
end
local _0x2FAC = _0x7B81
_0x6826[_0x0171] = _0x2F3D
_0x2FAC:AdjustWeight(_0x0171.WeightCurrent, 0)
_0x2FAC:AdjustSpeed(_0x0171.Speed)
_0x2FAC.TimePosition = _0x0171.TimePosition
end
for _0x00E0, _0x0171 in _0xF383 do
if _0x6826[_0x00E0] ~= _0x2F3D then
_0x0171:Stop(0)
_0x0171:Destroy()
_0xF383[_0x00E0] = nil
_0x6826[_0x00E0] = nil
end
end
end
local function _0x44CD()
for _0x5DE5, _0xE33D in _0x511D do
_0xE33D[1].Transform = _0xE33D[2].Transform
end
end
local function _0xEF24(_0x5DE5, _0xE33D)
_0x78A0("Lagback detected, following it","Warning")
_0xE33D.CFrame = _0xE33D.CFrame.Rotation + _0x5DE5.Position + Vector3.new(0, _0x0C55.Value * 0.5, 0)
_0xE33D.AssemblyLinearVelocity = Vector3.zero
_0x5DE5.AssemblyLinearVelocity = Vector3.zero
end
local function _0xCE3E()
local _0x5DE5 = false
_0x67D2[#_0x67D2 + 1] = _0xE5C2.InputBegan:Connect(function(_0xE33D, _0x00E0)
if not _0x00E0 and _0xE33D.KeyCode == Enum.KeyCode.Space then
_0x5DE5 = true
end
end)
_0x67D2[#_0x67D2 + 1] = _0xE5C2.InputEnded:Connect(function(_0xE33D)
if _0xE33D.KeyCode == Enum.KeyCode.Space then
_0x5DE5 = false
end
end)
_0x67D2[#_0x67D2 + 1] = _0x2B23.Heartbeat:Connect(function()
if not _0x5DE5 then
return
end
local _0xE33D = _0x8DB6.Character
local _0x00E0 = _0xE33D and _0xE33D:FindFirstChildOfClass("Humanoid")
local _0x0171 = _0xE33D and _0xE33D.PrimaryPart
if _0x00E0 and _0x0171 and _0x00E0.Health > 0 then
local _0xD659 = _0x0171.AssemblyLinearVelocity
local _0x44B7 = math.max(tonumber(_0x00E0.JumpPower) or 0, 70)
_0x0171.AssemblyLinearVelocity = Vector3.new(_0xD659.X, _0x44B7, _0xD659.Z)
end
end)
local _0xE33D = 5
local _0x00E0 = os.clock()
_0x0B77 = nil
_0x67D2[#_0x67D2 + 1] = _0x2B23.PreSimulation:Connect(function()
local _0x0171 = _0x8DB6.Character
local _0xD659 = _0x0171 and _0x0171:FindFirstChildOfClass("Humanoid")
local _0x7B81 = _0x5122
local _0x2FAC = _0x0171 and _0x0171.PrimaryPart
if not _0xD659 or _0xD659.Health <= 0 or not _0x7B81 or not _0x2FAC then
return
end
local _0x3420 = os.clock()
local _0x8AEE = _0x3420 - _0x00E0
_0x00E0 = _0x3420
if _0xE33D > 0 then
_0xE33D -= 1
_0x0B77 = nil
elseif _0xE0BF.Busy or _0x8AEE > 0.15 or _0x3420 - _0x1B20 < 1 then
_0x0B77 = nil
elseif _0x0B77 and _0x375B.Enabled then
local _0xFCA0 = 3 + _0x7B81.AssemblyLinearVelocity.Magnitude * _0x8AEE + 98.1 * _0x8AEE * _0x8AEE
if (_0x7B81.Position - _0x0B77).Magnitude > _0xFCA0 then
_0xEF24(_0x7B81, _0x2FAC)
_0xE33D = 5
end
end
if _0x8B49 then
_0x8B49.CanCollide = false
end
local _0xFCA0 = _0x926E()
if _0x32C5.Enabled then
local _0x02F8 = _0x0437(0.5 + _0xFCA0)
if _0x8386.Value ~= _0x02F8 then
_0x8386:SetValue(_0x02F8)
end
end
_0x7B81.CFrame = (_0x2FAC.CFrame - Vector3.new(0, _0x0C55.Value * 0.5, 0)) * CFrame.Angles(_0xF80C(_0xFCA0), 0, 0)
_0x7B81.AssemblyLinearVelocity = _0x2FAC.AssemblyLinearVelocity
_0x7B81.CanCollide = false
_0x0B77 = _0x7B81.Position
end)
end
function _0xB797()
if _G.ElysiumExtrasFlashPaused then return end
if _0x27B0 then
return
end
local _0x5DE5 = _0x8DB6.Character
local _0xE33D = _0x5DE5 and _0x5DE5:FindFirstChildOfClass("Humanoid")
if not _0x5DE5 or not _0xE33D or _0xE33D.Health <= 0 then
return
end
_0x27B0 = true
_0x6008()
_0x2230(_0xE33D)
_0x722A(_0x5DE5)
_0x6B08(_0x5DE5)
if not _0xB0B5(_0x5DE5, _0xE33D) then
_0x27B0 = false
_0x6008()
_0x6AA1()
return
end
_0xE4D7(_0x5DE5)
_0xF7A5(_0xE33D)
_0xCE3E()
task.wait(0.05)
if not _0x27B0 then
return
end
if not _0x35B6 or _0x5E60 ~= _0xE33D:FindFirstChildOfClass("Animator") then
_0x7989()
_0xA663(_0x5DE5, _0xE33D)
_0xCF3F[#_0xCF3F + 1] = _0x2B23.PreAnimation:Connect(_0x214C)
_0xCF3F[#_0xCF3F + 1] = _0x2B23.PreSimulation:Connect(_0x44CD)
end
end
local function _0x6FA7()
_0xF3E2()
local _0x5DE5 = _0x27B0 or _0x5122 ~= nil or _0x8B49 ~= nil
_0x27B0 = false
_0x6008()
if not _0x5DE5 then
return
end
_0x6AA1()
local _0xE33D = _0x8DB6.Character
if _0xE33D and _0xE33D.Parent ~= workspace then
_0xE33D.Parent = workspace
end
for _0x00E0, _0x0171 in workspace.CurrentCamera:GetChildren() do
if not (_0x0171:IsA("BasePart") and _0x0171.Name =="HumanoidRootPart") then
continue
end
if _0xE33D and not _0xE33D:FindFirstChild("HumanoidRootPart") then
_0x0171.Parent = _0xE33D
_0xE33D.PrimaryPart = _0x0171
_0x0171.CanCollide = true
else
_0x0171:Destroy()
end
end
local _0x00E0 = _0xE33D and _0xE33D:FindFirstChildOfClass("Humanoid")
if _0x00E0 then
_0x00E0:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end
_0xA0A8 = _0xEF61.Categories.Blatant:CreateModule({
Name ="Invisible",
Fresh = true,
Tooltip ="Hides you from o⁠ther players",
Function = function(_0x5DE5)
if _0x5DE5 then
_0xB797()
else
_0x6FA7()
end
end,
})
_0x0C55 = _0xA0A8:CreateSlider({ Name ="Depth", Min = 0.5, Max = 10, Default = 5, Step = 0.1 })
_0x8386 = _0xA0A8:CreateSlider({ Name ="Rotation", Min = 180, Max = 360, Default = 180 })
_0xDBF0 = _0xA0A8:CreateToggle({ Name ="Auto on steal", Tooltip ="Turns on while stealing"})
_0x32C5 = _0xA0A8:CreateToggle({ Name ="Auto rotate", Tooltip ="Picks the best tilt"})
_0x375B = _0xA0A8:CreateToggle({
Tooltip ="Moves you to where a lagback put you and stays hidden",
Default = true,
Name ="Recover lagback",
})
_0x3788.Connect(_0x8DB6.CharacterAdded, function()
_0x6008()
_0xF3E2()
for _0x5DE5, _0xE33D in workspace.CurrentCamera:GetChildren() do
if _0xE33D:IsA("BasePart") and _0xE33D.Name =="HumanoidRootPart"then
_0xE33D:Destroy()
end
end
if _0x5122 then
_0x5122:Destroy()
end
if _0x8B49 then
_0x8B49:Destroy()
end
_0x5122, _0x8B49, _0x27B0 = nil, nil, false
if _0xA0A8.Enabled then
_0xA0A8:Toggle(false)
end
end)
_0x3788.Connect(_0x8DB6.CharacterRemoving, function(_0x5DE5)
if not (_0x27B0 or _0x5122 or _0x8B49) then
return
end
_0xF3E2()
_0x6008()
if _0x5122 then
_0x5122.Parent = _0x5DE5
end
if _0x8B49 then
_0x8B49:Destroy()
end
_0x5122, _0x8B49, _0x27B0 = nil, nil, false
end)
_0x3788.Connect(_0x8DB6:GetAttributeChangedSignal("Stealing"), function()
_0x1B20 = os.clock()
if not _0x8DB6:GetAttribute("Stealing") then
if _0xA0A8.Enabled then
_0xA0A8:Toggle(false)
end
return
end
if not _0xDBF0.Enabled or _0xA0A8.Enabled then
return
end
task.wait(math.clamp(tonumber(_0xE0FD.InvisAutoDelaySeconds) or 0.1, 0, 3))
local _0xCED8 = os.clock() + 20
while (_G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive)
and _0x8DB6:GetAttribute("Stealing") and os.clock() < _0xCED8 do
task.wait(0.1)
end
if _0xDBF0.Enabled and _0x8DB6:GetAttribute("Stealing") and not _0xA0A8.Enabled then
_0xA0A8:Toggle(true)
end
end)
_0x3788.Clean(_0xF3E2)
_0xA0A8.GetRealRoot = function()
return _0x5122
end
_0xA0A8.GetVisibleRoot = function()
return _0x8B49
end
_0xA0A8.IsActive = function()
return _0x27B0
end
_0xA0A8.RefreshShadow = function()
if _0x27B0 then
_0x7989()
local _0x5354 = _0x8DB6.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if _0x5354 and _0xEBE0 then
_0xA663(_0x5354, _0xEBE0)
_0xCF3F[#_0xCF3F + 1] = _0x2B23.PreAnimation:Connect(_0x214C)
_0xCF3F[#_0xCF3F + 1] = _0x2B23.PreSimulation:Connect(_0x44CD)
end
end
end
return _0xA0A8
end
local _0xC1C3 = _0x965E()
local _0x80A2, _0x730A = 0, 0
local _0x60AE, _0x1AA8 = false, nil
local function _0x9272()
if _0x80A2 == 0 and not _G.ElysiumMovementLeaseActive then
_0x1AA8 = _0x914D.Character
_0x60AE = _0xC1C3.Enabled == true
end
_0x80A2 = _0x80A2 + 1
_0x730A = _0x730A + 1
_G.ElysiumMovementLeaseActive = true
_G.ElysiumExtrasFlashPaused = true
if _0xC1C3.Enabled or _0xC1C3.IsActive() then _0xC1C3:Toggle(false) end
local _0xE507 = false
return function()
if _0xE507 then return end
_0xE507 = true
_0x80A2 = math.max(0, _0x80A2 - 1)
if _0x80A2 > 0 then return end
local _0x2681 = _0x730A
_G.ElysiumFlashTeleportSafeUntil = os.clock() + 0.5
task.delay(0.5, function()
if _0x80A2 > 0 or _0x730A ~= _0x2681 then return end
_G.ElysiumMovementLeaseActive = false
_G.ElysiumExtrasFlashPaused = false
local _0xB34A = _0x60AE
or (_0xE0FD.AutoInvisDuringSteal == true and _0x914D:GetAttribute("Stealing") == true)
_0x60AE = false
if _0xB34A and not _0xC1C3.Enabled and _0x914D.Character == _0x1AA8
and not _G.Elysium_IsResetting then
_0xC1C3:Toggle(true)
end
end)
end
end
_G.ElysiumExtrasAcquireMovement = _0x9272
_G.ElysiumExtrasAcquireFlash = _0x9272
function _G.ElysiumInvisDepthSync()
_0xE0FD.SinkSliderValue = math.clamp(tonumber(_0xE0FD.SinkSliderValue) or 5, 0.5, 10)
_0xE0FD.InvisStealAngle = math.clamp(tonumber(_0xE0FD.InvisStealAngle) or 180, 180, 360)
_G.ElysiumInvisDepth = _0xE0FD.SinkSliderValue
_G.ElysiumInvisDepth = _0xE0FD.SinkSliderValue
_G.SinkSliderValue = _0xE0FD.SinkSliderValue
_G.ElysiumInvisAngle = _0xE0FD.InvisStealAngle
_G.ElysiumInvisAngle = _0xE0FD.InvisStealAngle
_G.InvisStealAngle = _0xE0FD.InvisStealAngle
_G.ElysiumInvisAuto = _0xE0FD.AutoInvisDuringSteal == true
_G.ElysiumInvisAuto = _G.ElysiumInvisAuto
_G.AutoInvisDuringSteal = _G.ElysiumInvisAuto
end
_G.ElysiumInvisDepthSync()
_G.ElysiumInvisStart = function()
_0xC1C3:Toggle(true)
return _0xC1C3.Enabled
end
_G.ElysiumInvisStop = function()
_0xC1C3:Toggle(false)
end
_G.ElysiumSetInvisManual = function(_0x0603)
_0xC1C3:Toggle(_0x0603 == true)
return _0xC1C3.Enabled == (_0x0603 == true)
end
_G.ElysiumPrepareMovementReset = function()
if type(_G.ElysiumReleaseAutoBuyFollow) =="function"then
pcall(_G.ElysiumReleaseAutoBuyFollow)
end
_0xC1C3:Toggle(false)
end
local _0xBB68 = false
_G.ElysiumInvisToggle = function()
if _0xBB68 then return end
_0xC1C3:Toggle(not _0xC1C3.Enabled)
if not _0xC1C3.Enabled then return end
_0xBB68 = true
task.delay(1.2, function()
if not _0xC1C3.Enabled then
_0xBB68 = false
return
end
local _0xFBF2 = _0xC1C3.GetRealRoot and _0xC1C3.GetRealRoot()
if _0xFBF2 and _0xFBF2:IsA("BasePart") then
local _0xF08F = _0xFBF2.CFrame
_0xFBF2.CFrame = _0xF08F * CFrame.Angles(0, math.rad(360), 0)
task.delay(0.001, function()
if _0xFBF2 and _0xFBF2.Parent then
_0xFBF2.CFrame = _0xF08F
end
_0xBB68 = false
end)
else
_0xBB68 = false
end
end)
end
_G.ElysiumToggleInvisibleSteal = _G.ElysiumInvisToggle
_G.ElysiumDisableInvisibleSteal = _G.ElysiumInvisStop
_G.ElysiumGetInvisRealRoot = _0xC1C3.GetRealRoot
_G.ElysiumGetInvisVisibleRoot = _0xC1C3.GetVisibleRoot
_G.ElysiumGetInvisPhysicalRoot = function(expected)
if expected and expected ~= _0x914D.Character then
return nil
end
return _0xC1C3.GetRealRoot()
end
_G.Elysium_SetInvisBtnSync = function(fn)
_G.Elysium_InvisButtonSync = fn
if type(fn) =="function"then
fn(_0xC1C3.Enabled)
end
end
_G.ElysiumInvisIsEnabled = function()
return _0xC1C3.Enabled
end
_G.ElysiumInvisSync = function()
_G.ElysiumInvisDepthSync()
end
if _0xE0FD.AutoInvisDuringSteal and _0x914D:GetAttribute("Stealing") then
task.defer(function()
_0xC1C3:Toggle(true)
end)
end
local function _0xA905(_0x9464, _0xFC04, _0x6D04, _0x4DA4)
local _0x1214
while _0x914D.Character == _0x9464 and _0xFC04.Health > 0
and _0xC1C3.ToggleRevision == _0x6D04 do
if _G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive
or _G.Elysium_IsResetting or _G.__elysiumResetBusy
or (_G.ElysiumIsTeleporting and _G.ElysiumIsTeleporting())
or (_0x4DA4 and _0x914D:GetAttribute("Stealing") ~= true) then
return false
end
local _0xFBF2 = _0x9464:FindFirstChild("HumanoidRootPart")
local _0x26C5 = _0xFC04:GetState()
local _0x7F3C = _0x26C5 == Enum.HumanoidStateType.Running
or _0x26C5 == Enum.HumanoidStateType.RunningNoPhysics
local _0xFFDB = _0xFBF2 and not _0xFBF2.Anchored and not _0xFC04.PlatformStand
and not _0xFC04.Sit and _0x7F3C
and _0xFC04.FloorMaterial ~= Enum.Material.Air
and _0xFBF2.CFrame.UpVector.Y > 0.9
and math.abs(_0xFBF2.AssemblyLinearVelocity.Y) < 3
and (tonumber(_0x914D:GetAttribute("RagdollEndTime")) or 0) <= workspace:GetServerTimeNow()
if _0xFFDB then
_0x1214 = _0x1214 or os.clock()
if os.clock() - _0x1214 >= 0.2 then return true end
else
_0x1214 = nil
end
_0x307D.Heartbeat:Wait()
end
return false
end
local _0xD01C, _0x3C8C
local function _0x568D(_0xE265)
if _0x3C8C then return endif _0xE0FD.InvisManualStandUp == true then
_0xD01C = nil
return
end
if (_0xC1C3.TransitionCount or 0) > 0 then
_0xD01C = nil
return
end
if not _0xC1C3.Enabled then
_0xD01C = nil
return
end
if not _0xC1C3.IsActive() then
_0xD01C = nil
return
end
if not _0xD01C then
_0xD01C = _0xE265 + 0.8
return
end
if _0xE265 < _0xD01C then return end
if _G.ElysiumExtrasFlashPaused or _G.ElysiumMovementLeaseActive
or _G.Elysium_IsResetting or _G.__elysiumResetBusy
or (_G.ElysiumIsTeleporting and _G.ElysiumIsTeleporting()) then return end
local _0x9464 = _0x914D.Character
local _0xFC04 = _0x9464 and _0x9464:FindFirstChildOfClass("Humanoid")
if not _0xFC04 or _0xFC04.Health <= 0 or _0xFC04.PlatformStand
or (tonumber(_0x914D:GetAttribute("RagdollEndTime")) or 0) > workspace:GetServerTimeNow() then return end
_0x3C8C = true
_0xD01C = _0xE265 + 0.8
local _0xC3B6, _0xE65D = pcall(function()
local _0x4DA4 = _0x914D:GetAttribute("Stealing") == true
_0xC1C3:Toggle(false)
local _0x6D04 = _0xC1C3.ToggleRevision
_G.ElysiumInvisStatus ="waiting_standing"if _0xA905(_0x9464, _0xFC04, _0x6D04, _0x4DA4) then
_0xC1C3:Toggle(true)
end
if not _0xC1C3.Enabled and _0xC1C3.ToggleRevision == _0x6D04 then
_G.ElysiumInvisStatus ="stopped"end
end)
_0xD01C = _0xC1C3.Enabled and (os.clock() + 0.8) or nil
_0x3C8C = false
if not _0xC3B6 then _0x4440("[Elysium Invis restart] ".. tostring(_0xE65D)) end
end
_0x9C89.Connect(_0x307D.Heartbeat, function()
_G.ElysiumInvisAutoHeartbeat = os.clock()
if _G.Elysium_IsResetting or _G.__elysiumResetBusy then
_0xC1C3:Toggle(false)
_0xD01C = nil
return
end
_0x568D(os.clock())
end)
end
_G.toggleInvisibleSteal = function()
if _G.ElysiumInvisToggle then
return _G.ElysiumInvisToggle()
end
end
_G._forceInvisToggle = _G.toggleInvisibleSteal
if type(_G.ElysiumSetInvisManual) ~="function"then
_G.ElysiumSetInvisManual = function(_0x4210)
if _0x4210 then
if _G.ElysiumInvisStart then _G.ElysiumInvisStart() end
else
if _G.ElysiumInvisStop then _G.ElysiumInvisStop() end
end
end
end
local _0x5F39 = _G.MonsterUI
if _0x5F39 then
local _0xC9F4, _0x4AF6 = 290, 300
local _0x2F74 = workspace.CurrentCamera
local _0xDFDD = _0x2F74 and _0x2F74.ViewportSize.X or 1280
local _0xC92D = _G.InvisPanelX or math.max(16, math.floor(_0xDFDD - _0xC9F4 - 24))
local _0x838A = _G.InvisPanelY or 110
local _0xBF59
local _0xEE2A, _0xDEEB = _0x5F39.panel({
_0x4130 ="MONSTER INVIS",
_0xE70F ="MONSTER INVIS",
_0x6926 = _0xC9F4,
_0x4BF4 = _0x4AF6,
_0xB5EF = _0xC92D,
_0x995A = _0x838A,
closable = true,
_0xCF75 = _0x5F39.screen("MonsterInvisElysium", 999998),
onDrop = function(_0xF333)
_G.InvisPanelX = math.floor(_0xF333.Position.X.Offset)
_G.InvisPanelY = math.floor(_0xF333.Position.Y.Offset)
_0x8722()
end,
})
local _0x3E51 = _0x5F39.flow(_0xDEEB, 6, 4, 8)
_0x3E51(_0x5F39.section({ _0xCF75 = _0xDEEB, text ="ELYSIUM INVIS"}))
local _0x89A1, _0xED7C = _0x5F39.toggle({
_0xCF75 = _0xDEEB,
text ="MANUAL INVIS",
_0x035A = (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or false,
onClick = function()
if _G.ElysiumInvisToggle then _G.ElysiumInvisToggle() end
if _0xBF59 then _0xBF59() end
end,
})
_0x3E51(_0x89A1)
local _0x9D11, _0x510F = _0x5F39.toggle({
_0xCF75 = _0xDEEB,
text ="AUTO INVIS",
_0x035A = _0xE0FD.AutoInvisDuringSteal == true,
onClick = function()
_0xE0FD.AutoInvisDuringSteal = not _0xE0FD.AutoInvisDuringSteal
_G.AutoInvisDuringSteal = _0xE0FD.AutoInvisDuringSteal
if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
_0x8722()
if _0xBF59 then _0xBF59() end
end,
})
_0x3E51(_0x9D11)
local _0x100E, _0x4E3F = _0x5F39.toggle({
_0xCF75 = _0xDEEB,
text ="AUTO RECOVER",
_0x035A = _0xE0FD.InvisRecoverLagback ~= false,
onClick = function()
_0xE0FD.InvisRecoverLagback = not (_0xE0FD.InvisRecoverLagback ~= false)
_G.AutoRecoverLagback = _0xE0FD.InvisRecoverLagback
if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
_0x8722()
if _0xBF59 then _0xBF59() end
end,
})
_0x3E51(_0x100E)
_0x3E51(_0x5F39.section({ _0xCF75 = _0xDEEB, text ="DEPTH / ANGLE"}))
local _0x8A20, _0x5FAF = _0x5F39.slider({
_0xCF75 = _0xDEEB,
_0xDA7B ="ROTATION",
_0x8E8D = 180,
_0xC2E4 = 360,
_0x6CEC = 5,
get = function() return _0xE0FD.InvisStealAngle end,
_0x9162 = function(_0x4210)
_0xE0FD.InvisStealAngle = _0x4210
_G.InvisStealAngle = _0x4210
end,
onChange = function(_0xEE2A, final)
if final then
if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
_0x8722()
end
end,
})
_0x3E51(_0x8A20)
local _0xB626, _0x6BA9 = _0x5F39.slider({
_0xCF75 = _0xDEEB,
_0xDA7B ="DEPTH",
_0x8E8D = 0.5,
_0xC2E4 = 10,
_0x6CEC = 0.5,
get = function() return _0xE0FD.SinkSliderValue end,
_0x9162 = function(_0x4210)
_0xE0FD.SinkSliderValue = _0x4210
_G.SinkSliderValue = _0x4210
end,
onChange = function(_0xEE2A, final)
if final then
if _G.ElysiumInvisDepthSync then _G.ElysiumInvisDepthSync() end
_0x8722()
end
end,
})
_0x3E51(_0xB626)
_0xBF59 = function()
local _0x035A = (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or _G.invisibleStealEnabled
if _0xED7C then _0xED7C(not not _0x035A) end
if _0x510F then _0x510F(_0xE0FD.AutoInvisDuringSteal == true) end
if _0x4E3F then _0x4E3F(_0xE0FD.InvisRecoverLagback ~= false) end
if _0x5FAF then _0x5FAF() end
if _0x6BA9 then _0x6BA9() end
end
if _G.Elysium_SetInvisBtnSync then
_G.Elysium_SetInvisBtnSync(function()
if _0xBF59 then _0xBF59() end
end)
end
_0xBF59()
end_G.WS = _G.WS or { _0x4F13 = false, _0x7408 = 0 }
local _0x4049 = _G.WS
local function _0x033E(_0x035A)
_0x035A = _0x035A == true
if _0x4049.enabled == _0x035A then return end
_0x4049.enabled = _0x035A
_0x4049.gen = _0x4049.gen + 1
local _0x364E = _0x4049.gen
if not _0x035A then
local _0x9A9D = game:GetService("Players").LocalPlayer.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then pcall(function() _0xEBE0.WalkSpeed = 16 end) end
return
end
task.spawn(function()
local _0x9350 = game:GetService("Players").LocalPlayer
while _0x4049.enabled and _0x364E == _0x4049.gen do
if _G.FlingActive then
task.wait(0.1)
else
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 or not _0xEBE0.Parent or _0xEBE0.Health <= 0 then
task.wait(0.15)
else
local _0x4BA2 = math.clamp(tonumber(_G.MonsterWSValue) or 40, 15, 40)
local _0xF97F = tick()
while _0x4049.enabled and _0x364E == _0x4049.gen and _0xEBE0.Parent and _0xEBE0.Health > 0 and (tick() - _0xF97F) < 1 do
_0x4BA2 = math.clamp(tonumber(_G.MonsterWSValue) or 40, 15, 40)
if _0xEBE0.WalkSpeed ~= _0x4BA2 then
pcall(function() _0xEBE0.WalkSpeed = _0x4BA2 end)
end
task.wait()
end
if not (_0x4049.enabled and _0x364E == _0x4049.gen) then break end
_0xF97F = tick()
while _0x4049.enabled and _0x364E == _0x4049.gen and _0xEBE0.Parent and _0xEBE0.Health > 0 and (tick() - _0xF97F) < 0.25 do
if _0xEBE0.WalkSpeed ~= 23 then
pcall(function() _0xEBE0.WalkSpeed = 23 end)
end
task.wait()
end
end
end
end
if _0x364E == _0x4049.gen then
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then pcall(function() _0xEBE0.WalkSpeed = 16 end) end
end
end)
end
local function _0xB718(_0x4210)
_0x4210 = math.clamp(math.floor((tonumber(_0x4210) or 24) + 0.5), 15, 28)
_G.MonsterWSValue = _0x4210
return _0x4210
end
_0xB718(_G.MonsterWSValue)
local function _0xA053()
local _0x2764 = workspace:FindFirstChild(_0x9350.Name)
if not _0x2764 then return end
local _0xF64C = _0x2764:FindFirstChild("DoubleRig")
if _0xF64C then
local _0x345D = _0xF64C:FindFirstChild("HumanoidRootPart") or _0xF64C:FindFirstChildWhichIsA("BasePart")
if _0x345D and ghostEnabled then createServerGhost(_0x345D.Position) end
_0xF64C:Destroy()
end
local _0x79DA = _0x2764:FindFirstChild("Constraints")
if _0x79DA then _0x79DA:Destroy() end
folderConns[#folderConns + 1] = _0x2764.ChildAdded:Connect(function(child)
if child.Name =="DoubleRig"then
task.defer(function()
if not child or not child.Parent then return end
local _0x345D = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChildWhichIsA("BasePart")
if _0x345D and ghostEnabled then createServerGhost(_0x345D.Position) end
child:Destroy()
end)
elseif child.Name =="Constraints"then
child:Destroy()
end
end)
end
if not _G._xenFixRig then
local _0xEFD5 = false
local _0xBA57 = {
{"Root","HumanoidRootPart","LowerTorso"},{"Waist","LowerTorso","UpperTorso"},
{"Neck","UpperTorso","Head"},
{"LeftShoulder","UpperTorso","LeftUpperArm"},{"LeftElbow","LeftUpperArm","LeftLowerArm"},
{"LeftWrist","LeftLowerArm","LeftHand"},
{"RightShoulder","UpperTorso","RightUpperArm"},{"RightElbow","RightUpperArm","RightLowerArm"},
{"RightWrist","RightLowerArm","RightHand"},
{"LeftHip","LowerTorso","LeftUpperLeg"},{"LeftKnee","LeftUpperLeg","LeftLowerLeg"},
{"LeftAnkle","LeftLowerLeg","LeftFoot"},
{"RightHip","LowerTorso","RightUpperLeg"},{"RightKnee","RightUpperLeg","RightLowerLeg"},
{"RightAnkle","RightLowerLeg","RightFoot"},
}
local function _0x5587()
local _0x6C03 = _0x9350.Character
if not _0x6C03 then return end
local _0xFA7C = _0x6C03:FindFirstChildOfClass("Humanoid")
if not _0xFA7C or _0xFA7C.RigType ~= Enum.HumanoidRigType.R15 or _0xFA7C.Health <= 0 then return end
for _0xEE2A, _0xA354 in ipairs(_0xBA57) do
local _0x0CE5, _0x9A9D = _0x6C03:FindFirstChild(_0xA354[2]), _0x6C03:FindFirstChild(_0xA354[3])
if _0x0CE5 and _0x9A9D then
local _0x1192 = false
for _0xEE2A, _0x7F59 in ipairs(_0x9A9D:GetChildren()) do
if _0x7F59:IsA("Motor6D") and _0x7F59.Name == _0xA354[1] then _0x1192 = true break end
end
if not _0x1192 then
local _0x8AEE = _0x0CE5:FindFirstChild(_0xA354[1] .."RigAttachment")
local _0x8F46 = _0x9A9D:FindFirstChild(_0xA354[1] .."RigAttachment")
if _0x8AEE and _0x8F46 then
for _0xEE2A, _0x7F59 in ipairs(_0x9A9D:GetChildren()) do
if _0x7F59:IsA("AnimationConstraint") and _0x7F59.Name == _0xA354[1] then
pcall(function() _0x7F59.Enabled = false end)
end
end
pcall(function()
local _0x10A1 = Instance.new("Motor6D")
_0x10A1.Name, _0x10A1.Part0, _0x10A1.Part1, _0x10A1.C0, _0x10A1.C1 = _0xA354[1], _0x0CE5, _0x9A9D, _0x8AEE.CFrame, _0x8F46.CFrame
_0x10A1.Parent = _0x9A9D
end)
end
end
end
end
end
_G._xenFixRig = function()
if _0xEFD5 then return false end
_0xEFD5 = true
local _0xC3B6 = pcall(_0x5587)
_0xEFD5 = false
return _0xC3B6
end
end
local function _0x8342()
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 or _0xEBE0.Health <= 0 then return false end
hip = _0xEBE0.HipHeight
oldRoot = _0x9A9D:FindFirstChild("HumanoidRootPart")
if not oldRoot or not oldRoot.Parent then return false end
for _0xEE2A, _0xB5EF in pairs(oldRoot:GetChildren()) do
if _0xB5EF:IsA("Attachment") and (_0xB5EF.Name:find("Beam") or _0xB5EF.Name:find("Attach")) then _0xB5EF:Destroy() end
end
for _0xEE2A, _0xB5EF in pairs(oldRoot:GetChildren()) do
if _0xB5EF:IsA("Beam") then _0xB5EF:Destroy() end
end
local _0x9F98 = Instance.new("Model"); _0x9F98.Parent = game
_0x9A9D.Parent = _0x9F98
cloneRoot = oldRoot:Clone(); cloneRoot.Parent = _0x9A9D
oldRoot.Parent = workspace.CurrentCamera
cloneRoot.CFrame = oldRoot.CFrame; _0x9A9D.PrimaryPart = cloneRoot
_0x9A9D.Parent = workspace
for _0xEE2A, _0x4210 in pairs(_0x9A9D:GetDescendants()) do
if _0x4210:IsA("Weld") or _0x4210:IsA("Motor6D") then
if _0x4210.Part0 == oldRoot then _0x4210.Part0 = cloneRoot end
if _0x4210.Part1 == oldRoot then _0x4210.Part1 = cloneRoot end
end
end
_0x9F98:Destroy()
task.defer(function() if _G._xenFixRig then _G._xenFixRig() end end)
return true
end
local function _0x50F7()
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if not oldRoot or not oldRoot:IsDescendantOf(workspace) or not _0xEBE0 or _0xEBE0.Health <= 0 then return end
local _0x9F98 = Instance.new("Model"); _0x9F98.Parent = game
_0x9A9D.Parent = _0x9F98
oldRoot.Parent = _0x9A9D; _0x9A9D.PrimaryPart = oldRoot
_0x9A9D.Parent = workspace; oldRoot.CanCollide = true
for _0xEE2A, _0x4210 in pairs(_0x9A9D:GetDescendants()) do
if _0x4210:IsA("Weld") or _0x4210:IsA("Motor6D") then
if _0x4210.Part0 == cloneRoot then _0x4210.Part0 = oldRoot end
if _0x4210.Part1 == cloneRoot then _0x4210.Part1 = oldRoot end
end
end
_0x9F98:Destroy()
if cloneRoot then
local _0x0CE5 = cloneRoot.CFrame
cloneRoot:Destroy(); cloneRoot = nil
oldRoot.CFrame = _0x0CE5
end
oldRoot = nil
if hip then _0xEBE0.HipHeight = hip end
task.defer(function() if _G._xenFixRig then _G._xenFixRig() end end)
clearAllGhosts()
end
local function _0xEBF6()
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 or _0xEBE0.Health <= 0 then return end
local _0x8A5C = Instance.new("Animation")
_0x8A5C.AnimationId ="http://www.roblox.com/asset/?id=18537363391"local _0xE636 = _0xEBE0:FindFirstChildOfClass("Animator") or Instance.new("Animator", _0xEBE0)
local _0xFB71 = _0xE636:LoadAnimation(_0x8A5C)
_0xFB71.Priority = Enum.AnimationPriority.Action4
_0xFB71:Play(0, 1, 0); _0x8A5C:Destroy()
_0x3C65[#_0x3C65 + 1] = _0xFB71
_0xFB71.Stopped:Connect(function() if animPlaying then _0xEBF6() end end)
task.defer(function()
_0xFB71.TimePosition = 0.7
task.delay(0.3, function() pcall(function() _0xFB71:AdjustSpeed(math.huge) end) end)
end)
end
local _0x1D3F = 0
local function _0x0469()
clearAllGhosts()
if not animPlaying then return end
animPlaying = false; _G.invisibleStealEnabled = false
for _0xEE2A, _0xFDFA in pairs(_0x3C65) do pcall(function() _0xFDFA:Stop(0) end) end
_0x3C65 = {}
if _0x7156 then _0x7156:Disconnect(); _0x7156 = nil end
for _0xEE2A, _0xB5EF in ipairs(folderConns) do pcall(function() _0xB5EF:Disconnect() end) end
folderConns = {}
_0x50F7(); clearAllGhosts()
local _0xEBE0 = _0x9350.Character and _0x9350.Character:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then
pcall(function()
local _0xE636 = _0xEBE0:FindFirstChildOfClass("Animator")
if _0xE636 then
for _0xEE2A, _0xFDFA in ipairs(_0xE636:GetPlayingAnimationTracks()) do
if _0xFDFA.Priority == Enum.AnimationPriority.Action4
or _0xFDFA.Priority == Enum.AnimationPriority.Action3 then _0xFDFA:Stop(0) end
end
end
_0xEBE0:ChangeState(Enum.HumanoidStateType.GettingUp)
task.defer(function()
if _0xEBE0 and _0xEBE0.Parent then _0xEBE0:ChangeState(Enum.HumanoidStateType.Running) end
end)
end)
end
if _G.WS and _G.WS.enabled and _G.MonsterWSEnabled then _G.setWalkSpeedEnabled(false) end
_0x1D3F = tick()
if _0xBF59 then _0xBF59() end
end
local function _0x4A49()
if animPlaying then return end
local _0x9A9D = _0x9350.Character
if not _0x9A9D or not _0x9A9D:FindFirstChildOfClass("Humanoid") then return end
animPlaying = true; _G.invisibleStealEnabled = true
_0x3C65 = {}; _0xA053()
if not _0x8342() then
animPlaying = false; _G.invisibleStealEnabled = false
if _0xBF59 then _0xBF59() end
return
end
task.wait(0.05); _0xEBF6()
task.delay(1, function()
if _G.invisibleStealEnabled and _G.MonsterWSEnabled and not (_G.WS and _G.WS.enabled) then
if _G.setWalkSpeedEnabled then _G.setWalkSpeedEnabled(false) end
task.wait(0.02)
if _G.setWalkSpeedEnabled then _G.setWalkSpeedEnabled(true) end
end
end)
local _0x6490, _0x1002 = nil, 5
_0x7156 = _0x307D.RenderStepped:Connect(function()
local _0x9E31 = _0x9350.Character
local _0xEBE0 = _0x9E31 and _0x9E31:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 or _0xEBE0.Health <= 0 or not oldRoot then return end
local _0xFBF2 = _0x9E31.PrimaryPart or _0x9E31:FindFirstChild("HumanoidRootPart")
if not _0xFBF2 then return end
if _0x1002 > 0 then
_0x1002 = _0x1002 - 30; _0x6490 = nil
elseif _0x6490 and ghostEnabled then
local _0x277B = oldRoot.Position
if (_0x277B - _0x6490).Magnitude > 6
and not _G.RecoveryInProgress and _0x9350:GetAttribute("Stealing") then
_0x6490 = nil
createServerGhost(_0x277B)
if _G.AutoRecoverLagback and not _0xE0FD.InvisManualStandUp and _G._forceInvisToggle then
_G.RecoveryInProgress = true
task.spawn(function()
pcall(_G._forceInvisToggle); task.wait(0.6)
if _0x9350:GetAttribute("Stealing") then pcall(_G._forceInvisToggle) end
_G.RecoveryInProgress = false
end)
end
end
end
if cloneRoot then cloneRoot.CanCollide = true end
if oldRoot and oldRoot.Parent then
for _0xEE2A, _0xB5EF in pairs(oldRoot:GetChildren()) do
if _0xB5EF:IsA("Attachment") or _0xB5EF:IsA("Beam") then _0xB5EF:Destroy() end
end
local _0xA230 = (tonumber(_G.SinkSliderValue) or 8) * 0.5oldRoot.CFrame = _0xFBF2.CFrame + Vector3.new(0, _0xA230, 0)
oldRoot.AssemblyLinearVelocity = _0xFBF2.AssemblyLinearVelocity
oldRoot.CanCollide = false
_0x6490 = oldRoot.Position
end
end)
if _0xBF59 then _0xBF59() end
end
_G.toggleInvisibleSteal = function()
if _G.ElysiumInvisToggle then return _G.ElysiumInvisToggle() end
if (tick() - _0x1D3F) < 0.3 then return end
if animPlaying then _0x0469() else _0x4A49() end
end
_G._forceInvisToggle = function()
if _G.ElysiumInvisToggle then return _G.ElysiumInvisToggle() end
if animPlaying then _0x0469() else _0x4A49() end
end
local function _0x8155()
local _0x9E31 = _0x9350.Character
local _0x4BF4 = _0x9E31 and _0x9E31:FindFirstChildOfClass("Humanoid")
if _0x4BF4 then
_0x4BF4.Died:Connect(function()
clearErrorOrb(); clearAllGhosts(); lagbackCallCount = 1
end)
end
end
_0x8155()
_0x9350.CharacterAdded:Connect(function(newChar)
task.wait(0.2)
clearErrorOrb(); clearAllGhosts(); lagbackCallCount = 1
pcall(function()
for _0xEE2A, _0xB5EF in pairs(workspace.CurrentCamera:GetChildren()) do
if _0xB5EF:IsA("BasePart") and _0xB5EF.Name =="HumanoidRootPart"then _0xB5EF:Destroy() end
end
end)
if oldRoot then pcall(function() oldRoot:Destroy() end); oldRoot = nil end
if cloneRoot then pcall(function() cloneRoot:Destroy() end); cloneRoot = nil end
animPlaying = false; _G.invisibleStealEnabled = false
if _0x7156 then _0x7156:Disconnect(); _0x7156 = nil end
_0x8155()
if _0xBF59 then _0xBF59() end
task.wait(0.2)
local _0x2F74 = workspace.CurrentCamera
local _0x4BF4 = newChar and newChar:FindFirstChildOfClass("Humanoid")
if _0x2F74 and _0x4BF4 then _0x2F74.CameraSubject = _0x4BF4; _0x2F74.CameraType = Enum.CameraType.Custom end
end)
task.spawn(function()
local _0xDAEE, _0xD65F = false, false
task.wait(1)
while task.wait(0.15) do
if not _G.AutoInvisDuringSteal then
_0xDAEE = false; _0xD65F = false
else
local _0xBC5C = _0x9350:GetAttribute("Stealing")
if _0xBC5C and not _0xDAEE and not _G.invisibleStealEnabled then
task.spawn(function()
task.wait(0.5)
if _0x9350:GetAttribute("Stealing") and not _G.invisibleStealEnabled then
pcall(_G._forceInvisToggle); _0xD65F = true
end
end)
end
if not _0xBC5C and _0xD65F and _G.invisibleStealEnabled then
task.wait(0.3)
if not _0x9350:GetAttribute("Stealing") then
pcall(_G._forceInvisToggle); _0xD65F = false
end
end
_0xDAEE = _0xBC5C
end
end
end)
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("InvisStealUI")
if _0x388C then _0x388C:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name ="InvisStealUI"; _0xCAAA.ResetOnSpawn = false; _0xCAAA.DisplayOrder = 131
if _G.ElysiumInvisToggle then _0xCAAA.Enabled = false endpcall(function() _0xCAAA.Parent = _0x1E5D end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0x0B32 end
local _0xF333, _0xDEEB = _0x5F39.panel({
_0x4130 ="Panel", _0xE70F ="MONSTER INVIS", _0x6926 = 206, _0x4BF4 = 36 + 312 + 8,
_0xB5EF = tonumber(_G.InvisPanelX) or 14, _0x995A = tonumber(_G.InvisPanelY) or 400,
_0xCF75 = _0xCAAA,
onDrop = function(fr)
_G.InvisPanelX = fr.AbsolutePosition.X
_G.InvisPanelY = fr.AbsolutePosition.Y
_0xED27()
end,
})
local _0x9F94 = {}
local function _0xCAAC(_0x995A, _0xDA7B, get, _0x9162)
local _0xCCD6, _0x6388
local function _0x92DF()
local _0x035A = get()
_0xCCD6.Text = _0xDA7B .. (_0x035A and": ON"or": OFF")
_0x6388(_0x035A)
end
_0xCCD6, _0x6388 = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = _0x995A, onClick = function() _0x9162(); _0x92DF(); _0xED27() end })
_0x92DF(); _0x9F94[#_0x9F94 + 1] = _0x92DF
end
local function _0x3113(_0x995A, _0xDA7B, _0x8E8D, _0xC2E4, _0x6CEC, get, _0x9162)
local _0xEE2A, _0xDE41 = _0x5F39.slider({ _0xCF75 = _0xDEEB, _0x995A = _0x995A, _0xDA7B = _0xDA7B, _0x8E8D = _0x8E8D, _0xC2E4 = _0xC2E4, _0x6CEC = _0x6CEC,
get = get, _0x9162 = _0x9162,
onChange = function(_0x4210, final) if final then _0xED27() end end })
return _0xDE41
end
_0xCAAC(0,"INVIS", function() return (_G.ElysiumInvisIsEnabled and _G.ElysiumInvisIsEnabled()) or animPlaying end,
function() if _G.ElysiumInvisToggle then _G.ElysiumInvisToggle() else _G.toggleInvisibleSteal() end end)
local _0x3718 = _0x3113(210,"WalkSpeed", 15, 29, 1,
function()
_G.MonsterWSEnabled = not (_G.WS and _G.WS.enabled)
_G.setWalkSpeedEnabled(_G.MonsterWSEnabled)
end)
_0xCAAC(60,"AUTO INVIS", function() return _G.AutoInvisDuringSteal end,
function() _G.AutoInvisDuringSteal = not _G.AutoInvisDuringSteal end)
_0xCAAC(90,"AUTO RECOVER", function() return _G.AutoRecoverLagback end,
function() _G.AutoRecoverLagback = not _G.AutoRecoverLagback end)
_0xBF59 = function() for _0xEE2A, _0x0FD3 in ipairs(_0x9F94) do pcall(_0x0FD3) end end
local _0x879B, _0xF8C5
local _0x5FAF = _0x3113(122,"Rotation", 0, 360, 5,
function() return _G.InvisStealAngle end,
function(_0x4210) _G.InvisStealAngle = _0x4210; if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.InvisStealAngle = _0x4210 end; if _G.ElysiumInvisDepthSync then pcall(_G.ElysiumInvisDepthSync) end; if _0x879B then _0x879B() end end)
_0x3113(166,"Depth", 0, 100, 0.1, function() return _G.SinkSliderValue end, function(_0x4210) _G.SinkSliderValue = _0x4210; if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.SinkSliderValue = _0x4210 end; if _G.ElysiumInvisDepthSync then pcall(_G.ElysiumInvisDepthSync) end end)
local _0x3718 = _0x3113(210,"WalkSpeed", 15, 29, 1,
function() return _G.MonsterWSValue end,
function(_0x4210) _G.setWalkSpeedValue(_0x4210); if _0xF8C5 then _0xF8C5() end end)
do
local _0x200A, _0x9FEF
_0x879B = function()
local _0x8A5C = tonumber(_G.InvisStealAngle) or 180
if _0x200A then
local _0x035A = math.abs(_0x8A5C - 180) < 0.5
_0x200A.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x200A.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
if _0x9FEF then
local _0x035A = math.abs(_0x8A5C - 220) < 0.5
_0x9FEF.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x9FEF.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
end
local function _0x0E5C(_0xB5EF, deg, _0xDA7B)
return _0x5F39.smallButton({ _0xCF75 = _0xDEEB, _0xB5EF = _0xB5EF, _0x995A = 256, _0x6926 = 91, _0x4BF4 = 24, text = _0xDA7B, textSize = 11,
onClick = function()
_G.InvisStealAngle = deg
if _0x5FAF then _0x5FAF() end
_0x879B(); _0xED27()
end })
end
_0x200A = _0x0E5C(8, 180,"180\u{00B0}")
_0x9FEF = _0x0E5C(107, 220,"220\u{00B0}")
_0x879B(); _0x9F94[#_0x9F94 + 1] = _0x879B
end
do
local _0x45E5, _0xCC66
_0xF8C5 = function()
local _0x6926 = tonumber(_G.MonsterWSValue) or 20
if _0x45E5 then
local _0x035A = math.abs(_0x6926 - 20) < 0.5
_0x45E5.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x45E5.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
if _0xCC66 then
local _0x035A = math.abs(_0x6926 - 27) < 0.5
_0xCC66.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0xCC66.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
end
local function _0xE5A4(_0xB5EF, _0x69E7, _0xDA7B)
return _0x5F39.smallButton({ _0xCF75 = _0xDEEB, _0xB5EF = _0xB5EF, _0x995A = 286, _0x6926 = 91, _0x4BF4 = 24, text = _0xDA7B, textSize = 11,
onClick = function()
_G.setWalkSpeedValue(_0x69E7)
if _0x3718 then _0x3718() end
_0xF8C5(); _0xED27()
end })
end
_0x45E5 = _0xE5A4(8, 20,"20")
_0xCC66 = _0xE5A4(107, 27,"27")
_0xF8C5(); _0x9F94[#_0x9F94 + 1] = _0xF8C5
end
if _G.MonsterWSEnabled then
task.defer(function() _G.setWalkSpeedEnabled(true) end)
else
_0xBF59()
end
end)
_0xC2E9(function()
task.wait(4)
local _0xA4DE, _0xEC7D = pcall(function()
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
if type(_G.setXRay) =="function"then
_0x4440("[XRAY] un autre X-Ray est deja actif -> celui-ci ne s applique pas (anti-cumul)")
return
end
_G.XRayEnabled = true
if _G.XRayAlpha == nil then
local _0xC47B
pcall(function()
if _G.HubCfg then _0xC47B = tonumber(_G.HubCfg.get("carpet").xrayAlpha) end
end)
_G.XRayAlpha = math.clamp(_0xC47B or 0.60, 0, 1)
end
local _0xD101 = setmetatable({}, { __mode ="k"})
local _0xA34A = {}
local _0x185B = 0
local function _0xBF04(instance, _0xB321, _0xF8A6)
if not instance then return end
if _0xF8A6 and _0xF8A6 ~= _0x185B then return end
local function _0x1129(obj)
local _0xDA75 = _G.__laser
if _0xDA75 and _0xDA75.IsLaserObject and _0xDA75.IsLaserObject(obj) then
local _0x6C5D = _0xDA75.GetPlotFromObject and _0xDA75.GetPlotFromObject(obj)
if _0x6C5D and _0xDA75.IsPlotBaseOpen and _0xDA75.IsPlotBaseOpen(_0x6C5D) then
if _0xDA75.SaveLaserOriginal then _0xDA75.SaveLaserOriginal(obj) end
if _0xDA75.HideLaserObject then _0xDA75.HideLaserObject(obj) end
end
return
end
if obj:IsA("BasePart") then
if _0xD101[obj] == nil then
if obj.Transparency == _0xB321 then _0xD101[obj] = 0
else _0xD101[obj] = obj.Transparency end
end
local _0x68B9 = _0xD101[obj]
if _0x68B9 < 1 then
local _0x1F95 = _0x68B9 + (1 - _0x68B9) * _0xB321
if math.abs(obj.Transparency - _0x1F95) > 0.01 then obj.Transparency = _0x1F95 end
end
elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
if _0xD101[obj] == nil then
local _0xFDFA, _0xCCD6 = obj.TextTransparency, obj.BackgroundTransparency
if _0xFDFA == _0xB321 then _0xFDFA = 0 end
if _0xCCD6 == _0xB321 then _0xCCD6 = 0 end
_0xD101[obj] = { text = _0xFDFA, _0x3477 = _0xCCD6 }
end
local _0x68B9 = _0xD101[obj]
if _0x68B9.text < 1 then
local _0x2C9A = _0x68B9.text + (1 - _0x68B9.text) * _0xB321
if math.abs(obj.TextTransparency - _0x2C9A) > 0.01 then obj.TextTransparency = _0x2C9A end
end
if _0x68B9.bg < 1 then
local _0x7ECA = _0x68B9.bg + (1 - _0x68B9.bg) * _0xB321
if math.abs(obj.BackgroundTransparency - _0x7ECA) > 0.01 then obj.BackgroundTransparency = _0x7ECA end
end
elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
if _0xD101[obj] == nil then
if obj.BackgroundTransparency == _0xB321 then _0xD101[obj] = 0
else _0xD101[obj] = obj.BackgroundTransparency end
end
local _0x68B9 = _0xD101[obj]
if _0x68B9 < 1 then
local _0x1F95 = _0x68B9 + (1 - _0x68B9) * _0xB321
if math.abs(obj.BackgroundTransparency - _0x1F95) > 0.01 then obj.BackgroundTransparency = _0x1F95 end
end
elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
if _0xD101[obj] == nil then
local _0xF83B, _0xCCD6 = obj.ImageTransparency, obj.BackgroundTransparency
if _0xF83B == _0xB321 then _0xF83B = 0 end
if _0xCCD6 == _0xB321 then _0xCCD6 = 0 end
_0xD101[obj] = { _0x224F = _0xF83B, _0x3477 = _0xCCD6 }
end
local _0x68B9 = _0xD101[obj]
if _0x68B9.img < 1 then
local _0x3B08 = _0x68B9.img + (1 - _0x68B9.img) * _0xB321
if math.abs(obj.ImageTransparency - _0x3B08) > 0.01 then obj.ImageTransparency = _0x3B08 end
end
if _0x68B9.bg < 1 then
local _0x7ECA = _0x68B9.bg + (1 - _0x68B9.bg) * _0xB321
if math.abs(obj.BackgroundTransparency - _0x7ECA) > 0.01 then obj.BackgroundTransparency = _0x7ECA end
end
end
end
_0x1129(instance)
local _0xAEDA = instance:GetDescendants()
for _0xF83B, child in ipairs(_0xAEDA) do
_0x1129(child)
if _0xF83B % 300 == 0 then
task.wait()
if _0xF8A6 and _0xF8A6 ~= _0x185B then return end
end
end
end
local _0x3DB5 = {"Base","PlotSign","FriendPanel","Cash","Decorations","Skin","Unlock","Purchases"}
local function _0xAACB(_0xFBF2, _0xB321, _0xF8A6)
if not _0xFBF2 then return end
if _0xF8A6 ~= _0x185B then return end
_0xBF04(_0xFBF2, _0xB321, _0xF8A6)
if _0xF8A6 ~= _0x185B then return end
_0xA34A[#_0xA34A + 1] = _0xFBF2.DescendantAdded:Connect(function(obj)
if _0xF8A6 ~= _0x185B then return end
_0xBF04(obj, _0xB321, _0xF8A6)
end)
end
local function _0x78BC(_0x6C5D, _0xB321, _0xF8A6)
if not _0x6C5D then return end
if _0xF8A6 ~= _0x185B then return end
for _0xEE2A, fname in ipairs(_0x3DB5) do
if _0xF8A6 ~= _0x185B then return end
_0xAACB(_0x6C5D:FindFirstChild(fname), _0xB321, _0xF8A6)
end
if _0xF8A6 ~= _0x185B then return end
_0xA34A[#_0xA34A + 1] = _0x6C5D.ChildAdded:Connect(function(child)
if _0xF8A6 ~= _0x185B then return end
for _0xEE2A, fname in ipairs(_0x3DB5) do
if child.Name == fname then _0xAACB(child, _0xB321, _0xF8A6); break end
end
end)
local _0x08E2 = _0x6C5D:FindFirstChild("AnimalPodiums")
if _0x08E2 then
local function _0xD265(_0x4736)
for _0xEE2A, child in ipairs(_0x4736:GetChildren()) do
if child.Name =="Claim"then
_0xAACB(child, _0xB321, _0xF8A6)
elseif child.Name =="Base"then
_0xAACB(child:FindFirstChild("Decorations"), _0xB321, _0xF8A6)
elseif child:IsA("Model") and child.Name ~="Decorations"then
_0xAACB(child, _0xB321, _0xF8A6)
end
end
end
for _0xEE2A, _0x4736 in ipairs(_0x08E2:GetChildren()) do _0xD265(_0x4736) end
_0xA34A[#_0xA34A + 1] = _0x08E2.ChildAdded:Connect(function(_0x4736)
if _0xF8A6 ~= _0x185B then return end
task.wait(0.1)
if _0xF8A6 ~= _0x185B then return end
_0xD265(_0x4736)
end)
end
end
local function _0xCD21(_0xB321, _0xF8A6)
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return end
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
if _0xF8A6 ~= _0x185B then return end
_0x78BC(_0x6C5D, _0xB321, _0xF8A6)
end
_0xA34A[#_0xA34A + 1] = _0xD455.ChildAdded:Connect(function(_0x6C5D)
if _0xF8A6 ~= _0x185B then return end
task.wait(0.2)
_0x78BC(_0x6C5D, _0xB321, _0xF8A6)
end)
end
local function _0xC773(_0x4F13)
_G.XRayEnabled = _0x4F13
for _0xEE2A, _0x9A9D in ipairs(_0xA34A) do
if typeof(_0x9A9D) =="RBXScriptConnection"then _0x9A9D:Disconnect() end
end
_0xA34A = {}
_0x185B = _0x185B + 1
local _0xF8A6 = _0x185B
if _0x4F13 then
local _0xB321 = math.clamp(tonumber(_G.XRayAlpha) or 0.60, 0, 1)
task.spawn(function()
while _0xF8A6 == _0x185B and not workspace:FindFirstChild("Plots") do
task.wait()
end
if _0xF8A6 ~= _0x185B then return end
pcall(_0xCD21, _0xB321, _0xF8A6)
end)
else
local _0x7DED = _0xD101
_0xD101 = setmetatable({}, { __mode ="k"})
for obj, _0x68B9 in pairs(_0x7DED) do
pcall(function()
if obj:IsA("BasePart") then
obj.Transparency = _0x68B9
elseif obj:IsA("TextLabel") or obj:IsA("TextButton") then
obj.TextTransparency = _0x68B9.text
obj.BackgroundTransparency = _0x68B9.bg
elseif obj:IsA("Frame") or obj:IsA("ScrollingFrame") then
obj.BackgroundTransparency = _0x68B9
elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
obj.ImageTransparency = _0x68B9.img
obj.BackgroundTransparency = _0x68B9.bg
end
end)
end
local _0x08B0 = _G.OriginalTransparency
if type(_0x08B0) =="table"then
for _0x4913, _0xA55B in pairs(_0x08B0) do
if _0x4913 and _0x4913.Parent and typeof(_0xA55B) =="table"and _0xA55B.trans then
pcall(function() _0x4913.Transparency = _0xA55B.trans end)
end
end
end
local _0xDA75 = _G.__laser
if _0xDA75 and _0xDA75.RefreshAllPlotLasers then
pcall(_0xDA75.RefreshAllPlotLasers)
end
end
end
_G.setXRay = _0xC773
_G.toggleXRay = function() _0xC773(not _G.XRayEnabled) end
local _0x367C = false
_0x422E.PlayerAdded:Connect(function()
if not _G.XRayEnabled then return end
if _0x367C then return end
_0x367C = true
task.spawn(function()
task.wait(0.5)
_0x367C = false
if _G.XRayEnabled then pcall(_0xC773, true) end
end)
end)
task.spawn(function() _0xC773(true) end)
end)
if not _0xA4DE then
_0x4440("[XRAY] BLOC EN ERREUR: ".. tostring(_0xEC7D))
pcall(_0x5F39.notify,"X-RAY","ERREUR: ".. tostring(_0xEC7D), true)
end
end)
_0xC2E9(function()
task.wait(4)
local _0x9748, _0x18BF = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD50F = game:GetService("UserInputService")
local _0x9350 = _0x422E.LocalPlayer
_G.InfiniteJumpEnabled = true
local _0xBD15, _0x7156 = 0, nil
local function _0xD555(en)
_G.InfiniteJumpEnabled = en
if _0x7156 then _0x7156:Disconnect(); _0x7156 = nil end
if not en then return end
_0x7156 = _0x307D.Heartbeat:Connect(function()
if not _G.InfiniteJumpEnabled then return end
if not _0xD50F:IsKeyDown(Enum.KeyCode.Space) then return end
local _0xE265 = tick()
if _0xE265 - _0xBD15 < 0.1 then return end
local _0x9A9D = _0x9350.Character
if not _0x9A9D then return end
local _0x2157 = _0x9A9D:FindFirstChild("HumanoidRootPart")
local _0xEBE0 = _0x9A9D:FindFirstChildOfClass("Humanoid")
if not _0x2157 or not _0xEBE0 or _0xEBE0.Health <= 0 then return end
_0xBD15 = _0xE265
_0x2157.AssemblyLinearVelocity =
Vector3.new(_0x2157.AssemblyLinearVelocity.X, 70, _0x2157.AssemblyLinearVelocity.Z)
end)
end
_G.setInfiniteJump = _0xD555
_0xD555(true)
end)
if not _0x9748 then _0x4440("[INFJUMP] BLOC EN ERREUR: ".. tostring(_0x18BF)) end
end)
_0xC2E9(function()
local _0x90EE, _0x67BD = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xC673 = game:GetService("ReplicatedStorage")
local _0xF370 = workspace
local _0xFB13 = _0x422E.LocalPlayer
while not _0xFB13 do task.wait(); _0xFB13 = _0x422E.LocalPlayer end
local _0xE0FD = { AntiRagdoll = false }
local function _0x7E8E() end
local function _0x7CD8() end
do
local _0xDBBD = {}
local _0xD717, _0x136B, _0xC5EF, _0x912F
local _0x3A9E = Vector3.new(0, 0, 0)
local _0x29DD = 40
local _0x9DA2 = 25
local _0x3677 = 15
local function _0x0D81()
if not _0xD717 then return false end
local _0xEAFE = _0xD717:FindFirstChildWhichIsA("Tool")
if not _0xEAFE then return false end
local _0x2157 = _0xD717:FindFirstChild("HumanoidRootPart")
if _0x2157 then
for _0xEE2A, obj in ipairs(_0x2157:GetChildren()) do
if obj:IsA("BodyVelocity") or obj:IsA("BodyPosition") or obj:IsA("BodyGyro") then
return true
end
end
end
return false
end
local function _0x5AAF()
if not _0x136B then return false end
local _0x26C5 = _0x136B:GetState()
return _0x26C5 == Enum.HumanoidStateType.Physics
or _0x26C5 == Enum.HumanoidStateType.Ragdoll
or _0x26C5 == Enum.HumanoidStateType.FallingDown
or _0x26C5 == Enum.HumanoidStateType.GettingUp
end
local function _0x9D02()
pcall(function()
local _0x2EF5 = _0xFB13:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10)
require(_0x2EF5):GetControls():Enable()
end)
end
local function _0x990A()
if not _0xD717 then return end
local _0x41D0 = _0x0D81()
local function _0xC8EB(_0xCF75)
for _0xEE2A, obj in ipairs(_0xCF75:GetChildren()) do
if obj:IsA("BallSocketConstraint") or obj:IsA("NoCollisionConstraint") or obj:IsA("HingeConstraint")
or (obj:IsA("Attachment") and (obj.Name =="A"or obj.Name =="B")) then
obj:Destroy()
elseif obj:IsA("BodyVelocity") or obj:IsA("BodyPosition") or obj:IsA("BodyGyro") then
if not _0x41D0 then obj:Destroy() end
elseif obj:IsA("Motor6D") then
obj.Enabled = true
elseif obj:IsA("BasePart") then
for _0xEE2A, child in ipairs(obj:GetChildren()) do
if child:IsA("BallSocketConstraint") or child:IsA("NoCollisionConstraint") or child:IsA("HingeConstraint") or child:IsA("Motor6D") then
if child:IsA("Motor6D") then
child.Enabled = true
else
child:Destroy()
end
elseif child:IsA("Attachment") and (child.Name =="A"or child.Name =="B") then
child:Destroy()
end
end
end
end
end
pcall(function() _0xC8EB(_0xD717) end)
if _0x912F then
for _0xEE2A, _0xD409 in pairs(_0x912F:GetPlayingAnimationTracks()) do
local _0x4AAE = _0xD409.Animation and _0xD409.Animation.Name:lower() or""if _0x4AAE:find("rag") or _0x4AAE:find("fall") or _0x4AAE:find("hurt") or _0x4AAE:find("down") then
_0xD409:Stop(0)
end
end
end
end
local function _0xB089(_0x5354)
_0xD717 = _0x5354
_0x136B = _0x5354:WaitForChild("Humanoid", 10)
_0xC5EF = _0x5354:WaitForChild("HumanoidRootPart", 10)
_0x912F = _0x136B and _0x136B:WaitForChild("Animator", 10)
_0x3A9E = Vector3.new(0, 0, 0)
end
local function _0xC633()
for _0xEE2A, _0x9A9D in pairs(_0xDBBD) do
pcall(function() _0x9A9D:Disconnect() end)
end
_0xDBBD = {}
end
local function _0x0D83()
_0xC633()
if not _0x136B or not _0xC5EF then return end
table.insert(_0xDBBD, _0x136B.StateChanged:Connect(function()
if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and _0x5AAF() then
if not _0x0D81() then
_0x136B:ChangeState(Enum.HumanoidStateType.Running)
end
_0x990A()
pcall(function() _0xF370.CurrentCamera.CameraSubject = _0x136B end)
_0x9D02()
end
end))
pcall(function()
local _0x37D4
if _G.MonsterGetRemote then
_0x37D4 = _G.MonsterGetRemote("RemoteEvent","CombatService/ApplyImpulse")
end
if not _0x37D4 then
local _0x8248 = _0xC673:FindFirstChild("Packages")
local _0xC0EF = _0x8248 and _0x8248:FindFirstChild("Net")
_0x37D4 = _0xC0EF and _0xC0EF:FindFirstChild("RE/CombatService/ApplyImpulse")
end
if _0x37D4 then
table.insert(_0xDBBD, _0x37D4.OnClientEvent:Connect(function()
if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and _0x5AAF() then
_0xC5EF.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
end
end))
end
end)
table.insert(_0xDBBD, _0xD717.DescendantAdded:Connect(function()
if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and _0x5AAF() then
_0x990A()
end
end))
table.insert(_0xDBBD, _0x307D.Heartbeat:Connect(function()
if (_G.AntiRagdollEnabled or _G.antiKnockbackEnabled) and _0x5AAF() then
if _G.MonsterStealHold then return end
if _0xC5EF.AssemblyLinearVelocity.Magnitude > 60 then
_0x3A9E = _0xC5EF.AssemblyLinearVelocity
return
end
_0x990A()
local _0x2D30 = _0xC5EF.AssemblyLinearVelocity
if (_0x2D30 - _0x3A9E).Magnitude > _0x29DD
and _0x2D30.Magnitude > _0x9DA2 then
_0xC5EF.AssemblyLinearVelocity = _0x2D30.Unit * math.min(_0x2D30.Magnitude, _0x3677)
end
_0x3A9E = _0x2D30
end
end))
_0x9D02()
_0x990A()
end
local function _0xFD62()
_G.AntiRagdollEnabled = true
_G.antiKnockbackEnabled = true
_0xE0FD.AntiRagdoll = true; _0x7E8E("Anti Ragdoll", true); _0x7CD8()
if _0xFB13.Character then
_0xB089(_0xFB13.Character)
_0x0D83()
end
end
local function _0xE76B()
_G.AntiRagdollEnabled = false
_G.antiKnockbackEnabled = false
_0xE0FD.AntiRagdoll = false; _0x7E8E("Anti Ragdoll", false); _0x7CD8()
_0xC633()
end
_G.toggleAntiRagdoll = function(_0x4F13)
if _0x4F13 then _0xFD62() else _0xE76B() end
end
_G.enableAntiKnockback = function() _0xFD62() end
_G.disableAntiKnockback = function() _0xE76B() end
_0xFB13.CharacterAdded:Connect(function(_0x5354)
_0xC633()
_0xD717 = nil; _0x136B = nil; _0xC5EF = nil; _0x912F = nil
local _0xFC04 = _0x5354:WaitForChild("Humanoid", 10)
local _0x082A = _0x5354:WaitForChild("HumanoidRootPart", 10)
if not _0xFC04 or not _0x082A then return end
task.wait(0.2)
_0xB089(_0x5354)
if _G.AntiRagdollEnabled or _G.antiKnockbackEnabled then
_0x0D83()
end
end)
if _0xFB13.Character then
_0xB089(_0xFB13.Character)
if _G.AntiRagdollEnabled or _G.antiKnockbackEnabled then
_0x0D83()
end
end
end
if _G.toggleAntiRagdoll then _G.toggleAntiRagdoll(true) end
end)
if not _0x90EE then _0x4440("[ANTIRAGDOLL] BLOC EN ERREUR: ".. tostring(_0x67BD)) end
end)
_0xC2E9(function()
local _0x422E = game:GetService("Players")
local _0x914D = _0x422E.LocalPlayer
if not _0x914D then return end
local _0x8E29 ="PlayerNoCollision"local function _0x0200(_0x5354)
local _0x2157 = _0x5354:FindFirstChild("HumanoidRootPart") or _0x5354:WaitForChild("HumanoidRootPart", 10)
if not _0x2157 then return end
local function _0x903B(_0x4913)
if _0x4913:IsA("BasePart") and _0x4913.Name ~="__HITBOX"then
pcall(function() _0x4913.CollisionGroup = _0x8E29 end)
end
end
for _0xEE2A, _0x4913 in ipairs(_0x5354:GetDescendants()) do _0x903B(_0x4913) end
_0x5354.DescendantAdded:Connect(_0x903B)
end
if _0x914D.Character then task.spawn(_0x0200, _0x914D.Character) end
_0x914D.CharacterAdded:Connect(_0x0200)
end)
_0xC2E9(function()
local _0x8DB0 = true
local _0x44DE = 0
Player.CharacterAdded:Connect(function(_0x5354)
local _0xEBE0 = _0x5354:WaitForChild("Humanoid", 5)
if not _0xEBE0 then return end
_0x44DE = tick() + 1.5
end)
local function _0x8EA4(_0x5354)
for _0xEE2A, _0x60B9 in ipairs({ Player, _0x5354 }) do
if _0x60B9 then
if _0x60B9:GetAttribute("BlockTools") ~= nil and _0x60B9:GetAttribute("BlockTools") ~= false then
_0x60B9:SetAttribute("BlockTools", false)
end
if _0x60B9:GetAttribute("Web") ~= nil and _0x60B9:GetAttribute("Web") ~= false then
_0x60B9:SetAttribute("Web", false)
end
end
end
if _0x5354 and _0x5354:GetAttribute("BackpackReady") == false then
_0x5354:SetAttribute("BackpackReady", true)
end
end
local function _0xF7C9()
for _0xEE2A, obj in ipairs(_0xF370:GetChildren()) do
if obj.Name =="GummyBear"then
pcall(function() obj:Destroy() end)
end
end
end
_0xF370.ChildAdded:Connect(function(child)
if _0x8DB0 and child.Name =="GummyBear"then
pcall(function() child:Destroy() end)
end
end)
task.spawn(function()
while task.wait(0.1) do
if not _0x8DB0 then continue end
local _0x5354 = Player.Character
if not _0x5354 then continue end
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
local _0x2157 = _0x5354:FindFirstChild("HumanoidRootPart")
if not _0xEBE0 or not _0x2157 then continue end
if tick() >= _0x44DE then
_0x8EA4(_0x5354)
end
end
end)
_0xF7C9()
_G.AntiGummy = {
_0x9162 = function(_0x035A)
_0x8DB0 = _0x035A and true or false
if _0x8DB0 then _0xF7C9() end
end,
}
end)
if not okAG then _0x4440("[ANTI-GUMMY] BLOC EN ERREUR: ".. tostring(errAG)) end
_0xD0F9(function()
_G.CleanErrorGUIs = true
local _0xF83D
if cloneref then
pcall(function() _0xF83D = cloneref(game:GetService("GuiService")) end)
end
_0xF83D = _0xF83D or game:GetService("GuiService")
task.spawn(function()
while true do
if _G.CleanErrorGUIs then pcall(function() _0xF83D:ClearError() end) end
task.wait(1)
end
end)
end)
_0xC2E9(function()
local _0x0255, _0x2521 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD50F = game:GetService("UserInputService")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
local _0xBF0C = {
["Flying Carpet"] = true, ["Carpet"] = true, ["Cloud"] = true,
["Witch's Broom"] = true, ["Cupid's Wings"] = true, ["Santa's Sleigh"] = true,
["Magic Carpet"] = true, ["Waverider"] = true,
}
local _0xBBED, _0x2C2F, _0x4205 = false, nil, nil
local _0xBF59
local function _0xCDD5()
local _0xFDFA = _G.MonsterCarpetTool
if type(_0xFDFA) =="string"and _0xFDFA ~=""then return _0xFDFA end
return"Flying Carpet"end
local function _0x2817(_0xEAFE)
if not _0xEAFE or not _0xEAFE:IsA("Tool") then return false end
if _0xBF0C[_0xEAFE.Name] then return true end
return _0xEAFE.Name == _0xCDD5()
end
local function _0x9ADF(_0x5354)
if not _0x5354 then return nil end
return _0x5354:FindFirstChildWhichIsA("Tool")
end
local function _0x5BCF(_0x9A9D, _0xEBE0)
if not _0x9A9D or not _0xEBE0 then return nil end
local _0x4406 = _0x9350:FindFirstChild("Backpack")
local _0x1794 = _0xCDD5()
if _0x9A9D:FindFirstChild(_0x1794) then return _0x1794 end
local _0x7ECA = _0x4406 and _0x4406:FindFirstChild(_0x1794)
if _0x7ECA then pcall(function() _0xEBE0:EquipTool(_0x7ECA) end); return _0x1794 end
for _0x4130 in pairs(_0xBF0C) do
if _0x9A9D:FindFirstChild(_0x4130) then return _0x4130 end
local _0xFDFA = _0x4406 and _0x4406:FindFirstChild(_0x4130)
if _0xFDFA then pcall(function() _0xEBE0:EquipTool(_0xFDFA) end); return _0x4130 end
end
return nil
end
local function _0xBB9B()
if _G._isTpMoving then return true end
if _G.MonsterStealHold then return true end
if _0x9350:GetAttribute("Stealing") then return true end
return false
end
_G.isCarpetSpeedBlocked = _0xBB9B
local _0x9319
_0x9319 = function(en)
if en and _0xBB9B() then return end
_0xBBED = en
_G.MonsterCarpetSpeedEnabled = _0xBBED
local _0xD4E6 = _G.HubCfg and _G.HubCfg.get("carpet")
if _0xD4E6 then _0xD4E6.enabled = _0xBBED; pcall(_G.HubCfg.save) end
if _0xBF59 then _0xBF59() end
if _0x2C2F then _0x2C2F:Disconnect(); _0x2C2F = nil end
if not en then return end
local _0x9A9D = _0x9350.Character
local _0xEBE0 = _0x9A9D and _0x9A9D:FindFirstChildOfClass("Humanoid")
if _0x9A9D and _0xEBE0 then _0x5BCF(_0x9A9D, _0xEBE0) end
_0x2C2F = _0x307D.Heartbeat:Connect(function()
local _0x9E31 = _0x9350.Character
if not _0x9E31 then return end
local _0x2157 = _0x9E31:FindFirstChild("HumanoidRootPart")
if _0xBB9B() then
if _0x2157 then
_0x2157.AssemblyLinearVelocity = Vector3.new(0, _0x2157.AssemblyLinearVelocity.Y, 0)
end
return
end
local _0xE0E8 = _0x9E31:FindFirstChildOfClass("Humanoid")
if not _0xE0E8 or not _0x2157 then return end
local _0xFEA3 = _0x9ADF(_0x9E31)
if _0xFEA3 and not _0x2817(_0xFEA3) then
_0x2157.AssemblyLinearVelocity = Vector3.new(0, _0x2157.AssemblyLinearVelocity.Y, 0)
_0x9319(false)
return
end
if _0xFEA3 and _0x2817(_0xFEA3) then
local _0xE566 = _0xE0E8.MoveDirection
local _0x5B56 = _0x2157.AssemblyLinearVelocity.Yif _0x5B56 < -65 then _0x5B56 = -65 end
if _0xE566.Magnitude > 0 thenlocal _0x90A2 = 65local _0x7CCC = 130local _0xE6F9 = _0x90A2if _0xD50F:IsKeyDown(Enum.KeyCode.LeftShift) then
_0xE6F9 = _0x7CCC
endlocal _0xE671 = _0x2157.CFrame.RightVector
local _0x9D29 = math.sin(tick() * 15) * 15
local _0x57A7 = _0x2157.CFrame.LookVector
local _0x9DC4 = (_0x57A7 * _0xE6F9) + (_0xE671 * _0x9D29)
_0x2157.AssemblyLinearVelocity = Vector3.new(_0x9DC4.X, _0x5B56, _0x9DC4.Z)
else
_0x2157.AssemblyLinearVelocity = Vector3.new(0, _0x5B56, 0)
end
end
end)
end
_G.setCarpetSpeed = _0x9319
_G.toggleCarpetSpeed = function() _0x9319(not _0xBBED) end
local function _0x149A(_0x5354)
if not _0xBBED or not _0x5354 then return end
local _0xFEA3 = _0x9ADF(_0x5354)
if _0xFEA3 and not _0x2817(_0xFEA3) then
local _0x2157 = _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then _0x2157.AssemblyLinearVelocity = Vector3.new(0, _0x2157.AssemblyLinearVelocity.Y, 0) end
_0x9319(false)
end
end
local function _0x83EE(_0x5354)
if _0x4205 then pcall(function() _0x4205:Disconnect() end); _0x4205 = nil end
if not _0x5354 then return end
_0x4205 = _0x5354.ChildAdded:Connect(function(child)
if child:IsA("Tool") then
task.defer(function() _0x149A(_0x5354) end)
end
end)
end
_0x9350.CharacterAdded:Connect(function(_0x5354)
_0x83EE(_0x5354)
if _0xBBED then
task.defer(function()
local _0xEBE0 = _0x5354:WaitForChild("Humanoid", 10)
if _0xEBE0 and _0xBBED then _0x5BCF(_0x5354, _0xEBE0) end
end)
end
end)
if _0x9350.Character then _0x83EE(_0x9350.Character) end
local function _0x89CA()
if floatConn then floatConn:Disconnect(); floatConn = nil end
if floatPart then pcall(function() floatPart:Destroy() end); floatPart = nil end
end
local function _0x441E()
_0x89CA()
local _0x9A9D = _0x9350.Character
local _0x2157 = _0x9A9D and _0x9A9D:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return end
local _0x0CE5 = Instance.new("Part")
_0x0CE5.Size = Vector3.new(7, 1, 7)
_0x0CE5.Anchored = true; _0x0CE5.CanCollide = true
_0x0CE5.CanTouch = false; _0x0CE5.CanQuery = false
_0x0CE5.Transparency = 1; _0x0CE5.CastShadow = false
_0x0CE5.CFrame = CFrame.new(_0x2157.Position - Vector3.new(0, 3.35, 0))
_0x0CE5.Parent = workspace
floatPart = _0x0CE5
floatConn = _0x307D.Heartbeat:Connect(function()
if not floatOn then return end
local _0x9E31 = _0x9350.Character
local _0x4BF4 = _0x9E31 and _0x9E31:FindFirstChild("HumanoidRootPart")
if _0x4BF4 and floatPart then
floatPart.CFrame = CFrame.new(_0x4BF4.Position - Vector3.new(0, 3.35, 0))
end
end)
end
local function _0x772F(_0x035A)
if _0x035A and _0x9350:GetAttribute("Stealing") then
if _0xBF59 then _0xBF59() end
return
end
floatOn = _0x035A
_G.MonsterFloatEnabled = floatOn
if _G.HubCfg then
local _0x9F85 = _G.HubCfg.get("carpet")
_0x9F85.floatEnabled = floatOn
pcall(_G.HubCfg.save)
end
if _0x035A then _0x441E() else _0x89CA() end
if _0xBF59 then _0xBF59() end
end
_G.setFloat = _0x772F
_G.toggleFloat = function() _0x772F(not floatOn) end
_0x9350:GetAttributeChangedSignal("Stealing"):Connect(function()
if floatOn and _0x9350:GetAttribute("Stealing") then _0x772F(false) end
end)
_0x9350.CharacterAdded:Connect(function()
task.wait(0.5)
if floatOn then _0x89CA(); _0x441E() end
end)
local _0xF71C = _G.HubCfg.get("carpet")
if _0xF71C.floatEnabled == true then task.defer(function() _0x772F(true) end) end
local _0x84FB = _0xF71C.enabled
if _0x84FB == true then task.defer(function() _0x9319(true) end) end
local _0x66B3
local _0xC332 = {
{ _0xF8A6 ="carpet", _0xDA7B ="Carpet Speed",
_0x46CA = (type(_G.MonsterCarpetSpeedKeyName) =="string"and _G.MonsterCarpetSpeedKeyName) or"Q",
run = function() _0x9319(not _0xBBED) end },
{ _0xF8A6 ="float", _0xDA7B ="Float", _0x46CA ="Z",
run = function() _0x772F(not floatOn) end },
{ _0xF8A6 ="reset", _0xDA7B ="Fling Up", _0x46CA ="X",
run = function() if _G.FlingUp then task.spawn(_G.FlingUp) end end },
{ _0xF8A6 ="invis", _0xDA7B ="Invisible Steal", _0x46CA ="U",
run = function() if _G.toggleInvisibleSteal then pcall(_G.toggleInvisibleSteal) end end },
{ _0xF8A6 ="walkspeed", _0xDA7B ="WalkSpeed", _0x46CA ="H",
run = function()
if _G.setWalkSpeedEnabled then
_G.MonsterWSEnabled = not _G.MonsterWSEnabled
_G.setWalkSpeedEnabled(_G.MonsterWSEnabled)
end
end },
{ _0xF8A6 ="drop", _0xDA7B ="Drop Brainrot", _0x46CA ="G",
run = function() if _G.MonsterDropBrainrot then pcall(_G.MonsterDropBrainrot) end end },
{ _0xF8A6 ="faceaway", _0xDA7B ="Face Away", _0x46CA ="F",
run = function() if _G.MonsterToggleFaceAway then pcall(_G.MonsterToggleFaceAway) end end },
{ _0xF8A6 ="kick", _0xDA7B ="Kick", _0x46CA ="Y",
run = function() if _G.MonsterKick then pcall(_G.MonsterKick) end end },
{ _0xF8A6 ="autobuy", _0xDA7B ="Auto Buy", _0x46CA ="K",
run = function() if _G.MonsterToggleAutoBuy then pcall(_G.MonsterToggleAutoBuy) end end },
{ _0xF8A6 ="joinqueue", _0xDA7B ="Join Queue", _0x46CA ="J",
run = function()
if _G.MonsterToggleJoinQueue then pcall(_G.MonsterToggleJoinQueue) end
if _G.MonsterRefreshJoinQueueBtn then pcall(_G.MonsterRefreshJoinQueueBtn) end
end },
{ _0xF8A6 ="clonetp", _0xDA7B ="Clone TP", _0x46CA ="B",
run = function()
_G.MonsterSetTPMode("clone")
if _G.MonsterStartSideTP then task.spawn(_G.MonsterStartSideTP) end
end },
{ _0xF8A6 ="flashtp", _0xDA7B ="Flash TP", _0x46CA ="T",
run = function()
task.spawn(function()
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x5354 or not _0xEBE0 then return end
local _0xED62 = _G.MonsterFlashTPTool or"Flash Teleport"local _0xEAFE = _0x5354:FindFirstChild(_0xED62)
or (_0x9350:FindFirstChild("Backpack") and _0x9350.Backpack:FindFirstChild(_0xED62))
if not _0xEAFE or not _0xEAFE:IsA("Tool") then return endif _0xEAFE.Parent ~= _0x5354 then
pcall(function() _0xEBE0:EquipTool(_0xEAFE) end)
task.wait(0.3)endpcall(function() _0xEAFE:Activate() end)
end)
end },
{ _0xF8A6 ="menu", _0xDA7B ="Main Menu", _0x46CA ="LeftControl",
run = function() if _0x66B3 then _0x66B3.Visible = not _0x66B3.Visible end end },
}
local _0x391D, _0xA8CF = 240, 120
do
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do
if type(_0xF71C[_0xCCD6.id]) =="string"and #_0xF71C[_0xCCD6.id] > 0 then _0xCCD6.key = _0xF71C[_0xCCD6.id] end
end
if tonumber(_0xF71C.x) then _0x391D = tonumber(_0xF71C.x) end
if tonumber(_0xF71C.y) then _0xA8CF = tonumber(_0xF71C.y) end
if tonumber(_0xF71C.buyRange) then
local _0x0B51 = math.clamp(math.floor(tonumber(_0xF71C.buyRange)), 5, 150)
_G.MonsterAutoBuyFireRange = _0x0B51
_G.MonsterAutoBuyRange = _0x0B51
end
end
local function _0x052F()
_0xF71C.x = _0x391D; _0xF71C.y = _0xA8CF
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do _0xF71C[_0xCCD6.id] = _0xCCD6.key end
_G.HubCfg.save()
end
local _0xD9AE = nil
local _0x6FAE, _0xE249 = 0x05, 0x06
local function _0x744A(_0x1244)
if type(_0x1244) ~="string"or _0x1244 ==""then return nil end
if string.find(_0x1244,":", 1, true) then return _0x1244 end
return"Key:".. _0x1244
end
local function _0x4093(_0x1244)
local _0x1308 = _0x744A(_0x1244); if not _0x1308 then return"NONE"end
local _0x1B6F, _0x4130 = string.match(_0x1308,"^([^:]+):(.+)$")
if _0x1B6F =="Mouse"then
local _0x25B8 = { MouseButton1="MB1", MouseButton2="MB2", MouseButton3="MB3", MouseButton4="MB4", XButton1="MB4", MouseButton5="MB5", XButton2="MB5"}
return _0x25B8[_0x4130] or _0x4130
end
return _0x4130 or _0x1308
end
local function _0x653E(input)
local _0x0BB9 = input.UserInputType and input.UserInputType.Name
return _0x0BB9 =="MouseButton1"or _0x0BB9 =="MouseButton2"or _0x0BB9 =="MouseButton3"or _0x0BB9 =="MouseButton4"or _0x0BB9 =="MouseButton5"end
local function _0xF02D(input, bind)
bind = _0x744A(bind); if not bind then return false end
local _0x1B6F, _0x4130 = string.match(bind,"^([^:]+):(.+)$")
if _0x1B6F =="Key"then
return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == _0x4130
elseif _0x1B6F =="Mouse"then
return input.UserInputType.Name == _0x4130
end
return false
end
local function _0x858F(vk)
for _0xEE2A, fn in ipairs({ iskeydown, iskeypressed }) do
if typeof(fn) =="function"then local _0xC3B6, _0x0B51 = pcall(fn, vk); if _0xC3B6 and _0x0B51 then return true end end
end
if typeof(getkeystate) =="function"then
local _0xC3B6, _0x0B51 = pcall(getkeystate, vk)
if _0xC3B6 then
if _0x0B51 == true then return true end
if type(_0x0B51) =="number"and (_0x0B51 < 0 or (bit32 and bit32.band(_0x0B51, 0x8000) ~= 0)) then return true end
end
end
return false
end
local function _0x7CDC(side)
local _0x4130 ="MouseButton".. tostring(side)
local _0xC3B6, _0x04EC = pcall(function() return Enum.UserInputType[_0x4130] end)
if _0xC3B6 and _0x04EC then local _0x15CE, _0x0CE5 = pcall(function() return _0xD50F:IsMouseButtonPressed(_0x04EC) end); if _0x15CE and _0x0CE5 then return true end end
local _0x5FDA, _0xAA3E = pcall(function() return Enum.KeyCode[_0x4130] end)
if _0x5FDA and _0xAA3E then
local _0x15CE, _0x0CE5 = pcall(function() return _0xD50F:IsKeyDown(_0xAA3E) end); if _0x15CE and _0x0CE5 then return true end
if typeof(iskeydown) =="function"then local _0x5819, _0x6C65 = pcall(iskeydown, _0xAA3E); if _0x5819 and _0x6C65 then return true end end
end
return _0x858F(side == 5 and _0xE249 or _0x6FAE)
end
local function _0xF215(bind, side)
bind = _0x744A(bind); if not bind then return false end
local _0x63D2 ="Mouse:MouseButton".. tostring(side)
if bind == _0x63D2 then return true end
if side == 4 and (bind =="Mouse:XButton1"or bind =="Mouse:MB4") then return true end
if side == 5 and (bind =="Mouse:XButton2"or bind =="Mouse:MB5") then return true end
return false
end
local function _0x1734(side)
if _0xD9AE then
local _0xCCD6 = _0xD9AE; _0xD9AE = nil
_0xCCD6.key ="Mouse:MouseButton".. tostring(side); _0x052F()
if _0xCCD6.refresh then _0xCCD6.refresh() end
return
end
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do
if _0xF215(_0xCCD6.key, side) then _0xCCD6.run(); return end
end
end
_0xD50F.InputBegan:Connect(function(input, gameProcessed)
if _0xD9AE then
if input.UserInputType == Enum.UserInputType.Keyboard then
local _0xCCD6 = _0xD9AE; _0xD9AE = nil
local _0x0BB9 = input.KeyCode.Name
if _0x0BB9 ~="Escape"then _0xCCD6.key ="Key:".. _0x0BB9; _0x052F() end
if _0xCCD6.refresh then _0xCCD6.refresh() end
elseif _0x653E(input) and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
local _0xCCD6 = _0xD9AE; _0xD9AE = nil
_0xCCD6.key ="Mouse:".. input.UserInputType.Name; _0x052F()
if _0xCCD6.refresh then _0xCCD6.refresh() end
end
return
end
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do
if not (_0xF215(_0xCCD6.key, 4) or _0xF215(_0xCCD6.key, 5)) and _0xF02D(input, _0xCCD6.key) then
if _0xCCD6.id ~="reset"and _0xCCD6.id ~="menu"and gameProcessed then return end
_0xCCD6.run()
return
end
end
end)
do
local _0x870C, _0x57AF = false, false
game:GetService("RunService").Heartbeat:Connect(function()
local _0x5BDC = _0xD9AE ~= nil
if not _0x5BDC then
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do
if _0xF215(_0xCCD6.key, 4) or _0xF215(_0xCCD6.key, 5) then _0x5BDC = true; break end
end
end
if not _0x5BDC then _0x870C, _0x57AF = false, false; return end
local _0xC037, _0x57A2 = _0x7CDC(4), _0x7CDC(5)
if _0xC037 and not _0x870C then _0x1734(4) end
if _0x57A2 and not _0x57AF then _0x1734(5) end
_0x870C, _0x57AF = _0xC037, _0x57A2
end)
end
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("CarpetCloneUI")
if _0x388C then _0x388C:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name ="CarpetCloneUI"; _0xCAAA.ResetOnSpawn = false; _0xCAAA.DisplayOrder = 129
pcall(function() _0xCAAA.Parent = _0x1E5D end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0x0B32 end
local _0x1594 = 36
local _0x8B49 = #_0xC332 * _0x1594 + 6
local _0xF333, _0xDEEB = _0x5F39.panel({
_0x4130 ="Panel", _0xE70F ="MONSTER KEYBINDS", _0x6926 = 280,
_0x4BF4 = 36 + _0x8B49 + 3 * 44 + 6,
_0xB5EF = _0x391D, _0x995A = _0xA8CF, _0xCF75 = _0xCAAA,
onDrop = function(fr)
_0x391D, _0xA8CF = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
_0x052F()
end,
})
_0x66B3 = _0xF333
_G.MonsterOpenKeybinds = function()
if _0x66B3 and _0x66B3.Parent then _0x66B3.Visible = true end
end
_0xF333.Visible = false
do
local _0x4EF0 = Instance.new("ScreenGui")
_0x4EF0.Name ="MonsterGearIcon"; _0x4EF0.ResetOnSpawn = false
_0x4EF0.IgnoreGuiInset = true; _0x4EF0.DisplayOrder = 130
pcall(function() _0x4EF0.Parent = _0x1E5D end)
if not _0x4EF0.Parent then _0x4EF0.Parent = _0x0B32 end
local _0xB31E = _0x5F39.smallButton({ _0xCF75 = _0x4EF0, _0x6926 = 34, _0x4BF4 = 34, text ="\u{2699}", textSize = 20,
onClick = function()
if _0x66B3 then _0x66B3.Visible = not _0x66B3.Visible end
end })
_0xB31E.Position = UDim2.new(1, -44, 0, 10)
_0xB31E.BackgroundTransparency = 1
_0xB31E.TextTransparency = 1
_0xB31E.AutoButtonColor = false
for _0xEE2A, _0x9A9D in ipairs(_0xB31E:GetChildren()) do
if _0x9A9D:IsA("UIStroke") then _0x9A9D:Destroy() end
end
end
for _0xF83B, _0xCCD6 in ipairs(_0xC332) do
local _0x995A = (_0xF83B - 1) * _0x1594
local _0x4853 = _0x5F39.row({ _0xCF75 = _0xDEEB, _0x995A = _0x995A, _0x4BF4 = 32 })
_0x5F39.label({ _0xCF75 = _0x4853, _0xB5EF = 10, _0x995A = 0, _0x6926 = 145, _0x4BF4 = 32, text = _0xCCD6.label, _0x0A45 = 12 })
local _0xA7F2 = _0x5F39.smallButton({ _0xCF75 = _0x4853, _0xB696 = UDim2.new(1, -94, 0, 3), _0x6926 = 84, _0x4BF4 = 26, textSize = 12 })
_0xCCD6.refresh = function()
_0xA7F2.Text = _0x4093(_0xCCD6.key)
local _0x035A = (_0xCCD6.id =="carpet"and _0xBBED) or (_0xCCD6.id =="float"and floatOn)
or (_0xCCD6.id =="faceaway"and _G.MonsterFaceAwayOn == true)
_0xA7F2.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0xA7F2.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
_0xCCD6.refresh()
_0xA7F2.MouseButton1Click:Connect(function()
if _0xD9AE and _0xD9AE.refresh then _0xD9AE.refresh() end
_0xD9AE = _0xCCD6
_0xA7F2.Text ="..."_0xA7F2.BackgroundColor3 = _0x5F39.C.ACCENT2
end)
end
_0x5F39.slider({ _0xCF75 = _0xDEEB, _0x995A = _0x8B49, _0xDA7B ="FOV", _0x8E8D = 50, _0xC2E4 = 120, _0x6CEC = 5,
get = function() return tonumber(_G.MonsterFOV) or 70 end,
_0x9162 = function(_0x4210) if _G.setFOV then _G.setFOV(_0x4210) end end,
onChange = function(_0x4210, final) if final then _0x052F() end end })
do
local _0x1F77, _0x19F5 = 5, 150
local _0x1EF7 = tonumber(_0xF71C.buyRange)
if not _0x1EF7 then _0x1EF7 = 60 end
_0x1EF7 = math.clamp(math.floor(_0x1EF7), _0x1F77, _0x19F5)
local function _0x1129(_0x4210, persist)
_0x4210 = math.clamp(math.floor(_0x4210 + 0.5), _0x1F77, _0x19F5)
_G.MonsterAutoBuyFireRange = _0x4210
_G.MonsterAutoBuyRange = _0x4210
if persist then _0xF71C.buyRange = _0x4210; pcall(_G.HubCfg.save) end
end
_0x1129(_0x1EF7, false)
_0x5F39.slider({ _0xCF75 = _0xDEEB, _0x995A = _0x8B49 + 44, _0xDA7B ="Buy Range (studs)", _0x8E8D = _0x1F77, _0xC2E4 = _0x19F5, _0x6CEC = 1,
get = function() return tonumber(_G.MonsterAutoBuyFireRange) or _0x1EF7 end,
_0x9162 = function(_0x4210) _0x1129(_0x4210, false) end,
onChange = function(_0x4210, final) if final then _0x1129(_0x4210, true) end end })
end
do
local _0xBD43, _0x255F = 0, 100
local _0x8AEE = tonumber(_0xF71C.xrayAlpha)
if not _0x8AEE then _0x8AEE = tonumber(_G.XRayAlpha) or 0.60 end
local _0xCF69 = math.clamp(math.floor(_0x8AEE * 100 + 0.5), _0xBD43, _0x255F)
local _0xA2DF = false
local function _0xB4E9()
if _0xA2DF then return end
_0xA2DF = true
task.delay(0.12, function()
_0xA2DF = false
if type(_G.setXRay) =="function"and _G.XRayEnabled then
pcall(_G.setXRay, true)
end
end)
end
local function _0x1129(_0x0CE5, persist)
_0x0CE5 = math.clamp(math.floor(_0x0CE5 + 0.5), _0xBD43, _0x255F)
_G.XRayAlpha = _0x0CE5 / 100
_0xB4E9()
if persist then _0xF71C.xrayAlpha = _G.XRayAlpha; pcall(_G.HubCfg.save) end
end
_G.XRayAlpha = _0xCF69 / 100
_0xB4E9()
_0x5F39.slider({ _0xCF75 = _0xDEEB, _0x995A = _0x8B49 + 88, _0xDA7B ="X-Ray %", _0x8E8D = _0xBD43, _0xC2E4 = _0x255F, _0x6CEC = 1,
get = function() return math.floor((tonumber(_G.XRayAlpha) or 0.60) * 100 + 0.5) end,
_0x9162 = function(_0x0CE5) _0x1129(_0x0CE5, false) end,
onChange = function(_0x0CE5, final) if final then _0x1129(_0x0CE5, true) end end })
end
_0xBF59 = function()
for _0xEE2A, _0xCCD6 in ipairs(_0xC332) do if _0xCCD6.refresh then pcall(_0xCCD6.refresh) end end
end
end)
if not _0x0255 then _0x4440("[CARPET/CLONE] BLOC EN ERREUR: ".. tostring(_0x2521)) end
end)
_0xD0F9(function()
local _0x2226, _0x599D = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
_G.UnlockZoom = true
local _0x4BBD = 0
_0x307D.RenderStepped:Connect(function()
if not _G.UnlockZoom then return end
local _0xE265 = os.clock()
if _0xE265 - _0x4BBD < 0.4 then return end
_0x4BBD = _0xE265
pcall(function()
if _0x9350.CameraMaxZoomDistance ~= 128 then
_0x9350.CameraMaxZoomDistance = 128
end
if _0x9350.CameraMinZoomDistance > 0.5 then
_0x9350.CameraMinZoomDistance = 0.5
end
if _0x9350.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Invisicam then
_0x9350.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
end
end)
end)
end)
if not _0x2226 then _0x4440("[ZOOM] BLOC EN ERREUR: ".. tostring(_0x599D)) end
end)
_0xC2E9(function()
task.wait(4)
local _0x94C5, _0xEA43 = pcall(function()
local _0x422E = game:GetService("Players")
local _0xBEBF = game:GetService("TeleportService")
local _0xC9EF = game:GetService("HttpService")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
local _0x9F85 = _G.HubCfg.get("autokick")
if _G.AutoKickOnSteal == nil then _G.AutoKickOnSteal = true end
if _G.AutoKickKeyword == nil then _G.AutoKickKeyword ="you stole"end
if _G.MonsterPrivateCode == nil then _G.MonsterPrivateCode =""end
_G.MonsterKickAfterBuy = true
local _0x391D, _0xA8CF = 240, 300
do
if type(_0x9F85.on) =="boolean"then _G.AutoKickOnSteal = _0x9F85.on end
if tonumber(_0x9F85.x) then _0x391D = tonumber(_0x9F85.x) end
if tonumber(_0x9F85.y) then _0xA8CF = tonumber(_0x9F85.y) end
if type(_0x9F85.psCode) =="string"then _G.MonsterPrivateCode = _0x9F85.psCode end
end
local function _0xED27()
_0x9F85.on = _G.AutoKickOnSteal; _0x9F85.x = _0x391D; _0x9F85.y = _0xA8CF
_0x9F85.psCode = _G.MonsterPrivateCode
_G.HubCfg.save()
end
local _0x21BF = false
local function _0x08AF()
if _0x21BF then return end
_0x21BF = true
local _0x7935 = _G.MonsterPrivateCode
if type(_0x7935) =="string"and _0x7935 ~=""then
task.delay(0.2, function()
pcall(function()
game:GetService("ExperienceService"):LaunchExperience({
placeId = game.PlaceId,
linkCode = _0x7935,
})
end)
end)
return
end
pcall(function() game:Shutdown() end)
pcall(function() _0x9350:Kick("\nAuto Kick") end)
end
_G.MonsterDoAutoKick = _0x08AF
local function _0x4326(_0xBC91)
if not _G.AutoKickOnSteal then return end
if type(_0xBC91) ~="string"or _0xBC91 ==""then return end
local _0x39A7 = tostring(_G.AutoKickKeyword or"you stole")
if string.find(string.lower(_0xBC91), _0x39A7, 1, true) then _0x08AF() end
end
local _0x7FFB = setmetatable({}, { __mode ="k"})
local function _0xBBF1(obj)
if _0x7FFB[obj] then return end
_0x7FFB[obj] = true
_0x4326(obj.Text)
obj:GetPropertyChangedSignal("Text"):Connect(function() _0x4326(obj.Text) end)
end
local function _0x2F9D(_0x68B9)
return _0x68B9:IsA("TextLabel") or _0x68B9:IsA("TextButton") or _0x68B9:IsA("TextBox")
end
local function _0xB542(_0xFBF2)
for _0xEE2A, obj in ipairs(_0xFBF2:GetDescendants()) do
if _0x2F9D(obj) then _0xBBF1(obj) end
end
_0xFBF2.DescendantAdded:Connect(function(_0xAEDA)
if _0x2F9D(_0xAEDA) then _0xBBF1(_0xAEDA) end
end)
end
for _0xEE2A, _0x59B0 in ipairs(_0x0B32:GetChildren()) do pcall(_0xB542, _0x59B0) end
_0x0B32.ChildAdded:Connect(function(_0x59B0) pcall(_0xB542, _0x59B0) end)
local function _0x258D()
local _0xC886 = game.JobId
task.spawn(function()
if not _0xC886 or _0xC886 ==""then return end
for _0xEE2A = 1, 4 do
local _0xC3B6 = pcall(function()
_0xBEBF:TeleportToPlaceInstance(game.PlaceId, _0xC886, _0x9350)
end)
if _0xC3B6 then break end
task.wait(1.5)
end
end)
end
_G.Rejoin = _0x258D
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("AutoKickUI")
if _0x388C then _0x388C:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name ="AutoKickUI"; _0xCAAA.ResetOnSpawn = false; _0xCAAA.DisplayOrder = 131
pcall(function() _0xCAAA.Parent = _0x1E5D end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0x0B32 end
local _0xF333, _0xDEEB = _0x5F39.panel({
_0x4130 ="Panel", _0xE70F ="MONSTER UTILITY", _0x6926 = 180, _0x4BF4 = 160,
_0xB5EF = _0x391D, _0x995A = _0xA8CF, _0xCF75 = _0xCAAA,
onDrop = function(fr)
_0x391D, _0xA8CF = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
_0xED27()
end,
})
local _0xCCD6, _0x23F9 = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = 0 })
_0xCCD6.Size = UDim2.new(1, -44, 0, _0x5F39.BTN_H)
local function _0xDE41()
_0xCCD6.Text ="AUTO KICK".. (_G.AutoKickOnSteal and": ON"or": OFF")
_0x23F9(_G.AutoKickOnSteal)
end
_0xCCD6.MouseButton1Click:Connect(function()
_G.AutoKickOnSteal = not _G.AutoKickOnSteal
_0xDE41(); _0xED27()
end)
_0xDE41()
local _0x505E
_0x505E = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = 30, text ="REJOIN", onClick = function()
_0x505E.Text ="REJOIN..."_0x258D()
end })
local _0xAF0F, _0xD0E4 = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = 60, text ="JOIN QUEUE: OFF"})
local function _0xE712()
local _0x035A = _G.MonsterJoinQueueEnabled == true
_0xAF0F.Text ="JOIN QUEUE".. (_0x035A and": ON"or": OFF")
_0xD0E4(_0x035A)
end
_0xE712()
_G.MonsterRefreshJoinQueueBtn = _0xE712
_0xAF0F.MouseButton1Click:Connect(function()
if _G.MonsterToggleJoinQueue then pcall(_G.MonsterToggleJoinQueue) end
_0xE712()
end)
local _0x5FE3 = 0
_G.MonsterJoinQueueStatus = function(text, isError)
_0x5FE3 = _0x5FE3 + 1
local _0xC35E = _0x5FE3
_0xAF0F.Text = tostring(text)
task.delay(2.5, function()
if _0x5FE3 == _0xC35E then _0xE712() end
end)
end
local _0xA7F2 = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = 90, text ="KICK", onClick = function()
pcall(function() _0x9350:Kick("\nMonster") end)
end })
_0xA7F2.Size = UDim2.new(0.5, -_0x5F39.PAD - 2, 0, _0x5F39.BTN_H)
_0xA7F2.TextColor3 = _0x5F39.C.DANGER
_0xA7F2.BackgroundColor3 = _0x5F39.C.BG
local _0x6D0D ="EXEC_AJ_SCRIPT.txt"local function _0xB546()
if readfile then
local _0xC3B6, _0x505F = pcall(readfile, _0x6D0D)
if _0xC3B6 and type(_0x505F) =="string"and _0x505F:match("%S") then return _0x505F end
end
return""end
local function _0x3EB7(_0x505F)
if not writefile then return false end
return pcall(writefile, _0x6D0D, _0x505F)
end
local _0x0CC1 = _0xB546()
local _0x3E61, _0x7BA0 = false, false
local _0x222E
_0x222E = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = 90, text ="AJ", onClick = function()
if _0x3E61 or _0x7BA0 then return end
_0x3E61 = true
_0x222E.Text ="LOADING..."task.spawn(function()
local _0xC3B6, _0xE65D = pcall(function()
if type(_0x0CC1) ~="string"or not _0x0CC1:match("%S") then
error("no saved script (gear -> AJ SCRIPT)")
end
local _0x6BAA, _0x3976 = loadstring(_0x0CC1)
if not _0x6BAA then error(_0x3976 or"compile error") end
_0x6BAA()
end)
_0x3E61 = false
if _0xC3B6 then
_0x7BA0 = true
_0x222E.Text ="AJ: ACTIVE"_0x222E.BackgroundColor3 = _0x5F39.C.BTN_ON
_0x222E.TextColor3 = Color3.fromRGB(0, 0, 0)
else
_0x222E.Text ="AJ: RETRY"_0x222E.BackgroundColor3 = _0x5F39.C.DANGER
_0x5F39.notify("AJ", tostring(_0xE65D), true)
task.delay(1.5, function()
if not _0x7BA0 and _0x222E.Parent then
_0x222E.Text ="AJ"; _0x222E.BackgroundColor3 = _0x5F39.C.BTN
end
end)
end
end)
end })
_0x222E.Size = UDim2.new(0.5, -_0x5F39.PAD - 2, 0, _0x5F39.BTN_H)
_0x222E.Position = UDim2.new(0.5, 2, 0, 90)
local _0x8F69 = Instance.new("Frame", _0xF333)
_0x8F69.Size = UDim2.fromOffset(180, 196)
_0x8F69.Position = UDim2.fromOffset(0, 164)
_0x8F69.BackgroundColor3 = _0x5F39.C.PANEL
_0x8F69.BorderSizePixel = 0; _0x8F69.Active = true; _0x8F69.Visible = false
_0x5F39.corner(_0x8F69, 10); _0x5F39.stroke(_0x8F69)
local _0x6959 = _0x5F39.label({ _0xCF75 = _0x8F69, _0xB5EF = 0, _0x995A = 4, _0x4BF4 = 20, bold = true, _0x0A45 = 11,
text ="PRIVATE SERVER CODE", align = Enum.TextXAlignment.Center })
_0x6959.Size = UDim2.new(1, 0, 0, 20)
local _0x7ECA = Instance.new("TextBox", _0x8F69)
_0x7ECA.Size = UDim2.fromOffset(134, 24); _0x7ECA.Position = UDim2.fromOffset(8, 26)
_0x7ECA.BackgroundColor3 = _0x5F39.C.BG
_0x7ECA.TextColor3 = _0x5F39.C.TEXT; _0x7ECA.BorderSizePixel = 0
_0x7ECA.Font = _0x5F39.FONT; _0x7ECA.TextSize = 11
_0x7ECA.ClearTextOnFocus = false
_0x7ECA.TextXAlignment = Enum.TextXAlignment.Left
_0x7ECA.PlaceholderText ="A219012DJF"_0x7ECA.PlaceholderColor3 = _0x5F39.C.MUTED
_0x7ECA.Text = _G.MonsterPrivateCode or""_0x5F39.corner(_0x7ECA, 6); _0x5F39.stroke(_0x7ECA)
do
local _0x0CE5 = Instance.new("UIPadding", _0x7ECA)
_0x0CE5.PaddingLeft = UDim.new(0, 6); _0x0CE5.PaddingRight = UDim.new(0, 6)
end
local _0xDC69 = false
local _0xD67E = Instance.new("TextLabel", _0x8F69)
_0xD67E.Size = _0x7ECA.Size; _0xD67E.Position = _0x7ECA.Position
_0xD67E.BackgroundTransparency = 1
_0xD67E.Font = _0x7ECA.Font; _0xD67E.TextSize = _0x7ECA.TextSize
_0xD67E.TextColor3 = _0x7ECA.TextColor3
_0xD67E.TextXAlignment = Enum.TextXAlignment.Left
_0xD67E.Text =""do
local _0x0CE5 = Instance.new("UIPadding", _0xD67E)
_0x0CE5.PaddingLeft = UDim.new(0, 6); _0x0CE5.PaddingRight = UDim.new(0, 6)
end
local function _0xD274()
local _0x6F9F = #_0x7ECA.Text > 0
if _0xDC69 or not _0x6F9F then
_0x7ECA.TextTransparency = 0
_0xD67E.Visible = false
else
_0x7ECA.TextTransparency = 1
_0xD67E.Visible = true
_0xD67E.Text = string.rep("\u{2022}", #_0x7ECA.Text)
end
end
_0x7ECA:GetPropertyChangedSignal("Text"):Connect(_0xD274)
_0xD274()
local _0xC329 = _0x5F39.smallButton({ _0xCF75 = _0x8F69, _0xB5EF = 146, _0x995A = 26, _0x6926 = 26, _0x4BF4 = 24, text ="\u{1F441}", textSize = 13 })
_0xC329.MouseButton1Click:Connect(function()
_0xDC69 = not _0xDC69
_0xC329.BackgroundColor3 = _0xDC69 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0xC329.TextColor3 = _0xDC69 and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
_0xD274()
end)
_0x7ECA.FocusLost:Connect(function()
_G.MonsterPrivateCode = _0x7ECA.Text
_0xED27()
end)
local _0x0972 = Instance.new("Frame", _0x8F69)
_0x0972.Size = UDim2.new(1, -16, 0, 1); _0x0972.Position = UDim2.fromOffset(8, 58)
_0x0972.BackgroundColor3 = _0x5F39.C.STROKE; _0x0972.BorderSizePixel = 0
local _0xDBF0 = _0x5F39.label({ _0xCF75 = _0x8F69, _0xB5EF = 0, _0x995A = 62, _0x4BF4 = 20, bold = true, _0x0A45 = 11,
text ="AJ SCRIPT", align = Enum.TextXAlignment.Center })
_0xDBF0.Size = UDim2.new(1, 0, 0, 20)
local _0xB438 = _0x5F39.textbox({ _0xCF75 = _0x8F69, _0xB5EF = 8, _0x995A = 84, _0x4BF4 = 72, placeholder ="paste your script / key here...",
text = _0x0CC1 })
_0xB438.Size = UDim2.fromOffset(164, 72)
_0xB438.MultiLine = true; _0xB438.TextWrapped = true
_0xB438.TextYAlignment = Enum.TextYAlignment.Top
_0xB438.Font = Enum.Font.Code; _0xB438.TextSize = 10
do
local _0x0CE5 = _0xB438:FindFirstChildOfClass("UIPadding")
if _0x0CE5 then _0x0CE5.PaddingTop = UDim.new(0, 5); _0x0CE5.PaddingRight = UDim.new(0, 6) end
end
_0x5F39.smallButton({ _0xCF75 = _0x8F69, _0xB5EF = 8, _0x995A = 162, _0x6926 = 164, _0x4BF4 = 24, text ="SAVE", textSize = 11,
onClick = function()
local _0x505F = tostring(_0xB438.Text or"")
if not _0x505F:match("%S") then
_0x5F39.notify("AJ","script is empty", true)
return
end
if _0x3EB7(_0x505F) then
_0x0CC1 = _0x505F
_0x5F39.notify("AJ","saved")
else
_0x5F39.notify("AJ","save error", true)
end
end })
_0x5F39.smallButton({ _0xCF75 = _0xDEEB, _0xB5EF = 148, _0x995A = 0, _0x6926 = 24, _0x4BF4 = _0x5F39.BTN_H, text ="⚙️", textSize = 14,
onClick = function() _0x8F69.Visible = not _0x8F69.Visible end })
end)
if not _0x94C5 then _0x4440("[AUTOKICK] BLOC EN ERREUR: ".. tostring(_0xEA43)) end
end)
_0xC2E9(function()
task.wait(4)
local _0x8857, _0x8EEA = pcall(function()
local _0xBEBF = game:GetService("TeleportService")
local _0x422E = game:GetService("Players")
local _0x975A, _0x47CB = pcall(function() return game:GetService("ExperienceService") end)
if not _0x975A then _0x47CB = nil end
local _0xE204 = 5
local _0xA6A7 = 3
local _0x9DC9 = 3
local _0xED6E = 2
local _0x4F13 = false
local _0x7FFB = false
local _0xDE7F = false
local _0x90E7 = 0
local _0x5E74 = nil
local _0x3AD3 = 0
local _0x174B = 0
local _0x8338
local _0xB029
local function _0x1894(text, isError)
if type(_G.MonsterJoinQueueStatus) =="function"then
pcall(_G.MonsterJoinQueueStatus, tostring(text), isError and true or false)
end
end
local function _0xBB67(_0xC886)
_0xC886 = tostring(_0xC886 or"")
return (_0xC886:gsub("[%s\"'{}%[%]]",""))
end
local function _0xBF02()
if os.clock() - _0x174B < _0xED6E then return true end
_0x174B = os.clock()
return false
end
local function _0x4F43(placeId, _0xC886)
_0xDE7F = true
local _0xC3B6, _0xE65D = pcall(function()
if _0xB029 then
_0xB029(_0xBEBF, placeId, _0xC886, _0x422E.LocalPlayer)
else
_0xBEBF:TeleportToPlaceInstance(placeId, _0xC886, _0x422E.LocalPlayer)
end
end)
_0xDE7F = false
return _0xC3B6, _0xE65D
end
local function _0x70CE(placeId, _0xC886)
if _0x47CB then
return pcall(function()
return _0x47CB:LaunchExperience({ placeId = placeId, gameInstanceId = _0xC886 })
end)
end
return _0x4F43(placeId, _0xC886)
end
local function _0x264E(placeId, _0xC886)
placeId = tonumber(placeId)
_0xC886 = _0xBB67(_0xC886)
if not placeId or placeId == 0 then placeId = game.PlaceId end
if _0xC886 ==""then _0x1894("No JobId given", true); return false end
if _0xC886 == _0x5E74 then return true end
_0x5E74 = _0xC886
_0x90E7 = _0x90E7 + 1
local _0x364E = _0x90E7
task.spawn(function()
for attempt = 1, _0xE204 do
if _0x90E7 ~= _0x364E then return end
local _0x94A4 = _0x9DC9 - (os.clock() - _0x3AD3)
if _0x94A4 > 0 then task.wait(_0x94A4) end
if _0x90E7 ~= _0x364E then return end
_0x3AD3 = os.clock()
_0x1894(("Launching... (%d/%d)"):format(attempt, _0xE204), false)
local _0xC3B6, _0xE65D = _0x70CE(placeId, _0xC886)
if _0xC3B6 then _0x1894("Queued / launching", false); return end
_0x4440("[JoinQueue] attempt ".. attempt .." failed: ".. tostring(_0xE65D))
_0x1894(tostring(_0xE65D), true)
task.wait(_0xA6A7)
end
if _0x90E7 ~= _0x364E then return end
_0x1894("Gave up, waiting next id", true)
_0x5E74 = nil
end)
return true
end
_0xBEBF.TeleportInitFailed:Connect(function(_0xEE2A, result, message)
_0x4440("[JoinQueue] teleport failed: ".. tostring(result) .." - ".. tostring(message))
_0x1894(tostring(result) ..": ".. tostring(message), true)
end)
local function _0x8385()
if _0x7FFB then return end
_0x7FFB = true
if hookfunction then
_0xB029 = hookfunction(
_0xBEBF.TeleportToPlaceInstance,
newcclosure(function(self, placeId, _0xC886, ...)
if _0x4F13 and not _0xDE7F then _0x264E(placeId, _0xC886); return end
return _0xB029(self, placeId, _0xC886, ...)
end)
)
end
if hookmetamethod and getnamecallmethod then
_0x8338 = hookmetamethod(game,"__namecall", newcclosure(function(self, ...)
local _0xB5F9 = getnamecallmethod()
if _0x4F13 and not _0xDE7F and self == _0xBEBF
and (_0xB5F9 =="TeleportToPlaceInstance"or _0xB5F9 =="TeleportAsync") then
local _0xAFFC = { ... }
if _0xB5F9 =="TeleportToPlaceInstance"then
_0x264E(_0xAFFC[1], _0xAFFC[2]); return
end
local _0x40D9 = _0xAFFC[3]
local _0xC886 = _0x40D9 and _0x40D9.ServerInstanceId
if _0xC886 and _0xC886 ~=""then _0x264E(_0xAFFC[1], _0xC886); return end
end
return _0x8338(self, ...)
end))
end
end
_G.MonsterJoinQueueEnabled = false
local function _0xDD2A(_0x26C5)
_0x4F13 = _0x26C5 and true or false
_G.MonsterJoinQueueEnabled = _0x4F13
if _0x4F13 then
_0x8385()
else
_0x90E7 = _0x90E7 + 1; _0x5E74 = nil
end
end
_G.MonsterSetJoinQueue = _0xDD2A
_G.MonsterToggleJoinQueue = function()
_0xDD2A(not _0x4F13); return _0x4F13 end
end)
if not _0x8857 then _0x4440("[JOINQUEUE] BLOC EN ERREUR: ".. tostring(_0x8EEA)) end
end)
_0xD0F9(function()
local _0xAE0A, _0x0E68 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
if _G.AutoUnlockOnSteal == nil then _G.AutoUnlockOnSteal = true end
local function _0xF22A()
local _0x9A9D = _0x9350.Character
if not _0x9A9D then return end
return _0x9A9D:FindFirstChild("HumanoidRootPart") or _0x9A9D:FindFirstChild("UpperTorso")
end
local function _0x865E(number)
local _0x2157 = _0xF22A()
if not _0x2157 then return end
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return end
local _0xAB8A, _0x20DE = nil, 40
for _0xEE2A, _0x6C5D in pairs(_0xD455:GetChildren()) do
local _0xC3B6, _0xCAF2 = pcall(function()
if _0x6C5D:IsA("Model") then
return _0x6C5D.PrimaryPart and _0x6C5D.PrimaryPart.Position or _0x6C5D:GetPivot().Position
else
return _0x6C5D.Position
end
end)
if _0xC3B6 and _0xCAF2 then
local _0xBB1C = (_0x2157.Position - _0xCAF2).Magnitude
if _0xBB1C < _0x20DE then
_0xAB8A = _0x6C5D; _0x20DE = _0xBB1C
end
end
end
if _0xAB8A and _0xAB8A:FindFirstChild("Unlock") then
local _0x280F = {}
for _0xEE2A, item in pairs(_0xAB8A.Unlock:GetChildren()) do
local _0xB696 = item:IsA("Model") and item:GetPivot().Position or item.Position
table.insert(_0x280F, { Obj = item, Y = _0xB696.Y })
end
table.sort(_0x280F, function(_0x8A5C, _0xCCD6) return _0x8A5C.Y < _0xCCD6.Y end)
if _0x280F[number] then
for _0xEE2A, pr in pairs(_0x280F[number].Obj:GetDescendants()) do
if pr:IsA("ProximityPrompt") then
pcall(function() fireproximityprompt(pr) end)
end
end
end
end
end
local function _0xEC9C()
local _0x2157 = _0xF22A()
if not _0x2157 then return 1 end
return (_0x2157.Position.Y < 12) and 1 or 2
end
_0x9350:GetAttributeChangedSignal("Stealing"):Connect(function()
if not _G.AutoUnlockOnSteal then return end
if _0x9350:GetAttribute("Stealing") ~= true then return end
local _0x2157 = _0x9350.Character and _0x9350.Character:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return end
local _0x55FB = _0xEC9C()
task.spawn(function()
task.wait(0.1)
pcall(_0x865E, _0x55FB)
end)
end)
end)
if not _0xAE0A then _0x4440("[AUTOUNLOCK] BLOC EN ERREUR: ".. tostring(_0x0E68)) end
end)
_0xD0F9(function()
local _0xD708, _0xC2DE = pcall(function()
if _G.SubspaceMineESP == nil then _G.SubspaceMineESP = true end
local _0x097F = {}
local function _0x5106()
local _0x67B3 = workspace:FindFirstChild("ToolsAdds")
if not _0x67B3 then return end
local _0x81F9 = {}
for _0xEE2A, obj in ipairs(_0x67B3:GetChildren()) do
if obj:IsA("BasePart") and obj.Name:match("SubspaceTripmine") then
_0x81F9[obj] = true
if not _0x097F[obj] then
local _0x6177 = obj.Name:match("SubspaceTripmine(.+)") or"Unknown"local _0x94D4 = Instance.new("SelectionBox", obj)
_0x94D4.Color3 = Color3.fromRGB(220, 220, 220)
_0x94D4.LineThickness = 0.05
local _0x476E = Instance.new("BillboardGui", obj)
_0x476E.Size = UDim2.new(0, 250, 0, 50)
_0x476E.StudsOffset = Vector3.new(0, 2.5, 0)
_0x476E.AlwaysOnTop = false
local _0x7637 = Instance.new("TextLabel", _0x476E)
_0x7637.Size = UDim2.new(1, 0, 1, 0)
_0x7637.BackgroundTransparency = 1
_0x7637.Text = _0x6177 .."'s Subspace Mine"_0x7637.TextColor3 = Color3.fromRGB(220, 220, 220)
_0x7637.TextStrokeTransparency = 0
_0x7637.Font = Enum.Font.GothamBold
_0x7637.TextSize = 16
_0x097F[obj] = { _0x94D4 = _0x94D4, _0x476E = _0x476E }
end
end
end
for obj, _0x7F59 in pairs(_0x097F) do
if not _0x81F9[obj] or not obj.Parent then
pcall(function() _0x7F59.sel:Destroy() end)
pcall(function() _0x7F59.bb:Destroy() end)
_0x097F[obj] = nil
end
end
end
local function _0x60A7()
for obj, _0x7F59 in pairs(_0x097F) do
pcall(function() _0x7F59.sel:Destroy() end)
pcall(function() _0x7F59.bb:Destroy() end)
_0x097F[obj] = nil
end
end
if _G.TimerESP == nil then _G.TimerESP = true end
local _0x121A = Color3.fromRGB(255, 215, 0)
local function _0x0143()
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return end
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
for _0xEE2A, _0xAEDA in ipairs(_0x6C5D:GetDescendants()) do
if _0xAEDA.Name =="TimerESP"and _0xAEDA:IsA("BillboardGui") then
pcall(function() _0xAEDA:Destroy() end)
end
end
end
end
_G.clearTimerESP = _0x0143
local function _0xCF3C()
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return end
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
local _0xDDB8, _0xA7AC = {}, math.huge
for _0xEE2A, _0x59B0 in ipairs(_0x6C5D:GetDescendants()) do
if _0x59B0:IsA("BillboardGui") and _0x59B0:FindFirstChild("RemainingTime") then
local _0xEEC1 = _0x59B0.Adornee or _0x59B0.Parent
if _0xEEC1 and _0xEEC1:IsA("BasePart") then
_0xDDB8[#_0xDDB8 + 1] = { _0x59B0 = _0x59B0, _0xEEC1 = _0xEEC1, _0x995A = _0xEEC1.Position.Y }
if _0xEEC1.Position.Y < _0xA7AC then _0xA7AC = _0xEEC1.Position.Y end
end
end
end
for _0xEE2A, item in ipairs(_0xDDB8) do
local _0xEEC1, _0x59B0 = item.base, item.g
local _0xC5EE = _0xEEC1:FindFirstChild("TimerESP")
if item.y <= _0xA7AC + 4 then
local _0x1BE7 = _0x59B0:FindFirstChild("RemainingTime")
if _0x1BE7 then
if not _0xC5EE then
local _0x476E = Instance.new("BillboardGui")
_0x476E.Name ="TimerESP"_0x476E.Adornee = _0xEEC1
_0x476E.Size = UDim2.new(0, 98, 0, 26)
_0x476E.AlwaysOnTop = true
_0x476E.StudsOffsetWorldSpace = Vector3.new(0, 1.6, 0)
local _0x7637 = Instance.new("TextLabel", _0x476E)
_0x7637.Size = UDim2.new(1, 0, 1, 0)
_0x7637.BackgroundTransparency = 1
_0x7637.Text = _0x1BE7.Text
_0x7637.Font = Enum.Font.GothamBold
_0x7637.TextSize = 15
_0x7637.TextColor3 = _0x121A
_0x7637.TextStrokeTransparency = 0
_0x7637.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0x476E.Parent = _0xEEC1
else
local _0x1FCA = _0xC5EE:FindFirstChildOfClass("TextLabel")
if _0x1FCA then
_0x1FCA.Text = _0x1BE7.Text
if _0x1FCA.TextColor3 ~= _0x121A then
_0x1FCA.TextColor3 = _0x121A
_0x1FCA.TextStrokeTransparency = 0
end
end
end
end
elseif _0xC5EE then
pcall(function() _0xC5EE:Destroy() end)
end
end
end
end
task.spawn(function()
while true do
if not (_G._isTpMoving or _G.MonsterStealHold) then
if _G.TimerESP then pcall(_0xCF3C) else pcall(_0x0143) end
if _G.SubspaceMineESP then pcall(_0x5106) else pcall(_0x60A7) end
end
task.wait(6)
end
end)
end)
if not _0xD708 then _0x4440("[ESP] BLOC EN ERREUR: ".. tostring(_0xC2DE)) end
end)
_0xC2E9(function()
local _0xA445, _0x0FC0 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x9F99 = game:GetService("RunService")
local _0xCA6C ="randomstring"local _0xBE84, _0xD4DC = nil, false
pcall(function() _0x422E.RespawnTime = 0 end)
local function _0x3062(_0x4130)
if type(_0x4130) ~="string"or _0x4130 ==""then return nil end
local _0x541D = _G.Net
if not _0x541D then return nil end
local _0xC3B6, _0x0B51 = pcall(function() return _0x541D:RemoteEvent(_0x4130) end)
if _0xC3B6 and typeof(_0x0B51) =="Instance"and _0x0B51:IsA("RemoteEvent") then return _0x0B51 end
return nil
end
local function _0x4C60(_0x1244)
if type(_0x1244) ~="string"then return false end
local _0xCB0B = _0x1244:lower()
return (_0xCB0B:find("activ") or _0xCB0B:find("reset") or _0xCB0B:find("respawn")
or _0xCB0B:find("ragdoll") or _0xCB0B:find("balloon")) ~= nil
end
local function _0x28C2(_0x4210)
return typeof(_0x4210) =="Instance"and _0x4210:IsA("RemoteEvent")
and type(_0x4210.Name) =="string"and _0x4210.Name:match("^RE/%x") ~= nil
end
local function _0xDBAD(_0xF333)
local _0x7E5F = debug or {}
local _0x505F
if _0x7E5F.info then local _0xC3B6, _0x1244 = pcall(_0x7E5F.info, _0xF333,"s"); if _0xC3B6 and type(_0x1244) =="string"then _0x505F = _0x1244 end end
if (not _0x505F) and _0x7E5F.getinfo then local _0xC3B6, _0xC4C7 = pcall(_0x7E5F.getinfo, _0xF333); if _0xC3B6 and type(_0xC4C7) =="table"then _0x505F = _0xC4C7.short_src or _0xC4C7.source end end
if not _0x505F then
local _0x9A4E; pcall(function() _0x9A4E = getfenv(_0xF333) end)
if type(_0x9A4E) =="table"then local _0xD0AF; pcall(function() _0xD0AF = _0x9A4E.script end); if typeof(_0xD0AF) =="Instance"then _0x505F = _0xD0AF.Name end end
end
if type(_0x505F) =="string"then return _0x505F:match("[%.>/\\]([%w_ ]+)$") or _0x505F end
return nil
end
local function _0xE9EF(_0x4130)
if type(_0x4130) ~="string"then return false end
return _0x4130 =="ToolActivationController"or _0x4130:find("ToolActiv") ~= nil
or _0x4130:find("Activation") ~= nil or _0x4130:find("ToolController") ~= nil
end
local function _0x02C2(_0x1244)
return type(_0x1244) =="string"and #_0x1244 >= 2 and #_0x1244 <= 60 and _0x1244:match("^[%w_/]+$") ~= nil
end
local _0x8217 = -1e9
local function _0x63DD(force)
local _0xE761 = _0x3062(_G.monsterResetRemoteName)
if _0xE761 then _G.monsterResetRemoteFoundName = _G.monsterResetRemoteName; return _0xE761 end
if not getgc then return nil end
if (not force) and (os.clock() - _0x8217) < 5 then return nil end
_0x8217 = os.clock()
local _0x7E5F = debug or {}
local _0xE5F7, _0x9F32 = _0x7E5F.getconstants, _0x7E5F.getupvalues
local _0xE75D
local _0x5431 = {}
pcall(function()
local _0x6323 = getgc(true)
for _0xF83B = 1, #_0x6323 do
local _0xF333 = _0x6323[_0xF83B]
if type(_0xF333) =="function"and (not iscclosure or not iscclosure(_0xF333)) then
local _0x505F = _0xDBAD(_0xF333)
if _0xE9EF(_0x505F) then
if _0xE5F7 then
local _0x79DA; pcall(function() _0x79DA = _0xE5F7(_0xF333) end)
if type(_0x79DA) =="table"then
for _0xEE2A, _0x9A9D in pairs(_0x79DA) do
if _0x02C2(_0x9A9D) and _0x4C60(_0x9A9D) then _0x5431[_0x9A9D] = true end
end
end
end
if _0x9F32 and not _0xE75D then
local _0x9F94; pcall(function() _0x9F94 = _0x9F32(_0xF333) end)
if type(_0x9F94) =="table"then
for _0xEE2A, _0x0FD3 in pairs(_0x9F94) do
if _0x28C2(_0x0FD3) then _0xE75D = _0x0FD3; break end
if type(_0x0FD3) =="table"then
local _0x1308 = 0
for _0xEE2A, vv in pairs(_0x0FD3) do
if _0x28C2(vv) then _0xE75D = vv; break end
_0x1308 = _0x1308 + 1; if _0x1308 >= 200 then break end
end
if _0xE75D then break end
end
end
end
end
end
end
if (_0xF83B % 2000) == 0 then _0x9F99.Heartbeat:Wait() end
end
end)
if _0xE75D then _G.monsterResetRemoteFoundName = _0xE75D.Name; return _0xE75D end
local _0x780F = {}
for _0x0BB9 in pairs(_0x5431) do _0x780F[#_0x780F + 1] = _0x0BB9 end
table.sort(_0x780F)
for _0xEE2A, _0x0BB9 in ipairs(_0x780F) do
local _0x0B51 = _0x3062(_0x0BB9)
if _0x0B51 then _G.monsterResetRemoteFoundName = _0x0BB9; return _0x0B51 end
end
return nil
end
task.spawn(function()
local _0x29D4 = 0
while not _0xBE84 do
local _0x0B51 = _0x63DD(true)
if _0x0B51 then _0xBE84 = _0x0B51; break end
_0x29D4 = _0x29D4 + 1
task.wait(_0x29D4 < 8 and 3 or 30)
end
end)
local function _0xEF7D(oldChar)
local _0xF97F = os.clock()
local _0x6513 = tonumber(workspace.FallenPartsDestroyHeight) or -500
while _0x9350.Character == oldChar and (os.clock() - _0xF97F) < 6 do
local _0x4BF4 = oldChar and oldChar:FindFirstChild("HumanoidRootPart")
if not _0x4BF4 or not _0x4BF4.Parent then break end
pcall(function()
_0x4BF4.Anchored = false
_0x4BF4.CFrame = CFrame.new(_0x4BF4.Position.X, _0x6513 - 60, _0x4BF4.Position.Z)
_0x4BF4.AssemblyLinearVelocity = Vector3.new(0, -400, 0)
end)
task.wait()
end
end
local function _0x80EA()
if _0xD4DC then return end
local _0x7711 = _0x9350
if not _0x7711 then return end
local _0x5354 = _0x7711.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 then return end
_0xD4DC = true
_G.monsterResetAt = os.clock()
local _0x405C = _G.AntiDieDisabled
_G.AntiDieDisabled = true
pcall(function() _0xEBE0.BreakJointsOnDeath = true end)
pcall(function() _0xEBE0:SetStateEnabled(Enum.HumanoidStateType.Dead, true) end)
pcall(function() _0xEBE0.Health = 0 end)
task.spawn(function()
local _0x65B7 = false
local _0xE0BF
_0xE0BF = _0x7711.CharacterAdded:Connect(function()
_0x65B7 = true
if _0xE0BF then _0xE0BF:Disconnect() _0xE0BF = nil end
end)
local _0xF97F = os.clock()
while not _0x65B7 and os.clock() - _0xF97F < 5 do task.wait(0.05) end
if _0xE0BF then _0xE0BF:Disconnect() _0xE0BF = nil end
_G.AntiDieDisabled = _0x405C
_0xD4DC = false
end)
end
_G.InstantReset = _0x80EA
_G.monsterInstaReset = _0x80EA
if _G.ResetFlingsUp == nil then _G.ResetFlingsUp = false end
local _0x850B = 99999999
local _0x5176 = 0.15
local function _0x8FB4()
local _0xB825 = game:GetService("RunService")
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
local _0x2157 = _0x5354 and (_0x5354.PrimaryPart or _0x5354:FindFirstChild("HumanoidRootPart"))
if not _0x2157 or not _0xEBE0 or _0xEBE0.Health <= 0 then return end
_G.FlingActive = true
pcall(function()
_0xEBE0.Sit = false
_0xEBE0.PlatformStand = true
if _0x2157.Anchored then _0x2157.Anchored = false end
end)
local _0x92DF = Vector3.new(0, _0x850B, 0)
local _0xF97F = os.clock()
while os.clock() - _0xF97F < _0x5176 do
_0x5354 = _0x9350.Character
_0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
_0x2157 = _0x5354 and (_0x5354.PrimaryPart or _0x5354:FindFirstChild("HumanoidRootPart"))
if not _0x2157 or not _0xEBE0 or _0xEBE0.Health <= 0 then break end
if _0x2157.Anchored then _0x2157.Anchored = false end
_0x2157.AssemblyLinearVelocity = _0x92DF
_0x2157.Velocity = _0x92DF
_0xB825.Heartbeat:Wait()
end
pcall(function()
if _0xEBE0 and _0xEBE0.Parent then
_0xEBE0.PlatformStand = false
_0xEBE0:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end)
_G.FlingActive = false
end
_G.FlingUp = _0x8FB4
local _0x2E91 = Instance.new("BindableEvent")
_0x2E91.Event:Connect(function()
if _G.ResetFlingsUp then
pcall(_0x8FB4)
else
pcall(_0x80EA)
end
end)
task.spawn(function()
for _0xEE2A = 1, 12 do
local _0xC3B6 = pcall(function()
game:GetService("StarterGui"):SetCore("ResetButtonCallback", _0x2E91)
end)
if _0xC3B6 then break end
task.wait(1)
end
end)
local _0x5130 = 0
local function _0x30E8(isBalloon)
if isBalloon then
if tick() - _0x5130 < 20 then return end
_0x5130 = tick()
end
_0x80EA()
end
_G.executeReset = _0x30E8
if _G.AutoResetBalloon == nil then _G.AutoResetBalloon = true end
do
local _0x9F85 = _G.HubCfg.get("reset")
if type(_0x9F85.balloon) =="boolean"then _G.AutoResetBalloon = _0x9F85.balloon end
end
_G.setAutoResetBalloon = function(_0x035A)
_G.AutoResetBalloon = _0x035A and true or false
local _0x9F85 = _G.HubCfg.get("reset")
_0x9F85.balloon = _G.AutoResetBalloon
_G.HubCfg.save()
end
task.spawn(function()
while true do
task.wait(6)
if _G.AutoResetBalloon and not (_G._isTpMoving or _G.MonsterStealHold) then
pcall(function()
for _0xEE2A, _0x59B0 in ipairs(_0x0B32:GetDescendants()) do
if _0x59B0:IsA("TextLabel") or _0x59B0:IsA("TextButton") then
local _0xFDFA = _0x59B0.Text
if _0xFDFA and string.find(_0xFDFA,'ran "balloon" on you', 1, true) then
_0x30E8(true)
break
end
end
end
end)
end
end
end)
end)
if not _0xA445 then _0x4440("[RESET] BLOC EN ERREUR: ".. tostring(_0x0FC0)) end
end)
_0xD0F9(function()
local _0x22F4, _0x6E24 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
local _0x1C07 ="PlotBeam"local _0xC1EA ="PlotBeamAttach_Player"local _0xDD14 ="PlotBeamAttach_Plot"local _0xC272 = Color3.fromRGB(255, 255, 255)
if _G.LineToBase == nil then _G.LineToBase = true end
local _0xB1ED, _0x2894, _0x6AD6
local _0x9096, _0x79C3
local function _0xBC15()
local _0x4BF4 = workspace:FindFirstChild("MonsterBeamHolder")
if not _0x4BF4 or not _0x4BF4:IsA("Folder") then
if _0x4BF4 then pcall(function() _0x4BF4:Destroy() end) end
_0x4BF4 = Instance.new("Folder")
_0x4BF4.Name ="MonsterBeamHolder"_0x4BF4.Parent = workspace
end
return _0x4BF4
end
local function _0x68FB()
if _0x9096 and _0x9096.Parent then return _0x9096 end
if _0x9096 then pcall(function() _0x9096:Destroy() end) end
local _0x0CE5 = Instance.new("Part")
_0x0CE5.Name ="PlotBeamAnchor"; _0x0CE5.Anchored = true
_0x0CE5.CanCollide = false; _0x0CE5.CanQuery = false; _0x0CE5.CanTouch = false
_0x0CE5.Transparency = 1; _0x0CE5.CastShadow = false; _0x0CE5.Size = Vector3.new(1, 1, 1)
_0x0CE5.Parent = _0xBC15()
_0x9096 = _0x0CE5
return _0x0CE5
end
local function _0xB2C8(_0x1BC9)
if not _0x1BC9 then return end
_0x1BC9.FaceCamera = true
_0x1BC9.LightEmission = 1
_0x1BC9.Color = ColorSequence.new(_0xC272)
_0x1BC9.Transparency = NumberSequence.new(0)
_0x1BC9.Width0 = 0.45
_0x1BC9.Width1 = 0.45
_0x1BC9.TextureMode = Enum.TextureMode.Wrap
_0x1BC9.TextureSpeed = 0
_0x1BC9.Enabled = true
end
local function _0xAC29()
if _0xB1ED then pcall(function() _0xB1ED:Destroy() end) end
local _0x2157 = _0x9350.Character and _0x9350.Character:FindFirstChild("HumanoidRootPart")
if _0x2157 then
local _0x388C = _0x2157:FindFirstChild("PlotBeamGlow")
if _0x388C then pcall(function() _0x388C:Destroy() end) end
end
if _0x2894 then pcall(function() _0x2894:Destroy() end) end
if _0x6AD6 then pcall(function() _0x6AD6:Destroy() end) end
if _0x9096 then pcall(function() _0x9096:Destroy() end) end
_0xB1ED, _0x2894, _0x6AD6, _0x9096, _0x79C3 = nil, nil, nil, nil, nil
end
local _0xC105, _0xB21C = nil, 0
local function _0x58DD()
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return nil end
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
local _0x5C98 = _0x6C5D:FindFirstChild("PlotSign")
if _0x5C98 then
local _0xF6F3 = _0x5C98:FindFirstChild("YourBase")
if _0xF6F3 and _0xF6F3:IsA("BillboardGui") and _0xF6F3.Enabled then return _0x6C5D end
local _0xCAAA = _0x5C98:FindFirstChildWhichIsA("SurfaceGui", true)
if _0xCAAA then
local _0xDA7B = _0xCAAA:FindFirstChildWhichIsA("TextLabel", true)
if _0xDA7B and _0xDA7B.Text then
local _0xFDFA = _0xDA7B.Text:lower()
if _0xFDFA:find(_0x9350.DisplayName:lower(), 1, true)
or _0xFDFA:find(_0x9350.Name:lower(), 1, true) then
return _0x6C5D
end
end
end
end
end
return nil
end
local function _0x5248()
if _0xC105 and _0xC105.Parent and (os.clock() - _0xB21C) < 1.5 then
return _0xC105
end
_0xC105 = _0x58DD()
_0xB21C = os.clock()
return _0xC105
end
_G.MonsterFindMyPlot = _0x5248
local function _0x6AF0(_0x6C5D)
if not _0x6C5D then return nil end
local _0x5C98 = _0x6C5D:FindFirstChild("PlotSign")
if _0x5C98 then
if _0x5C98:IsA("BasePart") then return _0x5C98 end
local _0x4913 = _0x5C98:FindFirstChildWhichIsA("BasePart", true)
if _0x4913 then return _0x4913 end
end
local _0xF711 = _0x6C5D:FindFirstChild("MainRootPart")
if _0xF711 and _0xF711:IsA("BasePart") then return _0xF711 end
return _0x6C5D:FindFirstChildWhichIsA("BasePart")
end
local function _0x065F(_0x2157, _0xCAF2)
if not _0x2157 or not _0x2157.Parent or not _0xCAF2 then return end
_0x68FB()
_0x9096.Position = _0xCAF2
if not _0x2894 or not _0x2894.Parent or _0x2894.Parent ~= _0x2157 then
if _0x2894 then pcall(function() _0x2894:Destroy() end) end
_0x2894 = Instance.new("Attachment")
_0x2894.Name = _0xC1EA
_0x2894.Parent = _0x2157
end
if not _0x6AD6 or not _0x6AD6.Parent or _0x6AD6.Parent ~= _0x9096 then
if _0x6AD6 then pcall(function() _0x6AD6:Destroy() end) end
_0x6AD6 = Instance.new("Attachment")
_0x6AD6.Name = _0xDD14
_0x6AD6.Position = Vector3.new(0, 4, 0)
_0x6AD6.Parent = _0x9096
end
if not _0xB1ED or not _0xB1ED.Parent then
if _0xB1ED then pcall(function() _0xB1ED:Destroy() end) end
local _0xF505 = _0x2157:FindFirstChild("PlotBeamGlow")
if _0xF505 then pcall(function() _0xF505:Destroy() end) end
_0xB1ED = Instance.new("Beam")
_0xB1ED.Name = _0x1C07
_0xB2C8(_0xB1ED)
_0xB1ED.Parent = _0x2157
end
_0xB1ED.Attachment0 = _0x2894
_0xB1ED.Attachment1 = _0x6AD6
end
local _0x4326 = 10
_0x307D.Heartbeat:Connect(function()
if not _G.LineToBase then
if _0xB1ED or _0x2894 or _0x6AD6 or _0x9096 then _0xAC29() end
return
end
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then
if _0xB1ED then pcall(function() _0xB1ED:Destroy() end); _0xB1ED = nil end
if _0x2894 then pcall(function() _0x2894:Destroy() end); _0x2894 = nil end
return
end
_0x4326 = _0x4326 + 1
if _0x4326 >= 10 then
_0x4326 = 0
local _0xC46F = _0x5248()
if _0xC46F then
local _0x4859 = _0x6AF0(_0xC46F)
if _0x4859 and _0x4859.Parent then
_0x79C3 = _0x4859.Position
end
end
end
if _0x79C3 then
pcall(_0x065F, _0x2157, _0x79C3)
end
end)
_0x9350.CharacterAdded:Connect(function()
_0xB1ED, _0x2894 = nil, nil
_0x4326 = 10
end)
_G.toggleLineToBase = function(_0x035A)
_G.LineToBase = (_0x035A == nil) and (not _G.LineToBase) or (_0x035A and true or false)
if not _G.LineToBase then _0xAC29() end
end
end)
if not _0x22F4 then _0x4440("[LINETOBASE] BLOC EN ERREUR: ".. tostring(_0x6E24)) end
end)
_0xC2E9(function()
local _0x0AED, _0xF14D = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xE2EA = game:GetService("Lighting")
local _0x914D = _0x422E.LocalPlayer
if _G.EffetsRemover == nil then _G.EffetsRemover = true end
local _0x1CE0 = {
running = false,
connections = {},
originalMoveFunction = nil,
controlsProtected = false,
badLightingNames = { Blue = true, DiscoEffect = true, BeeBlur = true, ColorCorrection = true },
killClasses = {
BlurEffect = true,
BloomEffect = true,
SunRaysEffect = true,
ColorCorrectionEffect = true,
DepthOfFieldEffect = true,
},
}
_0x1CE0.nuke = function(obj)
if not obj or not obj.Parent then return end
if _0x1CE0.badLightingNames[obj.Name] then
pcall(function() obj:Destroy() end)
return
end
if _0x1CE0.killClasses[obj.ClassName] then
pcall(function() obj.Enabled = false end)
end
end
_0x1CE0.disconnectAll = function()
for _0xEE2A, _0x7156 in ipairs(_0x1CE0.connections) do
if typeof(_0x7156) =="RBXScriptConnection"then _0x7156:Disconnect() end
end
_0x1CE0.connections = {}
end
_0x1CE0.protectControls = function()
if _0x1CE0.controlsProtected then return end
task.spawn(function()
local _0x680B = _0x914D:WaitForChild("PlayerScripts", 60)
local _0x2860 = _0x680B and _0x680B:WaitForChild("PlayerModule", 60)
if not _0x2860 then return end
local _0x0A60
for _0xEE2A = 1, 300 do
local _0xC3B6, _0x9A9D = pcall(function() return require(_0x2860):GetControls() end)
if _0xC3B6 and _0x9A9D and type(_0x9A9D.moveFunction) =="function"then _0x0A60 = _0x9A9D break end
task.wait(0.1)
end
if not _0x0A60 or _0x1CE0.controlsProtected then return end
if not _0x1CE0.originalMoveFunction then _0x1CE0.originalMoveFunction = _0x0A60.moveFunction end
local function _0x015D(self, moveVector, relativeToCamera)
if _0x1CE0.originalMoveFunction then _0x1CE0.originalMoveFunction(self, moveVector, relativeToCamera) end
end
table.insert(_0x1CE0.connections, _0x307D.Heartbeat:Connect(function()
if not _0x1CE0.running or not _G.EffetsRemover then return end
if _G._isTpMoving then return end
if _0x0A60.moveFunction ~= _0x015D then
_0x0A60.moveFunction = _0x015D
end
end))
_0x0A60.moveFunction = _0x015D
_0x1CE0.controlsProtected = true
end)
end
_0x1CE0.restoreControls = function()
if not _0x1CE0.controlsProtected then return end
pcall(function()
local _0xE09C = _0x914D:FindFirstChild("PlayerScripts")
local _0x2EF5 = _0xE09C and _0xE09C:FindFirstChild("PlayerModule")
if not _0x2EF5 then return end
local _0x0A60 = require(_0x2EF5):GetControls()
if _0x0A60 and _0x1CE0.originalMoveFunction then
_0x0A60.moveFunction = _0x1CE0.originalMoveFunction
_0x1CE0.controlsProtected = false
end
end)
end
_0x1CE0.blockBuzzingSound = function()
pcall(function()
local _0xE09C = _0x914D:FindFirstChild("PlayerScripts")
local _0x04CD = _0xE09C and _0xE09C:FindFirstChild("Bee", true)
if _0x04CD then
local _0x4FBF = _0x04CD:FindFirstChild("Buzzing")
if _0x4FBF and _0x4FBF:IsA("Sound") then
_0x4FBF:Stop()
_0x4FBF.Volume = 0
end
end
end)
end
_0x1CE0.Enable = function()
if _0x1CE0.running then return end
_0x1CE0.running = true
_G.EffetsRemover = true
for _0xEE2A, _0x60B9 in ipairs(_0xE2EA:GetDescendants()) do _0x1CE0.nuke(_0x60B9) end
table.insert(_0x1CE0.connections, _0xE2EA.DescendantAdded:Connect(function(obj)
if not _0x1CE0.running or not _G.EffetsRemover then return end
_0x1CE0.nuke(obj)
end))
_0x1CE0.protectControls()
table.insert(_0x1CE0.connections, _0x307D.Heartbeat:Connect(function()
if not _0x1CE0.running or not _G.EffetsRemover then return end
_0x1CE0.blockBuzzingSound()
end))
end
_0x1CE0.Disable = function()
if not _0x1CE0.running then return end
_0x1CE0.running = false
_G.EffetsRemover = false
_0x1CE0.restoreControls()
_0x1CE0.disconnectAll()
end
_G.ANTI_BEE_DISCO = _0x1CE0
_G.setEffetsRemover = function(_0x035A)
if _0x035A then _0x1CE0.Enable() else _0x1CE0.Disable() end
end
if _G.EffetsRemover then _0x1CE0.Enable() end
end)
if not _0x0AED then _0x4440("[ANTIBEEDISCO] BLOC EN ERREUR: ".. tostring(_0xF14D)) end
end)
_0xC2E9(function()
local _0x9C97, _0x3EB3 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD50F = game:GetService("UserInputService")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
local _0xD13B, _0x9745, _0x83D1 = 50, 120, 70
local _0x9F85 = _G.HubCfg.get("actions")
if _G.MonsterFOV == nil then _G.MonsterFOV = _0x83D1 end
if _G.MonsterFOVEnabled == nil then _G.MonsterFOVEnabled = true end
local _0x391D, _0xA8CF = 240, 470
do
if tonumber(_0x9F85.fov) then _G.MonsterFOV = math.clamp(tonumber(_0x9F85.fov), _0xD13B, _0x9745) end
if tonumber(_0x9F85.x) then _0x391D = tonumber(_0x9F85.x) end
if tonumber(_0x9F85.y) then _0xA8CF = tonumber(_0x9F85.y) end
end
local function _0xED27()
_0x9F85.fov = _G.MonsterFOV
_0x9F85.x = _0x391D; _0x9F85.y = _0xA8CF
_G.HubCfg.save()
end
local function _0x68D4(_0x4210)
_0x4210 = math.clamp(math.floor((tonumber(_0x4210) or _0x83D1) + 0.5), _0xD13B, _0x9745)
_G.MonsterFOV = _0x4210
pcall(function()
_0x9F85.fov = _0x4210
local _0x00C6 = _G.HubCfg.get("visual")
_0x00C6.fov = _0x4210
_G.HubCfg.save()
end)
return _0x4210
end
_G.setFOV = _0x68D4
_0x68D4(_G.MonsterFOV)
_0x307D.RenderStepped:Connect(function()
if not _G.MonsterFOVEnabled then return end
local _0x2F74 = workspace.CurrentCamera
if _0x2F74 then
local _0x1F95 = tonumber(_G.MonsterFOV) or _0x83D1
if math.abs(_0x2F74.FieldOfView - _0x1F95) > 0.01 then
_0x2F74.FieldOfView = _0x1F95
end
end
end)
end)
if not _0x9C97 then _0x4440("[ACTIONS] BLOC EN ERREUR: ".. tostring(_0x3EB3)) end
end)
_0xD0F9(function()
local _0xCB1E, _0x837B = pcall(function()
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui")
local _0x9F85 = _G.HubCfg.get("esp")
if _G.MonsterPlayerESP == nil then _G.MonsterPlayerESP = true end
if _G.MonsterBaseOwnerESP == nil then _G.MonsterBaseOwnerESP = true end
do
if type(_0x9F85.player) =="boolean"then _G.MonsterPlayerESP = _0x9F85.player end
if type(_0x9F85.owner) =="boolean"then _G.MonsterBaseOwnerESP = _0x9F85.owner end
end
local function _0xED27()
_0x9F85.player = _G.MonsterPlayerESP
_0x9F85.owner = _G.MonsterBaseOwnerESP
_G.HubCfg.save()
end
local function _0xAD3F(_0xB696)
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return nil end
local _0xAB8A, _0x20DE = nil, math.huge
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
local _0xCAF2
if _0x6C5D:IsA("Model") then
_0xCAF2 = _0x6C5D.PrimaryPart and _0x6C5D.PrimaryPart.Position or _0x6C5D:GetPivot().Position
else
_0xCAF2 = _0x6C5D.Position
end
if _0xCAF2 then
local _0xF8FF = math.sqrt((_0xB696.X - _0xCAF2.X)^2 + (_0xB696.Z - _0xCAF2.Z)^2)
if _0xF8FF < _0x20DE then _0x20DE = _0xF8FF; _0xAB8A = _0x6C5D end
end
end
if _0xAB8A and _0x20DE < 72 then return _0xAB8A end
return nil
end
local function _0x5722(_0x6C5D)
if not _0x6C5D then return nil end
local _0x5C98 = _0x6C5D:FindFirstChild("PlotSign")
local _0xDE49 = _0x5C98
and _0x5C98:FindFirstChild("SurfaceGui")
and _0x5C98.SurfaceGui:FindFirstChild("Frame")
and _0x5C98.SurfaceGui.Frame:FindFirstChild("TextLabel")
if _0xDE49 then
local _0x7EB8 = _0xDE49.Text
local _0xD011 = (_0x7EB8 and _0x7EB8:match("^(.-)'")) or _0x7EB8
if _0xD011 and _0xD011 ~=""then
for _0xEE2A, _0x0CE5 in ipairs(_0x422E:GetPlayers()) do
if (_0x0CE5.DisplayName == _0xD011) or (_0x0CE5.Name == _0xD011) then return _0x0CE5 end
end
end
end
return nil
end
local _0x7164 = {}
local _0xDB7F = { ["Boogie Bomb"]=true, ["Medusa's Head"]=true, ["Body Swap Potion"]=true,
["Laser Cape"]=true, ["Rainbowrath Sword"]=true, ["Gummy Bear"]=true }
local function _0x189B(_0x0CE5)
local _0x9A9D = _0x0CE5.Character; if not _0x9A9D then return nil end
for _0xEE2A, _0x68B9 in ipairs(_0x9A9D:GetChildren()) do if _0x68B9:IsA("Tool") then return _0x68B9.Name end end
return nil
end
local function _0x161D(_0x7711)
local _0x476E = Instance.new("BillboardGui")
_0x476E.Name ="PlayerESP_".. tostring(_0x7711.UserId); _0x476E.Size = UDim2.new(0, 170, 0, 48)
_0x476E.StudsOffsetWorldSpace = Vector3.new(0, 2.8, 0); _0x476E.AlwaysOnTop = true
_0x476E.LightInfluence = 0; _0x476E.ResetOnSpawn = false
local _0xA592 = Instance.new("TextLabel", _0x476E); _0xA592.Size = UDim2.new(1, 0, 0, 18)
_0xA592.BackgroundTransparency = 1; _0xA592.Font = Enum.Font.GothamBold; _0xA592.TextSize = 14
_0xA592.TextColor3 = Color3.fromRGB(255, 255, 255); _0xA592.TextStrokeTransparency = 0.4
_0xA592.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); _0xA592.Text = _0x7711.Name
local _0xA406 = Instance.new("TextLabel", _0x476E); _0xA406.Name ="ToolLabel"_0xA406.Size = UDim2.new(1, 0, 0, 13); _0xA406.Position = UDim2.new(0, 0, 0, 18)
_0xA406.BackgroundTransparency = 1; _0xA406.Font = Enum.Font.GothamMedium; _0xA406.TextSize = 11
_0xA406.TextColor3 = Color3.fromRGB(100, 220, 255); _0xA406.TextStrokeTransparency = 0.4
_0xA406.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); _0xA406.Text = _0x189B(_0x7711) or""local _0x8B0E = Instance.new("TextLabel", _0x476E); _0x8B0E.Name ="StealLabel"_0x8B0E.Size = UDim2.new(1, 0, 0, 13); _0x8B0E.Position = UDim2.new(0, 0, 0, 31)
_0x8B0E.BackgroundTransparency = 1; _0x8B0E.Font = Enum.Font.GothamBold; _0x8B0E.TextSize = 11
_0x8B0E.TextColor3 = Color3.fromRGB(255, 60, 60); _0x8B0E.TextStrokeTransparency = 0.4
_0x8B0E.TextStrokeColor3 = Color3.fromRGB(0, 0, 0); _0x8B0E.Text =""return _0x476E, _0xA592
end
local function _0x2077(_0x7711)
if _0x7711 == _0x9350 then return end
local _0x2157 = _0x7711.Character and _0x7711.Character:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return end
local _0xEBE0 = _0x7711.Character:FindFirstChild("Humanoid")
if _0xEBE0 then _0xEBE0.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
local _0xBB24 = _0x7711.UserId; local _0x2F01 = _0x7164[_0xBB24]
if not _0x2F01 or not _0x2F01.bb or not _0x2F01.bb.Parent then
if _0x2F01 and _0x2F01.bb then pcall(function() _0x2F01.bb:Destroy() end) end
local _0x476E, _0xA592 = _0x161D(_0x7711)
_0x476E.Adornee = _0x2157; _0x476E.Parent = _0x2157
_0x7164[_0xBB24] = { _0x476E = _0x476E, _0xA592 = _0xA592, _0xFB13 = _0x7711 }
elseif _0x2F01.bb.Adornee ~= _0x2157 then
_0x2F01.bb.Adornee = _0x2157; _0x2F01.bb.Parent = _0x2157
end
end
local function _0xCFA5()
for _0xBB24, _0x2F01 in pairs(_0x7164) do
if _0x2F01.bb then pcall(_0x2F01.bb.Destroy, _0x2F01.bb) end
_0x7164[_0xBB24] = nil
end
end
_G.setPlayerESP = function(_0x035A)
_G.MonsterPlayerESP = _0x035A and true or false
if not _G.MonsterPlayerESP then _0xCFA5() end
_0xED27()
end
task.spawn(function()
while true do
task.wait(6)
if _G._isTpMoving or _G.MonsterStealHold then continue end
if _G.MonsterPlayerESP then
for _0xEE2A, _0x7711 in ipairs(_0x422E:GetPlayers()) do
if _0x7711 ~= _0x9350 then pcall(_0x2077, _0x7711) end
end
for _0xEE2A, _0x2F01 in pairs(_0x7164) do
if _0x2F01.bb and _0x2F01.bb.Parent then
pcall(function()
local _0x83BA = _0x2F01.bb:FindFirstChild("ToolLabel")
if _0x83BA then
local _0x6C58 = _0x189B(_0x2F01.player)
_0x83BA.Text = _0x6C58 or""if _0x2F01.nameLbl then
_0x2F01.nameLbl.TextColor3 = (_0x6C58 and _0xDB7F[_0x6C58])
and Color3.fromRGB(255, 60, 60) or Color3.fromRGB(255, 255, 255)
end
end
end)
pcall(function()
local _0x8DD7 = _0x2F01.bb:FindFirstChild("StealLabel")
if _0x8DD7 then
_0x8DD7.Text = _0x2F01.player:GetAttribute("Stealing") and"Stealing..."or""end
end)
end
end
else
_0xCFA5()
end
end
end)
local _0x17AE = {}
local function _0xE1E0(_0x091B)
if not _0x091B then return end
if _0x091B.hl then pcall(function() _0x091B.hl:Destroy() end) end
if _0x091B.bb then pcall(function() _0x091B.bb:Destroy() end) end
end
local function _0xCA60()
for _0xBB24, _0x091B in pairs(_0x17AE) do _0xE1E0(_0x091B); _0x17AE[_0xBB24] = nil end
end
local function _0x3BE5()
local _0x476E = Instance.new("BillboardGui")
_0x476E.Name ="BaseOwnerTag"; _0x476E.Size = UDim2.new(0, 160, 0, 34)
_0x476E.StudsOffsetWorldSpace = Vector3.new(0, 3.6, 0); _0x476E.AlwaysOnTop = true; _0x476E.LightInfluence = 0
local _0x7637 = Instance.new("TextLabel", _0x476E)
_0x7637.Size = UDim2.fromScale(1, 1); _0x7637.BackgroundTransparency = 1
_0x7637.Font = Enum.Font.GothamBlack; _0x7637.TextSize = 18
_0x7637.TextColor3 = Color3.fromRGB(255, 60, 60)
_0x7637.TextStrokeTransparency = 0; _0x7637.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0x7637.Text ="BASE OWNER"return _0x476E
end
local function _0xE0C2(_0x7711)
for _0xBB24, _0x091B in pairs(_0x17AE) do
if not _0x7711 or _0xBB24 ~= _0x7711.UserId then _0xE1E0(_0x091B); _0x17AE[_0xBB24] = nil end
end
if not _0x7711 or not _0x7711.Character then return end
local _0xBB24 = _0x7711.UserId
local _0x091B = _0x17AE[_0xBB24]; if not _0x091B then _0x091B = {}; _0x17AE[_0xBB24] = _0x091B end
if not _0x091B.hl or not _0x091B.hl.Parent then
if _0x091B.hl then pcall(function() _0x091B.hl:Destroy() end) end
local _0x4796 = Instance.new("Highlight")
_0x4796.Name ="BaseOwnerESP"_0x4796.FillColor = Color3.fromRGB(255, 0, 0); _0x4796.FillTransparency = 0.6
_0x4796.OutlineColor = Color3.fromRGB(255, 0, 0); _0x4796.OutlineTransparency = 0
_0x4796.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x4796.Parent = _0x1E5D
_0x091B.hl = _0x4796
end
if _0x091B.hl.Adornee ~= _0x7711.Character then _0x091B.hl.Adornee = _0x7711.Character end
if not _0x091B.bb or not _0x091B.bb.Parent then
if _0x091B.bb then pcall(function() _0x091B.bb:Destroy() end) end
_0x091B.bb = _0x3BE5(); _0x091B.bb.Parent = _0x1E5D
end
local _0xE313 = _0x7711.Character:FindFirstChild("Head") or _0x7711.Character:FindFirstChild("HumanoidRootPart")
if _0xE313 and _0x091B.bb.Adornee ~= _0xE313 then _0x091B.bb.Adornee = _0xE313 end
end
local function _0x65AB()
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then _0xE0C2(nil); return end
local _0x6C5D = _0xAD3F(_0x2157.Position)
local _0x6177 = _0x6C5D and _0x5722(_0x6C5D)
if _0x6177 == _0x9350 then _0x6177 = nil end
_0xE0C2(_0x6177)
end
_G.setBaseOwnerESP = function(_0x035A)
_G.MonsterBaseOwnerESP = _0x035A and true or false
if _G.MonsterBaseOwnerESP then pcall(_0x65AB) else _0xCA60() end
_0xED27()
end
_G.clearBaseOwnerESP = _0xCA60
task.spawn(function()
while true do
task.wait(6)
if _G.MonsterBaseOwnerESP and not (_G._isTpMoving or _G.MonsterStealHold) then pcall(_0x65AB)
elseif next(_0x17AE) then _0xCA60() end
end
end)
end)
if not _0xCB1E then _0x4440("[ESP2] BLOC EN ERREUR: ".. tostring(_0x837B)) end
end)
_0xC2E9(function()
task.wait(4)
local _0x42A3, _0xAB76 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xAAD8 = game:GetService("Stats")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x0D99 = Instance.new("ScreenGui")
_0x0D99.Name ="MonsterWatermark"_0x0D99.ResetOnSpawn = false
_0x0D99.IgnoreGuiInset = true
_0x0D99.ZIndexBehavior = Enum.ZIndexBehavior.Global
_0x0D99.DisplayOrder = 999998
pcall(function() if syn and syn.protect_gui then syn.protect_gui(_0x0D99) end end)
_0x0D99.Parent = _0x0B32
local _0x3A0C = Instance.new("Frame")
_0x3A0C.AnchorPoint = Vector2.new(0.5, 0)
_0x3A0C.Position = UDim2.new(0.5, 0, 0, 6)
_0x3A0C.Size = UDim2.new(0, 190, 0, 24)
_0x3A0C.BackgroundColor3 = _0x5F39.C.PANEL
_0x3A0C.BackgroundTransparency = 0.15
_0x3A0C.BorderSizePixel = 0
_0x3A0C.Parent = _0x0D99
_0x5F39.corner(_0x3A0C, 8)
_0x5F39.stroke(_0x3A0C).Transparency = 0.35
local _0xAA93 = Instance.new("Frame", _0x3A0C)
_0xAA93.Size = UDim2.new(0, 3, 1, -8); _0xAA93.Position = UDim2.fromOffset(5, 4)
_0xAA93.BackgroundColor3 = _0x5F39.C.ACCENT; _0xAA93.BorderSizePixel = 0
_0x5F39.corner(_0xAA93, 2)
local _0xDA7B = _0x5F39.label({ _0xCF75 = _0x3A0C, bold = true, _0x0A45 = 12,
align = Enum.TextXAlignment.Center, text ="FPS: --  |  PING: --"})
_0xDA7B.Size = UDim2.new(1, -18, 1, 0)
_0xDA7B.Position = UDim2.new(0, 12, 0, 0)
_0xDA7B.TextStrokeTransparency = 0.4
_0xDA7B.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
local _0x3522, _0x81D8, _0x9C15 = 0, 0, 0
_0x307D.RenderStepped:Connect(function(dt)
_0x3522 = _0x3522 + 1; _0x81D8 = _0x81D8 + dt
if _0x81D8 >= 0.5 then _0x9C15 = math.floor(_0x3522 / _0x81D8 + 0.5); _0x3522 = 0; _0x81D8 = 0 end
end)
task.spawn(function()
while _0x3A0C.Parent do
local _0x7D2A = 0
pcall(function() _0x7D2A = math.floor(_0xAAD8.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
local _0x1244 = string.format("FPS: %d  |  PING: %dms", _0x9C15, _0x7D2A)
if _0xDA7B.Text ~= _0x1244 then _0xDA7B.Text = _0x1244 end
task.wait(0.5)
end
end)
end)
if not _0x42A3 then _0x4440("[WATERMARK FPS/PING] BLOC EN ERREUR: ".. tostring(_0xAB76)) end
end)
_0xC2E9(function()
task.wait(4)
local _0xE672, _0xB597 = pcall(function()
local _0x422E = game:GetService("Players")
local _0xF370 = game:GetService("Workspace")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x0D99 = Instance.new("ScreenGui")
_0x0D99.Name ="MonsterBaseTimer"_0x0D99.ResetOnSpawn = false
_0x0D99.IgnoreGuiInset = true
_0x0D99.ZIndexBehavior = Enum.ZIndexBehavior.Global
_0x0D99.DisplayOrder = 999998
pcall(function() if syn and syn.protect_gui then syn.protect_gui(_0x0D99) end end)
_0x0D99.Parent = _0x0B32
local _0x3A0C = Instance.new("Frame")
_0x3A0C.AnchorPoint = Vector2.new(0.5, 0)
_0x3A0C.Position = UDim2.new(0.5, 0, 0, 54)
_0x3A0C.Size = UDim2.new(0, 120, 0, 52)
_0x3A0C.BackgroundTransparency = 1
_0x3A0C.BorderSizePixel = 0
_0x3A0C.Visible = false
_0x3A0C.Parent = _0x0D99
local _0xDA7B = Instance.new("TextLabel")
_0xDA7B.BackgroundTransparency = 1
_0xDA7B.Size = UDim2.new(1, 0, 1, 0)
_0xDA7B.Position = UDim2.new(0, 0, 0, 0)
_0xDA7B.Font = _0x5F39.FONTK
_0xDA7B.TextSize = 38
_0xDA7B.TextColor3 = _0x5F39.C.TEXT
_0xDA7B.TextStrokeTransparency = 0.5
_0xDA7B.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xDA7B.TextXAlignment = Enum.TextXAlignment.Center
_0xDA7B.Text ="--"_0xDA7B.Parent = _0x3A0C
local function _0xBD96(_0xB696)
local _0xD455 = _0xF370:FindFirstChild("Plots")
if not _0xD455 then return nil end
local _0x6B32, _0xB020 = nil,90 * 90
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
local _0xB3D4
if _0x6C5D:IsA("Model") then
_0xB3D4 = _0x6C5D.PrimaryPart and _0x6C5D.PrimaryPart.Position or _0x6C5D:GetPivot().Position
elseif _0x6C5D:IsA("BasePart") then
_0xB3D4 = _0x6C5D.Position
end
if _0xB3D4 then
local _0xA8C1, _0xEC49 = _0xB696.X - _0xB3D4.X, _0xB696.Z - _0xB3D4.Z
local _0xEF70 = _0xA8C1 * _0xA8C1 + _0xEC49 * _0xEC49
if _0xEF70 < _0xB020 then _0xB020 = _0xEF70; _0x6B32 = _0x6C5D end
end
end
return _0x6B32
end
local function _0xA4D5(_0x6C5D)
local _0xD2E7, _0x2E63 = math.huge, nil
for _0xEE2A, _0x59B0 in ipairs(_0x6C5D:GetDescendants()) do
if _0x59B0:IsA("BillboardGui") then
local _0x1BE7 = _0x59B0:FindFirstChild("RemainingTime")
if _0x1BE7 then
local _0xEEC1 = _0x59B0.Adornee or _0x59B0.Parent
local _0x995A = (_0xEEC1 and _0xEEC1:IsA("BasePart")) and _0xEEC1.Position.Y or math.huge
if _0x995A < _0xD2E7 then _0xD2E7 = _0x995A; _0x2E63 = _0x1BE7.Text end
end
end
end
return _0x2E63
end
task.spawn(function()
while _0x0D99.Parent do
task.wait(0.5)
if not _G._isTpMoving then
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
local _0x6C5D = _0x2157 and _0xBD96(_0x2157.Position)
local _0xBC91 = _0x6C5D and _0xA4D5(_0x6C5D)
if _0xBC91 and _0xBC91 ~=""then
if _0xDA7B.Text ~= _0xBC91 then _0xDA7B.Text = _0xBC91 end
if not _0x3A0C.Visible then _0x3A0C.Visible = true end
elseif _0x3A0C.Visible then
_0x3A0C.Visible = false
end
end
end
end)
end)
if not _0xE672 then _0x4440("[BASE TIMER] BLOC EN ERREUR: ".. tostring(_0xB597)) end
end)
if _G.AntiDieDisabled == nil then _G.AntiDieDisabled = false end
_0xC2E9(function()
local _0xA638, _0xCE45 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
local _0x33BF, _0x3B4C, _0x4090
local function _0x335F(_0xEBE0)
pcall(function() _0xEBE0.BreakJointsOnDeath = false end)
pcall(function() _0xEBE0.RequiresNeck = false end)
pcall(function() _0xEBE0:SetStateEnabled(Enum.HumanoidStateType.Dead, false) end)
pcall(function() _0xEBE0:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
pcall(function() _0xEBE0:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false) end)
pcall(function() _0xEBE0:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end)
end
local function _0x4DF7(_0xEBE0)
pcall(function() _0xEBE0.Health = _0xEBE0.MaxHealth end)
pcall(function() _0xEBE0:ChangeState(Enum.HumanoidStateType.Running) end)
end
local function _0xEB0B()
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 then return end
_0x335F(_0xEBE0)
if _0x33BF then pcall(function() _0x33BF:Disconnect() end) end
if _0x3B4C then pcall(function() _0x3B4C:Disconnect() end) end
if _0x4090 then pcall(function() _0x4090:Disconnect() end) end
_0x33BF = _0xEBE0:GetPropertyChangedSignal("Health"):Connect(function()
if _G.AntiDieDisabled then return end
if _0xEBE0.Health <= 0 then _0x4DF7(_0xEBE0) end
end)
_0x3B4C = _0xEBE0.Died:Connect(function()
if _G.AntiDieDisabled then return end
_0x4DF7(_0xEBE0)
end)
local _0xFFC0 = 0
_0x4090 = _0x307D.Heartbeat:Connect(function()
if _G.AntiDieDisabled or not _0xEBE0 or not _0xEBE0.Parent then return end
local _0xE265 = os.clock()
if _0xE265 - _0xFFC0 >= 0.5 then _0xFFC0 = _0xE265; _0x335F(_0xEBE0) end
if _0xEBE0.Health <= 0 then _0x4DF7(_0xEBE0) end
if _G.MonsterTPHealLock and _0xEBE0.Health < _0xEBE0.MaxHealth then
pcall(function() _0xEBE0.Health = _0xEBE0.MaxHealth end)
end
local _0x26C5 = _0xEBE0:GetState()
if _0x26C5 == Enum.HumanoidStateType.Dead or _0x26C5 == Enum.HumanoidStateType.Ragdoll
or _0x26C5 == Enum.HumanoidStateType.FallingDown then
pcall(function() _0xEBE0:ChangeState(Enum.HumanoidStateType.Running) end)
end
end)
end
_0xEB0B()
_0x9350.CharacterAdded:Connect(function(_0x5354)
local _0xEBE0 = _0x5354:WaitForChild("Humanoid", 5)
if _0xEBE0 then _0x335F(_0xEBE0) end
task.wait(0.1)
_0xEB0B()
end)
end)
if not _0xA638 then _0x4440("[ANTI-DIE] BLOC EN ERREUR: ".. tostring(_0xCE45)) end
end)
_0xD0F9(function()
local _0x7CE4, _0x5609 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
local _0x9D5B, _0x4B22 = {}, false
local function _0x017A()
_0x4B22 = false
for _0xEE2A, _0x9A9D in ipairs(_0x9D5B) do
if typeof(_0x9A9D) =="RBXScriptConnection"then _0x9A9D:Disconnect() end
end
_0x9D5B = {}
end
local function _0x0145()
_0x4B22 = true
local _0x9E31 = _0x9350.Character; if not _0x9E31 then return end
local _0x345D = _0x9E31:FindFirstChild("HumanoidRootPart")
for _0xEE2A, _0x68B9 in pairs(workspace.CurrentCamera:GetChildren()) do
if _0x68B9.Name =="HumanoidRootPart"then _0x345D = _0x68B9; break end
end
if not _0x345D then return end
table.insert(_0x9D5B, _0x307D.Stepped:Connect(function()
if not _0x4B22 then return end
for _0xEE2A, _0x0CE5 in ipairs(_0x422E:GetPlayers()) do
if _0x0CE5 ~= _0x9350 and _0x0CE5.Character then
for _0xEE2A, _0x6959 in ipairs(_0x0CE5.Character:GetChildren()) do
if _0x6959:IsA("BasePart") then _0x6959.CanCollide = false end
end
end
end
end))
local _0xC9E1 = coroutine.create(function()
if _G.invisibleStealEnabled then _0x345D.CFrame = _0x345D.CFrame * CFrame.new(0, 3, 0) end
while _0x4B22 do
_0x307D.Heartbeat:Wait(); if not _0x345D or not _0x345D.Parent then break end
local _0x4210 = _0x345D.Velocity; _0x345D.Velocity = _0x4210 * 10000 + Vector3.new(0, 10000, 0)
_0x307D.RenderStepped:Wait(); if _0x345D then _0x345D.Velocity = _0x4210 end
_0x307D.Stepped:Wait(); if _0x345D then _0x345D.Velocity = _0x4210 + Vector3.new(0, 0.1, 0) end
end
end)
coroutine.resume(_0xC9E1); table.insert(_0x9D5B, _0xC9E1)
end
_G.MonsterDropBrainrot = function()
if _0x4B22 then return end
_0x0145()
task.delay(0.4, _0x017A)
end
_G.MonsterKick = function()
pcall(function() game:Shutdown() end)
pcall(function() _0x9350:Kick("") end)
end
end)
if not _0x7CE4 then _0x4440("[DROP/KICK] BLOC EN ERREUR: ".. tostring(_0x5609)) end
end)
_0xC2E9(function()
task.wait(4)
local _0xC3AA, _0x3F79 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xC673 = game:GetService("ReplicatedStorage")
local _0xF370 = workspace
local _0x914D = _0x422E.LocalPlayer
if _G.MonsterAutoBuyRange == nil then _G.MonsterAutoBuyRange = 60 end
if _G.MonsterAutoBuyFireRange == nil then _G.MonsterAutoBuyFireRange = 150 end
local _0xE0FD = setmetatable({
AutoBuyEnabled = false, AutoGrabSpeed = 17, AutoKickOnSteal = false, TpSettings = {},
}, { __index = function(_0xEE2A, _0x498A)
if _0x498A =="AutoBuyRange"then return tonumber(_G.MonsterAutoBuyRange) or 60 end
return nil
end })
local function _0x7CD8() end
local function _0x7E8E() end
local function _0xDB08() end
local _0x223A = { ConveyorAnimals = {} }
local function _0xB57F(fn) return fn end
local function _0xE37F()
if _G.MonsterDoAutoKick then pcall(_G.MonsterDoAutoKick)
elseif _G.MonsterKick then pcall(_G.MonsterKick) end
end
local _0x63EC = nil
local function _0x9319() end
local _0xDCD3, _0x0ACD, _0x7A09
local _0xF4CB
local function _0x783C()
local _0x36C2 = false
pcall(function()
local _0x091B = _0xF370:FindFirstChild("XiAutoBuyRing")
if _0x091B then _0x091B:Destroy() end
end)
_0xF4CB = function(_0x035A)
if _0x035A ~= nil then
_0x36C2 = _0x035A
else
_0x36C2 = not _0x36C2
end
_0xE0FD.AutoBuyEnabled = _0x36C2
pcall(_0x7CD8)
pcall(_0x7E8E,"Auto Buy", _0x36C2)
if not _0x36C2 then
pcall(function() local _0x091B = _0xF370:FindFirstChild("XiAutoBuyRing"); if _0x091B then _0x091B:Destroy() end end)
end
pcall(_0xDB08,"AUTO BUY", _0x36C2 and"ENABLED"or"DISABLED")
if _G.AutoBuyOnToggle then
pcall(_G.AutoBuyOnToggle, _0x36C2)
end
end
local _0xDEAD = {
common = true, uncommon = true, rare = true, epic = true,
legendary = true, secret = true, divine = true, rainbow = true,
cursed = true, gold = true, diamond = true,
}
local function _0x264D(_0x7018)
if not _0x7018 then return"Brainrot",""end
local _0x52DC, _0xFAF9 ="",""for _0xEE2A, _0x476E in ipairs(_0x7018:GetDescendants()) do
if _0x476E:IsA("BillboardGui") then
for _0xEE2A, _0x7637 in ipairs(_0x476E:GetDescendants()) do
if _0x7637:IsA("TextLabel") and _0x7637.Text and _0x7637.Text ~=""then
local _0xFDFA = _0x7637.Text:match("^%s*(.-)%s*$")
local _0x83BA = _0xFDFA:lower()
if _0xDEAD[_0x83BA] then continue end
if _0xFDFA:match("^%$[%d%.]+[KkMmBb]?/s$") then
if _0xFAF9 ==""then _0xFAF9 = _0xFDFA end
continue
end
if _0xFDFA:match("^%$[%d%.]+[KkMmBb]?$") then continue end
if _0xFDFA:match("^[%d%.]+[KkMmBb]?$") then continue end
if _0x52DC ==""and #_0xFDFA > 1 then _0x52DC = _0xFDFA end
end
end
end
end
if _0x52DC ==""then
pcall(function()
local _0xC4C7 = _0xDCD3[_0x7018.Name]
if _0xC4C7 and _0xC4C7.DisplayName then
_0x52DC = _0xC4C7.DisplayName
local _0x715E = _0x0ACD:GetGeneration(_0x7018.Name, nil, nil, nil)
local _0x93EA ="$".. _0x7A09:ToString(_0x715E) .."/s"_0xFAF9 = _0x93EA
end
end)
end
if _0x52DC ==""then _0x52DC = _0x7018.Name ~=""and _0x7018.Name or"Brainrot"end
return _0x52DC, _0xFAF9
end
local function _0xF8EB()
local _0x18F3 = {}
for _0xEE2A, obj in ipairs(_0xF370:GetDescendants()) do
if not (obj:IsA("ProximityPrompt") and obj.Enabled) then continue end
local _0xBC91 = obj.ActionText or""if not (_0xBC91 =="Purchase"or _0xBC91:lower():find("purchase") or _0xBC91:lower():find("comprar")) then continue end
local _0x4913 = obj.Parent
if not _0x4913 then continue end
local _0x34C2 = (_0x4913:IsA("Attachment") and _0x4913.Parent) or _0x4913
if not (_0x34C2 and _0x34C2:IsA("BasePart")) then continue end
_0x18F3[#_0x18F3 + 1] = { _0xA7E3 = obj, _0x4913 = _0x34C2, _0x7018 = _0x34C2.Parent }
end
return _0x18F3
end
_0x223A.ConveyorAnimals = {}
local function _0x4CD9()
local _0xC3B6, _0xDDB8 = pcall(_0xF8EB)
if _0xC3B6 and _0xDDB8 then
_0x223A.ConveyorAnimals = _0xDDB8
end
end
_G.refreshConveyor = _0x4CD9
local _0xFC82 = nil
local function _0xE261()
if _0xFC82 and _0xFC82.Parent then return _0xFC82 end
pcall(function()
local _0xC0EF = _0xC673:FindFirstChild("Packages") and _0xC673.Packages:FindFirstChild("Net")
if not _0xC0EF then return end
local _0x8894 = {"buy","purchase","animal","shop","acquire","conveyor"}
for _0xEE2A, _0x4210 in ipairs(_0xC0EF:GetChildren()) do
local _0xAB42 = (_0x4210.Name or""):lower()
for _0xEE2A, _0x39A7 in ipairs(_0x8894) do
if _0xAB42:find(_0x39A7) then
_0xFC82 = _0x4210
return
end
end
end
end)
return _0xFC82
end
local _0x2854 = setmetatable({}, {__mode ="k"})
local _0x263A = setmetatable({}, {__mode ="k"})
local _0xEDBC = 0.03
local function _0xFCD5(_0xA7E3)
if not _0xA7E3 or not _0xA7E3.Parent or not _0xA7E3.Enabled then return end
local _0xE265 = os.clock()
local _0x6444 = _0x2854[_0xA7E3]
if _0x6444 and (_0xE265 - _0x6444) < _0xEDBC then return end
_0x2854[_0xA7E3] = _0xE265
pcall(function()
if fireproximityprompt then fireproximityprompt(_0xA7E3) end
end)
if _G.MonsterAutoBuyFireRemote then
if _0x263A[_0xA7E3] then return end
_0x263A[_0xA7E3] = true
task.spawn(function()
local _0xC436 = _0xE261()
if _0xC436 then
pcall(function()
if _0xC436:IsA("RemoteFunction") then
_0xC436:InvokeServer(_0xA7E3.Parent)
elseif _0xC436:IsA("RemoteEvent") then
_0xC436:FireServer(_0xA7E3.Parent)
end
end)
end
_0x263A[_0xA7E3] = nil
end)
end
end
local _0x0BB0 = nil
local _0x79B1 = false
local _0xAE02 = {"Flying Carpet","Carpet","Cloud","Witch's Broom","Cupid's Wings","Santa's Sleigh","Magic Carpet","Waverider"}
local function _0x9A31(_0xFDFA)
if not (_0xFDFA and _0xFDFA:IsA("Tool")) then return false end
local _0xC1F2 = (_0xE0FD.TpSettings and _0xE0FD.TpSettings.Tool) or""if _0xC1F2 ~=""and _0xFDFA.Name == _0xC1F2 then return true end
local _0x0BB9 = _0xFDFA.Name or""for _0xEE2A, _0x1308 in ipairs(_0xAE02) do if _0x0BB9 == _0x1308 then return true end end
local _0xAB42 = _0x0BB9:lower()
return _0xAB42:find("carpet") ~= nil or _0xAB42:find("broom") ~= nil or _0xAB42:find("glider") ~= nil or _0xAB42:find("wings") ~= nil
end
local function _0x37C5()
pcall(function()
local _0x5354 = _0x914D.Character
local _0x4406 = _0x914D:FindFirstChild("Backpack")
if not _0x5354 or not _0x4406 then return end
for _0xEE2A, _0xFDFA in ipairs(_0x5354:GetChildren()) do
if _0x9A31(_0xFDFA) then _0xFDFA.Parent = _0x4406 end
end
end)
end
local function _0x8CBD()
pcall(function()
local _0x5354 = _0x914D.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x5354 or not _0xEBE0 then return end
for _0xEE2A, _0xFDFA in ipairs(_0x5354:GetChildren()) do if _0x9A31(_0xFDFA) then return end end
local _0x4406 = _0x914D:FindFirstChild("Backpack")
if _0x4406 then
for _0xEE2A, _0xFDFA in ipairs(_0x4406:GetChildren()) do
if _0x9A31(_0xFDFA) then _0xEBE0:EquipTool(_0xFDFA); return end
end
end
end)
end
local function _0x5D25()
if _G.MonsterAutoBuyKeepCarpet == false then return end
pcall(function()
local _0x5354 = _0x914D.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x5354 or not _0xEBE0 then return end
for _0xEE2A, _0xFDFA in ipairs(_0x5354:GetChildren()) do
if _0xFDFA:IsA("Tool") then return end
end
local _0x4406 = _0x914D:FindFirstChild("Backpack")
if _0x4406 then
for _0xEE2A, _0xFDFA in ipairs(_0x4406:GetChildren()) do
if _0x9A31(_0xFDFA) then _0xEBE0:EquipTool(_0xFDFA); return end
end
end
end)
end
local function _0x1F1F()
if _0x0BB0 then _0x0BB0:Disconnect(); _0x0BB0 = nil end
if _G.MonsterAutoBuyKeepCarpet == false then return end
_0x8CBD()
end
local function _0x80C0()
if _0x0BB0 then _0x0BB0:Disconnect(); _0x0BB0 = nil end
end
local _0xE6E0 = 6.0
local _0x841F = 0.03
local _0x8D2A = 17
local _0x3D23 = nil
local _0x92AB = nil
local _0x24AC = nil
local _0x56E5 = false
local _0x6C8E = 2
local _0x8680 = nil
local _0x4D37 = 0
local function _0x9545()
return _0x92AB and _0x92AB.Parent and _0x24AC and _0x24AC.Parent
end
local function _0x4FC5()
return _0x3D23 and _0x3D23.prompt and _0x3D23.prompt.Parent and _0x3D23.prompt.Enabled
end
local _0xC3D2 = nil
local function _0x6047(_0x2157)
local _0xE6F9 = math.clamp(_0xE0FD.AutoGrabSpeed or 17, 5, 100)
local _0x6C7E = 8000 + _0xE6F9 * 300
local _0xDB5F = _0x2157.AssemblyMass
if not _0xDB5F or _0xDB5F <= 0 then _0xDB5F = 14 end
local _0x6303 = 2 * math.sqrt(_0x6C7E * _0xDB5F)
local _0xF01B = _0xDB5F * 60000
if _0xC3D2 and _0xC3D2.Parent == _0x2157 then
_0xC3D2.MaxForce = Vector3.new(_0xF01B, _0xF01B, _0xF01B)
_0xC3D2.P = _0x6C7E
_0xC3D2.D = _0x6303
return _0xC3D2
end
if _0xC3D2 then _0xC3D2:Destroy() end
local _0x4406 = Instance.new("BodyPosition")
_0x4406.MaxForce = Vector3.new(_0xF01B, _0xF01B, _0xF01B)
_0x4406.P = _0x6C7E
_0x4406.D = _0x6303
_0x4406.Position = _0x2157.Position
_0x4406.Parent = _0x2157
_0xC3D2 = _0x4406
return _0x4406
end
local function _0xD49E()
if _0xC3D2 then _0xC3D2:Destroy(); _0xC3D2 = nil end
end
local _0xE7A4 = 220
_0x307D.PreSimulation:Connect(_0xB57F(function()
if not _0x36C2 then
_0xD49E()
_0x79B1 = false
return
end
local _0x5354 = _0x914D.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x2157 then _0xD49E(); return end
if _0x2157.Anchored then _0x2157.Anchored = false end
if _0xEBE0 then
if _0xEBE0.PlatformStand then _0xEBE0.PlatformStand = false end
local _0xF97E = _0xEBE0:GetState()
if _0xF97E == Enum.HumanoidStateType.Ragdoll or _0xF97E == Enum.HumanoidStateType.FallingDown or _0xF97E == Enum.HumanoidStateType.Physics then
pcall(function() _0xEBE0:ChangeState(Enum.HumanoidStateType.GettingUp) end)
end
end
if not _0x9545() then
if _0x8680 and (os.clock() - _0x4D37) < 0.7 then
local _0x4406 = _0x6047(_0x2157)
_0x4406.Position = _0x8680
local _0xFBAF = _0x2157.AssemblyLinearVelocity
if _0xFBAF.Magnitude > 250 then _0x2157.AssemblyLinearVelocity = _0xFBAF.Unit * 250 end
else
_0xD49E()
end
_0x79B1 = false
return
end
local _0xF8F9 = Vector3.new(_0x92AB.Position.X, _0x92AB.Position.Y + _0x6C8E + _0xE6E0, _0x92AB.Position.Z)
_0x8680 = _0xF8F9
_0x4D37 = os.clock()
local _0xBB1C = (_0x2157.Position - _0xF8F9).Magnitude
if _0x79B1 then
if _0xBB1C < 10 then _0x79B1 = false end
elseif _0xBB1C > 30 then
_0x79B1 = true
end
if _0x79B1 then
_0xD49E()
_0x8CBD()
local _0x7F59 = _0xF8F9 - _0x2157.Position
if _0x7F59.Magnitude > 0.1 then _0x2157.AssemblyLinearVelocity = _0x7F59.Unit * _0xE7A4 end
_0x2157.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
else
local _0x4406 = _0x6047(_0x2157)
_0x4406.Position = _0xF8F9
local _0xFBAF = _0x2157.AssemblyLinearVelocity
if _0xFBAF.Magnitude > 250 then _0x2157.AssemblyLinearVelocity = _0xFBAF.Unit * 250 end
end
end))
task.spawn(_0xB57F(function()
while true do
if not _0x36C2 then task.wait(0.05); continue end
if _0x4FC5() then _0xFCD5(_0x3D23.prompt); _0x56E5 = true end
_0x307D.Heartbeat:Wait()
end
end))
local _0xBF56 = 0
task.spawn(function()
while true do
task.wait(0.1)
if not _0x36C2 then
_0x3D23 = nil
_0x92AB = nil
_0x24AC = nil
_0x56E5 = false
_0x80C0()
_0xD49E()
continue
end
_0x5D25()
if _0x92AB or _0x24AC then
if _0x9545() then
continue
end
pcall(_0x4CD9)
_0xBF56 = os.clock()
_0x3D23 = nil
_0x92AB = nil
_0x24AC = nil
_0x56E5 = false
end
if os.clock() - _0xBF56 > 0.35 then
_0xBF56 = os.clock()
pcall(_0x4CD9)
end
local _0x5354 = _0x914D.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then continue end
local _0xBFA1 = _0xE0FD.AutoBuyRange or _0x8D2A
local _0x6B32, _0x5ACE = nil, math.huge
for _0xEE2A, _0x2F01 in ipairs(_0x223A.ConveyorAnimals) do
if _0x2F01.prompt and _0x2F01.prompt.Parent and _0x2F01.prompt.Enabled and _0x2F01.part and _0x2F01.part.Parent then
local _0x7F59 = (_0x2157.Position - _0x2F01.part.Position).Magnitude
if _0x7F59 <= _0xBFA1 and _0x7F59 < _0x5ACE then
_0x5ACE = _0x7F59
_0x6B32 = _0x2F01
end
end
end
if _0x6B32 then
_0x3D23 = _0x6B32
_0x92AB = _0x6B32.part
_0x24AC = _0x6B32.model or _0x6B32.part.Parent
_0x56E5 = false
_0x6C8E = math.max(_0x92AB.Size.Y * 0.5, 3)
pcall(function()
local _0x10A1 = _0x92AB
for _0xEE2A = 1, 6 do
if _0x10A1 and _0x10A1:IsA("Model") then break end
_0x10A1 = _0x10A1 and _0x10A1.Parent
end
if _0x10A1 and _0x10A1:IsA("Model") then
local _0x6BCB, _0x0A45 = _0x10A1:GetBoundingBox()
local _0x69A5 = (_0x6BCB.Position.Y + _0x0A45.Y * 0.5) - _0x92AB.Position.Y
if _0x69A5 > _0x6C8E then _0x6C8E = _0x69A5 end
end
end)
if _0x6C8E > 14 then _0x6C8E = 14 end
_0xDB08("AUTO BUY","Locked")
_0x1F1F()
end
end
end)
_G.AutoBuyOnToggle = function(_0xF235)
if _0xF235 then
if _G.refreshConveyor then pcall(_G.refreshConveyor) end
if _0x63EC and _0x63EC.enabled then pcall(_0x9319, false) end
_0x1F1F()
else
_0x80C0()
_0xD49E()
end
end
end
_0x783C()
_G.MonsterToggleAutoBuy = function() if _0xF4CB then pcall(_0xF4CB) end end
_G.MonsterSetAutoBuy = function(_0x035A) if _0xF4CB then pcall(_0xF4CB, _0x035A) end end
local _0x0584 = _G.AutoBuyOnToggle
_G.AutoBuyOnToggle = function(_0xF235)
_G.MonsterAutoBuy = _0xF235 and true or false
if _0x0584 then pcall(_0x0584, _0xF235) end
end
end)
if not _0xC3AA then _0x4440("[AUTOBUY] BLOC EN ERREUR: ".. tostring(_0x3F79)) end
end)
_0xC2E9(function()
task.wait(4)
local _0x3594, _0x4E56 = pcall(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD796 = game:GetService("UserInputService")
local _0x9D61 = game:GetService("TweenService")
local _0x38F8 = _0x422E.LocalPlayer
local _0x84E0 = _0x38F8:WaitForChild("PlayerGui", 30)
if not _0x84E0 then return end
if _G._FlasherLoaded then return end
_G._FlasherLoaded = true
local _0x431F = nil
local _0xE44E = Enum.KeyCode.RightShift
local _0x58C7 = 0
local _0x7933 = 120
local _0x9F85 = _G.HubCfg.get("flasher")
local _0x391D = tonumber(_0x9F85.panelX) or 460
local _0xA8CF = tonumber(_0x9F85.panelY) or 120
local function _0xED27()
_0x9F85.panelX = _0x391D; _0x9F85.panelY = _0xA8CF
_G.HubCfg.save()
end
local _0x4F13 = false
local _0xD24A = nil
local _0xA317 = false
local _0x12BD = true
local _0xB06A = nil
local _0xC330 = false
local _0x6B73 =""local _0x5338 = {}
local _0x27F6 = _0x5F39.C.ROW
local _0x55C2 = _0x5F39.C.BTN_ON
local _0x691C = Color3.fromRGB(88, 140, 255)
local function _0xAD3F(_0xB696)
local _0xD455 = workspace:FindFirstChild("Plots")
if not _0xD455 then return nil end
local _0x6B32, _0x5ACE = nil, math.huge
for _0xEE2A, _0x6C5D in ipairs(_0xD455:GetChildren()) do
local _0xB3D4
if _0x6C5D:IsA("Model") then
_0xB3D4 = (_0x6C5D.PrimaryPart and _0x6C5D.PrimaryPart.Position) or _0x6C5D:GetPivot().Position
else
_0xB3D4 = _0x6C5D.Position
end
if _0xB3D4 then
local _0x7F59 = math.sqrt((_0xB696.X - _0xB3D4.X)^2 + (_0xB696.Z - _0xB3D4.Z)^2)
if _0x7F59 < _0x5ACE then _0x5ACE = _0x7F59; _0x6B32 = _0x6C5D end
end
end
return (_0x6B32 and _0x5ACE < 72) and _0x6B32 or nil
end
local function _0x5722(_0x6C5D)
if not _0x6C5D then return nil end
local _0x5C98 = _0x6C5D:FindFirstChild("PlotSign")
local _0x7637 = _0x5C98
and _0x5C98:FindFirstChild("SurfaceGui")
and _0x5C98.SurfaceGui:FindFirstChild("Frame")
and _0x5C98.SurfaceGui.Frame:FindFirstChild("TextLabel")
if _0x7637 then
local _0x0DF8 = (_0x7637.Text and _0x7637.Text:match("^(.-)'")) or _0x7637.Text
if _0x0DF8 and _0x0DF8 ~=""then
for _0xEE2A, _0x0CE5 in ipairs(_0x422E:GetPlayers()) do
if _0x0CE5.DisplayName == _0x0DF8 or _0x0CE5.Name == _0x0DF8 then return _0x0CE5 end
end
end
end
return nil
end
local function _0x904C()
local _0x5354 = _0x38F8.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return nil end
local _0x6177 = _0x5722(_0xAD3F(_0x2157.Position))
return (_0x6177 ~= _0x38F8) and _0x6177 or nil
end
local function _0x766A(_0xFB13)
local _0x9A9D = _0xFB13 and _0xFB13.Character
return _0x9A9D and _0x9A9D:FindFirstChild("HumanoidRootPart")
end
local function _0xBD22(_0xB809)
local _0x438D, _0x3EF2 = nil, math.huge
for _0xEE2A, _0xFB13 in ipairs(_0x422E:GetPlayers()) do
if _0xFB13 ~= _0x38F8 then
local _0xFBF2 = _0x766A(_0xFB13)
if _0xFBF2 then
local _0xBB1C = (_0xFBF2.Position - _0xB809.Position).Magnitude
if _0xBB1C < _0x3EF2 then _0x438D, _0x3EF2 = _0xFB13, _0xBB1C end
end
end
end
return _0x438D
end
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x84E0
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("FlasherUI")
if _0x388C then _0x388C:Destroy() end
end)
local _0x0D99 = Instance.new("ScreenGui")
_0x0D99.Name ="FlasherUI"; _0x0D99.ResetOnSpawn = false
_0x0D99.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; _0x0D99.DisplayOrder = 131
pcall(function() _0x0D99.Parent = _0x1E5D end)
if not _0x0D99.Parent then _0x0D99.Parent = _0x84E0 end
local _0xF711, _0xDEEB = _0x5F39.panel({
_0x4130 ="Main", _0xE70F ="MONSTER FACE AWAY", _0x6926 = 210, _0x4BF4 = 132,
_0xB5EF = _0x391D, _0x995A = _0xA8CF, _0xCF75 = _0x0D99,
onDrop = function(fr)
_0x391D, _0xA8CF = fr.AbsolutePosition.X, fr.AbsolutePosition.Y
_0xED27()
end,
})
local _0x1765, _0x432B, _0xDF3E, _0xDD50, _0x041F
local _0x9F94 = {}
local function _0x3DB9(_0x995A, _0xDA7B, get, _0x9162)
local _0xCCD6, _0x6388
local function _0x92DF()
local _0x035A = get()
_0xCCD6.Text = _0xDA7B .. (_0x035A and": ON"or": OFF")
_0x6388(_0x035A)
end
_0xCCD6, _0x6388 = _0x5F39.button({ _0xCF75 = _0xDEEB, _0x995A = _0x995A, onClick = function() _0x9162(); _0x92DF() end })
_0x92DF(); _0x9F94[#_0x9F94 + 1] = _0x92DF
return _0xCCD6
end
local function _0x46AF() for _0xEE2A, _0x0FD3 in ipairs(_0x9F94) do pcall(_0x0FD3) end end
local function _0xDD2A(_0x26C5)
_0x4F13 = _0x26C5
_G.MonsterFaceAwayOn = _0x4F13
local _0x5354 = _0x38F8.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then _0xEBE0.AutoRotate = not _0x4F13 end
_0x46AF()
if _0x1765 then _0x1765() end
end
_G.MonsterToggleFaceAway = function() _0xDD2A(not _0x4F13) end
local function _0x50AD(_0x26C5)
_0xC330 = _0x26C5
if not _0x26C5 then
_0xB06A = nil
if _0x432B then _0x432B() end
if _0x1765 then _0x1765() end
end
_0x46AF()
end
_0x3DB9(0,"Face Away",
function() return _0x4F13 end,
function() _0xDD2A(not _0x4F13) end)
_0x3DB9(30,"BASE OWNER",
function() return _0x12BD end,
function()
_0xB06A = nil
_0x12BD = true; _0xA317 = false; _0xD24A = nil
_0x46AF()
if _0x432B then _0x432B() end
if _0x1765 then _0x1765() end
end)
_0x3DB9(60,"NEAREST",
function() return _0xA317 end,
function()
_0xB06A = nil
_0x12BD = false; _0xA317 = true; _0xD24A = nil
_0x46AF()
if _0x432B then _0x432B() end
if _0x1765 then _0x1765() end
end)
function _0x1765() end
function _0x432B()
for _0x46CA, button in pairs(_0x5338) do
local _0x94D4 = (not _0xA317 and not _0x12BD and not _0xB06A
and _0x46CA == _0xD24A)
button.BackgroundColor3 = _0x94D4 and _0x55C2 or _0x27F6
end
end
function _0xDF3E()
_0x432B()
end
_0xD796.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if input.KeyCode == _0x431F then _0xDD2A(not _0x4F13)
elseif input.KeyCode == _0xE44E then _0xF711.Visible = not _0xF711.Visible end
end)
_0x422E.PlayerAdded:Connect(function() task.defer(_0xDF3E) end)
_0x422E.PlayerRemoving:Connect(function(_0xFB13)
if _0xFB13 == _0xD24A then _0xD24A = nil; _0x12BD = true end
if _0xFB13 == _0xB06A then _0xB06A = nil end
task.defer(_0xDF3E); task.defer(_0x1765)
end)
_0x38F8.CharacterAdded:Connect(function()
task.wait(0.2); _0xDD2A(_0x4F13)
end)
local _0xDB9B = Color3.fromRGB(255, 170, 60)
local _0x05C5 = Instance.new("Highlight")
_0x05C5.Name ="FlasherTargetHighlight"_0x05C5.FillTransparency = 0.6
_0x05C5.OutlineTransparency = 0
_0x05C5.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x05C5.Enabled = false
_0x05C5.Parent = _0x0D99
function _0xDD50(targetPlayer)
local _0x5354 = targetPlayer and targetPlayer.Character
if _0x5354 and (_0x4F13 or _0xB06A) then
local _0x3AB9 = (targetPlayer == _0xB06A) and _0xDB9B or _0x691C
if _0x05C5.Adornee ~= _0x5354 then _0x05C5.Adornee = _0x5354 end
_0x05C5.FillColor = _0x3AB9
_0x05C5.OutlineColor = _0x3AB9
_0x05C5.Enabled = true
else
_0x05C5.Enabled = false
_0x05C5.Adornee = nil
end
end
function _0x041F()
_0x05C5.FillTransparency = 0.05
_0x9D61:Create(_0x05C5,
TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
{ FillTransparency = 0.6 }):Play()
end
local function _0x1508()
local _0x53B7 = workspace.CurrentCamera
if not _0x53B7 then return nil end
local _0xBE25 = _0xD796:GetMouseLocation()
local _0x6B32, _0x5ACE = nil, _0x7933
for _0xEE2A, _0xFB13 in ipairs(_0x422E:GetPlayers()) do
local _0x5354 = _0xFB13 ~= _0x38F8 and _0xFB13.Character
if _0x5354 then
for _0xEE2A, partName in ipairs({"HumanoidRootPart","Head"}) do
local _0x4913 = _0x5354:FindFirstChild(partName)
if _0x4913 then
local _0x9D63, _0x91C5 = _0x53B7:WorldToViewportPoint(_0x4913.Position)
if _0x91C5 then
local _0x7F59 = (Vector2.new(_0x9D63.X, _0x9D63.Y) - _0xBE25).Magnitude
if _0x7F59 < _0x5ACE then _0x6B32, _0x5ACE = _0xFB13, _0x7F59 end
end
end
end
end
end
return _0x6B32
end
local function _0x5BB3(_0xB809)
if _0xB06A and _0xB06A.Parent then return _0xB06A end
if _0x12BD then return _0x904C() end
if not _0xA317 then return _0xD24A end
return _0xBD22(_0xB809)
end
local function _0x6CA1(dt)
local _0xB809 = _0x766A(_0x38F8)
local _0x1F95 = _0xB809 and _0x5BB3(_0xB809) or _0xB06A
_0xDD50(_0x1F95)
if not _0x4F13 or not _0xB809 then return end
local _0x5354 = _0x38F8.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if _0xEBE0 and _0xEBE0.AutoRotate then _0xEBE0.AutoRotate = false end
local _0xF618 = _0x766A(_0x1F95)
if not _0xF618 then return end
local _0x3EEE = Vector3.new(
_0xF618.Position.X - _0xB809.Position.X,
0,
_0xF618.Position.Z - _0xB809.Position.Z
)
if _0x3EEE.Magnitude < 0.05 then return end
local _0xC7A9 = CFrame.lookAt(_0xB809.Position, _0xB809.Position - _0x3EEE.Unit)
if _0x58C7 <= 0 then
_0xB809.CFrame = _0xC7A9
else
_0xB809.CFrame = _0xB809.CFrame:Lerp(_0xC7A9, 1 - math.exp(-_0x58C7 * dt))
end
local _0x375B = _0xB809.AssemblyAngularVelocity
if _0x375B.Y ~= 0 then
_0xB809.AssemblyAngularVelocity = Vector3.new(_0x375B.X, 0, _0x375B.Z)
end
end
_0x307D.RenderStepped:Connect(_0x6CA1)
_0x307D.Heartbeat:Connect(_0x6CA1)
_0xDF3E()
_0x1765()
_0xDD2A(false)
end)
if not _0x3594 then _0x4440("[FLASHER] BLOC EN ERREUR: ".. tostring(_0x4E56)) end
end)
local _0x2C58 = function() end
local _0x4440 = function() end
_G.MonsterInvisAuto = false
_G.MonsterAutoKickOnSteal = false
_G.MonsterAutoBuy = false
if _G.MonsterStealMode == nil then _G.MonsterStealMode ="priority"end
if not game:IsLoaded() then game.Loaded:Wait() end
_G.MonsterPriVersion = _G.MonsterPriVersion or 0
if type(_G.MonsterPriorityDefault) ~="table"then _G.MonsterPriorityDefault = {} end
if type(_G.SHARED_PRIORITY_ITEMS) ~="table"then _G.SHARED_PRIORITY_ITEMS = {} end
_G.MonsterMutVersion = _G.MonsterMutVersion or 0
if type(_G.MonsterMutationDefault) ~="table"then
_G.MonsterMutationDefault = {"Crystal","Phantom","Cyber","Rainbow","Divine","Cursed","Radioactive","Yinyang","Galaxy","Lava","Candy","Bloodrot","Diamond","Gold","Normal",
}
end
if type(_G.SHARED_MUTATION_ITEMS) ~="table"then
_G.SHARED_MUTATION_ITEMS = {}
for _0xF83B = 1, #_G.MonsterMutationDefault do _G.SHARED_MUTATION_ITEMS[_0xF83B] = _G.MonsterMutationDefault[_0xF83B] end
end
if LPH_OBFUSCATED == nil then
local _0x9A4E = getfenv()
_0x9A4E["LPH_NO_".."VIRTUALIZE"] = function(...) return ... end
_0x9A4E["LPH_JIT_".."MAX"] = function(...) return ... end
end
do
local _0x1E55 = game:GetService("HttpService")
local _0xF579 = game:GetService("TeleportService")
local _0x17BF, _0xC7E5
if readfile then
pcall(function()
local _0xC73E = readfile("MonsterTP.json")
if type(_0xC73E) =="string"and #_0xC73E > 0 then _0x17BF = _0x1E55:JSONDecode(_0xC73E) end
end)
end
pcall(function()
local _0xDCAC = _0xF579:GetLocalPlayerTeleportData()
if _0xDCAC and _0xDCAC.SideTP then _0xC7E5 = _0xDCAC.SideTP end
end)
local _0x32F8 = {}
if type(_0xC7E5) =="table"then for _0x498A, _0x4210 in pairs(_0xC7E5) do _0x32F8[_0x498A] = _0x4210 end end
if type(_0x17BF) =="table"then for _0x498A, _0x4210 in pairs(_0x17BF) do _0x32F8[_0x498A] = _0x4210 end end
local _0x4EDF = {
{ _0x498A ="tpVelocity", _0x59B0 ="TPVelocity", _0xFDFA ="number", seed = 80, _0x8E8D = 40, _0xC2E4 = 1000 },
{ _0x498A ="climbSpeed", _0x59B0 ="MonsterClimb", _0xFDFA ="number", seed = 160, _0x8E8D = 100, _0xC2E4 = 250 },
{ _0x498A ="cframeSpeed", _0x59B0 ="MonsterCFrameSpeed", _0xFDFA ="number", seed = 450, _0x8E8D = 100, _0xC2E4 = 900 },
{ _0x498A ="walkSpeed", _0x59B0 ="MonsterWalkSpeed", _0xFDFA ="number", seed = 20, _0x8E8D = 16, _0xC2E4 = 27 },
{ _0x498A ="landingDelay", _0x59B0 ="LandingDelay", _0xFDFA ="number", seed = 0.1, _0x8E8D = 0.05, _0xC2E4 = 0.75 },
{ _0x498A ="closeSpeed", _0x59B0 ="MonsterCloseSpeed", _0xFDFA ="number", seed = 80, _0x8E8D = 20, _0xC2E4 = 400 },
{ _0x498A ="holdRelease", _0x59B0 ="StealHoldReleaseStuds", _0xFDFA ="number", seed = 13, _0x8E8D = 0, _0xC2E4 = 60 },
{ _0x498A ="tpDelay", _0x59B0 ="_stp_tpDelay", _0xFDFA ="number", seed = 0, _0x8E8D = 0, _0xC2E4 = 10 },
{ _0x498A ="tpMode", _0x59B0 ="MonsterTPMode", _0xFDFA ="string", seed ="flash"},
{ _0x498A ="autoTp", _0x59B0 ="MonsterAutoTP", _0xFDFA ="boolean", seed = true },
{ _0x498A ="tpKey", _0x59B0 ="_stp_tpKeyName", _0xFDFA ="string", seed ="Key:T"},
{ _0x498A ="nearestKey", _0x59B0 ="MonsterNearestKey", _0xFDFA ="string", seed ="Key:N"},
{ _0x498A ="prioritySoundID", _0x59B0 ="MonsterPrioritySoundID", _0xFDFA ="string", seed =""},
{ _0x498A ="carpetTool", _0x59B0 ="MonsterCarpetTool", _0xFDFA ="string", seed ="Flying Carpet"},
{ _0x498A ="invisAuto", _0x59B0 ="MonsterInvisAuto", _0xFDFA ="boolean", ro = true },
{ _0x498A ="invisDepth", _0x59B0 ="MonsterInvisDepth", _0xFDFA ="number", ro = true, _0x8E8D = 0, _0xC2E4 = 10 },
{ _0x498A ="invisAngle", _0x59B0 ="MonsterInvisAngle", _0xFDFA ="number", ro = true, _0x8E8D = 0, _0xC2E4 = 360 },
{ _0x498A ="autoBuy", _0x59B0 ="MonsterAutoBuy", _0xFDFA ="boolean", ro = true },
{ _0x498A ="autoBuyRange", _0x59B0 ="MonsterAutoBuyRange", _0xFDFA ="number", ro = true, _0x8E8D = 5, _0xC2E4 = 40 },
{ _0x498A ="autoKickOnSteal", _0x59B0 ="MonsterAutoKickOnSteal", _0xFDFA ="boolean", ro = true },
{ _0x498A ="resetKey", _0x59B0 ="MonsterResetKeyName", _0xFDFA ="string", ro = true },
{ _0x498A ="cloneKey", _0x59B0 ="MonsterCloneKeyName", _0xFDFA ="string", ro = true },
{ _0x498A ="carpetSpeedKey", _0x59B0 ="MonsterCarpetSpeedKeyName", _0xFDFA ="string", ro = true },
}
_G.MonsterCfgSchema = _0x4EDF
_G.MonsterCfg = _0x32F8
local _0x2C77 = (type(_0x17BF) =="table") and _0x17BF or {}
local _0x131D = false
for _0xEE2A, _0x091B in ipairs(_0x4EDF) do
local _0x4210 = _0x32F8[_0x091B.k]
if type(_0x4210) == _0x091B.t then
if _0x091B.t =="number"and _0x091B.min then _0x4210 = math.clamp(_0x4210, _0x091B.min, _0x091B.max) end
_G[_0x091B.g] = _0x4210
elseif _0x091B.seed ~= nil then
_G[_0x091B.g] = _0x091B.seed
_0x32F8[_0x091B.k] = _0x091B.seed
_0x2C77[_0x091B.k] = _0x091B.seed
_0x131D = true
end
end_G.TPVelocity = 80
_0x32F8.tpVelocity = 80
_0x2C77.tpVelocity = 80
_0x131D = true_G.TPVelocity = 80
_0x32F8.tpVelocity = 80
_0x2C77.tpVelocity = 80
_0x131D = true
if _0x131D and writefile then
pcall(function() writefile("MonsterTP.json", _0x1E55:JSONEncode(_0x2C77)) end)
end
_G.MonsterStealMode ="priority"_G._stealUserOff = false
if type(_0x32F8.priorityList) =="table"then
local _0x51A5 = {}
for _0xEE2A, _0x4210 in ipairs(_0x32F8.priorityList) do
if type(_0x4210) =="string"and _0x4210 ~=""then _0x51A5[#_0x51A5 + 1] = _0x4210 end
end
if #_0x51A5 > 0 then
local _0x4033 = _G.SHARED_PRIORITY_ITEMS
table.clear(_0x4033)
for _0xF83B = 1, #_0x51A5 do _0x4033[_0xF83B] = _0x51A5[_0xF83B] end
_G.MonsterPriVersion = _G.MonsterPriVersion + 1
end
end
if type(_0x32F8.priorityDefault) =="table"then
local _0x7F59 = {}
for _0xEE2A, _0x4210 in ipairs(_0x32F8.priorityDefault) do
if type(_0x4210) =="string"and _0x4210 ~=""then _0x7F59[#_0x7F59 + 1] = _0x4210 end
end
if #_0x7F59 > 0 then _G.MonsterPriorityDefault = _0x7F59 end
end
if type(_0x32F8.mutationList) =="table"then
local _0x51A5 = {}
for _0xEE2A, _0x4210 in ipairs(_0x32F8.mutationList) do
if type(_0x4210) =="string"and _0x4210 ~=""then _0x51A5[#_0x51A5 + 1] = _0x4210 end
end
if #_0x51A5 > 0 then
local _0x4033 = _G.SHARED_MUTATION_ITEMS
table.clear(_0x4033)
for _0xF83B = 1, #_0x51A5 do _0x4033[_0xF83B] = _0x51A5[_0xF83B] end
_G.MonsterMutVersion = _G.MonsterMutVersion + 1
end
end
if type(_0x32F8.mutationDefault) =="table"then
local _0x7F59 = {}
for _0xEE2A, _0x4210 in ipairs(_0x32F8.mutationDefault) do
if type(_0x4210) =="string"and _0x4210 ~=""then _0x7F59[#_0x7F59 + 1] = _0x4210 end
end
if #_0x7F59 > 0 then _G.MonsterMutationDefault = _0x7F59 end
end
if type(_0x32F8.panelX) =="number"then _G._stp_panelX = _0x32F8.panelX end
if type(_0x32F8.panelY) =="number"then _G._stp_panelY = _0x32F8.panelY end
if type(_0x32F8.panelPos) =="table"then _G._stp_pos = _0x32F8.panelPos end
end
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD50F = game:GetService("UserInputService")
local _0xB825 = game:GetService("ReplicatedStorage")
local _0x9350 = _0x422E.LocalPlayer
if not _G.MonsterUI then
local _0x5F39 = {}
local _0xD4EA = game:GetService("Players")
local _0xA97A = game:GetService("UserInputService")
local _0xF579 = game:GetService("TweenService")
local _0x70C2 = game:GetService("RunService")
_0x5F39.C = {
BG = Color3.fromRGB(0, 0, 0),
PANEL = Color3.fromRGB(8, 8, 8),
_0x27F6 = Color3.fromRGB(16, 16, 16),
ROW_HI = Color3.fromRGB(28, 28, 28),
BTN = Color3.fromRGB(22, 22, 22),
BTN_ON = Color3.fromRGB(255, 255, 255),
_0x691C = Color3.fromRGB(255, 255, 255),
ACCENT2 = Color3.fromRGB(180, 180, 180),
TRACK = Color3.fromRGB(30, 30, 30),
TEXT = Color3.fromRGB(245, 245, 245),
MUTED = Color3.fromRGB(140, 140, 140),
DANGER = Color3.fromRGB(220, 50, 60),
STROKE = Color3.fromRGB(45, 45, 45),
}
_0x5F39.FONT = Enum.Font.GothamMedium
_0x5F39.FONTB = Enum.Font.GothamBold
_0x5F39.FONTK = Enum.Font.GothamBlack
_0x5F39.ROW_H = 44
_0x5F39.BTN_H = 26
_0x5F39.PAD = 8
function _0x5F39.corner(_0x60B9, _0x0B51)
local _0x9A9D = Instance.new("UICorner"); _0x9A9D.CornerRadius = UDim.new(0, _0x0B51 or 8); _0x9A9D.Parent = _0x60B9; return _0x9A9D
end
function _0x5F39.stroke(_0x60B9, _0x3AB9, _0xFDFA)
local _0x1244 = Instance.new("UIStroke"); _0x1244.Color = _0x3AB9 or _0x5F39.C.STROKE; _0x1244.Thickness = _0xFDFA or 1
_0x1244.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; _0x1244.Parent = _0x60B9; return _0x1244
end
function _0x5F39.screen(_0x4130, displayOrder)
local _0xCF75 = (gethui and gethui()) or game:GetService("CoreGui") or _0xD4EA.LocalPlayer:WaitForChild("PlayerGui")
pcall(function()
local _0x388C = _0xCF75:FindFirstChild(_0x4130); if _0x388C then _0x388C:Destroy() end
local _0xA673 = _0xD4EA.LocalPlayer:FindFirstChild("PlayerGui")
local _0x4CAB = _0xA673 and _0xA673:FindFirstChild(_0x4130); if _0x4CAB then _0x4CAB:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name = _0x4130; _0xCAAA.ResetOnSpawn = false
_0xCAAA.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xCAAA.DisplayOrder = displayOrder or 999999
_0xCAAA.IgnoreGuiInset = true
pcall(function() _0xCAAA.Parent = _0xCF75 end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0xD4EA.LocalPlayer:WaitForChild("PlayerGui") end
return _0xCAAA
end
function _0x5F39.drag(handle, _0x1F95, onDrop)
local _0x809F, _0xE856, _0x10CF
handle.InputBegan:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0x809F = true; _0xE856 = _0xF83B.Position; _0x10CF = _0x1F95.Position
end
end)
handle.InputEnded:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
if _0x809F and onDrop then pcall(onDrop, _0x1F95) end
_0x809F = false
end
end)
_0xA97A.InputChanged:Connect(function(_0xF83B)
if not _0x809F then return end
if _0xF83B.UserInputType == Enum.UserInputType.MouseMovement or _0xF83B.UserInputType == Enum.UserInputType.Touch then
local _0x7F59 = _0xF83B.Position - _0xE856
_0x1F95.Position = UDim2.new(_0x10CF.X.Scale, _0x10CF.X.Offset + _0x7F59.X, _0x10CF.Y.Scale, _0x10CF.Y.Offset + _0x7F59.Y)
end
end)
end
_G.MonsterUI = _0x5F39
end
local _0x5F39 = _G.MonsterUI
local _0x60DA = {
Fuse = true,
Duel = true,
Trade = true,
Crafting = true,
}
local function _0x9008(animalData)
if type(animalData) ~="table"then return false end
local _0x10A1 = animalData.Machine
if type(_0x10A1) ~="table"then return false end
return _0x60DA[_0x10A1.Type] == true
end
do
local _0x1E99=game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("Net")
local _0x021F
local function _0x8A6D()
if _0x021F then return _0x021F end
local _0xC3B6,_0x6A0E=pcall(require,_0x1E99)
if _0xC3B6 and type(_0x6A0E)=="table"then _0x021F=_0x6A0E end
return _0x021F
end
local _0xB830=debug.getupvalues or getupvalues
local _0x6915="^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$"local _0x69E1
local function _0x6486()
local _0x541D=_0x8A6D()
if not _0x541D or not _0xB830 then return nil end
local _0x1DDC,_0xDDB8={},nil
local _0x6466=game.JobId
local function _0x7D09(_0xFDFA,depth)
if depth>4 or _0xDDB8 or _0x1DDC[_0xFDFA] then return end
_0x1DDC[_0xFDFA]=true
for _0xEE2A,_0x4210 in pairs(_0xFDFA) do
if _0xDDB8 then return end
local _0xB23F=typeof(_0x4210)
if _0xB23F=="string"and #_0x4210==36 and _0x4210~=_0x6466 and _0x4210:match(_0x6915) then
_0xDDB8=_0x4210
return
elseif _0xB23F=="table"then
_0x7D09(_0x4210,depth+1)
elseif _0xB23F=="function"then
local _0xC3B6,_0x0FD3=pcall(_0xB830,_0x4210)
if _0xC3B6 and type(_0x0FD3)=="table"then _0x7D09(_0x0FD3,depth+1) end
end
end
end
for _0xEE2A,_0x498A in ipairs({"RemoteEvent","RemoteFunction","UnreliableRemoteEvent"}) do
local _0xF333=rawget(_0x541D,_0x498A)
if type(_0xF333)=="function"then
local _0xC3B6,_0x0FD3=pcall(_0xB830,_0xF333)
if _0xC3B6 and type(_0x0FD3)=="table"then _0x7D09(_0x0FD3,0) end
end
if _0xDDB8 then break end
end
return _0xDDB8
end
local function _0x141C(_0x4130)
local _0x6466=game.JobId
local _0x0AF9,_0xBAAF={},1
for _0xF83B=1,#_0x4130 do
local _0x9E31=_0x4130:byte(_0xF83B)
if _0x9E31==0x2F then
_0x0AF9[#_0x0AF9+1]="/"else
local _0x1244=_0x6466:byte(((_0xBAAF-1)%36)+1)%95
_0x0AF9[#_0x0AF9+1]=string.char(((_0x9E31-0x20+_0x1244)%95)+0x20)
_0xBAAF=_0xBAAF+1
end
end
return table.concat(_0x0AF9)
end
local _0x0A6C do
local _0x5E3D=bit32
local _0xDCB4,_0x4023,_0xA89E,_0x06E3,_0x4997,_0xDA7C,_0xCEC7=_0x5E3D.band,_0x5E3D.bor,_0x5E3D.bxor,_0x5E3D.bnot,_0x5E3D.rrotate,_0x5E3D.rshift,_0x5E3D.lshift
local _0xC742={
0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}
local function _0x04D4(_0xB5EF) return _0xDCB4(_0xB5EF,0xFFFFFFFF) end
local function _0x5A0E(_0x62DB)
local _0x4BF4={0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19}
local _0x323D=#_0x62DB
_0x62DB=_0x62DB.."\128"while #_0x62DB%64~=56 do _0x62DB=_0x62DB.."\0"end
local _0x38E2=_0x323D*8
local _0x50C1={}
for _0xF83B=8,1,-1 do _0x50C1[_0xF83B]=string.char(_0x38E2%256) _0x38E2=math.floor(_0x38E2/256) end
_0x62DB=_0x62DB..table.concat(_0x50C1)
for _0x79DA=1,#_0x62DB,64 do
local _0x6926={}
for _0xF83B=0,15 do
local _0x8A5C,_0xCCD6,_0x9A9D,_0x7F59=string.byte(_0x62DB,_0x79DA+_0xF83B*4,_0x79DA+_0xF83B*4+3)
_0x6926[_0xF83B]=_0x4023(_0xCEC7(_0x8A5C,24),_0xCEC7(_0xCCD6,16),_0xCEC7(_0x9A9D,8),_0x7F59)
end
for _0xF83B=16,63 do
local _0xB5EF=_0x6926[_0xF83B-15]
local _0xB094=_0xA89E(_0x4997(_0xB5EF,7),_0x4997(_0xB5EF,18),_0xDA7C(_0xB5EF,3))
local _0x995A=_0x6926[_0xF83B-2]
local _0x6401=_0xA89E(_0x4997(_0x995A,17),_0x4997(_0x995A,19),_0xDA7C(_0x995A,10))
_0x6926[_0xF83B]=_0x04D4(_0x6926[_0xF83B-16]+_0xB094+_0x6926[_0xF83B-7]+_0x6401)
end
local _0x8A5C,_0xCCD6,_0x9A9D,_0x7F59,_0x091B,_0xF333,_0x59B0,_0x6FCD=_0x4BF4[1],_0x4BF4[2],_0x4BF4[3],_0x4BF4[4],_0x4BF4[5],_0x4BF4[6],_0x4BF4[7],_0x4BF4[8]
for _0xF83B=0,63 do
local _0x1BF2=_0xA89E(_0x4997(_0x091B,6),_0x4997(_0x091B,11),_0x4997(_0x091B,25))
local _0x9E31=_0xA89E(_0xDCB4(_0x091B,_0xF333),_0xDCB4(_0x06E3(_0x091B),_0x59B0))
local _0x5AFA=_0x04D4(_0x6FCD+_0x1BF2+_0x9E31+_0xC742[_0xF83B+1]+_0x6926[_0xF83B])
local _0xB82B=_0xA89E(_0x4997(_0x8A5C,2),_0x4997(_0x8A5C,13),_0x4997(_0x8A5C,22))
local _0xDFE4=_0xA89E(_0xDCB4(_0x8A5C,_0xCCD6),_0xDCB4(_0x8A5C,_0x9A9D),_0xDCB4(_0xCCD6,_0x9A9D))
local _0xE087=_0x04D4(_0xB82B+_0xDFE4)
_0x6FCD=_0x59B0 _0x59B0=_0xF333 _0xF333=_0x091B _0x091B=_0x04D4(_0x7F59+_0x5AFA) _0x7F59=_0x9A9D _0x9A9D=_0xCCD6 _0xCCD6=_0x8A5C _0x8A5C=_0x04D4(_0x5AFA+_0xE087)
end
_0x4BF4[1]=_0x04D4(_0x4BF4[1]+_0x8A5C) _0x4BF4[2]=_0x04D4(_0x4BF4[2]+_0xCCD6) _0x4BF4[3]=_0x04D4(_0x4BF4[3]+_0x9A9D) _0x4BF4[4]=_0x04D4(_0x4BF4[4]+_0x7F59)
_0x4BF4[5]=_0x04D4(_0x4BF4[5]+_0x091B) _0x4BF4[6]=_0x04D4(_0x4BF4[6]+_0xF333) _0x4BF4[7]=_0x04D4(_0x4BF4[7]+_0x59B0) _0x4BF4[8]=_0x04D4(_0x4BF4[8]+_0x6FCD)
end
local _0x0AF9={}
for _0xF83B=1,8 do
local _0xB5EF=_0x4BF4[_0xF83B]
_0x0AF9[_0xF83B]=string.char(_0xDCB4(_0xDA7C(_0xB5EF,24),255),_0xDCB4(_0xDA7C(_0xB5EF,16),255),_0xDCB4(_0xDA7C(_0xB5EF,8),255),_0xDCB4(_0xB5EF,255))
end
return table.concat(_0x0AF9)
end
local _0x8F8B={}
_0x0A6C=function(_0x1244)
local _0x9A9D=_0x8F8B[_0x1244]
if _0x9A9D then return _0x9A9D end
local _0xC3B6,_0xCCD6=pcall(_0x5A0E,_0x1244)
if not _0xC3B6 or type(_0xCCD6)~="string"then return nil end
local _0x6605=(_0xCCD6:gsub(".",function(_0x9E31) return string.format("%02x",string.byte(_0x9E31)) end))
_0x8F8B[_0x1244]=_0x6605
return _0x6605
end
end
local function _0xD41B(_0x4130)
if not _0x69E1 then return nil end
return _0x0A6C(_0x141C(_0x4130).._xnSecret..game.JobId)
end
_0x69E1=_0x6486()
local _0xFBC1={}
local function _0x7A00(_0x4130,_0x1B6F)
_0x1B6F=(_0x1B6F=="RemoteFunction"and"RemoteFunction")or(_0x1B6F=="UnreliableRemoteEvent"and"UnreliableRemoteEvent")or"RemoteEvent"if type(_0x4130)~="string"or _0x4130==""then return nil end
local _0x5F4D=_0x4130:match("^R[EF]/(.+)$")or _0x4130:match("^URE/(.+)$")or _0x4130
local _0xBA69=_0x1B6F.."|"..logical
local _0x857D=_0xFBC1[_0xBA69]
if _0x857D and _0x857D.Parent then return _0x857D end
_0xFBC1[_0xBA69]=nil
if not _0x69E1 then _0x69E1=_0x6486() end
local _0x4BF4=_0xD41B(_0x5F4D)
if not _0x4BF4 then return nil end
local _0x0CE5=(_0x1B6F=="RemoteFunction"and"RF/")or(_0x1B6F=="UnreliableRemoteEvent"and"URE/")or"RE/"local _0x60B9=_0x1E99:FindFirstChild(_0x0CE5..h)
if _0x60B9 then
_0xFBC1[_0xBA69]=_0x60B9
return _0x60B9
end
return nil
end
_G.XenNet={
RemoteEvent=function(_0xEE2A,_0x4130)return _0x7A00(_0x4130,"RemoteEvent")end,
RemoteFunction=function(_0xEE2A,_0x4130)return _0x7A00(_0x4130,"RemoteFunction")end,
UnreliableRemoteEvent=function(_0xEE2A,_0x4130)return _0x7A00(_0x4130,"UnreliableRemoteEvent")end,
}
_G.XenGetRemote=_0x7A00
_G.Resolve=_0x7A00
_G.HashOf=_0xD41B
_G.NetSecret=function()return _0x69E1 end
_G.__secureGetRemote=function(_0xB5F9,_0x4130) return _0x7A00(_0x4130,_0xB5F9) end
do
local _0xA0E2=Instance.new("RemoteEvent")
local _0x2E25=clonefunction(_0xA0E2.FireServer)
_G.RawFire=function(_0x4130,...)
local _0x0B51=_0x7A00(_0x4130)
if not _0x0B51 then return false end
_0x2E25(_0x0B51,...)
return true
end
end
task.spawn(function()
while true do
task.wait(10)
if not(_0x69E1 and _0x7A00("UseItem")) then
_0x69E1=_0x6486()
_0xFBC1={}
end
end
end)
end
do
local _0x6744
local _0xA800
local _0x8C05 = 0
local _0x6153 = true
local _0x7D19 = 0.5
local function _0x0206()
if _0xA800 then return _0xA800 end
local _0xC3B6, _0x9A9D = pcall(function()
return require(game:GetService("ReplicatedStorage")
:WaitForChild("Packages")
:WaitForChild("Synchronizer")
:WaitForChild("Channel"))
end)
if _0xC3B6 and type(_0x9A9D) =="table"then _0xA800 = _0x9A9D end
return _0xA800
end
local function _0x16F2()
local _0xD574 = _0x0206()
if not _0xD574 or type(getgc) ~="function"then
_G.MonsterSyncDiag = _0xD574 and"getgc unavailable"or"Channel class not found"return
end
_0x8C05 = os.clock()
_0x6153 = false
local _0x454B, _0x1308 = {}, 0
local _0x6323 = getgc(true)
for _0xF83B = 1, #_0x6323 do
local _0x4210 = _0x6323[_0xF83B]
if type(_0x4210) =="table"and getmetatable(_0x4210) == _0xD574 then
local _0xBAAF = rawget(_0x4210,"Index")
if _0xBAAF ~= nil then _0x454B[_0xBAAF] = _0x4210; _0x1308 = _0x1308 + 1 end
end
end
_0x6744 = _0x454B
_G.MonsterSyncDiag = string.format("heap identity - %d channels", _0x1308)
end
local function _0xABB7()
if not _0x6744 then return true end
if _0x6153 then return true end
local _0x0444 = workspace:FindFirstChild("Plots")
if _0x0444 then
for _0xEE2A, _0x0CE5 in ipairs(_0x0444:GetChildren()) do
if _0x6744[_0x0CE5.Name] == nil then return true end
end
end
return false
end
do
local _0x0444 = workspace:FindFirstChild("Plots")
if _0x0444 then
_0x0444.ChildAdded:Connect(function() _0x6153 = true end)
_0x0444.ChildRemoved:Connect(function() _0x6153 = true end)
end
end
local function _0x5517()
if _0xABB7() and (os.clock() - _0x8C05) > _0x7D19 then _0x16F2() end
return _0x6744
end
_G.__secureChans = _0x5517
_G.MonsterSyncAll=function()return _0x5517()end
_G.MonsterSyncGet=function(_0xBAAF)
local _0xFDFA=_0x5517()
if not _0xFDFA or _0xBAAF==nil then return nil end
local _0xC3B6,_0x42EB=pcall(rawget,_0xFDFA,_0xBAAF)
if _0xC3B6 and type(_0x42EB)=="table"then return _0x42EB end
local _0x15CE,_0x57DE=pcall(function() return _0xFDFA[_0xBAAF] end)
if _0x15CE and type(_0x57DE)=="table"then return _0x57DE end
return nil
end
_G.sProp=function(_0x9E31,_0x46CA)
if type(_0x9E31)~="table"or _0x46CA==nil then return nil end
local _0xFA98=rawget(_0x9E31,"CacheTable")
if type(_0xFA98)~="table"then
local _0x105E,_0x18B6=pcall(function() return _0x9E31.CacheTable end)
if _0x105E and type(_0x18B6)=="table"then _0xFA98=_0x18B6 end
end
if type(_0xFA98)~="table"then return nil end
local _0x4210=rawget(_0xFA98,_0x46CA)
if _0x4210~=nil then return _0x4210 end
local _0xBD07,_0xC7C6=pcall(function() return _0xFA98[_0x46CA] end)
if _0xBD07 then return _0xC7C6 end
return nil
end
_G._monsterRawCT=function(_0xB5BE)
local _0x9A9D=_G.MonsterSyncGet(_0xB5BE)
if not _0x9A9D then return nil end
return rawget(_0x9A9D,"CacheTable")
end
local _0x5823,_0x4441,_0x37B8
local function _0x0A95()
if _0x5823 then return true end
local _0xC3B6=pcall(function()
local _0x7F59=game:GetService("ReplicatedStorage"):WaitForChild("Datas")
_0x5823=require(_0x7F59:WaitForChild("Animals"))
_0x4441=require(_0x7F59:WaitForChild("Mutations"))
_0x37B8=require(_0x7F59:WaitForChild("Traits"))
end)
return _0xC3B6 and _0x5823~=nil
end
_G._monsterGen=function(index,_0xC161,traits)
if not _0x0A95() then return 0 end
local _0xC4C7=_0x5823[index]
if not _0xC4C7 or not _0xC4C7.Generation then return 0 end
local _0xA9DD=1
if _0xC161 and _0xC161~="None"and _0xC161~=""then
local _0x10A1=_0x4441[_0xC161]
if _0x10A1 and _0x10A1.Modifier then _0xA9DD=_0xA9DD+_0x10A1.Modifier end
end
if type(traits)=="table"then
for _0xEE2A,_0xFB71 in ipairs(traits)do
local _0xFDFA=_0x37B8[_0xFB71]
if _0xFDFA and _0xFDFA.MultiplierModifier then _0xA9DD=_0xA9DD+_0xFDFA.MultiplierModifier end
end
end
return _0xC4C7.Generation*_0xA9DD
end
_G._monsterAnimShim=setmetatable({GetGeneration=function(_0xEE2A,index,_0xC161,traits)return _G._monsterGen(index,_0xC161,traits)end},{
__index=function(_0xEE2A,_0x498A)
local _0xC3B6,_0x323B=pcall(function()return require(game:GetService("ReplicatedStorage"):WaitForChild("Shared"):WaitForChild("Animals"))end)
if _0xC3B6 and type(_0x323B)=="table"then return rawget(_0x323B,_0x498A) end
return nil
end})
_G.Monster_GetPlotChannel=function(_0xB5BE)return _G.MonsterSyncGet(_0xB5BE)end
_G.Monster_GetAllPlots=function()return _G.MonsterSyncAll() or {} end
_G.Monster_GetPlotAnimalList=function(_0xB5BE)
local _0xFA98=_G._monsterRawCT(_0xB5BE)
local _0x2B23=_0xFA98 and _0xFA98.AnimalList
return type(_0x2B23)=="table"and _0x2B23 or nil
end
end
_G.MonsterSyncAll = _G.MonsterSyncAll
_G.MonsterSyncGet = _G.MonsterSyncGet
_G.MonsterRawCT = _G._monsterRawCT
_G.MonsterGen = _G._monsterGen
_G.MonsterAnimShim = _G._monsterAnimShim
_G.stealthGet = function(_0x1308) return _G.MonsterSyncGet(_0x1308) end
_G.SyncInt = {_0x7C91={},_0x0A95=nil}
task.spawn(function()
for _0xEE2A = 1, 150 do
local _0xFDFA = _G.MonsterSyncAll()
if type(_0xFDFA) =="table"then
local _0x857D = false
for _0xEE2A, _0x4210 in next, _0xFDFA do
if type(_0x4210) =="table"and type(rawget(_0x4210,"CacheTable")) =="table"then
_0x857D = true
break
end
end
if _0x857D then break end
end
task.wait(0.03)
end
end)
_G.MonsterGetSyncData = _G.MonsterGetSyncData or function(_0x6C5D)
local _0xB5BE = type(_0x6C5D) =="string"and _0x6C5D or (_0x6C5D and _0x6C5D.Name)
if not _0xB5BE then return nil end
local _0x01E9 = game:GetService("ReplicatedStorage"):FindFirstChild("Packages")
local _0xEDFA = _0x01E9 and _0x01E9:FindFirstChild("Synchronizer")
if not _0xEDFA then return nil end
local _0xD03D, _0x6A0E = pcall(require, _0xEDFA)
if not _0xD03D or type(_0x6A0E) ~="table"then return nil end
local _0x6B85, _0xA55B = pcall(function() return _G.MonsterRawCT(_0xB5BE) end)
if _0x6B85 and type(_0xA55B) =="table"then return _0xA55B end
local _0x105E, _0x9E31 = pcall(function() return _G.MonsterSyncGet(_0xB5BE) end)
if _0x105E and _0x9E31 then
local _0x2A54 = { __channel = _0x9E31 }
pcall(function() local _0xFA98 = rawget(_0x9E31,"CacheTable"); if type(_0xFA98)=="table"then _0x2A54.AnimalList = _0xFA98.AnimalList; _0x2A54.Owner = _0xFA98.Owner end end)
return _0x2A54
end
return nil
end
local _0xCD8D, _0xDCD3, _0x0ACD, _0x7A09
local function _0xF9D3()
if _0xCD8D then return true end
local _0xC3B6 = pcall(function()
local _0x41D2 = _0xB825:WaitForChild("Packages", 5)
local _0xE93E = _0xB825:WaitForChild("Datas", 5)
local _0xFBF4 = _0xB825:WaitForChild("Shared", 5)
local _0xA842 = _0xB825:WaitForChild("Utils", 5)
_0xCD8D = require(_0x41D2:WaitForChild("Synchronizer"))
_0xDCD3 = require(_0xE93E:WaitForChild("Animals"))
_0x0ACD = _G.MonsterAnimShim
_0x7A09 = require(_0xA842:WaitForChild("NumberUtils"))
end)
return _0xC3B6 and _0xCD8D ~= nil
end
do
local function _0xE7EF()
_G.MonsterResetRemoteList = _G.MonsterResetRemoteList or {}
local _0x7D07 = { _0xB825, workspace, game:GetService("ReplicatedFirst") }
for _0xEE2A, _0xFBF2 in ipairs(_0x7D07) do
pcall(function()
for _0xEE2A, _0x7F59 in ipairs(_0xFBF2:GetDescendants()) do
if _0x7F59:IsA("RemoteEvent") and _0x7F59.Name:sub(1, 3) =="RE/"then
if not _G.MonsterResetRemote then _G.MonsterResetRemote = _0x7F59 end
_G.MonsterResetRemoteList[_0x7F59] = true
end
end
end)
end
end
task.spawn(function()
for _0xEE2A = 1, 6 do
_0xE7EF()
task.wait(1)
end
end)
_G.MonsterScanResetRemotes = _0xE7EF
end
local _0x67E2
local function _0xE0C7() return false end
local function _0xBA30(_0xB5F9, _0x4130)
return _G.__secureGetRemote(_0xB5F9, _0x4130)
end
_G.MonsterGetRemote = _0xBA30
local _0x6BDF = 0.8
_G.XenFireGrapple2 = function()
pcall(function()
local _0xEBB3=game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("Net")
local _0xD535=_0xEBB3:GetChildren()[tonumber(_G.XenUseItemIndex) or 6]
if _0xD535 and _0xD535:IsA("RemoteEvent") then _0xD535:FireServer(0.8) end
end)
end
local function _0xEA8F()
local _0x5354 = _0x9350.Character
if not _0x5354 then return end
if not _0x5354:FindFirstChild("Grapple Hook") then
local _0x4406 = _0x9350:FindFirstChild("Backpack")
local _0xEAFE = _0x4406 and _0x4406:FindFirstChild("Grapple Hook")
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
if _0xEAFE and _0xEBE0 then pcall(function() _0xEBE0:EquipTool(_0xEAFE) end) end
end
if not _0x5354:FindFirstChild("Grapple Hook") then return end
return _G.XenFireGrapple2()
end
_G.MonsterFireGrapple = _0xEA8F
local _0xE454 = 80
local _0x4976 = 0.35
local _0x66D0 = {"Flying Carpet","Waverider","Santa's Sleigh","Witch's Broom","Cupid's Wings"}
local function _0xC22F(_0x4130)
local _0x5354 = _0x9350.Character
local _0x4406 = _0x9350:FindFirstChild("Backpack")
return (_0x5354 and _0x5354:FindFirstChild(_0x4130)) or (_0x4406 and _0x4406:FindFirstChild(_0x4130))
end
local _0x2506 = {"Grapple Hook","Grappling Hook","Grapple","Hook","Web Slinger","Grapple Gun","GrappleHook"}
local function _0x635A()
for _0xEE2A, _0x1308 in ipairs(_0x2506) do
local _0xFDFA = _0xC22F(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return _0xFDFA, _0x1308 end
end
return nil
end
local function _0xE23B()
local _0x0AF9, _0x5354, _0x4406 = {}, _0x9350.Character, _0x9350:FindFirstChild("Backpack")
if _0x5354 then for _0xEE2A, _0xFDFA in ipairs(_0x5354:GetChildren()) do if _0xFDFA:IsA("Tool") then _0x0AF9[#_0x0AF9 + 1] = _0xFDFA.Name end end end
if _0x4406 then for _0xEE2A, _0xFDFA in ipairs(_0x4406:GetChildren()) do if _0xFDFA:IsA("Tool") then _0x0AF9[#_0x0AF9 + 1] = _0xFDFA.Name end end end
return table.concat(_0x0AF9,", ")
end
local _0xA4BD = 0
local function _0xCA3E()
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 then return nil end
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
local _0xFDFA = _0x5354:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return _0x1308 end
end
local _0xE265 = os.clock()
if _0xE265 - _0xA4BD < 0.3 then return nil end
_0xA4BD = _0xE265
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
local _0xFDFA = _0xC22F(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then
if _0xFDFA.Parent ~= _0x5354 then pcall(function() _0xEBE0:EquipTool(_0xFDFA) end) end
return _0x1308
end
end
return nil
end
if _G.MonsterTPDebug == nil then _G.MonsterTPDebug = false end
if _G.MonsterWallHug == nil then _G.MonsterWallHug = false end
local function _0x7A1E(_0x4130)
if type(_0x4130) ~="string"or _0x4130 ==""then return end
_G.MonsterCarpetTool = _0x4130
for _0xF83B = #_0x66D0, 1, -1 do
if _0x66D0[_0xF83B] == _0x4130 then table.remove(_0x66D0, _0xF83B) end
end
table.insert(_0x66D0, 1, _0x4130)
end
_G.MonsterSetCarpetTool = _0x7A1E
if type(_G.MonsterCarpetTool) =="string"and _G.MonsterCarpetTool ~=""then
_0x7A1E(_G.MonsterCarpetTool)
end
local _0x894E = false
local function _0xA23C(force)
if not force then
local _0x9A9D = _0x9350.Character
if _0x9A9D then
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
local _0xFDFA = _0x9A9D:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then
_G.TPEngage ="carpet=".. tostring(_0x1308)
return _0x1308
end
end
end
end
if _0x894E then
local _0xB445 = os.clock()
repeat _0x307D.Heartbeat:Wait() until (not _0x894E) or os.clock() - _0xB445 > 6
local _0x9A9D = _0x9350.Character
if _0x9A9D then
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
local _0xFDFA = _0x9A9D:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return _0x1308 end
end
end
end
_0x894E = true
local _0x3C1C = os.clock()
while not _0xC22F("Grapple Hook") and os.clock() - _0x3C1C < 5 do
_0x307D.Heartbeat:Wait()
end
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x5354 or not _0xEBE0 then _0x894E = false; return nil end
if not _0x5354:FindFirstChild("Grapple Hook") then
local _0x59B0 = _0xC22F("Grapple Hook")
if _0x59B0 then pcall(function() _0xEBE0:EquipTool(_0x59B0) end) end
end
task.wait(0.01)
if _0x9350.Character and _0x9350.Character:FindFirstChild("Grapple Hook") then
for _0xEE2A = 1, 3 do
_G.XenFireGrapple2()
task.wait(0.05)
end
end
task.wait(0.05)
local _0x4BF4 = _0x9350.Character and _0x9350.Character:FindFirstChildOfClass("Humanoid")
if _0x4BF4 then pcall(function() _0x4BF4:UnequipTools() end) end
task.wait(0.05)
local _0x5043
local _0xE0CF = os.clock()
repeat
_0x5043 = _0xCA3E()
local _0x9A9D = _0x9350.Character
if _0x5043 and _0x9A9D and _0x9A9D:FindFirstChild(_0x5043) then break end
_0x307D.Heartbeat:Wait()
until os.clock() - _0xE0CF > 1
_G.TPEngage ="carpet=".. tostring(_0x5043)
_0x894E = false
return _0x5043
end
local _0x9249 = {
[1] = { _0x9F13 = {"Headless Horseman"}, threshold = 0 },
[2] = { _0x9F13 = {"Signore Carapace"}, threshold = 0 },
[3] = { _0x9F13 = {"John Pork"}, threshold = 0 },
[4] = { _0x9F13 = {"Strawberry Elephant"}, threshold = 0 },
[5] = { _0x9F13 = {"Arcadragon"}, threshold = 5e9 },
[6] = { _0x9F13 = {"Elefanto Frigo"}, threshold = 10e9 },
[7] = { _0x9F13 = {"Meowl"}, threshold = 5e9 },
[8] = { _0x9F13 = {"Skibidi Toilet"}, threshold = 5e9 },
[9] = { _0x9F13 = {"Love Love Bear"}, threshold = 0 },
[10] = { _0x9F13 = {"Antonio"}, threshold = 0 },
[11] = { _0x9F13 = {"Pancake and Syrup"}, threshold = 0 },
[12] = { _0x9F13 = {"Griffin"}, threshold = 0 },
[13] = { _0x9F13 = {"Globa Steppa","La Supreme Combinasion","Fishino Clownino","Dragon Gingerini","Tirilikalika Tirilikalako"}, threshold = 5e9 },
[14] = { _0x9F13 = {"Ginger Gerat","Pet"}, threshold = 10e9 },
[15] = { _0x9F13 = {"Hydra Bunny","Digi Narwhal","Kalika Bros"}, threshold = 3e9 },
[16] = { _0x9F13 = {"Hydra Dragon Cannelloni","Dragon Cannelloni","Bunny and Eggy"}, threshold = 3e9 },
[17] = { _0x9F13 = {"Ketupat Bros","Rosey and Teddy","La Casa Boo","Fragola la la"}, threshold = 3e9 },
[18] = { _0x9F13 = {"Fragola La La La","Cerberus","Guest 666","Los Hackers"}, threshold = 1e9 },
[19] = { _0x9F13 = {"Garama and Madunung","Spooky and Pumpky","Reinito Sleighito","Burguro And Fryuro","Cooki and Milki","Fragrama and Chocrama","La Food Combinasion","Los Amigos","Foxini Lanternini","Capitano Moby","Fortunu and Cashuru","Los Sekolahs","Celestial Pegasus"}, threshold = 750e6 },
[20] = { _0x9F13 = {"La Secret Combinasion","Sammyni Fattini","Cloverat Clapat","Popcuru and Fizzuru"}, threshold = 1e9 },
}
local _0x99E4 = {}
for tier, _0xA55B in pairs(_0x9249) do
for _0xEE2A, _0x4130 in ipairs(_0xA55B.pets) do _0x99E4[_0x4130] = tier end
end
local _0x1674 = { [1]=true, [2]=true, [3]=true, [4]=true }
local _0x0861 = {
[3] = { [4] = 10e9 },
[4] = {},
[5] = { [6] = math.huge },
[6] = { [9] = math.huge, [10] = math.huge, [12] = 15e9 },
[10] = { [12] = 20e9 },
[11] = { [12] = 10e9 },
}
local _0xDC2E = {
["Galaxy"]=1,["Candy"]=1,["Yin Yang"]=1,["YinYang"]=1,["Divine"]=1,
["Cursed"]=1,["Lava"]=1,["Radioactive"]=1,["Cyber"]=1,["Rainbow"]=1,["Bloodrot"]=2,
}
local _0xD911 = {
["Fishino Clownino"]=true,["Globa Steppa"]=true,
["La Supreme Combinasion"]=true,["Tirilikalika Tirilikalako"]=true,
}
local function _0xFA96(_0x10A1)
if not _0x10A1 or _0x10A1 ==""or _0x10A1 =="None"then return 0 end
if _0xDC2E[_0x10A1] then return _0xDC2E[_0x10A1] end
local _0x1308 = tostring(_0x10A1):lower():gsub("[%s%-_]","")
if _0x1308 =="bloodrot"then return 2 end
if _0x1308 =="yinyang"or _0x1308 =="galaxy"or _0x1308 =="candy"or _0x1308 =="divine"or _0x1308 =="cursed"or _0x1308 =="lava"or _0x1308 =="radioactive"or _0x1308 =="cyber"or _0x1308 =="rainbow"then return 1 end
return 0
end
local function _0xE63E(hi, lo)
if _0x0861[hi] and _0x0861[hi][lo] then return _0x0861[hi][lo] end
if _0x1674[hi] then return math.huge end
local _0xF8CD = 0
for _0xFDFA = hi + 1, lo do
local _0xDCAC = _0x9249[_0xFDFA]
if _0xDCAC and _0xDCAC.threshold > 0 then _0xF8CD = _0xF8CD + _0xDCAC.threshold end
end
return _0xF8CD
end
local function _0x3754(_0x1244)
return tostring(_0x1244):lower():gsub("[%s%-_'%.]","")
end
local _0x6EEF, _0x1464 = -1, {}
local function _0x6ED8()
local _0xBE0D = _G.MonsterPriVersion or 0
if _0x6EEF ~= _0xBE0D then
table.clear(_0x1464)
local _0x950B = _G.SHARED_PRIORITY_ITEMS
if type(_0x950B) =="table"then
for _0xF83B = #_0x950B, 1, -1 do _0x1464[_0x3754(_0x950B[_0xF83B])] = _0xF83B end
end
_0x6EEF = _0xBE0D
end
return _0x1464
end
_G.MonsterPriLookup = _0x6ED8
local function _0x3D48(_0x4130)
if not _0x4130 then return nil end
return _0x6ED8()[_0x3754(_0x4130)]
end
local _0x040E, _0xACE1 = -1, {}
local function _0x2091()
local _0xBE0D = _G.MonsterMutVersion or 0
if _0x040E ~= _0xBE0D then
table.clear(_0xACE1)
local _0x6DE9 = _G.SHARED_MUTATION_ITEMS
if type(_0x6DE9) =="table"then
for _0xF83B = #_0x6DE9, 1, -1 do _0xACE1[_0x3754(_0x6DE9[_0xF83B])] = _0xF83B end
end
_0x040E = _0xBE0D
end
return _0xACE1
end
_G.MonsterMutLookup = _0x2091
local function _0xEE78(_0x5990)
local _0x5D47 = _0x2091()
local _0xA5F0 = _0x5D47[_0x3754("Normal")] or math.huge
if not _0x5990 or _0x5990 ==""or _0x5990 =="None"then return _0xA5F0 end
return _0x5D47[_0x3754(_0x5990)] or _0xA5F0
end
_G.MonsterMutRank = _0xEE78
local function _0x078F(aName, bName, aMut, bMut, aMPS, bMPS)
local _0x6749 = _0x3D48(aName)
local _0x34C3 = _0x3D48(bName)
if _0x6749 ~= nil and _0x34C3 ~= nil then return _0x6749 < _0x34C3 end
if (_0x6749 ~= nil) ~= (_0x34C3 ~= nil) then return _0x6749 ~= nil end
return (aMPS or 0) > (bMPS or 0)
end
local function _0x9C23(_0xB5BE)
local _0x8A6C
pcall(function() _0x8A6C = _G.MonsterSyncGet(_0xB5BE) end)
return _0x8A6C
end
local function _0xCC2E(_0x8A6C, _0x46CA)
if not _0x8A6C then return nil end
local _0x4210
pcall(function() local _0xFA98 = rawget(_0x8A6C,"CacheTable"); if type(_0xFA98) =="table"then _0x4210 = _0xFA98[_0x46CA] end end)
return _0x4210
end
local function _0xB54C(_0x6177)
if _0x6177 == nil then return nil end
local _0x7711
pcall(function()
if typeof(_0x6177) =="Instance"then
_0x7711 = _0x6177:IsA("Player") and _0x6177 or _0x422E:FindFirstChild(_0x6177.Name)
elseif type(_0x6177) =="number"then
_0x7711 = _0x422E:GetPlayerByUserId(_0x6177)
elseif type(_0x6177) =="string"then
if tonumber(_0x6177) then _0x7711 = _0x422E:GetPlayerByUserId(tonumber(_0x6177)) end
if not _0x7711 then
for _0xEE2A, _0x0CE5 in ipairs(_0x422E:GetPlayers()) do
if _0x0CE5.Name:lower() == _0x6177:lower() or _0x0CE5.DisplayName:lower() == _0x6177:lower() then
_0x7711 = _0x0CE5; break
end
end
end
elseif type(_0x6177) =="table"then
if _0x6177.UserId then _0x7711 = _0x422E:GetPlayerByUserId(_0x6177.UserId) end
if not _0x7711 and _0x6177.Name then _0x7711 = _0x422E:FindFirstChild(tostring(_0x6177.Name)) end
end
end)
return _0x7711
end
local function _0x8206(_0x8A6C)
if not _0x8A6C then return false end
local _0x6177 = _0xCC2E(_0x8A6C,"Owner")
if not _0x6177 then return false end
local _0x7711 = _0xB54C(_0x6177)
if _0x7711 then return _0x7711.UserId == _0x9350.UserId end
if type(_0x6177) =="string"then
local _0x68B9 = _0x6177:lower()
return _0x68B9 == _0x9350.Name:lower() or _0x68B9 == _0x9350.DisplayName:lower()
end
return false
end
local function _0x72AA(_0x8A6C)
if not _0x8A6C then return false end
local _0x6177 = _0xCC2E(_0x8A6C,"Owner")
if not _0x6177 then return false end
if _0xB54C(_0x6177) then return true end
if typeof(_0x6177) =="Instance"or type(_0x6177) =="number"or (type(_0x6177) =="table"and (_0x6177.UserId or _0x6177.Name)) then
return false
end
return true
end
local function _0xE20F(_0x6C5D, slot)
_G.__PetPosCache = _G.__PetPosCache or {}
local _0x7C91 = _G.__PetPosCache
local _0x0651 = _0x6C5D.Name .."|".. tostring(slot)
local _0xC847 = _0x7C91[_0x0651]
local _0x3092 = os.clock()
if _0xC847 and _0x3092 < _0xC847.exp then return _0xC847.pos end
local function _0xCA94()
local _0x08E2 = _0x6C5D:FindFirstChild("AnimalPodiums")
if not _0x08E2 then return nil end
local _0x4736 = _0x08E2:FindFirstChild(tostring(slot))
if not _0x4736 then return nil end
for _0xEE2A, _0xAEDA in ipairs(_0x4736:GetDescendants()) do
if _0xAEDA:IsA("Model") and _0xAEDA.Name ~="Claim"and _0xAEDA.Name ~="Base"and _0xAEDA.Name ~="Decorations"then
local _0xC8DD = false
for _0xEE2A, _0x9A9D in ipairs(_0xAEDA:GetDescendants()) do
if _0x9A9D:IsA("MeshPart") then _0xC8DD = true; break end
end
if _0xC8DD then
local _0xC3B6, _0x6BCB = pcall(function() return _0xAEDA:GetBoundingBox() end)
if _0xC3B6 then return _0x6BCB.Position end
end
end
end
local _0xC3B6, _0x6BCB = pcall(function() return _0x4736:GetPivot() end)
if _0xC3B6 then return _0x6BCB.Position end
return _0x4736.Position
end
local _0x8575 = _0xCA94()
if _0x8575 then _0x7C91[_0x0651] = { _0xB696 = _0x8575, exp = _0x3092 + 12 + math.random() * 8 } end
return _0x8575
end
local function _0x69F4()
local _0x9F13 = {}
if not _0xF9D3() then return _0x9F13 end
local _0x0936 = workspace:FindFirstChild("Plots")
if not _0x0936 then return _0x9F13 end
for _0xEE2A, _0x6C5D in ipairs(_0x0936:GetChildren()) do
local _0x8A6C = _0x9C23(_0x6C5D.Name)
if not _0x8A6C then continue end
if _0x8206(_0x8A6C) then continue end
if not _0x72AA(_0x8A6C) then continue end
local _0xE59B = _0xCC2E(_0x8A6C,"AnimalList")
if not _0xE59B then continue end
for slot, animalData in pairs(_0xE59B) do
if type(animalData) ~="table"then continue end
local _0xF730 = animalData.Index
if not _0xF730 then continue end
local _0xD1B9 = _0xDCD3 and _0xDCD3[_0xF730]
if not _0xD1B9 then continue end
if _0x9008(animalData) then continue end
local _0xC161 = animalData.Mutation or"None"local _0x9753 = 0
pcall(function()
_0x9753 = _0x0ACD:GetGeneration(_0xF730, animalData.Mutation, animalData.Traits, nil)
end)
local _0x7E45 = (_0xD1B9 and _0xD1B9.DisplayName) or _0xF730
local _0xB696 = _0xE20F(_0x6C5D, slot)
if _0xB696 then
table.insert(_0x9F13, {
_0x4130 = _0x7E45,
index = _0xF730,
mps = _0x9753,
_0xC161 = _0xC161,
position = _0xB696,
_0x6C5D = _0x6C5D.Name,
slot = tostring(slot),
})
end
end
end
local _0x4884 = _0x6ED8()
local _0x8D94 = false
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
_0x0CE5._pri = _0x4884[_0x3754(_0x0CE5.name)] or (_0x0CE5.index and _0x4884[_0x3754(_0x0CE5.index)]) or nil
_0x0CE5._mut = _0xEE78(_0x0CE5.mutation)
if _0x0CE5._pri ~= nil then _0x8D94 = true end
end
local _0x3523 = _G.MonsterStealMode
if _0x3523 =="highest"or not _0x8D94 then
table.sort(_0x9F13, function(_0x8A5C, _0xCCD6) return (_0x8A5C.mps or 0) > (_0xCCD6.mps or 0) end)
return _0x9F13
end
table.sort(_0x9F13, function(_0x8A5C, _0xCCD6)
local _0x6E6A, _0xEA68 = _0x8A5C._pri, _0xCCD6._pri
if (_0x6E6A ~= nil) ~= (_0xEA68 ~= nil) then return _0x6E6A ~= nil end
if _0x6E6A and _0xEA68 and _0x6E6A ~= _0xEA68 then return _0x6E6A < _0xEA68 end
local _0xEFDC, _0xAFBC = _0x8A5C._mut or math.huge, _0xCCD6._mut or math.huge
if _0xEFDC ~= _0xAFBC then return _0xEFDC < _0xAFBC end
return (_0x8A5C.mps or 0) > (_0xCCD6.mps or 0)
end)
return _0x9F13
end
local function _0xED16()
if _G.MonsterScanTiered then
local _0xC3B6, _0x9F13 = pcall(_G.MonsterScanTiered)
if _0xC3B6 and type(_0x9F13) =="table"then return _0x9F13 end
end
return _0x69F4()
end
local function _0x9030(_0x0CE5)
if not _0x0CE5 then return nil end
return tostring(_0x0CE5.plot) .."_".. tostring(_0x0CE5.slot)
end
local function _0x3283(_0x9F13, _0x2BDD)
if not _0x9F13 or #_0x9F13 == 0 then return nil end
local _0x6B32
if _G.MonsterStealMode =="nearest"and _0x2BDD then
local _0xB020 = math.huge
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor and _0x0CE5.position then
local _0x7F59 = (_0x0CE5.position - _0x2BDD).Magnitude
if _0x7F59 < _0xB020 then _0xB020 = _0x7F59; _0x6B32 = _0x0CE5 end
end
end
else
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor then _0x6B32 = _0x0CE5; break end
end
end
return _0x6B32 or _0x9F13[1]
end
local function _0xFFA5(_0x9F13)
local _0xBB24 = _G.MonsterStealTargetUID
if type(_0xBB24) ~="string"or _0xBB24 ==""then return nil end
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if _0x9030(_0x0CE5) == _0xBB24 then return _0x0CE5 end
end
return nil
end
local function _0xE6DC()
_G.MonsterTPSyncActive = false
_G.MonsterStealTargetUID = nil
_G.MonsterStealTarget = nil
end
local function _0xBA9F(_0x7530)
if not _0x7530 then return end
_G.MonsterStealTargetUID = _0x9030(_0x7530)
_G.MonsterStealTarget = _0x7530
_G.MonsterTPSyncActive = true
local _0x7408 = (_G._MonsterTPSyncGen or 0) + 1
_G._MonsterTPSyncGen = _0x7408
task.delay(12, function()
if _G._MonsterTPSyncGen == _0x7408 then _0xE6DC() end
end)
end
_G.MonsterClearTPSync = _0xE6DC
local function _0x0A79(_0x9F13)
if not _G.MonsterTPSyncActive then return nil end
return _0xFFA5(_0x9F13)
end
local function _0xA487(_0x7530)
if not _0x7530 then return end
_G.MonsterStealTargetUID = _0x9030(_0x7530)
_G.MonsterStealTarget = _0x7530
end
local _0x83C1 = {
B = {{_0x03C5=Vector3.new(-487.921448,16.850713,-75.768013),facing="NORTH"},{_0x03C5=Vector3.new(-332.379730,16.850722,-75.762100),facing="NORTH"},{_0x03C5=Vector3.new(-487.134918,16.850713,-18.094154),facing="SOUTH"},{_0x03C5=Vector3.new(-316.300171,16.850713,-17.845898),facing="SOUTH"}},
C = {{_0x03C5=Vector3.new(-330.765381,16.850713,31.424425),facing="NORTH"},{_0x03C5=Vector3.new(-502.989349,16.850713,31.172430),facing="NORTH"},{_0x03C5=Vector3.new(-489.077087,16.850713,89.010147),facing="SOUTH"},{_0x03C5=Vector3.new(-330.908936,16.850713,88.930145),facing="SOUTH"}},
_0x6303 = {{_0x03C5=Vector3.new(-331.264893,16.850713,138.209167),facing="NORTH"},{_0x03C5=Vector3.new(-487.935181,16.850713,138.026321),facing="NORTH"},{_0x03C5=Vector3.new(-487.774933,16.850713,195.882538),facing="SOUTH"},{_0x03C5=Vector3.new(-330.799133,16.850575,196.022354),facing="SOUTH"}},
}
local _0x4640 = {
B = {{_0x03C5=Vector3.new(-335.725586,-3.048217,-74.984589),facing="NORTH"},{_0x03C5=Vector3.new(-503.214233,-3.048217,-75.043137),facing="NORTH"},{_0x03C5=Vector3.new(-483.619385,-3.718430,-18.844337),facing="SOUTH"},{_0x03C5=Vector3.new(-316.147095,-3.048218,-18.818844),facing="SOUTH"}},
C = {{_0x03C5=Vector3.new(-335.985413,-3.048218,32.051426),facing="NORTH"},{_0x03C5=Vector3.new(-503.277008,-3.048217,31.956175),facing="NORTH"},{_0x03C5=Vector3.new(-483.749390,-3.048218,88.147003),facing="SOUTH"},{_0x03C5=Vector3.new(-315.793823,-3.048217,88.163979),facing="SOUTH"}},
_0x6303 = {{_0x03C5=Vector3.new(-335.476654,-3.048218,139.001083),facing="NORTH"},{_0x03C5=Vector3.new(-503.710083,-3.048218,138.989883),facing="NORTH"},{_0x03C5=Vector3.new(-315.654938,-3.048218,195.302444),facing="SOUTH"},{_0x03C5=Vector3.new(-483.859253,-3.048218,195.269043),facing="SOUTH"}},
}
local _0x1385 = 7
local _0xEDC6 = { ["La Secret Combinasion"]=true, ["La Jolly Grande"]=true }
local _0x88FA = 3
local _0x6C2E = {
[1] = Vector3.new(-476.52, -2, 220.94090270996094),
[2] = Vector3.new(-476.52, -2, 113.77315521240234),
[3] = Vector3.new(-476.52, -2, 6.178487777709961),
[4] = Vector3.new(-476.52, -2, -101.07275390625),
[5] = Vector3.new(-342.66, -2, 221.44737243652344),
[6] = Vector3.new(-342.66, -2, 113.41409301757812),
[7] = Vector3.new(-342.66, -2, 6.249461650848389),
[8] = Vector3.new(-342.66, -2, -99.73458862304688),
}
local _0x780B = {
[1] = Vector3.new(-479.51, 18, 220.94090270996094),
[2] = Vector3.new(-479.51, 18, 113.77315521240234),
[3] = Vector3.new(-479.51, 18, 6.178487777709961),
[4] = Vector3.new(-479.51, 18, -101.07275390625),
[5] = Vector3.new(-339.48, 18, 221.44737243652344),
[6] = Vector3.new(-339.48, 18, 113.41409301757812),
[7] = Vector3.new(-339.48, 18, 6.249461650848389),
[8] = Vector3.new(-339.48, 18, -99.73458862304688),
}
local _0xD8DF = -3.048217
local _0x2D52 = 16.850713
local _0x09D7 = -410
local _0x0CAF = 18
local _0xD3F3 = 45
local function _0xD55A(_0xB696)
local _0x438D, _0xBB1C = 1, math.huge
for _0xF83B = 1, 8 do
local _0xCCD6 = _0x6C2E[_0xF83B]
local _0x7F59 = (_0xB696.X - _0xCCD6.X)^2 + (_0xB696.Z - _0xCCD6.Z)^2
if _0x7F59 < _0xBB1C then _0xBB1C = _0x7F59; _0x438D = _0xF83B end
end
return _0x438D
end
local function _0xA514(_0xBAAF, isUpper, playerZ)
local _0xEEC1 = isUpper and _0x780B[_0xBAAF] or _0x6C2E[_0xBAAF]
local _0xFFB6 = isUpper and _0x2D52 or _0xD8DF
local _0xFFCC = math.clamp(playerZ - _0xEEC1.Z, -_0x0CAF, _0x0CAF) + _0xEEC1.Z
local _0x03C5 = Vector3.new(_0xEEC1.X, _0xFFB6, _0xFFCC)
local _0xC5B0 = (_0xBAAF <= 4) and Vector3.new(-1, 0, 0) or Vector3.new(1, 0, 0)
return _0x03C5, _0xC5B0
end
local function _0x4C40(coordTable, _0xBAAF)
local _0xEEC1 = _0x6C2E[_0xBAAF]
local _0x2FC2 = _0xBAAF <= 4
local _0x0AF9 = {}
for _0xEE2A, coords in pairs(coordTable) do
for _0xEE2A, _0xA55B in ipairs(coords) do
if ((_0xA55B.coord.X < _0x09D7) == _0x2FC2)
and math.abs(_0xA55B.coord.Z - _0xEEC1.Z) < _0xD3F3 then
_0x0AF9[#_0x0AF9 + 1] = _0xA55B
end
end
end
return _0x0AF9
end
local function _0x2758(_0xB5BE)
local _0x5558 = false
pcall(function()
local _0x0936 = workspace:FindFirstChild("Plots")
local _0x6C5D = _0x0936 and _0x0936:FindFirstChild(_0xB5BE)
if not _0x6C5D then return end
for _0xEE2A, _0x7F59 in ipairs(_0x6C5D:GetDescendants()) do
if _0x7F59:IsA("BasePart") and (_0x7F59.Name =="LaserHitbox"or _0x7F59.Name =="Laser")
and _0x7F59.CanCollide and _0x7F59.Position.Y <= 9 then
_0x5558 = true
break
end
end
end)
return _0x5558
end
local function _0x00A0(_0xB5BE)
local _0xC3B6, _0x4895 = pcall(function()
local _0x8A6C = _0x9C23(_0xB5BE)
if not _0x8A6C then return false end
if _0xCC2E(_0x8A6C,"BlockEndTimeFirstFloor") ~= nil then return false end
return not _0x2758(_0xB5BE)
end)
return _0xC3B6 and (_0x4895 == true)
end
local function _0xE8EB(petPos, coordTable)
local _0x6B32, _0x4F37, _0x5ACE = nil, nil, math.huge
for skyKey, coords in pairs(coordTable) do
for _0xEE2A, _0xA55B in ipairs(coords) do
local _0x9A9D = _0xA55B.coord
local _0x7F59 = math.sqrt((petPos.X - _0x9A9D.X)^2 + (petPos.Z - _0x9A9D.Z)^2)
if _0x7F59 < _0x5ACE then _0x5ACE = _0x7F59; _0x6B32 = _0xA55B; _0x4F37 = skyKey end
end
end
return _0x6B32, _0x4F37
end
local _0x3935, _0x1229, _0xD1EF
do
local _0x3550 = {}
_0x3935 = 0
local _0x38EB, _0xE210
local function _0x89FB()
if _0x38EB and _0x38EB.Parent then return end
_0x38EB = Instance.new("Folder")
_0x38EB.Name ="MonsterPathViz"_0x38EB.Parent = workspace
_0xE210 = Instance.new("Part")
_0xE210.Name ="Anchor"_0xE210.Anchored = true; _0xE210.CanCollide = false; _0xE210.CanQuery = false
_0xE210.CanTouch = false; _0xE210.Transparency = 1; _0xE210.Size = Vector3.one
_0xE210.CFrame = CFrame.new()
_0xE210.Parent = _0x38EB
end
_0x1229 = function()
if _0x38EB then pcall(function() _0x38EB:Destroy() end) end
_0x38EB, _0xE210 = nil, nil
table.clear(_0x3550)
end
local function _0x9930(_0x6BCB, _0x0A45, _0x3AB9, op)
_0x89FB()
local _0x8A5C = Instance.new("BoxHandleAdornment")
_0x8A5C.Adornee = _0xE210
_0x8A5C.AlwaysOnTop = true
_0x8A5C.ZIndex = 0
pcall(function() _0x8A5C.Shading = Enum.AdornShading.XRayShaded end)
_0x8A5C.Color3 = _0x3AB9
_0x8A5C.Transparency = 1 - op
_0x8A5C.Size = _0x0A45
_0x8A5C.CFrame = _0x6BCB
_0x8A5C.Parent = _0xE210
end
local function _0xA14F(_0x6BCB, _0x0A45, _0x3AB9, ball)
_0x89FB()
local _0x0CE5 = Instance.new("Part")
_0x0CE5.Anchored = true; _0x0CE5.CanCollide = false; _0x0CE5.CanQuery = false; _0x0CE5.CanTouch = false; _0x0CE5.CastShadow = false
_0x0CE5.Material = Enum.Material.Neon; _0x0CE5.Color = _0x3AB9
if ball then _0x0CE5.Shape = Enum.PartType.Ball end
_0x0CE5.Size = _0x0A45; _0x0CE5.CFrame = _0x6BCB; _0x0CE5.Parent = _0x38EB
end
local function _0xF935(_0x8A5C, _0xCCD6, _0x3AB9)
local _0x7F59 = _0xCCD6 - _0x8A5C
if _0x7F59.Magnitude < 0.05 then return end
_0xA14F(CFrame.lookAt((_0x8A5C + _0xCCD6) * 0.5, _0xCCD6), Vector3.new(0.35, 0.35, _0x7F59.Magnitude), _0x3AB9, false)
end
local function _0x8AA6(_0xB696, _0x3AB9, _0x494E)
_0xA14F(CFrame.new(_0xB696), Vector3.new(_0x494E, _0x494E, _0x494E), _0x3AB9, true)
end
_0xD1EF = function(fromPos, waypoints)
if _G.MonsterShowPath ~= true then return end
if #waypoints == 0 then return end
local _0x5FA0 = Color3.fromRGB(255, 220, 70)
local _0xA5DB = Color3.fromRGB(90, 255, 235)
_0x8AA6(fromPos, _0x5FA0, 2.4)
local _0xD8A0, _0x1308 = fromPos, #waypoints
for _0xF83B, wp in ipairs(waypoints) do
_0xF935(_0xD8A0, wp, _0xA5DB)
if _0xF83B < _0x1308 and (wp - _0xD8A0).Magnitude > 12 then
_0x8AA6(wp, _0x5FA0, 1.4)
end
_0xD8A0 = wp
end
_0x8AA6(waypoints[_0x1308], _0x5FA0, 2.6)
end
end
local _0x1A3F = 125
local _0x528C = 3
local _0xBB35 = (type(getconnections) =="function")
local function _0x71BD()
local _0x4210 = math.clamp(tonumber(_G.MonsterClimb) or _G.MonsterCfg.climbSpeed, 100, 250)
if not _0xBB35 then _0x4210 = 55 end
return _0x4210
end
local function _0x5537(_0x2157)
if _0x2157 then _0x2157.AssemblyLinearVelocity = Vector3.zero; _0x2157.AssemblyAngularVelocity = Vector3.zero end
enddo
function _G.MonsterSmoothAlign(_0x2157, _0x0412, _0x678A)
if not _0x2157 or not _0x2157.Parent or not _0x0412 then return end
if _0x0412.Magnitude < 0.05 then return end
_0x0412 = _0x0412.Unit
_0x678A = _0x678A or 0.14
local _0xF97F = os.clock()
while _0x2157.Parent and os.clock() - _0xF97F < _0x678A do
_0x2157.CFrame = _0x2157.CFrame:Lerp(CFrame.lookAt(_0x2157.Position, _0x2157.Position + _0x0412), 0.45)
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
_0x307D.Heartbeat:Wait()
end
if _0x2157.Parent then
pcall(function() _0x2157.CFrame = CFrame.lookAt(_0x2157.Position, _0x2157.Position + _0x0412) end)
end
end
end
local function _0x5026(_0x2157, waypoints, speedOverride, allowJump, quickStart)
if not _0x2157 or not _0x2157.Parent or #waypoints == 0 then return end
local _0x367B = _0xE454
_0xD1EF(_0x2157.Position, waypoints)
local _0xF3BE = 1
local _0xE93F = false
local _0x7156
local function _0x43E2()
if _0xE93F then return end
_0xE93F = true
if _0x7156 then _0x7156:Disconnect() end
if not _0x2157 or not _0x2157.Parent then return end
local _0x6444 = waypoints[#waypoints]task.spawn(function()
local _0xF97F = os.clock()
while _0x2157 and _0x2157.Parent and os.clock() - _0xF97F < 0.6 do
local _0x7F59 = _0x6444 - _0x2157.Position
local _0x10A1 = _0x7F59.Magnitude
if _0x10A1 < 1.2 then break end
_0x2157.AssemblyLinearVelocity = _0x7F59.Unit * math.clamp(_0x10A1 * 6, 4, _0xE454)
_0x2157.AssemblyAngularVelocity = Vector3.zero
_0x307D.Heartbeat:Wait()
end
if _0x2157 and _0x2157.Parent then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
end
end)
end
local _0xC6AE, _0xA7A0 = math.huge, 0
local _0xE047 = os.clock()
local _0xEE2A = quickStart
_0x7156 = _0x307D.Heartbeat:Connect(_0xB57F(function()
if not _0x2157 or not _0x2157.Parent or _0xE93F then
if _0x7156 then _0x7156:Disconnect() end
return
end
if _G.MonsterTPStop then _0x43E2() return end
_0xCA3E()
local _0x1F95 = waypoints[_0xF3BE]
local _0xF690 = _0x1F95 - _0x2157.Position
local _0x3335 = _0xF690.Magnitude
local _0x0DBE = _0x367B
do
local _0x71E1 = os.clock() - _0xE047
local _0xBF0A = math.floor(_0x71E1 / 0.5)
if (_0x71E1 - _0xBF0A * 0.5) < 0.15 then
_0x0DBE = math.max(20, _0x367B * 0.85)
end
end
if _0xF3BE < #waypoints and _0x3335 < 26 then
local _0x1616 = waypoints[_0xF3BE + 1]
local _0xCCD6 = _0x1616 - _0x1F95
if _0x3335 > 0.1 and _0xCCD6.Magnitude > 0.1 and _0xF690.Unit:Dot(_0xCCD6.Unit) < 0.9 then
_0x0DBE = _0x0DBE * 0.7
end
end
local _0xB98D = math.max(_0x528C, _0x0DBE / 60 * 1.25)
if _0x3335 < _0xB98D then
_0xF3BE = _0xF3BE + 1
if _0xF3BE > #waypoints then _0x43E2() return end
_0xC6AE, _0xA7A0 = math.huge, 0
_0x1F95 = waypoints[_0xF3BE]
_0xF690 = _0x1F95 - _0x2157.Position
_0x3335 = _0xF690.Magnitude
end
if _0x3335 > _0xC6AE - 0.05 then _0xA7A0 = _0xA7A0 + 1 else _0xA7A0 = 0 end
_0xC6AE = _0x3335
if _0xA7A0 >= 18 then
if _G.MonsterTPDebug then
_0x4440(string.format("[MonsterTP] STALL snap -> wp %d/%d, %.0f studs left (no progress 18f)", _0xF3BE, #waypoints, _0x3335))
end
_0x43E2() return
end
if _0x3335 >= 0.1 then
local _0x0412 = _0xF690.Unit
if (allowJump or _0xF690.Y > 10) and _0xF690.Y > 5 and _0xF3BE < #waypoints then
local _0xEBE0 = _0x2157.Parent and _0x2157.Parent:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then
local _0xF97E = _0xEBE0:GetState()
if _0xF97E ~= Enum.HumanoidStateType.Jumping and _0xF97E ~= Enum.HumanoidStateType.Freefall then
pcall(function() _0xEBE0:ChangeState(Enum.HumanoidStateType.Jumping) end)
pcall(function() _0xEBE0.Jump = true end)
end
end
end
local _0xB349 = _0x0DBE
local _0x1400 = _0x71BD()
if _0x0412.Y > 0 and _0x0412.Y * _0xB349 > _0x1400 then
_0xB349 = _0x1400 / _0x0412.Y
end
if _0x3335 < 14 then _0xB349 = math.max(6, _0xB349 * (_0x3335 / 14)) end
local _0xC0FD = Vector3.new(_0x0412.X * _0xB349, _0x0412.Y * _0xB349, _0x0412.Z * _0xB349)
if _0x3335 > 18 and math.abs(_0x0412.Y) < 0.6 then
_0xC0FD = _0xC0FD + Vector3.new(0, math.min(7, _0x3335 * 0.04), 0)
end
_0x2157.AssemblyLinearVelocity = _0x2157.AssemblyLinearVelocity:Lerp(_0xC0FD, 0.35)
end
end))
local _0x0FE0 = 0
local _0xD8A0 = _0x2157.Position
for _0xEE2A, wp in ipairs(waypoints) do
_0x0FE0 = _0x0FE0 + (_0xD8A0 - wp).Magnitude
_0xD8A0 = wp
end
local _0x1254 = _0x0FE0 / math.min(_0x1A3F, _0x367B) + 2
local _0x762F = 0
while not _0xE93F and _0x762F < _0x1254 do
task.wait(0.05)
_0x762F = _0x762F + 0.05
end
if not _0xE93F and _G.MonsterTPDebug then
local _0x4DE9 = (_0x2157 and _0x2157.Parent) and (waypoints[#waypoints] - _0x2157.Position).Magnitude or -1
_0x4440(string.format("[MonsterTP] TIMEOUT snap after %.1fs (budget %.1fs), %.0f studs left -- flight never reached target", _0x762F, _0x1254, _0x4DE9))
end
_0x43E2()
end
local _0xCF91 = {}
do
local _0x07ED = tostring(_0x9350.UserId) .."_Clone"local _0xE1D6 = {}
local function _0x682E(_0x1308)
return type(_0x1308) =="string"and _0x1308 ~= _0x07ED and _0x1308:match("^%d+_Clone$") ~= nil
end
local function _0x4DA1(_0x60B9)
if not _0x60B9 or _0xE1D6[_0x60B9] then return end
_0xE1D6[_0x60B9] = true
_0xCF91[#_0xCF91 + 1] = _0x60B9
local function _0x8D50(_0x7F59)
if _0x7F59:IsA("BasePart") and _0x7F59.CanCollide then pcall(function() _0x7F59.CanCollide = false end) end
end
for _0xEE2A, _0x7F59 in ipairs(_0x60B9:GetDescendants()) do _0x8D50(_0x7F59) end
_0x60B9.DescendantAdded:Connect(_0x8D50)
_0x60B9.Destroying:Connect(function()
_0xE1D6[_0x60B9] = nil
for _0xF83B = #_0xCF91, 1, -1 do
if _0xCF91[_0xF83B] == _0x60B9 then table.remove(_0xCF91, _0xF83B); break end
end
end)
end
local function _0xC449(_0x60B9)
if _0x682E(_0x60B9.Name) then _0x4DA1(_0x60B9) end
end
for _0xEE2A, _0x9A9D in ipairs(workspace:GetChildren()) do _0xC449(_0x9A9D) end
workspace.ChildAdded:Connect(function(_0x9A9D)
_0xC449(_0x9A9D)
task.defer(function() if _0x9A9D and _0x9A9D.Parent == workspace then _0xC449(_0x9A9D) end end)
end)
end
do
local _0x3CF3 = setmetatable({}, { __mode ="k"})
local function _0x57BD(_0x7F59)
if _0x7F59:IsA("BasePart") and _0x7F59.CanCollide then pcall(function() _0x7F59.CanCollide = false end) end
end
local function _0x6B1E(_0x5354)
if not _0x5354 then return end
for _0xEE2A, _0x7F59 in ipairs(_0x5354:GetDescendants()) do _0x57BD(_0x7F59) end
if not _0x3CF3[_0x5354] then
_0x3CF3[_0x5354] = true
_0x5354.DescendantAdded:Connect(_0x57BD)
end
end
local function _0x99DC(_0x0444)
if _0x0444 == _0x9350 then return end
if _0x0444.Character then _0x6B1E(_0x0444.Character) end
_0x0444.CharacterAdded:Connect(function(_0x9A9D) task.wait(0.15); _0x6B1E(_0x9A9D) end)
end
for _0xEE2A, _0x0444 in ipairs(_0x422E:GetPlayers()) do _0x99DC(_0x0444) end
_0x422E.PlayerAdded:Connect(_0x99DC)
task.spawn(function()
while true do
task.wait(5)
for _0xEE2A, _0x0444 in ipairs(_0x422E:GetPlayers()) do
if _0x0444 ~= _0x9350 and _0x0444.Character then
for _0xEE2A, _0x7F59 in ipairs(_0x0444.Character:GetDescendants()) do _0x57BD(_0x7F59) end
end
end
end
end)
end
local _0x6A5E, _0xAE1A
do
local _0x9884 = { Vector3.new(1,0,0), Vector3.new(-1,0,0), Vector3.new(0,0,1), Vector3.new(0,0,-1) }
local _0x80DA = { ["structure base home"] = true, ["Wall"] = true, ["Floor"] = true, ["Roof"] = true }
local _0x88C9 = { ["DeliveryHitbox"]=true, ["StealHitbox"]=true, ["LaserHitbox"]=true,
["AnimalTarget"]=true, ["Multiplier"]=true, ["Laser"]=true, ["Hitbox"]=true,
["Spawn"]=true, ["MainRoot"]=true, ["SecondFloor"]=true, ["ThirdFloor"]=true, ["Slope"]=true }
local function _0xC4A4(_0x60B9)
if not _0x60B9 then return false end
if _0x88C9[_0x60B9.Name] then return false end
if _0x60B9.CanCollide then return true end
if _0x80DA[_0x60B9.Name] then return true end
local _0x1244 = _0x60B9.Size
if _0x1244 and math.max(_0x1244.X * _0x1244.Y, _0x1244.X * _0x1244.Z, _0x1244.Y * _0x1244.Z) > 150 then return true end
return false
end
local function _0x56F1(_0x60B9)
if not _0x60B9 then return false end
if _0x88C9[_0x60B9.Name] then return false end
if _0x60B9.CanCollide then return true end
if _0x80DA[_0x60B9.Name] then return true end
local _0x1244 = _0x60B9.Size
if _0x1244 and math.max(_0x1244.X * _0x1244.Y, _0x1244.X * _0x1244.Z, _0x1244.Y * _0x1244.Z) > 30 then return true end
return false
end
local function _0x490E(origin, _0x1F95, blockFn)
blockFn = blockFn or _0xC4A4
local _0xAB4E = RaycastParams.new()
_0xAB4E.FilterType = Enum.RaycastFilterType.Exclude
_0xAB4E.IgnoreWater = true
local _0x6642 = {}
for _0xEE2A, _0x0444 in ipairs(_0x422E:GetPlayers()) do
if _0x0444.Character then _0x6642[#_0x6642 + 1] = _0x0444.Character end
end
for _0xEE2A, cl in ipairs(_0xCF91) do _0x6642[#_0x6642 + 1] = cl end
local _0x68B9 = origin
for _0xEE2A = 1, 16 do
_0xAB4E.FilterDescendantsInstances = _0x6642
local _0x7F59 = _0x1F95 - _0x68B9
if _0x7F59.Magnitude < 0.05 then return nil end
local _0x4895 = workspace:Raycast(_0x68B9, _0x7F59, _0xAB4E)
if not _0x4895 then return nil end
if blockFn(_0x4895.Instance) then return _0x4895 end
_0x6642[#_0x6642 + 1] = _0x4895.Instance
_0x68B9 = _0x4895.Position + _0x7F59.Unit * 0.3
end
return nil
end
local function _0x2D96(_0x8A5C, _0xCCD6) return _0x490E(_0x8A5C, _0xCCD6) == nil end
local function _0x338E(origin, _0x0412, maxD)
local _0x4895 = _0x490E(origin, origin + _0x0412.Unit * maxD)
if not _0x4895 then return maxD end
return (_0x4895.Position - origin).Magnitude
end
function _0xAE1A(_0x281A)
local _0x1244, _0xD8A0 = 0, _0x281A[1]
for _0x498A = 2, #_0x281A do _0x1244 = _0x1244 + (_0x281A[_0x498A] - _0xD8A0).Magnitude; _0xD8A0 = _0x281A[_0x498A] end
return _0x1244
end
local function _0x9FD7(_0x281A)
if #_0x281A <= 2 then return _0x281A end
local _0x0AF9 = { _0x281A[1] }
local _0xF83B = 1
while _0xF83B < #_0x281A do
local _0xA354 = #_0x281A
while _0xA354 > _0xF83B + 1 and not _0x2D96(_0x0AF9[#_0x0AF9], _0x281A[_0xA354]) do _0xA354 = _0xA354 - 1 end
_0x0AF9[#_0x0AF9 + 1] = _0x281A[_0xA354]
_0xF83B = _0xA354
end
return _0x0AF9
end
local function _0x7882(toPos)
local _0xF97E = {}
for _0xEE2A, _0xF64C in ipairs(_0x9884) do
local _0x42EB = _0x338E(toPos, _0xF64C, 46)
if _0x42EB >= 12 then _0xF97E[#_0xF97E + 1] = toPos + _0xF64C * math.min(_0x42EB - 5, 38) end
end
return _0xF97E
end
local function _0x7ACD(_0x281A)
for _0xF83B = 1, #_0x281A - 1 do
if not _0x2D96(_0x281A[_0xF83B], _0x281A[_0xF83B + 1]) then return false end
end
return true
end
local function _0x6EC7(_0x281A)
local _0x10A1 = -math.huge
for _0xEE2A, _0x0CE5 in ipairs(_0x281A) do if _0x0CE5.Y > _0x10A1 then _0x10A1 = _0x0CE5.Y end end
return _0x10A1
end
local function _0x79E9(fromPos)
local _0x281A = { fromPos }
if _0x490E(fromPos, fromPos + Vector3.new(0, 40, 0)) then
for _0xEE2A, _0xF64C in ipairs(_0x9884) do
local _0x42EB = _0x338E(fromPos, _0xF64C, 40)
if _0x42EB >= 12 then _0x281A[#_0x281A + 1] = fromPos + _0xF64C * math.min(_0x42EB - 5, 34) end
end
end
return _0x281A
end
local function _0x8B4C(sp, stage, toPos)
local _0x0F12 = {}
local function _0x3E51(mid)
if mid then _0x0F12[#_0x0F12 + 1] = { sp, mid, stage, toPos }
else _0x0F12[#_0x0F12 + 1] = { sp, stage, toPos } end
end
_0x3E51(nil)
_0x3E51(Vector3.new(stage.X, sp.Y, stage.Z))
_0x3E51(Vector3.new(sp.X, stage.Y, sp.Z))
local _0x0412 = Vector3.new(stage.X - sp.X, 0, stage.Z - sp.Z)
if _0x0412.Magnitude > 0.1 then
_0x0412 = _0x0412.Unit
local _0x59FB = Vector3.new(-_0x0412.Z, 0, _0x0412.X)
for _0xEE2A, _0x69A5 in ipairs({ 20, -20, 40, -40 }) do
_0x3E51(sp + _0x59FB * _0x69A5)
end
end
return _0x0F12
end
local _0xDC41 = game:GetService("PathfindingService")
local _0x90B0 = 16
local function _0x0B33(_0x8A5C, _0xCCD6)
return _0x490E(_0x8A5C, _0xCCD6, _0x56F1) == nil
end
local _0x4E3B = 4
local _0x8F4D = 6
local _0x3CCF = nil
local function _0xBBAA(_0x60B9)
if _G.MonsterStrictSweep == false then return _0xC4A4(_0x60B9) end
return _0x56F1(_0x60B9)
end
local function _0x31E4(_0x8A5C, _0xCCD6)
local _0xAB4E = RaycastParams.new()
_0xAB4E.FilterType = Enum.RaycastFilterType.Exclude
_0xAB4E.IgnoreWater = true
local _0x6642 = {}
for _0xEE2A, _0x0444 in ipairs(_0x422E:GetPlayers()) do
if _0x0444.Character then _0x6642[#_0x6642 + 1] = _0x0444.Character end
end
for _0xEE2A, cl in ipairs(_0xCF91) do _0x6642[#_0x6642 + 1] = cl end
local _0x68B9 = _0x8A5C
for _0xEE2A = 1, 24 do
_0xAB4E.FilterDescendantsInstances = _0x6642
local _0x7F59 = _0xCCD6 - _0x68B9
if _0x7F59.Magnitude < 0.05 then return false end
local _0x4895
local _0xC3B6 = pcall(function() _0x4895 = workspace:Spherecast(_0x68B9, _0x4E3B, _0x7F59, _0xAB4E) end)
if not _0xC3B6 then _0x3CCF = false; return nil end
if not _0x4895 then return false end
if _0xBBAA(_0x4895.Instance) then return true end
_0x6642[#_0x6642 + 1] = _0x4895.Instance
local _0x2819 = (_0x4895.Distance or 0) - 0.05
if _0x2819 > 0 then _0x68B9 = _0x68B9 + _0x7F59.Unit * math.min(_0x2819, _0x7F59.Magnitude) end
end
return true
end
local function _0xA4A7(_0x8A5C, _0xCCD6, slackA, slackB)
if _0x3CCF == nil then
_0x3CCF = pcall(function()
workspace:Spherecast(Vector3.new(0, 10000, 0), 1, Vector3.new(0, -1, 0), RaycastParams.new())
end)
end
if not _0x3CCF then return nil end
local _0x7F59 = _0xCCD6 - _0x8A5C
local _0x323D = _0x7F59.Magnitude
if _0x323D < 0.1 then return false end
local _0x0FD3 = _0x7F59 / _0x323D
local _0xFCA0 = _0x8A5C + _0x0FD3 * math.min(slackA or _0x8F4D, _0x323D * 0.4)
local _0xBF23 = _0xCCD6 - _0x0FD3 * math.min(slackB or _0x8F4D, _0x323D * 0.4)
local _0x750F = _0x31E4(_0xFCA0, _0xBF23)
if _0x750F == nil then return nil end
if _0x750F then return true end
local _0xCF06 = _0x31E4(_0xBF23, _0xFCA0)
if _0xCF06 == nil then return nil end
return _0xCF06
end
local function _0x382D(_0x8A5C, _0xCCD6, slackA, slackB)
if not _0x2D96(_0x8A5C, _0xCCD6) then return false end
local _0x2CED = _0xA4A7(_0x8A5C, _0xCCD6, slackA, slackB)
if _0x2CED ~= nil then return not _0x2CED end
local _0x7F59 = Vector3.new(_0xCCD6.X - _0x8A5C.X, 0, _0xCCD6.Z - _0x8A5C.Z)
if _0x7F59.Magnitude < 0.1 then
local _0x1A53 = Vector3.new(_0x90B0, 0, 0)
local _0x340E = Vector3.new(0, 0, _0x90B0)
return _0x0B33(_0x8A5C + _0x1A53, _0xCCD6 + _0x1A53) and _0x0B33(_0x8A5C - _0x1A53, _0xCCD6 - _0x1A53)
and _0x0B33(_0x8A5C + _0x340E, _0xCCD6 + _0x340E) and _0x0B33(_0x8A5C - _0x340E, _0xCCD6 - _0x340E)
end
local _0x59FB = Vector3.new(-_0x7F59.Z, 0, _0x7F59.X).Unit * _0x90B0
local _0x92DF = Vector3.new(0, _0x90B0, 0)
return _0x0B33(_0x8A5C + _0x59FB, _0xCCD6 + _0x59FB)
and _0x0B33(_0x8A5C - _0x59FB, _0xCCD6 - _0x59FB)
and _0x0B33(_0x8A5C + _0x92DF, _0xCCD6 + _0x92DF)
and _0x0B33(_0x8A5C - _0x92DF, _0xCCD6 - _0x92DF)
end
local function _0x1636(_0x281A)
if #_0x281A <= 2 then return _0x281A end
local _0x0AF9 = { _0x281A[1] }
local _0xF83B = 1
local _0x1308 = #_0x281A
while _0xF83B < _0x1308 do
local _0xA354 = _0x1308
while _0xA354 > _0xF83B + 1 do
local _0x8A5C, _0xCCD6 = _0x0AF9[#_0x0AF9], _0x281A[_0xA354]
local _0xD81F = (_0xF83B == 1) and _0x8F4D or 0
local _0x7C18 = (_0xA354 == _0x1308) and _0x8F4D or 0
if _0x382D(_0x8A5C, _0xCCD6, _0xD81F, _0x7C18) then break end
_0xA354 = _0xA354 - 1
end
_0x0AF9[#_0x0AF9 + 1] = _0x281A[_0xA354]
_0xF83B = _0xA354
end
return _0x0AF9
end
local function _0x35A4(_0x281A)
if #_0x281A <= 2 then return _0x281A end
local _0xFB94 = 8
local _0xA9AB = 12
local _0x0AF9 = { _0x281A[1] }
for _0xF83B = 2, #_0x281A - 1 do
local _0x0CE5 = _0x281A[_0xF83B]
local _0x9A8A = Vector3.zero
for _0xEE2A, _0xF64C in ipairs(_0x9884) do
local _0x4895 = _0x490E(_0x0CE5, _0x0CE5 + _0xF64C * _0xFB94, _0xC4A4)
if _0x4895 then
local _0xBB1C = (_0x4895.Position - _0x0CE5).Magnitude
if _0xBB1C < _0xFB94 then
_0x9A8A = _0x9A8A - _0xF64C * (_0xFB94 - _0xBB1C)
end
end
end
do
local _0xA687 = _0x490E(_0x0CE5, _0x0CE5 + Vector3.new(0, _0xFB94, 0), _0xC4A4)
if _0xA687 then
local _0xBB1C = (_0xA687.Position - _0x0CE5).Magnitude
if _0xBB1C < 4 then _0x9A8A = _0x9A8A + Vector3.new(0, -(4 - _0xBB1C), 0) end
end
end
if _0x9A8A.Magnitude > 0.1 then
if _0x9A8A.Magnitude > _0xA9AB then _0x9A8A = _0x9A8A.Unit * _0xA9AB end
local _0x694C = _0x0CE5 + _0x9A8A
if _0x2D96(_0x0AF9[#_0x0AF9], _0x694C) then
_0x0AF9[#_0x0AF9 + 1] = _0x694C
else
_0x0AF9[#_0x0AF9 + 1] = _0x0CE5
end
else
_0x0AF9[#_0x0AF9 + 1] = _0x0CE5
end
end
_0x0AF9[#_0x0AF9 + 1] = _0x281A[#_0x281A]
return _0x0AF9
end
local _0x09B7
do
local _0x6011, _0x7D9A = math.floor, math.sqrt
local _0x501F, _0x2D13 = math.min, math.max
local function _0x5D93(_0x1308) return _0x1308 < 0 and -_0x1308 or _0x1308 end
local _0x4186 = OverlapParams.new()
_0x4186.FilterType = Enum.RaycastFilterType.Exclude
_0x4186.RespectCanCollide = true
local _0x08DC = RaycastParams.new()
_0x08DC.FilterType = Enum.RaycastFilterType.Exclude
_0x08DC.RespectCanCollide = true
_0x08DC.IgnoreWater = true
local _0x79C7
local _0xCD9D, _0xD9DD, _0x616A = 0, 0, 0
local _0x8D48, _0x2768 = 4, 2.5
local _0xCB65 = {}
local _0x8132 = 5
local function _0x80D7(_0x494E, _0xB5EF, _0x995A, _0x9B4E)
local _0x4BF4 = _0x494E * 0.5
return Vector3.new(_0x79C7.X + _0xB5EF * _0x494E + _0x4BF4, _0x79C7.Y + _0x995A * _0x494E + _0x4BF4, _0x79C7.Z + _0x9B4E * _0x494E + _0x4BF4)
end
local function _0x1869(_0xB5EF, _0x995A, _0x9B4E) return _0xB5EF + _0x995A * 1024 + _0x9B4E * 1048576 end
local function _0x098B(_0xB5EF, _0x995A, _0x9B4E)
if _0xB5EF < 0 or _0x995A < 0 or _0x9B4E < 0 or _0xB5EF >= _0xCD9D or _0x995A >= _0xD9DD or _0x9B4E >= _0x616A then return true end
local _0x498A = _0x1869(_0xB5EF, _0x995A, _0x9B4E)
local _0x9A9D = _0xCB65[_0x498A]
if _0x9A9D ~= nil then return _0x9A9D end
local _0x4BF4 = _0x8D48 * 0.5
local _0x56A9 = _0x79C7.X + _0xB5EF * _0x8D48 + _0x4BF4
local _0xD392 = _0x79C7.Y + _0x995A * _0x8D48 + _0x4BF4
local _0x9A69 = _0x79C7.Z + _0x9B4E * _0x8D48 + _0x4BF4
local _0xD47E = _0x8D48 + _0x2768
local _0x5B56 = _0x8132 > _0x8D48 and _0x8132 or _0x8D48
local _0x902D = _0xD392 - _0x4BF4 + _0x5B56 * 0.5
local _0x06E9 = workspace:GetPartBoundsInBox(CFrame.new(_0x56A9, _0x902D, _0x9A69), Vector3.new(_0xD47E, _0x5B56, _0xD47E), _0x4186)
local _0x5558 = #_0x06E9 > 0
_0xCB65[_0x498A] = _0x5558
return _0x5558
end
local function _0x8D87(from, _0x36DF, _0xBFA1, _0xA8D3, sample)
local _0x0412 = _0x36DF - from
local _0x3335 = _0x0412.Magnitude
if _0x3335 < 0.05 then return true end
if workspace:Raycast(from, _0x0412, _0x08DC) then return false end
local _0x0B51 = _0xBFA1 > 1 and _0xBFA1 or 1
if workspace:Blockcast(CFrame.new(from), Vector3.new(_0x0B51 * 2, _0xA8D3, _0x0B51 * 2), _0x0412, _0x08DC) ~= nil then return false end
local _0x1308 = _0x6011(_0x3335)
if sample ~= false and _0x1308 >= 2 then
local _0x6CEC = _0x0412 / _0x1308
local _0xFF79 = Vector3.new(_0x0B51 * 2, 3, _0x0B51 * 2)
for _0xF83B = 1, _0x1308 - 1 do
local _0x6959 = from + _0x6CEC * _0xF83B
if #workspace:GetPartBoundsInBox(CFrame.new(_0x6959), _0xFF79, _0x4186) > 0 then return false end
end
end
return true
end
local _0xA727 = {}
do
for _0xA8C1 = -1, 1 do
for _0x3BC6 = -1, 1 do
for _0xEC49 = -1, 1 do
if _0xA8C1 ~= 0 or _0x3BC6 ~= 0 or _0xEC49 ~= 0 then
local _0x229B = (_0xA8C1 ~= 0 and 1 or 0) + (_0x3BC6 ~= 0 and 1 or 0) + (_0xEC49 ~= 0 and 1 or 0)
local _0xA084 = _0xA8C1 + _0x3BC6 * 1024 + _0xEC49 * 1048576
_0xA727[#_0xA727 + 1] = { _0xA8C1, _0x3BC6, _0xEC49, _0x7D9A(_0xA8C1 * _0xA8C1 + _0x3BC6 * _0x3BC6 + _0xEC49 * _0xEC49), _0x229B, _0xA084 }
end
end
end
end
end
local function _0xBA75(_0x56A9, _0xD392, _0x9A69, _0x69A5)
if _0x69A5[5] < 2 then return true end
if _0x69A5[1] ~= 0 and _0x098B(_0x56A9 + _0x69A5[1], _0xD392, _0x9A69) then return false end
if _0x69A5[2] ~= 0 and _0x098B(_0x56A9, _0xD392 + _0x69A5[2], _0x9A69) then return false end
if _0x69A5[3] ~= 0 and _0x098B(_0x56A9, _0xD392, _0x9A69 + _0x69A5[3]) then return false end
return true
end
local function _0x1DCA(goalPos, _0xB5EF, _0x995A, _0x9B4E)
if not _0x098B(_0xB5EF, _0x995A, _0x9B4E) then return _0xB5EF, _0x995A, _0x9B4E end
for _0x0B51 = 1, 16 do
for _0xA8C1 = -_0x0B51, _0x0B51 do
for _0x3BC6 = -_0x0B51, _0x0B51 do
for _0xEC49 = -_0x0B51, _0x0B51 do
if _0x2D13(_0x5D93(_0xA8C1), _0x5D93(_0x3BC6), _0x5D93(_0xEC49)) == _0x0B51 then
local _0x862B, _0xDADD, _0x229B = _0xB5EF + _0xA8C1, _0x995A + _0x3BC6, _0x9B4E + _0xEC49
if not _0x098B(_0x862B, _0xDADD, _0x229B) and (_0x80D7(_0x8D48, _0x862B, _0xDADD, _0x229B) - goalPos).Magnitude <= 8 then
return _0x862B, _0xDADD, _0x229B
end
end
end
end
end
end
return _0xB5EF, _0x995A, _0x9B4E
end
local function _0x2EDA(_0xB696, _0xB5EF, _0x995A, _0x9B4E)
if not _0x098B(_0xB5EF, _0x995A, _0x9B4E) then return _0xB5EF, _0x995A, _0x9B4E end
for _0x0B51 = 1, 16 do
for _0xA8C1 = -_0x0B51, _0x0B51 do
for _0x3BC6 = -_0x0B51, _0x0B51 do
for _0xEC49 = -_0x0B51, _0x0B51 do
if _0x2D13(_0x5D93(_0xA8C1), _0x5D93(_0x3BC6), _0x5D93(_0xEC49)) == _0x0B51 then
local _0x862B, _0xDADD, _0x229B = _0xB5EF + _0xA8C1, _0x995A + _0x3BC6, _0x9B4E + _0xEC49
if not _0x098B(_0x862B, _0xDADD, _0x229B) and not workspace:Raycast(_0xB696, _0x80D7(_0x8D48, _0x862B, _0xDADD, _0x229B) - _0xB696, _0x08DC) then
return _0x862B, _0xDADD, _0x229B
end
end
end
end
end
end
return _0xB5EF, _0x995A, _0x9B4E
end
local function _0x8F00(_0x4BF4, _0xF333, _0x46CA)
local _0xF83B = #_0x4BF4 + 1
_0x4BF4[_0xF83B] = { _0xF333, _0x46CA }
while _0xF83B > 1 do
local _0x0CE5 = _0x6011(_0xF83B * 0.5)
if _0x4BF4[_0x0CE5][1] <= _0x4BF4[_0xF83B][1] then break end
_0x4BF4[_0x0CE5], _0x4BF4[_0xF83B] = _0x4BF4[_0xF83B], _0x4BF4[_0x0CE5]
_0xF83B = _0x0CE5
end
end
local function _0xDA6F(_0x4BF4)
local _0x1308 = #_0x4BF4
if _0x1308 == 0 then return nil end
local _0xACB3 = _0x4BF4[1]
_0x4BF4[1] = _0x4BF4[_0x1308]
_0x4BF4[_0x1308] = nil
_0x1308 -= 1
local _0xF83B = 1
while true do
local _0x1FCA, _0x0B51, _0x1244 = _0xF83B + _0xF83B, _0xF83B + _0xF83B + 1, _0xF83B
if _0x1FCA <= _0x1308 and _0x4BF4[_0x1FCA][1] < _0x4BF4[_0x1244][1] then _0x1244 = _0x1FCA end
if _0x0B51 <= _0x1308 and _0x4BF4[_0x0B51][1] < _0x4BF4[_0x1244][1] then _0x1244 = _0x0B51 end
if _0x1244 == _0xF83B then break end
_0x4BF4[_0xF83B], _0x4BF4[_0x1244] = _0x4BF4[_0x1244], _0x4BF4[_0xF83B]
_0xF83B = _0x1244
end
return _0xACB3[2]
end
local _0xD716 = 2
local function _0x1B03(_0x494E, _0x2CC8, _0xA41A, _0xF0BF, goalPos)
local _0x380F, _0x27AA, _0xEC4E = _0x2EDA(_0xF0BF, _0x2CC8.x, _0x2CC8.y, _0x2CC8.z)
local _0xAAC3, _0xA92D, _0x2374 = _0x1DCA(goalPos, _0xA41A.x, _0xA41A.y, _0xA41A.z)
local _0x5811 = _0x1869(_0xAAC3, _0xA92D, _0x2374)
local _0x7B25 = _0x1869(_0x380F, _0x27AA, _0xEC4E)
local _0x6F84 = { [_0x7B25] = { _0xB5EF = _0x380F, _0x995A = _0x27AA, _0x9B4E = _0xEC4E, _0x59B0 = 0, _0xCF75 = nil } }
local _0xA703 = {}
local _0x059F = {}
_0x8F00(_0x059F, 0, _0x7B25)
local function _0x6C61(_0xB5EF, _0x995A, _0x9B4E)
local _0x1B20, _0x8B49, _0x5122 = _0xB5EF - _0xAAC3, _0x995A - _0xA92D, _0x9B4E - _0x2374
return _0x7D9A(_0x1B20 * _0x1B20 + _0x8B49 * _0x8B49 + _0x5122 * _0x5122)
end
local _0xBE2A = 0
while #_0x059F > 0 do
local _0xC499 = _0xDA6F(_0x059F)
if _0xA703[_0xC499] then continue end
_0xA703[_0xC499] = true
_0xBE2A += 1
if _0xBE2A > 300000 then break end
local _0x277B = _0x6F84[_0xC499]
if _0xC499 == _0x5811 then
local _0xAA8C = {}
local _0x1308 = _0x277B
while _0x1308 do
_0xAA8C[#_0xAA8C + 1] = _0x80D7(_0x494E, _0x1308.x, _0x1308.y, _0x1308.z)
_0x1308 = _0x1308.parent and _0x6F84[_0x1308.parent]
end
local _0xCF06 = {}
for _0xF83B = #_0xAA8C, 1, -1 do _0xCF06[#_0xCF06 + 1] = _0xAA8C[_0xF83B] end
return _0xCF06
end
local _0x56A9, _0xD392, _0x9A69 = _0x277B.x, _0x277B.y, _0x277B.z
local _0x7877 = _0x277B.g
for _0xEE2A, _0x69A5 in _0xA727 do
local _0x5F52 = _0xC499 + _0x69A5[6]
if _0xA703[_0x5F52] then continue end
local _0x862B, _0xDADD, _0x229B = _0x56A9 + _0x69A5[1], _0xD392 + _0x69A5[2], _0x9A69 + _0x69A5[3]
if _0x098B(_0x862B, _0xDADD, _0x229B) then continue end
if not _0xBA75(_0x56A9, _0xD392, _0x9A69, _0x69A5) then continue end
local _0xC79E = _0x7877 + _0x69A5[4]
local _0xACC2 = _0x6F84[_0x5F52]
if not _0xACC2 or _0xC79E < _0xACC2.g then
if _0xACC2 then
_0xACC2.g, _0xACC2.parent, _0xACC2.x, _0xACC2.y, _0xACC2.z = _0xC79E, _0xC499, _0x862B, _0xDADD, _0x229B
else
_0x6F84[_0x5F52] = { _0xB5EF = _0x862B, _0x995A = _0xDADD, _0x9B4E = _0x229B, _0x59B0 = _0xC79E, _0xCF75 = _0xC499 }
end
_0x8F00(_0x059F, _0xC79E + _0xD716 * _0x6C61(_0x862B, _0xDADD, _0x229B), _0x5F52)
end
end
end
return nil
end
local function _0x6039(_0xAA8C, _0xBFA1, _0xA8D3)
if not _0xAA8C or #_0xAA8C < 3 then return _0xAA8C end
local _0x0AF9 = { _0xAA8C[1] }
local _0xAA2F = 1
local _0xF83B = 2
while _0xF83B <= #_0xAA8C do
if not _0x8D87(_0xAA8C[_0xAA2F], _0xAA8C[_0xF83B + 1] or _0xAA8C[_0xF83B], _0xBFA1, _0xA8D3, false) then
_0x0AF9[#_0x0AF9 + 1] = _0xAA8C[_0xF83B]
_0xAA2F = _0xF83B
end
_0xF83B += 1
end
_0x0AF9[#_0x0AF9 + 1] = _0xAA8C[#_0xAA8C]
return _0x0AF9
end
_0x09B7 = function(fromPos, toPos)
local _0x5354 = _0x9350.Character
local _0x5D85 = _0x5354 and { _0x5354 } or {}
for _0xEE2A, cl in ipairs(_0xCF91) do _0x5D85[#_0x5D85 + 1] = cl end
_0x4186.FilterDescendantsInstances = _0x5D85
_0x08DC.FilterDescendantsInstances = _0x5D85
local _0x494E = tonumber(_G.MonsterPathCell) or 4
local _0xF9DD = tonumber(_G.MonsterPathRadius) or 2.5
local _0xA8D3 = tonumber(_G.MonsterPathHeight) or 5
local _0xC5B6 = tonumber(_G.MonsterPathPad) or 40
_0x8D48, _0x2768, _0x8132 = _0x494E, _0xF9DD, _0xA8D3
table.clear(_0xCB65)
local _0xACF4 = Vector3.new(_0x501F(fromPos.X, toPos.X), _0x501F(fromPos.Y, toPos.Y), _0x501F(fromPos.Z, toPos.Z)) - Vector3.new(_0xC5B6, _0xC5B6, _0xC5B6)
local _0x684A = Vector3.new(_0x2D13(fromPos.X, toPos.X), _0x2D13(fromPos.Y, toPos.Y), _0x2D13(fromPos.Z, toPos.Z)) + Vector3.new(_0xC5B6, _0xC5B6, _0xC5B6)
_0x79C7 = _0xACF4
local _0x0A45 = _0x684A - _0xACF4
_0xCD9D = _0x6011(_0x0A45.X / _0x494E) + 1
_0xD9DD = _0x6011(_0x0A45.Y / _0x494E) + 1
_0x616A = _0x6011(_0x0A45.Z / _0x494E) + 1
if _0xCD9D * _0xD9DD * _0x616A > 200000 then return nil end
local _0x2CC8 = {
_0xB5EF = _0x6011((fromPos.X - _0x79C7.X) / _0x494E),
_0x995A = _0x6011((fromPos.Y - _0x79C7.Y) / _0x494E),
_0x9B4E = _0x6011((fromPos.Z - _0x79C7.Z) / _0x494E),
}
local _0xA41A = {
_0xB5EF = _0x6011((toPos.X - _0x79C7.X) / _0x494E),
_0x995A = _0x6011((toPos.Y - _0x79C7.Y) / _0x494E),
_0x9B4E = _0x6011((toPos.Z - _0x79C7.Z) / _0x494E),
}
local _0xAA8C = _0x1B03(_0x494E, _0x2CC8, _0xA41A, fromPos, toPos)
if not _0xAA8C then return nil end
_0xAA8C = _0x6039(_0xAA8C, _0xF9DD, _0xA8D3)
if not _0xAA8C or #_0xAA8C == 0 then return nil end
local _0x4199 = {}
for _0xBAAF = 2, #_0xAA8C do _0x4199[#_0x4199 + 1] = _0xAA8C[_0xBAAF] end
if #_0x4199 == 0 or (_0x4199[#_0x4199] - toPos).Magnitude > 0.5 then
_0x4199[#_0x4199 + 1] = toPos
end
return _0x4199
end
end
_G.MonsterVoxelRoute = _0x09B7
local _0xCEBD = { minX = -458, maxX = -362, minZ = -40, maxZ = 185 }
local _0xF841, _0xD173 = 205, -95
local _0x9F76, _0xAEDE = -525, -295
local function _0x2436(_0xB5EF, _0x9B4E)
return _0xB5EF >= _0xCEBD.minX and _0xB5EF <= _0xCEBD.maxX
and _0x9B4E >= _0xCEBD.minZ and _0x9B4E <= _0xCEBD.maxZ
end
local function _0x1122(_0x8A5C, _0xCCD6)
if _0x2436(_0x8A5C.X, _0x8A5C.Z) or _0x2436(_0xCCD6.X, _0xCCD6.Z) then return true end
for _0xF83B = 1, 10 do
local _0xFDFA = _0xF83B / 11
if _0x2436(_0x8A5C.X + (_0xCCD6.X - _0x8A5C.X) * _0xFDFA, _0x8A5C.Z + (_0xCCD6.Z - _0x8A5C.Z) * _0xFDFA) then return true end
end
return false
end
local function _0x8216(fromPos, toPos, _0x995A)
local _0xE0F0 = {
{ Vector3.new(fromPos.X, _0x995A, _0xF841), Vector3.new(toPos.X, _0x995A, _0xF841) },
{ Vector3.new(fromPos.X, _0x995A, _0xD173), Vector3.new(toPos.X, _0x995A, _0xD173) },
{ Vector3.new(_0x9F76, _0x995A, fromPos.Z), Vector3.new(_0x9F76, _0x995A, toPos.Z) },
{ Vector3.new(_0xAEDE, _0x995A, fromPos.Z), Vector3.new(_0xAEDE, _0x995A, toPos.Z) },
}
local _0x6B32, _0xDE1E = nil, math.huge
for _0xEE2A, pair in ipairs(_0xE0F0) do
local _0xA334, _0xB7B2 = pair[1], pair[2]
if _0x382D(fromPos, _0xA334) and _0x382D(_0xA334, _0xB7B2) and _0x382D(_0xB7B2, toPos) then
local _0x323D = (fromPos - _0xA334).Magnitude + (_0xA334 - _0xB7B2).Magnitude + (_0xB7B2 - toPos).Magnitude
if _0x323D < _0xDE1E then _0xDE1E = _0x323D; _0x6B32 = { _0xA334, _0xB7B2 } end
end
end
return _0x6B32
end
_G.MonsterSegmentCrossesCenter = _0x1122
_G.MonsterFindCenterDetour = _0x8216
local function _0x9237() return tonumber(_G.MonsterRowBoxX) or 26 end
local function _0xA99F() return tonumber(_G.MonsterRowBoxZ) or 30 end
local function _0x11DA() return tonumber(_G.MonsterRowLane) or 30 end
local function _0x22E9(_0x0CE5)
local _0xA958, _0x9D67 = nil, math.huge
for _0xF83B = 1, 8 do
local _0xCCD6 = _0x6C2E[_0xF83B]
local _0x7F59 = (_0x0CE5.X - _0xCCD6.X) ^ 2 + (_0x0CE5.Z - _0xCCD6.Z) ^ 2
if _0x7F59 < _0x9D67 then _0x9D67 = _0x7F59; _0xA958 = _0xF83B end
end
if _0x9D67 > 70 * 70 then return nil end
return _0xA958
end
local function _0xD958(_0x8A5C, _0xCCD6, ignA, ignB)
local _0xCC97, _0x05D6 = _0x9237(), _0xA99F()
for _0xF83B = 0, 24 do
local _0xFDFA = _0xF83B / 24
local _0x3794 = _0x8A5C.X + (_0xCCD6.X - _0x8A5C.X) * _0xFDFA
local _0x279C = _0x8A5C.Z + (_0xCCD6.Z - _0x8A5C.Z) * _0xFDFA
for _0x498A = 1, 8 do
if _0x498A ~= ignA and _0x498A ~= ignB then
local _0xEEB0 = _0x6C2E[_0x498A]
if math.abs(_0x3794 - _0xEEB0.X) <= _0xCC97 and math.abs(_0x279C - _0xEEB0.Z) <= _0x05D6 then
return true
end
end
end
end
return false
end
local function _0x4A9D(fromPos, toPos, _0x995A)
local _0xF77D, _0xF584 = _0x22E9(fromPos), _0x22E9(toPos)
if not _0xD958(fromPos, toPos, _0xF77D, _0xF584) then return nil end
local _0x6B9D = _0x6C2E[_0xF584 or 1].X
local _0x69A5 = _0x11DA()
local _0x5A82 = {}
local _0x6290 = (_0x6B9D < _0x09D7) and (_0x6B9D - _0x69A5) or (_0x6B9D + _0x69A5)
_0x5A82[#_0x5A82 + 1] = _0x6290
local _0xB8BE = (_0x6B9D < _0x09D7) and (_0x6B9D + _0x69A5) or (_0x6B9D - _0x69A5)
if not _0x2436(_0xB8BE, (fromPos.Z + toPos.Z) * 0.5) then
_0x5A82[#_0x5A82 + 1] = _0xB8BE
end
local _0x6B32, _0xDE1E = nil, math.huge
for _0xEE2A, laneX in ipairs(_0x5A82) do
local _0xA334 = Vector3.new(laneX, _0x995A, fromPos.Z)
local _0xB7B2 = Vector3.new(laneX, _0x995A, toPos.Z)
if _0x382D(fromPos, _0xA334) and _0x382D(_0xA334, _0xB7B2) and _0x382D(_0xB7B2, toPos)
and not _0xD958(_0xA334, _0xB7B2, _0xF77D, _0xF584) then
local _0x323D = (fromPos - _0xA334).Magnitude + (_0xA334 - _0xB7B2).Magnitude + (_0xB7B2 - toPos).Magnitude
if _0x323D < _0xDE1E then _0xDE1E = _0x323D; _0x6B32 = { _0xA334, _0xB7B2 } end
end
end
return _0x6B32
end
_G.MonsterFindRowDetour = _0x4A9D
local function _0x1558(_0x8A5C, _0xCCD6)
local _0xF97F, _0x5AFA = nil, nil
for _0xF83B = 0, 40 do
local _0xFDFA = _0xF83B / 40
local _0xB5EF = _0x8A5C.X + (_0xCCD6.X - _0x8A5C.X) * _0xFDFA
local _0x9B4E = _0x8A5C.Z + (_0xCCD6.Z - _0x8A5C.Z) * _0xFDFA
if _0x2436(_0xB5EF, _0x9B4E) then
if not _0xF97F then _0xF97F = _0xFDFA end
_0x5AFA = _0xFDFA
end
end
return _0xF97F, _0x5AFA
end
local function _0x2FD1(_0x8A5C, _0xCCD6)
local _0xAB4E = RaycastParams.new()
_0xAB4E.FilterType = Enum.RaycastFilterType.Exclude
_0xAB4E.IgnoreWater = true
local _0x6642 = {}
for _0xEE2A, _0x0444 in ipairs(_0x422E:GetPlayers()) do
if _0x0444.Character then _0x6642[#_0x6642 + 1] = _0x0444.Character end
end
for _0xEE2A, cl in ipairs(_0xCF91) do _0x6642[#_0x6642 + 1] = cl end
_0xAB4E.FilterDescendantsInstances = _0x6642
local _0xF97F, _0x5AFA = nil, nil
local _0x1308, _0x08BC = 28, 0.1
for _0xF83B = 0, _0x1308 - 1 do
local _0x67DB, _0x7A54 = _0xF83B / _0x1308, (_0xF83B + 1) / _0x1308
if _0x7A54 > _0x08BC and _0x67DB < (1 - _0x08BC) then
local _0xFCB6, _0xA31F = _0x8A5C:Lerp(_0xCCD6, _0x67DB), _0x8A5C:Lerp(_0xCCD6, _0x7A54)
local _0x7F59 = _0xA31F - _0xFCB6
if _0x7F59.Magnitude > 0.05 then
local _0x857D = workspace:Raycast(_0xFCB6, _0x7F59, _0xAB4E)
if _0x857D and _0x56F1(_0x857D.Instance) then
if not _0xF97F then _0xF97F = math.max(_0x67DB, _0x08BC) end
_0x5AFA = math.min(_0x7A54, 1 - _0x08BC)
end
end
end
end
return _0xF97F, _0x5AFA
end
local function _0xCE9E(fromPos, toPos, tBlock0, tBlock1)
local _0x39BC = tonumber(_G.MonsterCenterFly) or 10
local _0xC5B6 = tonumber(_G.MonsterHopPad) or 0.12
local _0xF97F = math.clamp(tBlock0 or 0.35, 0.08, 0.85)
local _0x5AFA = math.clamp(tBlock1 or 0.65, _0xF97F + 0.04, 0.92)
local _0xA260 = math.max(0.04, _0xF97F - _0xC5B6)
local _0x2B0C, _0x37F6, _0x8347 = _0xF97F, _0x5AFA, math.min(0.94, _0x5AFA + _0xC5B6)
local function _0xDBF0(_0xFDFA, yAdd)
local _0x0CE5 = fromPos:Lerp(toPos, _0xFDFA)
local _0xA92D = fromPos.Y + (toPos.Y - fromPos.Y) * _0xFDFA
return Vector3.new(_0x0CE5.X, _0xA92D + (yAdd or 0), _0x0CE5.Z)
end
local _0x4199 = { fromPos }
local function _0x15A6(_0x0CE5)
if (_0x4199[#_0x4199] - _0x0CE5).Magnitude > 0.6 then _0x4199[#_0x4199 + 1] = _0x0CE5 end
end
_0x15A6(_0xDBF0(_0xA260, 0))
_0x15A6(_0xDBF0((_0xA260 + _0x2B0C) * 0.5, _0x39BC * 0.5))
_0x15A6(_0xDBF0(_0x2B0C, _0x39BC))
_0x15A6(_0xDBF0((_0x2B0C + _0x37F6) * 0.5, _0x39BC))
_0x15A6(_0xDBF0(_0x37F6, _0x39BC))
_0x15A6(_0xDBF0((_0x37F6 + _0x8347) * 0.5, _0x39BC * 0.5))
_0x15A6(_0xDBF0(_0x8347, 0))
_0x15A6(toPos)
return _0x4199
end
function _0x6A5E(fromPos, toPos, facingDir, maxLift, preferCrest)if _G.MonsterStraightTP ~= false then
if typeof(toPos) =="Vector3"then
return { toPos }
end
end
local _0xEE2A = maxLift
if _0x382D(fromPos, toPos) then return { toPos } end
if _0x1122(fromPos, toPos) then
local _0x8CA3, _0x5F15 = _0x1558(fromPos, toPos)
local _0x52AB, _0xE5C1 = _0x2FD1(fromPos, toPos)
if _0x8CA3 and _0x52AB and _0xE5C1 and _0xE5C1 >= _0x8CA3 and _0x52AB <= (_0x5F15 or 1) then
local _0xF97F = math.max(_0x52AB, _0x8CA3)
local _0x5AFA = math.min(_0xE5C1, _0x5F15 or _0xE5C1)
if (_0x5AFA - _0xF97F) > 0.02 then
return _0xCE9E(fromPos, toPos, _0xF97F, _0x5AFA)
end
end
end
local _0xD4A7 = nil
local _0x5E4D = _0x4A9D(fromPos, toPos, fromPos.Y)
if _0x5E4D and #_0x5E4D > 0 then
fromPos = _0x5E4D[#_0x5E4D]
end
local function _0xFF44(_0x4199)
if (not _0xD4A7 or #_0xD4A7 == 0)
and (not _0x5E4D or #_0x5E4D == 0) then return _0x4199 end
local _0x32F8 = {}
if _0xD4A7 then for _0xEE2A, _0x0CE5 in ipairs(_0xD4A7) do _0x32F8[#_0x32F8 + 1] = _0x0CE5 end end
if _0x5E4D then for _0xEE2A, _0x0CE5 in ipairs(_0x5E4D) do _0x32F8[#_0x32F8 + 1] = _0x0CE5 end end
for _0xEE2A, _0x0CE5 in ipairs(_0x4199) do _0x32F8[#_0x32F8 + 1] = _0x0CE5 end
return _0x32F8
end
if _0x382D(fromPos, toPos) then return _0xFF44({ toPos }) end
if preferCrest then
local _0x9042 = math.max(fromPos.Y, toPos.Y, 20) + 8
local _0x92DF = Vector3.new(fromPos.X, _0x9042, fromPos.Z)
local _0x4197 = Vector3.new(toPos.X, _0x9042, toPos.Z)
local _0xDAF6 = { fromPos, _0x92DF, _0x4197, toPos }
local _0xC3B6 = true
for _0xF83B = 1, #_0xDAF6 - 1 do
local _0x8A5C, _0xCCD6 = _0xDAF6[_0xF83B], _0xDAF6[_0xF83B + 1]
if (_0x8A5C - _0xCCD6).Magnitude > 0.5 then
local _0xD81F = (_0xF83B == 1) and _0x8F4D or 0
local _0x7C18 = (_0xF83B == #_0xDAF6 - 1) and _0x8F4D or 0
if not _0x382D(_0x8A5C, _0xCCD6, _0xD81F, _0x7C18) then _0xC3B6 = false; break end
end
end
if _0xC3B6 then return _0xFF44(_0xDAF6) end
end
do
local _0x4996 = _0x09B7(fromPos, toPos)
if _0x4996 and #_0x4996 > 0 then return _0xFF44(_0x4996) end
end
local _0x2F01 = facingDir and (toPos - facingDir * 14) or toPos
local _0x6B32, _0xDE1E = nil, math.huge
local function _0xBB0F(_0x281A)
if not _0x281A or #_0x281A < 2 then return end
local _0x1308 = #_0x281A
for _0xF83B = 1, _0x1308 - 1 do
local _0x8A5C, _0xCCD6 = _0x281A[_0xF83B], _0x281A[_0xF83B + 1]
if (_0x8A5C - _0xCCD6).Magnitude > 0.5 then
local _0xD81F = (_0xF83B == 1) and _0x8F4D or 0
local _0x7C18 = (_0xF83B == _0x1308 - 1) and _0x8F4D or 0
if not _0x382D(_0x8A5C, _0xCCD6, _0xD81F, _0x7C18) then return end
end
end
local _0xFEBF = _0x1636(_0x281A)
local _0x4033 = _0xAE1A(_0xFEBF)
if _0x4033 < _0xDE1E then _0x6B32, _0xDE1E = _0xFEBF, _0x4033 end
end
do
local _0xA2A3 = Vector3.new(_0x2F01.X - fromPos.X, 0, _0x2F01.Z - fromPos.Z)
if _0xA2A3.Magnitude > 0.1 then
_0xA2A3 = _0xA2A3.Unit
local _0x59FB = Vector3.new(-_0xA2A3.Z, 0, _0xA2A3.X)
local _0x1A1E = (fromPos + _0x2F01) * 0.5
for _0xEE2A, _0x69A5 in ipairs({ 14, -14, 24, -24, 38, -38, 56, -56, 76, -76 }) do
_0xBB0F({ fromPos, _0x1A1E + _0x59FB * _0x69A5, _0x2F01 })
_0xBB0F({ fromPos, fromPos + _0x59FB * _0x69A5, _0x2F01 + _0x59FB * _0x69A5, _0x2F01 })
end
end
end
local _0x347F
if not _0x6B32 then
local _0x9578 = Vector3.new(_0x2F01.X, fromPos.Y, _0x2F01.Z)
local _0xAA8C = _0xDC41:CreatePath({
AgentRadius = 16, AgentHeight = 5, AgentCanJump = true, AgentJumpHeight = 10, AgentMaxSlope = 89,
})
local _0x69B2 = 5
local _0xD47F = { fromPos }
local _0xC3B6 = pcall(function()
_0xAA8C:ComputeAsync(Vector3.new(fromPos.X, fromPos.Y, fromPos.Z), _0x9578)
end)
if _0xC3B6 and _0xAA8C.Status == Enum.PathStatus.Success then
local _0x6444 = fromPos
for _0xEE2A, wp in ipairs(_0xAA8C:GetWaypoints()) do
if (wp.Position - _0x6444).Magnitude >= 8 then
_0xD47F[#_0xD47F + 1] = wp.Position + Vector3.new(0, _0x69B2, 0)
_0x6444 = wp.Position
end
end
end
_0xD47F[#_0xD47F + 1] = _0x2F01 + Vector3.new(0, _0x69B2, 0)
_0xD47F = _0x35A4(_0xD47F)
_0x347F = _0xD47F
_0xBB0F(_0xD47F)
end
local _0x4199 = _0x6B32
if not _0x4199 and _0x2D96(fromPos, toPos) then _0x4199 = { toPos } end
if not _0x4199 and _0x347F then _0x4199 = _0x1636(_0x347F) end
if not _0x4199 then _0x4199 = { toPos } end
if (_0x4199[#_0x4199] - toPos).Magnitude > 0.5 then
_0x4199[#_0x4199 + 1] = toPos
end
return _0xFF44(_0x4199)
end
end
local function _0x7DE4(_0x4130)
local _0x5354 = _0x9350.Character
if not _0x5354 or _0x5354:FindFirstChild(_0x4130) then return _0x5354 ~= nil end
local _0x4406 = _0x9350:FindFirstChild("Backpack")
if not _0x4406 then return false end
local _0xEAFE = _0x4406:FindFirstChild(_0x4130)
if _0xEAFE and _0xEAFE:IsA("Tool") then _0xEAFE.Parent = _0x5354; return true end
return false
end
local function _0x93A1()
local _0x5354, _0x4406 = _0x9350.Character, _0x9350.Backpack
if not _0x5354 or not _0x4406 then return end
for _0xEE2A, _0xFDFA in pairs(_0x5354:GetChildren()) do
if _0xFDFA:IsA("Tool") then _0xFDFA.Parent = _0x4406 end
end
endlocal _0x71F0 = {"UseItem","Tools/UseItem","Item/Use"}
local _0x6ADE = {"QuantumCloner/OnTeleport","QuantumCloner/TeleportToClone","QuantumCloner/Teleport","QuantumCloner/Activate",
}
local function _0xC248()
local _0x0F2C, _0x7F41 = nil, {}
for _0xEE2A, _0x1308 in ipairs(_0x71F0) do
local _0x0B51 = _0xBA30("RemoteEvent", _0x1308)
if _0x0B51 then _0x0F2C = _0x0B51 break end
end
for _0xEE2A, _0x1308 in ipairs(_0x6ADE) do
local _0x0B51 = _0xBA30("RemoteEvent", _0x1308)
if _0x0B51 and _0x0B51 ~= _0x0F2C then _0x7F41[#_0x7F41 + 1] = _0x0B51 end
end
return _0x0F2C, _0x7F41
end
local function _0x570A()
local _0x0AF9, _0x1DDC = {}, {}
if type(getgc) ~="function"then return _0x0AF9 end
local _0x7E5F = debug or {}
local _0x9F32 = _0x7E5F.getupvalues
if not _0x9F32 then return _0x0AF9 end
local function _0x15A6(_0x4210)
if typeof(_0x4210) =="Instance"and _0x4210:IsA("RemoteEvent") and not _0x1DDC[_0x4210] then
_0x1DDC[_0x4210] = true
_0x0AF9[#_0x0AF9 + 1] = _0x4210
end
end
local _0x6323 = getgc(true)
for _0xF83B = 1, #_0x6323 do
local _0xF333 = _0x6323[_0xF83B]
if type(_0xF333) =="function"and not (iscclosure and iscclosure(_0xF333)) then
local _0x505F
if _0x7E5F.info then
local _0xC3B6, _0x1244 = pcall(_0x7E5F.info, _0xF333,"s")
if _0xC3B6 and type(_0x1244) =="string"then _0x505F = _0x1244 end
end
if type(_0x505F) =="string"and (_0x505F:find("QuantumCloner") or _0x505F:find("Cloner")) then
local _0xC3B6, _0x9F94 = pcall(_0x9F32, _0xF333)
if _0xC3B6 and type(_0x9F94) =="table"then
for _0xEE2A, _0x0FD3 in pairs(_0x9F94) do
_0x15A6(_0x0FD3)
if type(_0x0FD3) =="table"then
local _0x1308 = 0
for _0xEE2A, _0x4210 in pairs(_0x0FD3) do
_0x15A6(_0x4210)
_0x1308 = _0x1308 + 1
if _0x1308 >= 120 then break end
end
end
end
end
end
end
if _0xF83B % 2000 == 0 then _0x307D.Heartbeat:Wait() end
end
return _0x0AF9
end
local function _0x91AE()
local _0x0F2C, _0x7F41 = _0xC248()
local _0x21BF = 0
if _0x0F2C then pcall(function() _0x0F2C:FireServer() end); _0x21BF += 1 end
if #_0x7F41 == 0 then _0x7F41 = _0x570A() end
for _0xEE2A, _0x0B51 in ipairs(_0x7F41) do
if _0x0B51 and _0x0B51.Parent then pcall(function() _0x0B51:FireServer() end); _0x21BF += 1 end
task.wait(0.05)
end
return _0x21BF
enddo
local _0x07E2 = {"UseItem","Tools/UseItem","Item/Use"}
local _0x0689 = {"QuantumCloner/OnTeleport","QuantumCloner/TeleportToClone","QuantumCloner/Teleport","QuantumCloner/Activate",
}
local function _0xF645()
local _0x0F2C, _0x7F41 = nil, {}
for _0xEE2A, _0x1308 in ipairs(_0x07E2) do
local _0x0B51 = _0xBA30("RemoteEvent", _0x1308)
if _0x0B51 then _0x0F2C = _0x0B51 break end
end
for _0xEE2A, _0x1308 in ipairs(_0x0689) do
local _0x0B51 = _0xBA30("RemoteEvent", _0x1308)
if _0x0B51 and _0x0B51 ~= _0x0F2C then _0x7F41[#_0x7F41 + 1] = _0x0B51 end
end
return _0x0F2C, _0x7F41
end
local function _0x059F()
local _0x0AF9, _0x1DDC = {}, {}
if type(getgc) ~="function"then return _0x0AF9 end
local _0x7E5F = debug or {}
local _0x9F32 = _0x7E5F.getupvalues
if not _0x9F32 then return _0x0AF9 end
local function _0x15A6(_0x4210)
if typeof(_0x4210) =="Instance"and _0x4210:IsA("RemoteEvent") and not _0x1DDC[_0x4210] then
_0x1DDC[_0x4210] = true
_0x0AF9[#_0x0AF9 + 1] = _0x4210
end
end
local _0x6323 = getgc(true)
for _0xF83B = 1, #_0x6323 do
local _0xF333 = _0x6323[_0xF83B]
if type(_0xF333) =="function"and not (iscclosure and iscclosure(_0xF333)) then
local _0x505F
if _0x7E5F.info then
local _0xC3B6, _0x1244 = pcall(_0x7E5F.info, _0xF333,"s")
if _0xC3B6 and type(_0x1244) =="string"then _0x505F = _0x1244 end
end
if type(_0x505F) =="string"and (_0x505F:find("QuantumCloner") or _0x505F:find("Cloner")) then
local _0xC3B6, _0x9F94 = pcall(_0x9F32, _0xF333)
if _0xC3B6 and type(_0x9F94) =="table"then
for _0xEE2A, _0x0FD3 in pairs(_0x9F94) do
_0x15A6(_0x0FD3)
if type(_0x0FD3) =="table"then
local _0x1308 = 0
for _0xEE2A, _0x4210 in pairs(_0x0FD3) do
_0x15A6(_0x4210)
_0x1308 = _0x1308 + 1
if _0x1308 >= 120 then break end
end
end
end
end
end
end
if _0xF83B % 2000 == 0 then _0x307D.Heartbeat:Wait() end
end
return _0x0AF9
end
_G.MonsterCloneRemotes = _0xF645
_G.MonsterCloneHeap = _0x059F
_G.MonsterCloneFire = function()
local _0x0F2C, _0x7F41 = _0xF645()
local _0x21BF = 0
if _0x0F2C then pcall(function() _0x0F2C:FireServer() end); _0x21BF += 1 end
if #_0x7F41 == 0 then _0x7F41 = _0x059F() end
for _0xEE2A, _0x0B51 in ipairs(_0x7F41) do
if _0x0B51 and _0x0B51.Parent then pcall(function() _0x0B51:FireServer() end); _0x21BF += 1 end
task.wait(0.05)
end
return _0x21BF
end
end
local function _0xB57C()if tostring(_G.MonsterTPMode or"flash"):lower() ~="clone"then
return false
end
local _0x5354 = _0x9350.Character or _0x9350.CharacterAdded:Wait()
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x5354 or not _0xEBE0 then return false end
local _0x508E = (_0x9350:FindFirstChild("Backpack") and _0x9350.Backpack:FindFirstChild("Quantum Cloner"))
or _0x5354:FindFirstChild("Quantum Cloner")
if not _0x508E then return false end
if _0x508E.Parent ~= _0x5354 then
pcall(function() _0xEBE0:EquipTool(_0x508E) end)
task.wait(0.08)
end
if _0x508E.Parent ~= _0x5354 then return false end
local _0x7893
do
local _0x4BF4 = _0x5354:FindFirstChild("HumanoidRootPart")
_0x7893 = _0x4BF4 and _0x4BF4.Position
end
local _0x2FC6 = _0x5354
_G.isCloning = truepcall(function() _0x508E:Activate() end)
task.wait(0.06)local _0xA673 = _0x9350:FindFirstChild("PlayerGui")
for _0xEE2A, _0xAA8C in ipairs({
{"ToolsFrames","QuantumCloner","TeleportToClone"},
{"ToolsFrames","QuantumCloner","Teleport"},
{"ToolsFrames","QuantumCloner"},
}) do
local _0x4A73 = _0xA673
for _0xEE2A, _0x1308 in ipairs(_0xAA8C) do _0x4A73 = _0x4A73 and _0x4A73:FindFirstChild(_0x1308) end
if _0x4A73 and _0x4A73:IsA("GuiButton") then
pcall(function() _0x4A73.Visible = true end)
pcall(function() firesignal(_0x4A73.MouseButton1Click) end)
pcall(function() firesignal(_0x4A73.MouseButton1Up) end)
pcall(function() firesignal(_0x4A73.Activated) end)
break
end
endlocal _0x21BF = _G.MonsterCloneFire() > 0task.spawn(function()
task.wait(0.5)
if _G.MonsterTPStop then return end
if _0x9350.Character ~= _0x2FC6 then return end
local _0x4BF4 = _0x9350.Character and _0x9350.Character:FindFirstChild("HumanoidRootPart")
if not _0x4BF4 or not _0x7893 then return end
if (_0x4BF4.Position - _0x7893).Magnitude > 6 then return end
local _0xEE2A, _0x7F41 = _G.MonsterCloneRemotes()
if #_0x7F41 == 0 then _0x7F41 = _G.MonsterCloneHeap() end
for _0xEE2A, _0x0B51 in ipairs(_0x7F41) do
if _0x0B51 and _0x0B51.Parent then pcall(function() _0x0B51:FireServer() end) end
task.wait(0.04)
end
end)
task.delay(0.7, function() _G.isCloning = false end)
return _0x21BF
end
local _0x7689 = game:GetService("TweenService")
local function _0x6691(_0x082A, _0xEBE0, targetPos, lookDir)
if not _0x082A or not _0x082A.Parent then return end
local _0x891B = 14
local _0xE6F9 = (_G.TPTravelSpeed or 160)
local _0x02AE = lookDir ~= nil and lookDir.Magnitude > 0.001
local _0x96C9 = _0x082A.Anchored
_0x082A.AssemblyLinearVelocity = Vector3.zero
_0x082A.AssemblyAngularVelocity = Vector3.zero
pcall(function() _0x082A.Anchored = true end)
local _0x4127 = os.clock() + 12
while _0x082A and _0x082A.Parent and os.clock() < _0x4127 do
local _0xB696 = _0x082A.Position
local _0xC75C = targetPos - _0xB696
local _0x7F59 = _0xC75C.Magnitude
if _0x7F59 < 0.5 then break end
local _0x2140 = math.min(_0x891B, _0x7F59)
local _0x86DB = _0xB696 + _0xC75C.Unit * _0x2140
local _0x0FE8
if _0x02AE then
_0x0FE8 = CFrame.lookAt(_0x86DB, _0x86DB + lookDir)
else
_0x0FE8 = (_0x082A.CFrame - _0x082A.CFrame.Position) + _0x86DB
end
local _0x678A = math.clamp(_0x2140 / _0xE6F9, 0.02, 1)
local _0xB18F = _0x7689:Create(_0x082A, TweenInfo.new(_0x678A, Enum.EasingStyle.Linear), { CFrame = _0x0FE8 })
_0xB18F:Play()
_0xB18F.Completed:Wait()
end
pcall(function() _0x082A.Anchored = _0x96C9 end)
if _0x082A and _0x082A.Parent then _0x082A.AssemblyLinearVelocity = Vector3.zero end
end
local function _0x0698(_0x0E97)
if not _0x0E97 then return end
local _0x8934
local _0x581E = nil
_0x8934 = _0x307D.Stepped:Connect(function()
if not _0x0E97 or not _0x0E97.Parent then
if _0x8934 then _0x8934:Disconnect() end
return
end
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then
local _0x4544 = _0x2157.Position.Y
if not _0x581E then _0x581E = _0x4544 end
local _0x4C30 = _0x4544 - _0x581E
local _0x878C = (_0x2157.AssemblyLinearVelocity.Y > 1) or (_0x4C30 > 0.01 and _0x4C30 < 5)
if _0x878C then
_0x0E97.CanCollide = false
else
_0x0E97.CanCollide = (_0x4544 > _0x0E97.Position.Y + 0.1)
end
_0x581E = _0x4544
end
end)
end
if _G.MonsterApproachF2From1 == nil then _G.MonsterApproachF2From1 = true end
local function _0x80EC(_0x995A)
_0x995A = tonumber(_0x995A) or 0
if _0x995A > 18 then return 3 end
if _0x995A > 10 then return 2 end
return 1
end
local function _0xC954(slot, _0x995A)
local _0x1244 = tonumber(slot)
if _0x1244 then
if _0x1244 >= 19 then return 3 end
if _0x1244 >= 11 then return 2 end
if _0x1244 >= 1 then return 1 end
end
return _0x80EC(_0x995A)
end
local function _0xEB6E()
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return 1 end
return _0x80EC(_0x2157.Position.Y)
end
if _G.MonsterStealthTP == nil then _G.MonsterStealthTP = true end
if _G.MonsterTPMode == nil then _G.MonsterTPMode ="flash"endtask.spawn(function()
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
while not _0x9350 do task.wait() _0x9350 = _0x422E.LocalPlayer end
local function _0xBE26(_0x5354)
if not _0x5354 then return end
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
local _0x2157 = _0x5354:FindFirstChild("HumanoidRootPart")
if not _0xEBE0 or not _0x2157 then return endlocal _0xC5B6
pcall(function()
_0xC5B6 = Instance.new("Part")
_0xC5B6.Name ="MonsterCarpetSafePad"_0xC5B6.Size = Vector3.new(8, 1, 8)
_0xC5B6.Anchored = true
_0xC5B6.CanCollide = true
_0xC5B6.Transparency = 1
_0xC5B6.CFrame = CFrame.new(_0x2157.Position.X, _0x2157.Position.Y - 3.2, _0x2157.Position.Z)
_0xC5B6.Parent = workspace
end)
pcall(function()
_0xEBE0:ChangeState(Enum.HumanoidStateType.Running)
_0xEBE0.PlatformStand = false
_0xEBE0.Sit = false
end)local _0x4210 = _0x2157.AssemblyLinearVelocity
if _0x4210.Y < -20 then
_0x2157.AssemblyLinearVelocity = Vector3.new(_0x4210.X, math.max(_0x4210.Y, -8), _0x4210.Z)
end
pcall(function() _0xEBE0.Health = math.max(_0xEBE0.Health, _0xEBE0.MaxHealth * 0.85) end)
task.delay(0.45, function()
if _0xC5B6 and _0xC5B6.Parent then _0xC5B6:Destroy() end
end)
end
local function _0x3947(_0x5354)
if not _0x5354 then return end
local _0xEBE0 = _0x5354:WaitForChild("Humanoid", 8)
if not _0xEBE0 then return end_0xEBE0.StateChanged:Connect(function(_0xEE2A, new)
if _G.AntiDieDisabled then return end
if new == Enum.HumanoidStateType.Dead
or new == Enum.HumanoidStateType.FallingDown
or new == Enum.HumanoidStateType.Ragdoll then
pcall(function()
_0xEBE0:ChangeState(Enum.HumanoidStateType.Running)
if _0xEBE0.Health <= 0 then _0xEBE0.Health = math.max(1, _0xEBE0.MaxHealth * 0.5) end
end)
end
end)_0x5354.ChildAdded:Connect(function(child)
if not child:IsA("Tool") then return end
local _0x1308 = child.Name:lower()
if not (_0x1308:find("carpet") or _0x1308:find("broom") or _0x1308:find("sleigh")
or _0x1308:find("wing") or _0x1308:find("waverider") or _0x1308:find("flash")) then
return
end
local _0xF97E = _0xEBE0:GetState()
if _0xF97E == Enum.HumanoidStateType.Freefall
or _0xF97E == Enum.HumanoidStateType.Jumping
or _0xF97E == Enum.HumanoidStateType.Flying then
_0xBE26(_0x5354)
end
end)
end
if _0x9350.Character then task.spawn(_0x3947, _0x9350.Character) end
_0x9350.CharacterAdded:Connect(_0x3947)task.spawn(function()
for _0xEE2A = 1, 40 do
if type(_0xCA3E) =="function"or type(_G.MonsterEquipCarpet) =="function"then
break
end
task.wait(0.25)
end
end)
end)
if _G.MonsterStraightTP == nil then _G.MonsterStraightTP = false endlocal function _0x66CD()
local _0x70FB = {"Flash Teleport","Flash","flash","Teleport","teleport"}
local _0x5354 = _0x9350.Character
local _0x4406 = _0x9350:FindFirstChild("Backpack")
for _0xEE2A, _0x1308 in ipairs(_0x70FB) do
if _0x5354 then
local _0xFDFA = _0x5354:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return _0xFDFA end
end
if _0x4406 then
local _0xFDFA = _0x4406:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return _0xFDFA end
end
endfor _0xEE2A, _0xCF75 in ipairs({ _0x5354, _0x4406 }) do
if _0xCF75 then
for _0xEE2A, _0xFDFA in ipairs(_0xCF75:GetChildren()) do
if _0xFDFA:IsA("Tool") then
local _0xAD12 = _0xFDFA.Name:lower()
if _0xAD12:find("flash") or _0xAD12:find("teleport") then return _0xFDFA end
end
end
end
end
return nil
end
local function _0x8AB0(slot, lookDir)
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
local _0xFBF2 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0xEBE0 or not _0xFBF2 then return end
_0xFBF2.AssemblyLinearVelocity = Vector3.zero
_0xFBF2.AssemblyAngularVelocity = Vector3.zero
pcall(function() _0xEBE0:UnequipTools() end)
task.wait(0.05)
if slot and tonumber(slot) and tonumber(slot) >= 19 and tonumber(slot) <= 27 then
_0xFBF2.AssemblyLinearVelocity = Vector3.new(0, 45, 0)
task.wait(0.05)
_0xFBF2.AssemblyLinearVelocity = Vector3.zero
end
local _0x6F07 = _0x66CD()
if not _0x6F07 then
_0x4440("[MONSTER] no flash tool")
return
end
pcall(function() _0xEBE0:EquipTool(_0x6F07) end)
task.wait(0.05)local _0x0412 = lookDir
if typeof(_0x0412) ~="Vector3"or _0x0412.Magnitude < 0.05 then
_0x0412 = _0xFBF2.CFrame.LookVector
end
_0x0412 = Vector3.new(_0x0412.X, 0, _0x0412.Z)
if _0x0412.Magnitude < 0.05 then _0x0412 = Vector3.new(0, 0, -1) else _0x0412 = _0x0412.Unit end
pcall(function()
_0xEBE0.AutoRotate = false_0xFBF2.CFrame = CFrame.lookAt(_0xFBF2.Position, _0xFBF2.Position + _0x0412)
_0xFBF2.AssemblyLinearVelocity = Vector3.zero
_0xFBF2.AssemblyAngularVelocity = Vector3.zero
end)
_0x307D.Heartbeat:Wait()
pcall(function()
_0xFBF2.CFrame = CFrame.lookAt(_0xFBF2.Position, _0xFBF2.Position + _0x0412)
_0xFBF2.AssemblyLinearVelocity = Vector3.zero
_0xFBF2.AssemblyAngularVelocity = Vector3.zero
end)
task.wait(0.03)
pcall(function() _0x6F07:Activate() end)
task.wait(0.1)
end
_G.MonsterHazFlash = _0x8AB0
local function _0x02E9(petPos, slot)
if not petPos then return end
local _0x5354, _0x2157
local _0x3C1C = os.clock()
repeat
_0x5354 = _0x9350.Character
_0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then break end
_0x307D.Heartbeat:Wait()
until os.clock() - _0x3C1C > 2
if not _0x2157 then return end
pcall(function() _0x2157.Anchored = false end)do
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
if _0x3523 =="flash"then
if _G._monsterArrivalToolDone then
_G._monsterArrivalToolDone = false
return
end
local _0x4227
local _0x3EEE = Vector3.new(petPos.X - _0x2157.Position.X, 0, petPos.Z - _0x2157.Position.Z)
if _0x3EEE.Magnitude > 1 then _0x4227 = _0x3EEE.Unit end
pcall(function()
if type(_0x8AB0) =="function"then
_0x8AB0(slot, _0x4227)
elseif type(_G.MonsterHazFlash) =="function"then
_G.MonsterHazFlash(slot, _0x4227)
end
end)
_G._monsterArrivalToolDone = false
return
end
end
_0xCA3E()
local _0x4BF4 = petPos.Y
local _0x2C02 = tonumber(slot)
local _0xF8F0 = _0x2157.Position.Y
local _0x9D3C = false
if _0x2C02 and _0x2C02 >= 1 and _0x2C02 < 11 then
_0xF8F0 = -4
_0x9D3C = true
elseif _0x2C02 and _0x2C02 >= 19 then
_0xF8F0 = 21
elseif _0x2C02 and _0x2C02 >= 11 then
_0xF8F0 = 14.5
elseif _0x4BF4 > 23.15 then
_0xF8F0 = 21
elseif _0x4BF4 >= 11 and _0x4BF4 <= 23.15 then
_0xF8F0 = 14.5
elseif _0x4BF4 >= -6.9 and _0x4BF4 <= 8.9 then
_0xF8F0 = -4
_0x9D3C = true
end
local _0xCFAF = (not _0x9D3C) and _G.MonsterApproachF2From1
and ((_0x2C02 and _0x2C02 >= 11 and _0x2C02 < 19) or (_0x4BF4 > 10 and _0x4BF4 <= 23.15))
if _0xCFAF then _0xF8F0 = _0x4BF4 - 8 end
local _0x1838 = Vector3.new(petPos.X, _0xF8F0, petPos.Z)
if (not _0x9D3C) and ((_0x2C02 and _0x2C02 >= 19) or (not _0x2C02 and _0x4BF4 > 23.15)) then
local _0x2391 = Instance.new("Part")
_0x2391.Name ="MonsterHubTempPlatform"_0x2391.Size = Vector3.new(3, 1, 3)
_0x2391.Position = _0x1838 - Vector3.new(0, 5, 0)
_0x2391.Anchored = true
_0x2391.CanCollide = true
_0x2391.Transparency = 1
_0x2391.Material = Enum.Material.SmoothPlastic
_0x2391.Parent = workspace
task.spawn(function()
local _0xA68F = tick()
while tick() - _0xA68F < 20 do
if _0x9350:GetAttribute("Stealing") or _G.MonsterTPStop then break end
task.wait(0.1)
end
if _0x2391 and _0x2391.Parent then _0x2391:Destroy() end
end)
elseif _0xCFAF then
local _0x0E97 = Instance.new("Part")
_0x0E97.Name ="XiTempPlatform"_0x0E97.Size = Vector3.new(6, 1.5, 6)
_0x0E97.Position = _0x1838 - Vector3.new(0, 3, 0)
_0x0E97.Color = Color3.fromRGB(240, 240, 240)
_0x0E97.Material = Enum.Material.Neon
_0x0E97.Anchored = true
_0x0E97.CanCollide = false; pcall(_0x0698, _0x0E97)
_0x0E97.Transparency = 1
_0x0E97.Parent = workspace
task.spawn(function()
local _0xA68F = tick()
while tick() - _0xA68F < 20 do
if _0x9350:GetAttribute("Stealing") or _G.MonsterTPStop then break end
task.wait(0.1)
end
if _0x0E97 and _0x0E97.Parent then _0x0E97:Destroy() end
end)
end
if not (_0x9350:GetAttribute("Stealing") or _G.MonsterTPStop) thenlocal _0x0DBE = _0xE454
local _0x3C1C = os.clock()
while os.clock() - _0x3C1C < 8 do
if not _0x2157 or not _0x2157.Parent then break end
if _0x9350:GetAttribute("Stealing") or _G.MonsterTPStop then break end
local _0xF690 = _0x1838 - _0x2157.Position
local _0x3335 = _0xF690.Magnitude
if _0x3335 <= 2.5 then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
break
end
local _0xFD7C = _0x0DBE
if _0x3335 < 14 then _0xFD7C = math.max(6, _0x0DBE * (_0x3335 / 14)) end
local _0xC0FD = _0xF690.Unit * _0xFD7C
if _0x3335 > 18 and math.abs(_0xF690.Unit.Y) < 0.6 then
_0xC0FD = _0xC0FD + Vector3.new(0, math.min(7, _0x3335 * 0.04), 0)
end
_0x2157.AssemblyLinearVelocity = _0x2157.AssemblyLinearVelocity:Lerp(_0xC0FD, 0.35)
_0x2157.AssemblyAngularVelocity = Vector3.zero
_0x307D.Heartbeat:Wait()
end
if _0x2157 and _0x2157.Parent then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
end
end
do
local _0xC7A9 = _0x1838
local _0x30BB, _0xF97F = 0, os.clock()
while os.clock() - _0xF97F < 2.5 do
if not _0x2157 or not _0x2157.Parent then break end
if _0x9350:GetAttribute("Stealing") or _G.MonsterTPStop then break end
_0xCA3E()
local _0xF690 = _0xC7A9 - _0x2157.Position
local _0x3EEE = Vector3.new(_0xF690.X, 0, _0xF690.Z).Magnitude
local _0x3BC6 = math.abs(_0xF690.Y)
if _0x3EEE <= 2.5 and _0x3BC6 <= 3 then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x30BB = _0x30BB + 1
if _0x30BB >= 5 then break end
else
_0x30BB = 0
if _0xF690.Y > 8 then
local _0x3CA6 = _0x2157.Parent and _0x2157.Parent:FindFirstChildOfClass("Humanoid")
if _0x3CA6 then
local _0xF97E = _0x3CA6:GetState()
if _0xF97E ~= Enum.HumanoidStateType.Jumping and _0xF97E ~= Enum.HumanoidStateType.Freefall then
pcall(function() _0x3CA6:ChangeState(Enum.HumanoidStateType.Jumping) end)
pcall(function() _0x3CA6.Jump = true end)
end
end
end
local _0xFD7C = math.clamp(_0xF690.Magnitude * 5, 40, 250)
_0x2157.Velocity = _0xF690.Unit * _0xFD7C
end
_0x2157.AssemblyAngularVelocity = Vector3.zero
_0x307D.Heartbeat:Wait()
end
end
if _0x2157 and _0x2157.Parent then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
endif _G._monsterArrivalToolDone then
_G._monsterArrivalToolDone = false
return
end
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
local _0x2D58 = false
if _0x3523 =="clone"then
local _0xC3B6, _0x0B51 = pcall(_0xB57C)
_0x2D58 = _0xC3B6 and _0x0B51 == true
end
if not _0x2D58 then
local _0x4227
do
local _0x4BF4 = _0x9350.Character and _0x9350.Character:FindFirstChild("HumanoidRootPart")
if _0x4BF4 and petPos then
local _0x3EEE = Vector3.new(petPos.X - _0x4BF4.Position.X, 0, petPos.Z - _0x4BF4.Position.Z)
if _0x3EEE.Magnitude > 1 then _0x4227 = _0x3EEE.Unit end
end
end
pcall(function() _0x8AB0(slot, _0x4227) end)
end
_G._monsterArrivalToolDone = false
end
_G._tuff_goToBrainrot = function(_0xB696, _0xEE2A, slot)
return _0x02E9(_0xB696, slot)
end
_G._tuff_doTP = function(_0xB696, _0xEE2A, _0xEE2A, slot)
return _0x02E9(_0xB696, slot)
end
_G.MonsterSetTPMode = function(_0x3523)
_0x3523 = tostring(_0x3523 or"flash"):lower()
if _0x3523 ~="clone"and _0x3523 ~="flash"then _0x3523 ="flash"end
_G.MonsterTPMode = _0x3523
if type(_G.MonsterCfg) =="table"then
_G.MonsterCfg.tpMode = _0x3523
end
pcall(function()
if writefile and game:GetService("HttpService") thenend
end)
return _0x3523
end
local _0x4EE3 = game:GetService("Stats")
local function _0x8A6E()
local _0xC3B6, _0x0CE5 = pcall(function() return _0x9350:GetNetworkPing() * 1000 end)
if _0xC3B6 and type(_0x0CE5) =="number"and _0x0CE5 > 0 then return _0x0CE5 end
local _0x15CE, _0x28F8 = pcall(function()
return _0x4EE3.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if _0x15CE and type(_0x28F8) =="number"and _0x28F8 > 0 then return _0x28F8 end
return 0
end
_G.MonsterPingMs = _0x8A6E
local function _0xA725(_0xFD7C)
local _0x6E2B = tonumber(_G.MonsterPingThresh) or 170
local _0x0E4A = tonumber(_G.MonsterHighPingSpeed) or 400
if _0x8A6E() >= _0x6E2B and _0xFD7C > _0x0E4A then return _0x0E4A end
return _0xFD7C
end
local function _0x072A(_0x2157)
if not _0x2157 or not _0x2157.Parent then return true end
local _0x5BFC = tonumber(_G.MonsterVoidY) or -50
return _0x2157.Position.Y < _0x5BFC
end
local function _0x17BE(_0x1254)
local _0xF97F = os.clock()
local _0xDA00 = 0
while os.clock() - _0xF97F < (_0x1254 or 12) do
if _G.MonsterTPStop then return false end
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 and _0x2157.Parent and not _0x072A(_0x2157) and math.abs(_0x2157.AssemblyLinearVelocity.Y) < 12 then
_0xDA00 += 1
if _0xDA00 >= 4 then return true end
else
_0xDA00 = 0
end
_0x307D.Heartbeat:Wait()
end
return false
end
do
local _0x85E0 = nil
local _0x0EE1 = false
local _0xFDB8 = 0
_0x307D.Heartbeat:Connect(_0xB57F(function()
if _G.MonsterVoidRecover == false then return end
local _0xE265 = os.clock()
if _0xE265 - _0xFDB8 < 0.1 then return end
_0xFDB8 = _0xE265
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 or not _0x2157.Parent then return end
local _0x5BFC = tonumber(_G.MonsterVoidY) or -50
if _0x2157.Position.Y >= _0x5BFC then
if math.abs(_0x2157.AssemblyLinearVelocity.Y) < 40 then
_0x85E0 = _0x2157.Position
end
return
end
if _0x0EE1 or not _0x85E0 then return end
_0x0EE1 = true
task.spawn(function()
local _0x3FB3 = tonumber(_G.MonsterVoidRecoverDelay) or 1
task.wait(_0x3FB3)
local _0x5B56 = tonumber(_G.MonsterVoidY) or -50
local _0x29D4 = 0
while _0x29D4 < 80 do
local _0x9A9D = _0x9350.Character
local _0x4BF4 = _0x9A9D and _0x9A9D:FindFirstChild("HumanoidRootPart")
if not _0x4BF4 or not _0x4BF4.Parent then break end
if _0x4BF4.Position.Y >= _0x5B56 and math.abs(_0x4BF4.AssemblyLinearVelocity.Y) < 18 then
break
end
if _0x85E0 then
pcall(function()
_0x4BF4.AssemblyLinearVelocity = Vector3.zero
_0x4BF4.AssemblyAngularVelocity = Vector3.zero
_0x4BF4.CFrame = CFrame.new(_0x85E0 + Vector3.new(0, 5, 0))
end)
end
_0x29D4 = _0x29D4 + 1
_0x307D.Heartbeat:Wait()
end
_0x0EE1 = false
end)
end))
end
local _0x141A = false
local function _0x132D(_0x2157, waypoints, stepSize)
if not _0x2157 or not _0x2157.Parent or #waypoints == 0 then return end
stepSize = stepSize or 24
local _0xBD73 = _0x2157.Position.Y
_0xD1EF(_0x2157.Position, waypoints)
local _0xF3BE = 1
local _0x4127 = os.clock() + 10
local _0x2E8B = 0
while _0x2157 and _0x2157.Parent and os.clock() < _0x4127 do
if _G.MonsterTPStop then break end
do
local _0x5354 = _0x2157.Parent
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if _0xEBE0 and _0x5354 and not _0x5354:FindFirstChild("Grapple Hook") then
local _0x59B0 = _0x635A()
if _0x59B0 then pcall(function() _0xEBE0:EquipTool(_0x59B0) end) end
end
if os.clock() - _0x2E8B > 0.3 then
_0x2E8B = os.clock()
if _0x5354 and _0x5354:FindFirstChild("Grapple Hook") then
_G.XenFireGrapple2()
end
end
end
local _0x1F95 = waypoints[_0xF3BE]
local _0x3EEE = Vector3.new(_0x1F95.X - _0x2157.Position.X, 0, _0x1F95.Z - _0x2157.Position.Z)
local _0x3335 = _0x3EEE.Magnitude
if _0x3335 < 2 then
_0xF3BE = _0xF3BE + 1
if _0xF3BE > #waypoints then break end
_0x307D.Heartbeat:Wait()
else
local _0x01C8 = math.min(stepSize, _0x3335)
local _0x84F8 = _0x2157.Position + _0x3EEE.Unit * _0x01C8
local _0xEE2A, _0x995A = _0x2157.CFrame:ToEulerAnglesYXZ()
_0x2157.CFrame = CFrame.new(Vector3.new(_0x84F8.X, _0xBD73, _0x84F8.Z)) * CFrame.Angles(0, _0x995A, 0)
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
task.wait(_0x01C8 / math.clamp(tonumber(_G.MonsterCFrameSpeed) or _G.MonsterCfg.cframeSpeed, 60, 900))
end
end
do
local _0xEBE0 = _0x2157 and _0x2157.Parent and _0x2157.Parent:FindFirstChildOfClass("Humanoid")
if _0xEBE0 then pcall(function() _0xEBE0:UnequipTools() end) end
task.wait(0.05)
_0xCA3E()
end
if _0x2157 and _0x2157.Parent then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
end
enddo
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0xD50F = game:GetService("UserInputService")
local _0x9350 = _0x422E.LocalPlayer
local _0xB825 = game:GetService("ReplicatedStorage")getgenv().ShadowGrappleTrack = getgenv().ShadowGrappleTrack or function(_0xEAFE, _0x5354)
local _0x59B0 = getgenv()
local _0xFE3F = _0x59B0.ShadowGrappleEq
if not _0xFE3F then
_0xFE3F = setmetatable({}, { __mode ="k"})
_0x59B0.ShadowGrappleEq = _0xFE3F
end
local _0xF97E = _0xFE3F[_0xEAFE]
if not _0xF97E then
_0xF97E = { _0xFDFA = (_0x5354 and _0xEAFE.Parent == _0x5354) and os.clock() or 0 }
_0xFE3F[_0xEAFE] = _0xF97E
_0xEAFE.AncestryChanged:Connect(function()
local _0x0CE5 = _0xEAFE.Parent
_0xF97E.t = (_0x0CE5 and _0x0CE5:FindFirstChildOfClass("Humanoid")) and os.clock() or 0
end)
end
return _0xF97E
end
getgenv().ShadowGrappleCalc = getgenv().ShadowGrappleCalc or function(_0x2157, _0x5354)
local _0x59B0 = getgenv()
local _0x0412, _0xBB1C
local _0x6C29 = _0x59B0.ShadowGrappleAim
if typeof(_0x6C29) =="Vector3"then
local _0x7F59 = _0x6C29 - _0x2157.Position
_0x7F59 = Vector3.new(_0x7F59.X, 0, _0x7F59.Z)
if _0x7F59.Magnitude > 1 then
_0x0412 = _0x7F59.Unit
_0xBB1C = _0x7F59.Magnitude
end
end
if not _0x0412 then
local _0x1FCA = _0x2157.CFrame.LookVector
_0x0412 = Vector3.new(_0x1FCA.X, 0, _0x1FCA.Z)
_0x0412 = (_0x0412.Magnitude > 0.01) and _0x0412.Unit or Vector3.new(0, 0, -1)
end
local _0xBAFC = math.clamp((_0xBB1C or 14) - 10, 11.5, 14)
local _0xAB4E = RaycastParams.new()
_0xAB4E.FilterType = Enum.RaycastFilterType.Exclude
_0xAB4E.FilterDescendantsInstances = { _0x5354 }
local _0x4FB2, _0x6190
local _0x857D = workspace:Raycast(_0x2157.Position, _0x0412 * _0xBAFC, _0xAB4E)
if _0x857D and (_0x857D.Position - _0x2157.Position).Magnitude >= 11.5 then
_0x4FB2, _0x6190 = _0x857D.Position, _0x857D.Instance
end
if not _0x4FB2 then
local _0x5956 = _0x2157.Position + _0x0412 * _0xBAFC
local _0xD847 = workspace:Raycast(_0x5956 + Vector3.new(0, 10, 0), Vector3.new(0, -25, 0), _0xAB4E)
_0x4FB2 = _0xD847 and _0xD847.Position or (_0x5956 - Vector3.new(0, 3, 0))
_0x6190 = _0xD847 and _0xD847.Instance
end
return _0x4FB2, _0x6190, _0xBB1C
end
getgenv().ShadowFireGrapple = getgenv().ShadowFireGrapple or function(_0xEAFE, _0x2157)
if getgenv().ShadowNoGrapple then return false end
if not (_0xEAFE and _0x2157 and _0x2157.Parent) then return false end
local _0x5354 = _0x2157.Parent
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
if not _0xEBE0 then return false end
local _0x59B0 = getgenv()
local function _0xEDB7()
local _0x4210 = _0xEAFE:GetAttribute("CooldownTime")
return type(_0x4210) =="number"and _0x4210 > 0
end
if _0xEDB7() then return true end
local _0xF97E = _0x59B0.ShadowGrappleTrack(_0xEAFE, _0x5354)
if _0xEAFE.Parent ~= _0x5354 then
pcall(_0xEBE0.EquipTool, _0xEBE0, _0xEAFE)
local _0xFDFA = os.clock() + 1
while _0xEAFE.Parent ~= _0x5354 and os.clock() < _0xFDFA do
_0x307D.Heartbeat:Wait()
end
end
if _0xEAFE.Parent ~= _0x5354 then return false end
if _0xF97E.t == 0 then _0xF97E.t = os.clock() end
local _0x544D = (_0x59B0.ShadowGrappleReadyT or 0.27) - (os.clock() - _0xF97E.t)
if _0x544D > 0 then task.wait(_0x544D) end
if _0xEAFE.Parent ~= _0x5354 then
pcall(_0xEBE0.EquipTool, _0xEBE0, _0xEAFE)
task.wait(0.3)
end
local _0x8D2E, _0x1950 = _0x59B0.ShadowGrappleCalc(_0x2157, _0x5354)
local _0x2860 = _0x59B0.ShadowPM
if _0x2860 == nil then
local _0xC3B6, _0x6A0E = pcall(require, _0xB825.Packages.PlayerMouse)
_0x2860 = (_0xC3B6 and type(_0x6A0E) =="table") and _0x6A0E or false
_0x59B0.ShadowPM = _0x2860
end
if _0x2860 then
_0x2860.Hit = CFrame.new(_0x8D2E)
_0x2860.Target = _0x1950 or workspace.Terrain
end
pcall(_0xEAFE.Activate, _0xEAFE)
local _0xF97F = os.clock()
while os.clock() - _0xF97F < 0.35 and not _0xEDB7() do
_0x307D.Heartbeat:Wait()
end
_0x59B0.ShadowGrappleLastOk = _0xEDB7()
return true
end
local _0x141A = false
local _0x66D0 = {"Flying Carpet","Waverider","Santa's Sleigh","Witch's Broom","Cupid's Wings","Skeleton Dragon","Flying Bee"}
local _0xE8F1 = {"Flash","Super Flash","Speed Coil","Lightning"}
local function _0xC22F(_0x4130)
local _0x5354 = _0x9350.Character
local _0x4406 = _0x9350:FindFirstChild("Backpack")
local _0xFDFA = (_0x5354 and _0x5354:FindFirstChild(_0x4130)) or (_0x4406 and _0x4406:FindFirstChild(_0x4130))
return (_0xFDFA and _0xFDFA:IsA("Tool")) and _0xFDFA or nil
end
local function _0xB78E(_0x0F12)
for _0xEE2A, _0x1308 in ipairs(_0x0F12) do
local _0xFDFA = _0xC22F(_0x1308)
if _0xFDFA then return _0xFDFA, _0x1308 end
end
return nil, nil
end
local function _0x7DE4(_0xEAFE)
local _0x5354 = _0x9350.Character
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not (_0xEAFE and _0xEBE0) then return false end
if _0xEAFE.Parent == _0x5354 then return true end
pcall(function() _0xEBE0:EquipTool(_0xEAFE) end)
local _0xF97F = os.clock()
while _0xEAFE.Parent ~= _0x5354 and os.clock() - _0xF97F < 1 do
_0x307D.Heartbeat:Wait()
end
return _0xEAFE.Parent == _0x5354
end
local function _0x4644(worldPos)
getgenv().ShadowGrappleAim = worldPos
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
local _0xEAFE = _0xC22F("Grapple Hook")
if not _0xEAFE then
local _0x4406 = _0x9350:FindFirstChild("Backpack")
_0xEAFE = _0x4406 and _0x4406:FindFirstChild("Grapple Hook")
end
if not (_0xEAFE and _0x2157) then return false end
return getgenv().ShadowFireGrapple(_0xEAFE, _0x2157)
endlocal function _0xEBCE()
if tostring(_G.MonsterTPMode or"flash"):lower() ~="clone"then
return false
end
local _0x5354 = _0x9350.Character
if not _0x5354 then return false end
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
local _0x2157 = _0x5354:FindFirstChild("HumanoidRootPart")
if not _0xEBE0 or not _0x2157 then return false end
local _0x508E = _0xC22F("Quantum Cloner")
if not _0x508E then return false end
local _0xF0BF = _0x2157.Position
if not _0x7DE4(_0x508E) then return false end
task.wait(0.08)
local _0xA673 = _0x9350:FindFirstChild("PlayerGui")
local _0xD110 = _0xA673 and _0xA673:FindFirstChild("ToolsFrames")
local _0x3D94 = _0xD110 and _0xD110:FindFirstChild("QuantumCloner")
local _0x1384 = _0x3D94 and _0x3D94:FindFirstChild("TeleportToClone")
task.wait(0.10)if not (_0x1384 and _0x1384:IsA("GuiButton")) then return false end
pcall(function()
if firesignal then firesignal(_0x1384.Activated) end
end)
_0x1384.Visible = true
local _0xF97F = os.clock()
local _0x694C = false
while os.clock() - _0xF97F < 1.2 do
_0x307D.Heartbeat:Wait()
if _0x2157.Parent and (_0x2157.Position - _0xF0BF).Magnitude > 1.5 then
_0x694C = true
break
end
end
return _0x694C
endlocal function _0x5B71()
local _0xEAFE = _0xB78E(_0xE8F1)
if not _0xEAFE then_0xEAFE = select(1, _0xB78E(_0x66D0))
end
if not _0xEAFE then return false end
if not _0x7DE4(_0xEAFE) then return false end
pcall(function() _0xEAFE:Activate() end)
task.wait(0.12)
return true
end
local function _0xCA3E()
local _0xEAFE = select(1, _0xB78E(_0x66D0))
if _0xEAFE then return _0x7DE4(_0xEAFE) end
return false
end
local function _0x535F(targetPos, _0xE6F9, _0x1254)
_0xE6F9 = tonumber(_0xE6F9) or 80
_0x1254 = _0x1254 or 8
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x2157 or not _0xEBE0 then return false end
local _0xF97F = os.clock()
while os.clock() - _0xF97F < _0x1254 do
if _G.MonsterTPStop then return false end
_0x5354 = _0x9350.Character
_0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
_0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x2157 or not _0xEBE0 or _0xEBE0.Health <= 0 then return false end
local _0x36DF = targetPos - _0x2157.Position
local _0x3EEE = Vector3.new(_0x36DF.X, 0, _0x36DF.Z)
local _0xBB1C = _0x3EEE.Magnitude
if _0xBB1C < 4 then
_0x2157.AssemblyLinearVelocity = Vector3.new(0, _0x2157.AssemblyLinearVelocity.Y, 0)
return true
end
local _0x0412 = _0x3EEE.Unit
local _0x4383 = tonumber(_G.MonsterCloseSpeed) or 70
local _0xD95F = (_0xBB1C < 100) and _0x4383 or _0xE6F9
local _0x5B56 = _0x2157.AssemblyLinearVelocity.Y
if _0x5B56 > 40 or _0x5B56 < -40 then _0x5B56 = 0 endlocal _0xBA85 = targetPos.Y - _0x2157.Position.Y
if _0xBA85 > 3 then
_0x5B56 = math.clamp(_0xBA85 * 2.5, 8, 40)
elseif _0xBA85 < -6 then
_0x5B56 = math.clamp(_0xBA85 * 1.5, -25, -4)
end
_0x2157.AssemblyLinearVelocity = Vector3.new(_0x0412.X * _0xD95F, _0x5B56, _0x0412.Z * _0xD95F)
if _0xEBE0.WalkSpeed < 16 then
pcall(function() _0xEBE0.WalkSpeed = 16 end)
end
_0x307D.Heartbeat:Wait()
end
return false
end
local function _0xA0E7()
local _0x9F13
if type(_0x69F4) =="function"then
local _0xC3B6, _0x0B51 = pcall(_0x69F4)
if _0xC3B6 and type(_0x0B51) =="table"then _0x9F13 = _0x0B51 end
end
if not _0x9F13 or #_0x9F13 == 0 then return nil end
local _0xB2E9 = _G.MonsterStealTargetUID
if type(_0xB2E9) =="string"and _0xB2E9 ~=""and type(_0x9030) =="function"then
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if _0x9030(_0x0CE5) == _0xB2E9 and not _0x0CE5.conveyor then return _0x0CE5 end
end
end
if _G.MonsterStealMode =="nearest"then
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then
local _0x6B32, _0xB020
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor and _0x0CE5.position then
local _0x7F59 = (_0x0CE5.position - _0x2157.Position).Magnitude
if not _0xB020 or _0x7F59 < _0xB020 then _0x6B32, _0xB020 = _0x0CE5, _0x7F59 end
end
end
if _0x6B32 then return _0x6B32 end
end
endlocal _0x844E, _0x6B32
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor then
if _0x0CE5._pri and (not _0x844E or _0x0CE5._pri < _0x844E._pri) then _0x844E = _0x0CE5 end
if not _0x6B32 or (_0x0CE5.mps or 0) > (_0x6B32.mps or 0) then _0x6B32 = _0x0CE5 end
end
end
return _0x844E or _0x6B32 or _0x9F13[1]
end
local function _0x16CA(forceGrapple)
if _0x141A then return end
_0x141A = true
_G.MonsterTPStop = false
local _0xC3B6, _0xE65D = pcall(function()
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
local _0xEBE0 = _0x5354 and _0x5354:FindFirstChildOfClass("Humanoid")
if not _0x2157 or not _0xEBE0 then return end
local _0x7530 = _0xA0E7()
if not _0x7530 or not _0x7530.position then
if _0x5F39 and _0x5F39.notify then pcall(_0x5F39.notify,"MONSTER TP","no target", true) end
return
end
local _0xC7E2 = _0x7530.position
if _0x5F39 and _0x5F39.notify then
pcall(_0x5F39.notify,"MONSTER TP", tostring(_0x7530.name or"target"))
end
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
if _0x3523 =="flash"thenlocal _0x4227
do
local _0x3EEE = Vector3.new(_0xC7E2.X - _0x2157.Position.X, 0, _0xC7E2.Z - _0x2157.Position.Z)
if _0x3EEE.Magnitude > 1 then _0x4227 = _0x3EEE.Unit end
end
if type(_G.MonsterHazFlash) =="function"then
pcall(_G.MonsterHazFlash, _0x7530.slot, _0x4227)
else
_0x5B71()
endtask.wait(0.08)
_0x5354 = _0x9350.Character
_0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then
_0x2157.AssemblyLinearVelocity = Vector3.zero
_0x2157.AssemblyAngularVelocity = Vector3.zero
end
return
end_0x4644(_0xC7E2)
task.wait(0.15)
local _0x2D58 = _0xEBCE()
if not _0x2D58 then
_0xCA3E()
end
task.wait(tonumber(_G.LandingDelay) or 0.35)
if _G.MonsterTPStop then return end
local _0xE6F9 = tonumber(_G.TPVelocity) or tonumber(_G.MonsterCFrameSpeed) or 80
_0x535F(_0xC7E2, _0xE6F9, 10)
_0x5354 = _0x9350.Character
_0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then
_0x2157.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
_0x2157.AssemblyAngularVelocity = Vector3.zero
end
end)
if not _0xC3B6 then
_0x4440("[MONSTER TP]", _0xE65D)
end
_0x141A = false
end
local function _0x3352()
task.spawn(function()
_0x16CA(true)
end)
end
_G.MonsterStartSideTP = _0x3352
_G.doVelocityTP = _0x16CA
end
do
local _0x6FAE, _0xE249 = 0x05, 0x06
local function _0x744A(_0x1244)
if type(_0x1244) ~="string"or _0x1244 ==""then return nil end
if string.find(_0x1244,":", 1, true) then return _0x1244 end
return"Key:".. _0x1244
end
_G._stpNormBind = _0x744A
_G._stpBindPretty = function(_0x1244)
local _0x1308 = _0x744A(_0x1244); if not _0x1308 then return"NONE"end
local _0x1B6F, _0x4130 = string.match(_0x1308,"^([^:]+):(.+)$")
if _0x1B6F =="Mouse"then
local _0x25B8 = { MouseButton1="MB1", MouseButton2="MB2", MouseButton3="MB3",
MouseButton4="MB4", XButton1="MB4", MouseButton5="MB5", XButton2="MB5"}
return _0x25B8[_0x4130] or _0x4130
end
return _0x4130 or _0x1308
end
local function _0x653E(input)
local _0x0BB9 = input.UserInputType and input.UserInputType.Name
return _0x0BB9 =="MouseButton1"or _0x0BB9 =="MouseButton2"or _0x0BB9 =="MouseButton3"or _0x0BB9 =="MouseButton4"or _0x0BB9 =="MouseButton5"end
_G._stpIsMouseBtn = _0x653E
_G._stpInputMatches = function(input, bind)
bind = _0x744A(bind); if not bind then return false end
local _0x1B6F, _0x4130 = string.match(bind,"^([^:]+):(.+)$")
if _0x1B6F =="Key"then
return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == _0x4130
elseif _0x1B6F =="Mouse"then
return input.UserInputType.Name == _0x4130
end
return false
end
local function _0x858F(vk)
for _0xEE2A, fn in ipairs({ iskeydown, iskeypressed }) do
if typeof(fn) =="function"then local _0xC3B6, _0x0B51 = pcall(fn, vk); if _0xC3B6 and _0x0B51 then return true end end
end
if typeof(getkeystate) =="function"then
local _0xC3B6, _0x0B51 = pcall(getkeystate, vk)
if _0xC3B6 then
if _0x0B51 == true then return true end
if type(_0x0B51) =="number"and (_0x0B51 < 0 or (bit32 and bit32.band(_0x0B51, 0x8000) ~= 0)) then return true end
end
end
return false
end
local function _0x7CDC(side)
local _0x4130 ="MouseButton".. tostring(side)
local _0xC3B6, _0x04EC = pcall(function() return Enum.UserInputType[_0x4130] end)
if _0xC3B6 and _0x04EC then local _0x15CE, _0x0CE5 = pcall(function() return _0xD50F:IsMouseButtonPressed(_0x04EC) end); if _0x15CE and _0x0CE5 then return true end end
local _0x5FDA, _0xAA3E = pcall(function() return Enum.KeyCode[_0x4130] end)
if _0x5FDA and _0xAA3E then
local _0x15CE, _0x0CE5 = pcall(function() return _0xD50F:IsKeyDown(_0xAA3E) end); if _0x15CE and _0x0CE5 then return true end
if typeof(iskeydown) =="function"then local _0x5819, _0x6C65 = pcall(iskeydown, _0xAA3E); if _0x5819 and _0x6C65 then return true end end
end
return _0x858F(side == 5 and _0xE249 or _0x6FAE)
end
_G._stpSideDown = _0x7CDC
_G._stpBindIsSide = function(bind, side)
bind = _0x744A(bind); if not bind then return false end
local _0x63D2 ="Mouse:MouseButton".. tostring(side)
if bind == _0x63D2 then return true end
if side == 4 and (bind =="Mouse:XButton1"or bind =="Mouse:MB4") then return true end
if side == 5 and (bind =="Mouse:XButton2"or bind =="Mouse:MB5") then return true end
return false
end
local _0x870C, _0x57AF = false, false
local function _0x1734(side)
if _G._stp_listening then return end
if _G._stpBindIsSide(_0x744A(_G._stp_tpKeyName) or"Key:T", side) then
task.spawn(function() if _G.MonsterStartSideTP then pcall(_G.MonsterStartSideTP) end end)
end
if _G.MonsterNearestKey and _G._stpBindIsSide(_G.MonsterNearestKey, side) and _G._stpFireNearKey then
pcall(_G._stpFireNearKey)
end
end
_0x307D.Heartbeat:Connect(function()
local _0xF545 = _0x744A(_G._stp_tpKeyName) or"Key:T"local _0x5F52 = _G.MonsterNearestKey
local _0x6EC1 = _G._stpBindIsSide(_0xF545, 4) or (_0x5F52 ~= nil and _G._stpBindIsSide(_0x5F52, 4))
local _0xACDD = _G._stpBindIsSide(_0xF545, 5) or (_0x5F52 ~= nil and _G._stpBindIsSide(_0x5F52, 5))
if not (_0x6EC1 or _0xACDD) then _0x870C, _0x57AF = false, false; return end
local _0xC037 = _0x6EC1 and _0x7CDC(4) or false
local _0x57A2 = _0xACDD and _0x7CDC(5) or false
if _0xC037 and not _0x870C then _0x1734(4) end
if _0x57A2 and not _0x57AF then _0x1734(5) end
_0x870C, _0x57AF = _0xC037, _0x57A2
end)
_G._stpListenBind = function(setBind, onDone)
if _G._stp_listening then return end
_G._stp_listening = true
task.spawn(function()
while _0xD50F:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
or _0xD50F:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
or _0xD50F:IsMouseButtonPressed(Enum.UserInputType.MouseButton3)
or _0x7CDC(4) or _0x7CDC(5) do task.wait() end
local _0xE93F = false
local function _0x43E2(_0xCCD6)
if _0xE93F then return end
_0xE93F = true; _G._stp_listening = false
if _0xCCD6 then setBind(_0xCCD6) end
if onDone then pcall(onDone, _0xCCD6) end
end
local _0x7156
_0x7156 = _0xD50F.InputBegan:Connect(function(input, gp)
if _0xE93F then return end
if input.UserInputType == Enum.UserInputType.Keyboard then
if gp then return end
local _0x0BB9 = input.KeyCode.Name
if _0x7156 then _0x7156:Disconnect() end
if _0x0BB9 =="Escape"then _0x43E2(nil) else _0x43E2("Key:".. _0x0BB9) end
elseif _0x653E(input) then
if _0x7156 then _0x7156:Disconnect() end
_0x43E2("Mouse:".. input.UserInputType.Name)
end
end)
local _0x1465, _0x8655 = _0x7CDC(4), _0x7CDC(5)
while not _0xE93F and _G._stp_listening do
local _0xC037, _0x57A2 = _0x7CDC(4), _0x7CDC(5)
if _0xC037 and not _0x1465 then if _0x7156 then _0x7156:Disconnect() end; _0x43E2("Mouse:MouseButton4"); break end
if _0x57A2 and not _0x8655 then if _0x7156 then _0x7156:Disconnect() end; _0x43E2("Mouse:MouseButton5"); break end
_0x1465, _0x8655 = _0xC037, _0x57A2
task.wait()
end
if _0x7156 then pcall(function() _0x7156:Disconnect() end) end
end)
end
_0xD50F.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end
if _G._stp_listening then return end
local _0x63D2 = _0x744A(_G._stp_tpKeyName) or"Key:T"if _G._stpBindIsSide(_0x63D2, 4) or _G._stpBindIsSide(_0x63D2, 5) then return end
if _G._stpInputMatches(input, _0x63D2) then
task.spawn(function() if _G.MonsterStartSideTP then pcall(_G.MonsterStartSideTP) end end)
end
end)
end
task.spawn(function() pcall(_0xF9D3) pcall(_0xE0C7) end)
_G.MonsterChannelsReady = false
task.spawn(function()
local _0x3C1C = os.clock()
repeat
pcall(_0xF9D3)
local _0x0936 = workspace:FindFirstChild("Plots")
if _0x0936 then
local _0x890F = _0x0936:GetChildren()
if #_0x890F > 0 then
local _0xBC9D = true
for _0xEE2A, _0x0CE5 in ipairs(_0x890F) do
if not _0x9C23(_0x0CE5.Name) then _0xBC9D = false break end
end
if _0xBC9D then _G.MonsterChannelsReady = true return end
end
end
_0x307D.Heartbeat:Wait()
until os.clock() - _0x3C1C > 25
end)
task.spawn(function()
local _0x5354 = _0x9350.Character or _0x9350.CharacterAdded:Wait()
_0x5354:WaitForChild("HumanoidRootPart", 10)
_0x5354:WaitForChild("Humanoid", 10)
pcall(_0xF9D3); pcall(_0xE0C7)
if _G.MonsterAutoTP ~= false then
task.spawn(function()
local _0xB445 = os.clock()
while os.clock() - _0xB445 < 12 do
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
if _0xC22F(_0x1308) then break endend
task.wait(0.05)
end
end)
end
local function _0x6DFD()
local _0x0936 = workspace:FindFirstChild("Plots")
if not _0x0936 then return false end
local _0x890F = _0x0936:GetChildren()
if #_0x890F == 0 then return false end
for _0xEE2A, _0x6C5D in ipairs(_0x890F) do
if not _0x9C23(_0x6C5D.Name) then return false end
end
return true
end
local _0x3C1C = os.clock()
local _0x41A1, _0x0060 = -1, nil
repeat
if _0x6DFD() then
local _0xC3B6, _0x9F13 = pcall(_0x69F4)
if _0xC3B6 and _0x9F13 and #_0x9F13 > 0 then
local _0xACB3 = tostring(_0x9F13[1].plot) .."_".. tostring(_0x9F13[1].slot)
if #_0x9F13 == _0x41A1 and _0xACB3 == _0x0060 then break end
_0x41A1, _0x0060 = #_0x9F13, _0xACB3
task.wait(tonumber(_G.MonsterScanSettle) or 0.06)
else
_0x307D.Heartbeat:Wait()
end
else
_0x307D.Heartbeat:Wait()
end
until os.clock() - _0x3C1C > 12
do
local _0x2FB6 = tonumber(_G._stp_tpDelay) or tonumber(_G.TPDelay) or _G.MonsterCfg.tpDelay
if _0x2FB6 > 0 then task.wait(_0x2FB6) end
end
if _G.MonsterAutoTP == false then return end
do
local _0xB445 = os.clock()
local function _0x6145()
local _0x9A9D = _0x9350.Character
if not _0x9A9D then return false end
for _0xEE2A, _0x1308 in ipairs(_0x66D0) do
local _0xFDFA = _0x9A9D:FindFirstChild(_0x1308)
if _0xFDFA and _0xFDFA:IsA("Tool") then return true end
end
return false
end
while not _0x6145() and os.clock() - _0xB445 < 12 do
task.wait(0.05)
end
end
pcall(function() if _G.doVelocityTP then _G.doVelocityTP(true) end end)
end)
task.spawn(function()
local _0x422E = game:GetService("Players")
while not _0x422E.LocalPlayer do task.wait() end
local _0x9F13
local _0xF97F = os.clock()
repeat
task.wait(0.5)
local _0xC3B6, _0x0B51 = pcall(_0x69F4)
if _0xC3B6 and type(_0x0B51) =="table"then _0x9F13 = _0x0B51 end
until (_0x9F13 and #_0x9F13 > 0) or os.clock() - _0xF97F > 25
if not _0x9F13 then return end
local _0xA6D5 = false
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do if _0x0CE5._pri then _0xA6D5 = true break end end
if not _0xA6D5 then return end
local _0x63E2 = tostring(_G.MonsterPrioritySoundID or""):match("%d+")
if not _0x63E2 then return endlocal _0xEC09 = { ["107780313531826"]=true, ["117037466554091"]=true, ["183434101"]=true }
if _0xEC09[_0x63E2] then return end
pcall(function()
local _0xA9C2 = Instance.new("Sound")_0xA9C2.SoundId ="rbxassetid://".. _0x63E2
_0xA9C2.Volume = 1
_0xA9C2.Parent = game:GetService("SoundService")
_0xA9C2:Play()
game:GetService("Debris"):AddItem(_0xA9C2, 6)
end)
end)
do
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9350 = _0x422E.LocalPlayer
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local function _0x521A(_0xFDFA, _0x10A1)
_0x5F39.notify(_0xFDFA, _0x10A1)
end
local function _0x556B()
pcall(_0xF9D3)
local _0x0936 = workspace:FindFirstChild("Plots")
local _0x1911 = _0x0936 and #_0x0936:GetChildren() or 0
local _0xAF1A, _0x8C4C, _0xAFE7 = 0,0,0
if _0x0936 then
for _0xEE2A, _0x6C5D in ipairs(_0x0936:GetChildren()) do
local _0x9E31 = _0x9C23(_0x6C5D.Name)
if _0x9E31 then
_0xAF1A = _0xAF1A + 1
if _0x72AA(_0x9E31) then _0x8C4C = _0x8C4C + 1 end
if _0xCC2E(_0x9E31,"AnimalList") then _0xAFE7 = _0xAFE7 + 1 end
end
end
end
local _0xC3B6, _0x9F13 = pcall(_0x69F4)
local _0x7498 = (_0xC3B6 and _0x9F13 and #_0x9F13) or 0
local _0x62DB = string.format("plots=%d ch=%d owner=%d animals=%d PETS=%d", _0x1911, _0xAF1A, _0x8C4C, _0xAFE7, _0x7498)
_0x521A("SCAN DIAG", _0x62DB)
_0x2C58("[TP TEST] ".. _0x62DB)
if _0x7498 > 0 and _0x9F13[1] then
_0x2C58("[TP TEST] top=", _0x9F13[1].name, _0x9F13[1].plot, _0x9F13[1].slot)
end
return _0x7498
end
local function _0xA34D(_0x7530)
if not _0x7530 then return nil end
if _0x7530.plot and _0x7530.slot then
local _0xD455 = workspace:FindFirstChild("Plots")
local _0x6C5D = _0xD455 and _0xD455:FindFirstChild(_0x7530.plot)
local _0x08E2 = _0x6C5D and _0x6C5D:FindFirstChild("AnimalPodiums")
local _0x4736 = _0x08E2 and _0x08E2:FindFirstChild(tostring(_0x7530.slot))
if _0x4736 then
local _0xEEC1 = _0x4736:FindFirstChild("Base")
local _0x6AB2 = _0xEEC1 and _0xEEC1:FindFirstChild("Spawn")
local _0x28AE = _0x6AB2 and _0x6AB2:FindFirstChild("PromptAttachment")
if _0x28AE then
for _0xEE2A, _0x0CE5 in ipairs(_0x28AE:GetChildren()) do
if _0x0CE5:IsA("ProximityPrompt") then return _0x0CE5 end
end
end
for _0xEE2A, _0x7F59 in ipairs(_0x4736:GetDescendants()) do
if _0x7F59:IsA("ProximityPrompt") then return _0x7F59 end
end
end
end
return nil
end
local _0x7121 = {}
local _0xBADD = 1.3
local _0xB3C3 = 57
local _0x5081, _0x2002 = 0, false
local _0xF565 = 0
local _0x9D2D, _0xDB66 = nil, nil
local _0xD29B, _0xC0BD = nil, 0
local _0x55B6, _0x16DE = 0, 0
local _0x61DD, _0xCF33 = 0, nil
local function _0x100F(_0xA7E3)
if not _0xA7E3 then return nil end
local _0xB3D4 = _0xA7E3.Parent
if _0xB3D4 and _0xB3D4:IsA("BasePart") then return _0xB3D4.Position end
if _0xB3D4 and _0xB3D4.Parent and _0xB3D4.Parent:IsA("BasePart") then return _0xB3D4.Parent.Position end
return nil
end
local function _0x73F4(_0x7530, _0x2BDD)
if not _0x7530 or not _0x2BDD then return math.huge end
local _0xB696 = _0x7530.position
if not _0xB696 then
_0xB696 = _0x100F(_0xA34D(_0x7530))
end
if not _0xB696 then return math.huge end
local _0xA8C1, _0xEC49 = _0xB696.X - _0x2BDD.X, _0xB696.Z - _0x2BDD.Z
return math.sqrt(_0xA8C1 * _0xA8C1 + _0xEC49 * _0xEC49)
end
local function _0xEC90()
if not _0x2002 and not _0x9D2D then return end
_0xF565 += 1
_0x2002 = false
local _0xA7E3 = _0x9D2D
_0x9D2D, _0xDB66 = nil, nil
if _0xA7E3 and _0x7121[_0xA7E3] then
local _0xA55B = _0x7121[_0xA7E3]
for _0xEE2A, fn in ipairs(_0xA55B.holdEndCallbacks or {}) do
task.spawn(fn)
end
_0xA55B.ready = true
end
end
local _0xDA93, _0x5009, _0xBF9D, _0x6D5E
local _0xF87E = nil
local function _0x1FC5()
if _0xDA93 and _0xDA93.Parent then return end
local _0x388C = _0x0B32:FindFirstChild("LeanStealBar")
if _0x388C then _0x388C:Destroy() end
_0xDA93 = Instance.new("ScreenGui")
_0xDA93.Name ="LeanStealBar"_0xDA93.ResetOnSpawn = false
_0xDA93.IgnoreGuiInset = true
_0xDA93.DisplayOrder = 120
_0xDA93.Parent = _0x0B32
local _0xFF3A = Instance.new("Frame", _0xDA93)
_0xFF3A.Name ="Wrap"_0xFF3A.AnchorPoint = Vector2.new(0.5, 1)
_0xFF3A.Position = UDim2.new(0.5, 0, 1, -150)
_0xFF3A.Size = UDim2.new(0, 340, 0, 46)
_0xFF3A.BackgroundColor3 = _0x5F39.C.PANEL
_0xFF3A.BorderSizePixel = 0
_0x5F39.corner(_0xFF3A, 8); _0x5F39.stroke(_0xFF3A)
_0xBF9D = _0x5F39.label({ _0xCF75 = _0xFF3A, _0xB696 = UDim2.new(0, 10, 0, 4), size2 = UDim2.new(1, -70, 0, 16),
bold = true, _0x0A45 = 12, text ="STEAL"})
_0x6D5E = _0x5F39.label({ _0xCF75 = _0xFF3A, _0xB696 = UDim2.new(1, -60, 0, 4), size2 = UDim2.new(0, 50, 0, 16),
bold = true, _0x0A45 = 12, _0x3AB9 = _0x5F39.C.ACCENT2, align = Enum.TextXAlignment.Right, text ="0%"})
local _0xD409 = Instance.new("Frame", _0xFF3A)
_0xD409.Position = UDim2.new(0, 10, 0, 26)
_0xD409.Size = UDim2.new(1, -20, 0, 10)
_0xD409.BackgroundColor3 = _0x5F39.C.TRACK
_0xD409.BorderSizePixel = 0
_0x5F39.corner(_0xD409, 5)
_0x5009 = Instance.new("Frame", _0xD409)
_0x5009.Size = UDim2.new(0, 0, 1, 0)
_0x5009.BackgroundColor3 = _0x5F39.C.ACCENT
_0x5009.BorderSizePixel = 0
_0x5F39.corner(_0x5009, 5)
_0xDA93.Enabled = true
end
local function _0x1A20(_0x4130, pct)
pcall(function()
_0x1FC5()
pct = math.clamp(tonumber(pct) or 0, 0, 1)
_0xDA93.Enabled = true
_0xBF9D.Text ="STEAL  ".. tostring(_0x4130 or"")
_0x6D5E.Text = tostring(math.floor(pct * 100 + 0.5)) .."%"_0x5009.Size = UDim2.new(pct, 0, 1, 0)
end)
end
local function _0xFC26(pct)
if not _0xDA93 or not _0xDA93.Enabled then return end
pcall(function()
pct = math.clamp(tonumber(pct) or 0, 0, 1)
_0x6D5E.Text = tostring(math.floor(pct * 100 + 0.5)) .."%"_0x5009.Size = UDim2.new(pct, 0, 1, 0)
end)
end
local function _0x67D1()
pcall(function()
_0x1FC5()
_0xDA93.Enabled = true
_0xBF9D.Text = _0xF87E and ("STEAL  ".. _0xF87E) or"STEAL"_0x6D5E.Text ="0%"_0x5009.Size = UDim2.new(0, 0, 1, 0)
end)
end
task.defer(_0x67D1)
do
local _0x9C82 = {
[Enum.HumanoidStateType.Physics] = true,
[Enum.HumanoidStateType.Ragdoll] = true,
[Enum.HumanoidStateType.FallingDown] = true,
[Enum.HumanoidStateType.GettingUp] = true,
}
local _0x1885 = _0x5F39.C.DANGER
local _0x848A = Color3.fromRGB(255, 160, 60)
local _0xA644 = _0x5F39.C.ACCENT
local _0x58B6 = _0x5F39.C.ACCENT2
local _0x08EB, _0x2026, _0xDDDD = false, nil, nil
_0x307D.RenderStepped:Connect(function()
local _0xEBE0 = _0x9350.Character and _0x9350.Character:FindFirstChildOfClass("Humanoid")
local _0xB790 = _0xEBE0 and _0x9350:GetAttribute("RagdollEndTime")
local _0xED21 = _0xB790 and (_0xB790 - workspace:GetServerTimeNow()) or nil
local _0x3416 = _0xEBE0 and (_0x9C82[_0xEBE0:GetState()] or (_0xED21 and _0xED21 > 0))
if _0x3416 then
_0x1FC5()
_0x08EB = true
_0xDA93.Enabled = true
_0x5009.BackgroundColor3 = _0x1885
_0x6D5E.TextColor3 = _0x848A
if _0xED21 and _0xED21 > 0 then
if _0xB790 ~= _0x2026 then _0x2026 = _0xB790; _0xDDDD = _0xED21 end
local _0x0CE5 = math.clamp(_0xED21 / math.max(_0xDDDD or _0xED21, 0.1), 0, 1)
_0xBF9D.Text = string.format("RAGDOLL - %.1fs", _0xED21)
_0x6D5E.Text = string.format("%.1fs", _0xED21)
_0x5009.Size = UDim2.new(_0x0CE5, 0, 1, 0)
else
_0xBF9D.Text ="RAGDOLL"_0x6D5E.Text ="..."_0x5009.Size = UDim2.new(1, 0, 1, 0)
end
elseif _0x08EB then
_0x08EB, _0x2026, _0xDDDD = false, nil, nil
_0x5009.BackgroundColor3 = _0xA644
_0x6D5E.TextColor3 = _0x58B6
if not _0x2002 then _0x67D1() end
end
end)
end
local function _0x6733(_0xA7E3)
if _0x7121[_0xA7E3] then return end
if not _0xA7E3 or not _0xA7E3.Parent then return end
local _0xA55B = { holdCallbacks = {}, triggerCallbacks = {}, holdEndCallbacks = {}, ready = true }
local function _0xAD2B(_0x8849, into)
local _0xC3B6, _0xA34A = pcall(getconnections, _0x8849)
if _0xC3B6 and type(_0xA34A) =="table"then
for _0xEE2A, _0x9A9D in ipairs(_0xA34A) do
if type(_0x9A9D.Function) =="function"then table.insert(into, _0x9A9D.Function) end
end
end
end
_0xAD2B(_0xA7E3.PromptButtonHoldBegan, _0xA55B.holdCallbacks)
_0xAD2B(_0xA7E3.Triggered, _0xA55B.triggerCallbacks)
_0xAD2B(_0xA7E3.PromptButtonHoldEnded, _0xA55B.holdEndCallbacks)
if #_0xA55B.holdCallbacks > 0 or #_0xA55B.triggerCallbacks > 0 or #_0xA55B.holdEndCallbacks > 0 then
_0x7121[_0xA7E3] = _0xA55B
end
end
local function _0xE618(_0xA7E3, petName, targetUid)
local _0xA55B = _0x7121[_0xA7E3]
if not _0xA55B or not _0xA55B.ready then return false end
_0xA55B.ready = false
_0x5081 = tick()
_0x2002 = true
_0x9D2D = _0xA7E3
_0xDB66 = targetUid
local _0x7408 = _0xF565
_0x1A20(petName, 0)
task.spawn(function()
for _0xEE2A, fn in ipairs(_0xA55B.holdCallbacks) do task.spawn(fn) end
pcall(function()
local _0x1497 = _0xA7E3:GetAttribute("State")
if _0x1497 ~= nil and _0x1497 ~="Steal"then
if not _G._monsterStealRemote and _G.MonsterGetRemote then
_G._monsterStealRemote = _G.MonsterGetRemote("RemoteEvent","f40f7d9e-2f0d-4167-b250-899273f46874")
end
local _0x0B51 = _G._monsterStealRemote
if _0x0B51 then
local _0x1CB4 = workspace:GetServerTimeNow() + 124
_0x0B51:FireServer(_0x1CB4,"68c86eb7-eb7e-4b4d-96ae-cf7cd847c5b0")
_0x0B51:FireServer(_0x1CB4,"07b9cc25-2a1f-4a26-a0ec-f2fab578d8bd")
end
end
end)
local _0xF93F = _0xBADD
pcall(function()
local _0xA85F = _0xA7E3.HoldDuration
if type(_0xA85F) =="number"and _0xA85F > 0 then
_0xF93F = math.min(_0xBADD, _0xA85F + 0.03)
end
end)
while true do
if _0x7408 ~= _0xF565 then
_0xA55B.ready = true
return
end
local _0x71E1 = tick() - _0x5081
local _0x2670 = 0
if _G.MonsterStealDuringRagdoll ~= false then
local _0x1BE7 = _0x9350:GetAttribute("RagdollEndTime")
if _0x1BE7 then _0x2670 = _0x1BE7 - workspace:GetServerTimeNow() end
end
if _0x71E1 >= _0xF93F and (_0x2670 <= 0 or _0x71E1 > _0xF93F + 40) then break end
_0xFC26(math.min(_0x71E1 / _0xF93F, 1))
_0x307D.Heartbeat:Wait()
end
if _0x7408 ~= _0xF565 then
_0xA55B.ready = true
return
end
_0xFC26(1)
if _0xA7E3 and _0xA7E3.Parent then
for _0xEE2A, fn in ipairs(_0xA55B.triggerCallbacks) do task.spawn(fn) end
end
for _0xEE2A, fn in ipairs(_0xA55B.holdEndCallbacks) do task.spawn(fn) end
if _0x7408 == _0xF565 then
_0x2002 = false
_0x9D2D, _0xDB66 = nil, nil
end
task.wait(0.05)
_0xA55B.ready = true
task.wait(0.2)
if _0x7408 == _0xF565 then _0x67D1() end
end)
task.delay(_0xBADD + 0.6, function()
if _0x7408 == _0xF565 then _0x67D1() end
end)
return true
end
local function _0xB49E()
if _0x9350:GetAttribute("Stealing") or _0x9350:GetAttribute("IsTrading")
or _0x9350:GetAttribute("IsDuelSelecting") then
return -1
end
local _0xE5B0 = _0x9350:GetAttribute("RagdollEndTime")
if _0xE5B0 then
local _0x0B51 = _0xE5B0 - workspace:GetServerTimeNow()
if _0x0B51 > 0 then return _0x0B51 end
end
return 0
end
local _0xCAC6 = (_G.MonsterStealMode ~= nil)
_0x307D.Heartbeat:Connect(function()
if not _0xCAC6 then return end
local _0xE265 = os.clock()
local _0x1C1F = _G.MonsterStealTargetUID
local _0x6147 = (type(_0x1C1F) =="string"and _0x1C1F ~=""and _0x1C1F ~= _0xCF33)
local _0x5A92 = (_G.MonsterStealMode =="nearest") and 0.08 or 1.5
local _0x6E33 = (not _0xD29B) or _0x6147 or (_0xE265 - _0x61DD) >= _0x5A92
if _0x2002 and _G.MonsterStealMode ~="nearest"and not _0x6147 then
_0x6E33 = false
end
if not _0x9350:GetAttribute("Stealing") and _0x6E33 and (_0xE265 - _0x16DE) >= 0.05 then
_0x16DE = _0xE265
_0x61DD = _0xE265
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if _0x2157 then
local _0xC3B6, _0x9F13 = pcall(_0x69F4)
if _0xC3B6 and _0x9F13 and #_0x9F13 > 0 then
local _0x6B32
if type(_0x1C1F) =="string"and _0x1C1F ~=""then
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor and _0x9030(_0x0CE5) == _0x1C1F then _0x6B32 = _0x0CE5; break end
end
end
if not _0x6B32 and _G.MonsterStealMode =="nearest"then
local _0x2BDD = _0x2157.Position
local _0xB020 = math.huge
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
if not _0x0CE5.conveyor then
local _0x7F59 = _0x73F4(_0x0CE5, _0x2BDD)
if _0x7F59 < _0xB020 then _0xB020 = _0x7F59; _0x6B32 = _0x0CE5 end
end
end
elseif not _0x6B32 then
for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do if not _0x0CE5.conveyor then _0x6B32 = _0x0CE5; break end end
end
_0x6B32 = _0x6B32 or _0x9F13[1]
if _0x6B32 then
local _0xF72E = _0x9030(_0x6B32)
local _0x8E25 = _0xD29B and _0x9030(_0xD29B)
local _0xE192 = (type(_0xF72E) =="string"and _0xF72E ~=""and _0xF72E ~= _0x8E25)
or (type(_0xF72E) =="string"and _0xF72E ~=""and _0xDB66 and _0xF72E ~= _0xDB66)
if _0xE192 and _0x2002 then
_0xEC90()
end
_0xD29B = _0x6B32
_0xC0BD = _0xE265
_0xCF33 = _0x1C1F
if type(_0x6B32.name) =="string"and _0x6B32.name ~=""then _0xF87E = _0x6B32.name end
if not _0x2002 then _0x67D1() end
end
end
end
end
local _0x7530 = _0xD29B
if not _0x7530 then return end
if _G.MonsterStealHold then return end
if _0x2002 then return end
if _0xE265 - _0x55B6 < 0.067 then return end
_0x55B6 = _0xE265
local _0xFDFA = _0xB49E()
if _0xFDFA == -1 then return end
if _G.MonsterStealDuringRagdoll == false then
if _0xFDFA > 0 and _0xFDFA > _0xBADD then return end
end
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and _0x5354:FindFirstChild("HumanoidRootPart")
if not _0x2157 then return end
local _0xA7E3 = _0xA34D(_0x7530)
if not _0xA7E3 or not _0xA7E3.Parent then return end
local _0x331C = _0x100F(_0xA7E3)
if _0x331C and (_0x2157.Position - _0x331C).Magnitude > _0xB3C3 then return end
local _0xC0EC
pcall(function() _0xC0EC = _0xA7E3.MaxActivationDistance end)
pcall(function() _0xA7E3.MaxActivationDistance = math.huge end)
_0x6733(_0xA7E3)
if _0x7121[_0xA7E3] then
_0xE618(_0xA7E3, _0x7530.name, _0x9030(_0x7530))
elseif fireproximityprompt then
_0x1A20(_0x7530.name, 1)
pcall(function() fireproximityprompt(_0xA7E3) end)
task.delay(0.4, _0x67D1)
end
pcall(function() if _0xC0EC ~= nil then _0xA7E3.MaxActivationDistance = _0xC0EC end end)
end)
do
local _0x16B3 = Color3.fromRGB(220, 220, 220)
local _0x04B0, _0xFDEF, _0x3E6E, _0x94C4, _0xC5DD, _0x4EFD
local _0x5A4A = nil
local function _0x0470()
if _0xFDEF then pcall(function() _0xFDEF:Destroy() end) end
if _0x3E6E then pcall(function() _0x3E6E:Destroy() end) end
if _0x94C4 then pcall(function() _0x94C4:Destroy() end) end
if _0xC5DD then pcall(function() _0xC5DD:Destroy() end) end
if _0x4EFD then pcall(function() _0x4EFD:Destroy() end) end
_0xFDEF, _0x3E6E, _0x94C4, _0xC5DD, _0x4EFD = nil, nil, nil, nil, nil
_0x5A4A = nil
end
local function _0xDFF5()
if _0x04B0 and _0x04B0.Parent then return _0x04B0 end
local _0x388C = workspace:FindFirstChild("MonsterStealESP")
if _0x388C then _0x388C:Destroy() end
_0x04B0 = Instance.new("Folder")
_0x04B0.Name ="MonsterStealESP"_0x04B0.Parent = workspace
return _0x04B0
end
local function _0x54B4(_0x7530)
if not _0x7530 or not _0x7530.plot or not _0x7530.slot then return nil, nil end
local _0xD455 = workspace:FindFirstChild("Plots")
local _0x6C5D = _0xD455 and _0xD455:FindFirstChild(_0x7530.plot)
local _0x08E2 = _0x6C5D and _0x6C5D:FindFirstChild("AnimalPodiums")
local _0x4736 = _0x08E2 and _0x08E2:FindFirstChild(tostring(_0x7530.slot))
if not _0x4736 then return nil, nil end
for _0xEE2A, _0xAEDA in ipairs(_0x4736:GetDescendants()) do
if _0xAEDA:IsA("Model") and _0xAEDA.Name ~="Claim"and _0xAEDA.Name ~="Base"and _0xAEDA.Name ~="Decorations"then
local _0xC8DD = false
for _0xEE2A, _0x9A9D in ipairs(_0xAEDA:GetDescendants()) do
if _0x9A9D:IsA("MeshPart") then _0xC8DD = true; break end
end
if _0xC8DD then
local _0x4913 = _0xAEDA.PrimaryPart or _0xAEDA:FindFirstChildWhichIsA("BasePart", true)
if _0x4913 then return _0xAEDA, _0x4913 end
end
end
end
local _0xEEC1 = _0x4736:FindFirstChild("Base")
local _0x6AB2 = _0xEEC1 and _0xEEC1:FindFirstChild("Spawn")
if _0x6AB2 and _0x6AB2:IsA("BasePart") then return _0x4736, _0x6AB2 end
local _0x4913 = _0x4736:FindFirstChildWhichIsA("BasePart", true)
return _0x4736, _0x4913
end
local function _0xC536()
if not _0xCAC6 or _G.MonsterStealMode == nil then
_0x0470()
return
end
local _0x7530 = _0xD29B
if not _0x7530 then
_0x0470()
return
end
local _0x5354 = _0x9350.Character
local _0x2157 = _0x5354 and (_0x5354.PrimaryPart or _0x5354:FindFirstChild("HumanoidRootPart"))
if not _0x2157 or not _0x2157.Parent then
_0x0470()
return
end
local _0x7018, _0x4913 = _0x54B4(_0x7530)
if not _0x4913 or not _0x4913.Parent then
_0x0470()
return
end
local _0xBB24 = _0x9030(_0x7530)
local _0x4130 = (type(_0x7530.name) =="string"and _0x7530.name ~=""and _0x7530.name)
or _0xF87E
or"TARGET"local function _0xBE96(_0x4210)
_0x4210 = tonumber(_0x4210) or 0
if _0x4210 >= 1e9 then return string.format("$%.1fB/s", _0x4210 / 1e9) end
if _0x4210 >= 1e6 then return string.format("$%.1fM/s", _0x4210 / 1e6) end
if _0x4210 >= 1e3 then return string.format("$%.1fK/s", _0x4210 / 1e3) end
return"$".. tostring(math.floor(_0x4210)) .."/s"end
local _0x48D5 = _0xBE96(_0x7530.mps)
if _0x5A4A ~= _0xBB24 or not _0xFDEF or not _0xFDEF.Parent then
_0x0470()
_0x5A4A = _0xBB24
local _0x09AA = _0xDFF5()
local _0x4796 = Instance.new("Highlight")
_0x4796.Name ="StealESP"_0x4796.Adornee = _0x7018 or _0x4913
_0x4796.FillColor = _0x16B3
_0x4796.OutlineColor = Color3.fromRGB(255, 255, 255)
_0x4796.FillTransparency = 0.6
_0x4796.OutlineTransparency = 0
_0x4796.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_0x4796.Parent = _0x09AA
_0xFDEF = _0x4796
local _0x1CE6 = Instance.new("BillboardGui")
_0x1CE6.Name ="StealESPName"_0x1CE6.AlwaysOnTop = true
_0x1CE6.Size = UDim2.new(0, 240, 0, 52)
_0x1CE6.StudsOffset = Vector3.new(0, 5.5, 0)
_0x1CE6.MaxDistance = 500
_0x1CE6.Adornee = _0x4913
_0x1CE6.Parent = _0x09AA
local _0x83BA = Instance.new("TextLabel")
_0x83BA.Name ="Title"_0x83BA.BackgroundTransparency = 1
_0x83BA.Position = UDim2.new(0, 0, 0, 0)
_0x83BA.Size = UDim2.new(1, 0, 0, 26)
_0x83BA.Font = _0x5F39.FONTB
_0x83BA.TextSize = 20
_0x83BA.TextColor3 = _0x16B3
_0x83BA.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0x83BA.TextStrokeTransparency = 0.35
_0x83BA.Text = _0x4130
_0x83BA.Parent = _0x1CE6
local _0xA6F0 = Instance.new("TextLabel")
_0xA6F0.Name ="Money"_0xA6F0.BackgroundTransparency = 1
_0xA6F0.Position = UDim2.new(0, 0, 0, 26)
_0xA6F0.Size = UDim2.new(1, 0, 0, 24)
_0xA6F0.Font = _0x5F39.FONTB
_0xA6F0.TextSize = 16
_0xA6F0.TextColor3 = _0x16B3
_0xA6F0.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xA6F0.TextStrokeTransparency = 0.35
_0xA6F0.Text = _0x48D5
_0xA6F0.Parent = _0x1CE6
_0x3E6E = _0x1CE6
local _0x8AEE = Instance.new("Attachment")
_0x8AEE.Name ="MonsterStealESP_A0"_0x8AEE.Parent = _0x2157
local _0x8F46 = Instance.new("Attachment")
_0x8F46.Name ="MonsterStealESP_A1"_0x8F46.Parent = _0x4913
local _0x1BC9 = Instance.new("Beam")
_0x1BC9.Name ="StealESP_Line"_0x1BC9.Attachment0 = _0x8AEE
_0x1BC9.Attachment1 = _0x8F46
_0x1BC9.Color = ColorSequence.new(_0x16B3)
_0x1BC9.Width0 = 0.18
_0x1BC9.Width1 = 0.12
_0x1BC9.FaceCamera = true
_0x1BC9.LightEmission = 0.85
_0x1BC9.Transparency = NumberSequence.new(0.15)
_0x1BC9.Segments = 10
_0x1BC9.Parent = _0x09AA
_0xC5DD, _0x4EFD, _0x94C4 = _0x8AEE, _0x8F46, _0x1BC9
else
if _0xC5DD and _0xC5DD.Parent ~= _0x2157 then
if not pcall(function() _0xC5DD.Parent = _0x2157 end) then
local _0x8AEE = Instance.new("Attachment")
_0x8AEE.Name ="MonsterStealESP_A0"; _0x8AEE.Parent = _0x2157
_0xC5DD = _0x8AEE
if _0x94C4 then pcall(function() _0x94C4.Attachment0 = _0x8AEE end) end
end
end
if _0x4EFD and _0x4EFD.Parent ~= _0x4913 then
if not pcall(function() _0x4EFD.Parent = _0x4913 end) then
local _0x8F46 = Instance.new("Attachment")
_0x8F46.Name ="MonsterStealESP_A1"; _0x8F46.Parent = _0x4913
_0x4EFD = _0x8F46
if _0x94C4 then pcall(function() _0x94C4.Attachment1 = _0x8F46 end) end
end
if _0x3E6E then _0x3E6E.Adornee = _0x4913 end
if _0xFDEF then _0xFDEF.Adornee = _0x7018 or _0x4913 end
end
local _0xE70F = _0x3E6E and _0x3E6E:FindFirstChild("Title")
if _0xE70F then _0xE70F.Text = _0x4130 end
local _0xE2A7 = _0x3E6E and _0x3E6E:FindFirstChild("Money")
if _0xE2A7 then _0xE2A7.Text = _0x48D5 end
end
end
_0x307D.Heartbeat:Connect(function()
_0xC536()
end)
end
do
local function _0xF7C5(_0x5354)
if not _0x5354 then return end
local _0xEBE0 = _0x5354:FindFirstChildOfClass("Humanoid")
local _0xE636 = _0xEBE0 and _0xEBE0:FindFirstChildOfClass("Animator")
local _0x941C = _0x5354:FindFirstChild("Animate")
if _0x941C then _0x941C.Disabled = true end
if _0xE636 then
local _0xC3B6, _0x3C65 = pcall(function() return _0xE636:GetPlayingAnimationTracks() end)
if _0xC3B6 and _0x3C65 then for _0xEE2A, _0xFDFA in ipairs(_0x3C65) do pcall(function() _0xFDFA:Stop(0) end) end end
end
end
local function _0x516F(_0x5354)
task.spawn(function()
_0x5354:WaitForChild("Humanoid", 10); task.wait(0.05)
for _0xF83B = 1, 8 do
if _0x9350.Character ~= _0x5354 then break end
_0xF7C5(_0x5354); task.wait(0.25)
end
end)
end
if _0x9350.Character then _0x516F(_0x9350.Character) end
_0x9350.CharacterAdded:Connect(_0x516F)
local _0x216F = 0
_0x307D.Heartbeat:Connect(function()
local _0xE265 = os.clock()
if _0xE265 - _0x216F < 1.5 then return end
_0x216F = _0xE265
if _0x9350.Character then _0xF7C5(_0x9350.Character) end
end)
end
local _0xC9EF = game:GetService("HttpService")
local _0xD50F = game:GetService("UserInputService")
local _0x6534 ="MonsterTP.json"local function _0x3248()
local _0xFDFA = {}
if readfile then
pcall(function()
local _0xC73E = readfile(_0x6534)
if type(_0xC73E) =="string"and #_0xC73E > 0 then
local _0xC3B6, _0x7F59 = pcall(_0xC9EF.JSONDecode, _0xC9EF, _0xC73E)
if _0xC3B6 and type(_0x7F59) =="table"then _0xFDFA = _0x7F59 end
end
end)
end
return _0xFDFA
end
local function _0xA1B5()
if not writefile then return end
local _0xFDFA = _0x3248()
for _0xEE2A, _0x091B in ipairs(_G.MonsterCfgSchema or {}) do
if not _0x091B.ro then
local _0x4210 = _G[_0x091B.g]
if type(_0x4210) == _0x091B.t then
if _0x091B.t =="number"and _0x091B.min then _0x4210 = math.clamp(_0x4210, _0x091B.min, _0x091B.max) end
_0xFDFA[_0x091B.k] = _0x4210
end
end
end
_0xFDFA.autoSteal = _0xCAC6
_0xFDFA.stealMode = _G.MonsterStealMode
_0xFDFA.priorityList = _G.SHARED_PRIORITY_ITEMS
_0xFDFA.priorityDefault = _G.MonsterPriorityDefault
_0xFDFA.mutationList = _G.SHARED_MUTATION_ITEMS
_0xFDFA.mutationDefault = _G.MonsterMutationDefault
_0xFDFA.panelX = tonumber(_G._stp_panelX)
_0xFDFA.panelY = tonumber(_G._stp_panelY)
_0xFDFA.panelPos = _G._stp_pos
pcall(function() writefile(_0x6534, _0xC9EF:JSONEncode(_0xFDFA)) end)
_G.MonsterCfg = _0xFDFA
end
_G._stp_saveCfg = _0xA1B5
task.spawn(function()
while true do
task.wait(0.4)
local _0x9F85 = _G.MonsterCfg
if type(_0x9F85) =="table"then
local _0x131D = false
for _0xEE2A, _0x091B in ipairs(_G.MonsterCfgSchema or {}) do
if not _0x091B.ro and _G[_0x091B.g] ~= nil and _G[_0x091B.g] ~= _0x9F85[_0x091B.k] then
_0x131D = true
break
end
end
if _0x131D or _0x9F85.tpMode ~= _G.MonsterTPMode or _0x9F85.autoSteal ~= _0xCAC6 then
pcall(_0xA1B5)
end
else
pcall(_0xA1B5)
end
end
end)
local _0xCAAA = _0x5F39.screen("TPStealTestUI")
_G._stp_pos = _G._stp_pos or {}
local function _0x7D48(savePos, _0x1F95)
if savePos == true then
_G._stp_panelX = _0x1F95.Position.X.Offset
_G._stp_panelY = _0x1F95.Position.Y.Offset
elseif type(savePos) =="string"then
_G._stp_pos[savePos] = {
_0xB5EF = _0x1F95.Position.X.Offset,
_0x995A = _0x1F95.Position.Y.Offset,
}
else
return
end
_0xA1B5()
end
local function _0xB1DC(_0x46CA, _0x1F95, _0xA8C1, _0x3BC6)
local _0x0CE5 = _G._stp_pos[_0x46CA]
if type(_0x0CE5) =="table"and tonumber(_0x0CE5.x) and tonumber(_0x0CE5.y) then
_0x1F95.Position = UDim2.fromOffset(_0x0CE5.x, _0x0CE5.y)
return true
end
if _0xA8C1 and _0x3BC6 then _0x1F95.Position = UDim2.fromOffset(_0xA8C1, _0x3BC6) end
return false
end
local function _0x1564(handle, _0x1F95, savePos)
handle.Active = true
local _0x809F, _0x39C8, _0xF3CF, _0x480D
handle.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then return end
_0x809F = true
_0x39C8 = input.Position
_0xF3CF = _0x1F95.Position.X.Offset
_0x480D = _0x1F95.Position.Y.Offset
end)
handle.InputEnded:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.MouseButton1
and input.UserInputType ~= Enum.UserInputType.Touch then return end
if not _0x809F then return end
_0x809F = false
_0x7D48(savePos, _0x1F95)
end)
_0xD50F.InputChanged:Connect(function(input)
if not _0x809F then return end
if input.UserInputType ~= Enum.UserInputType.MouseMovement
and input.UserInputType ~= Enum.UserInputType.Touch then return end
local _0x7F59 = input.Position - _0x39C8
_0x1F95.Position = UDim2.fromOffset(_0xF3CF + _0x7F59.X, _0x480D + _0x7F59.Y)
end)
_0xD50F.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
if _0x809F then
_0x809F = false
_0x7D48(savePos, _0x1F95)
end
end
end)
end
local _0xF333 = _0x5F39.panel({
_0x4130 ="Main", _0xE70F ="MONSTER TP", _0x6926 = 270, _0x4BF4 = 280, _0xCF75 = _0xCAAA,
onDrop = function(_0x1F95) _0x7D48(true, _0x1F95) end,
})
do
local _0x3794 = tonumber(_G._stp_panelX) or 20
local _0xDAD5 = tonumber(_G._stp_panelY) or 200
_0xF333.Position = UDim2.fromOffset(_0x3794, _0xDAD5)
end
_0x1564(_0xF333, _0xF333, true)
local function _0x1384(_0xBC91, _0x995A, _0xCF75, fn)
local _0xCCD6 = _0x5F39.button({ text = _0xBC91, _0x995A = _0x995A, _0x4BF4 = 36, _0xCF75 = _0xCF75, onClick = fn })
return _0xCCD6
end
local function _0xEB67(_0xCF75, _0x995A, _0xBC91, textSize)
return _0x5F39.smallButton({ _0xCF75 = _0xCF75, text = _0xBC91, _0xB696 = UDim2.new(1, -48, 0, _0x995A), _0x6926 = 40, _0x4BF4 = 36, textSize = textSize or 12 })
end
local _0x8C3C = _0x1384("MANUAL TP", 42, _0xF333, function()
task.spawn(function()
if _G.MonsterStartSideTP then
pcall(_G.MonsterStartSideTP)
elseif _G.doVelocityTP then
pcall(_G.doVelocityTP, true)
end
end)
end)
do
_0x8C3C.Size = UDim2.new(1, -66, 0, 36)
local _0x594A = _0xEB67(_0xF333, 42, (_G._stpBindPretty and _G._stpBindPretty(_G._stp_tpKeyName)) or _G._stp_tpKeyName)
_0x594A.MouseButton1Click:Connect(function()
if not _G._stpListenBind then return end
_0x594A.Text ="..."; _0x594A.BackgroundColor3 = _0x5F39.C.ACCENT
_G._stpListenBind(
function(_0xCCD6) _G._stp_tpKeyName = _0xCCD6 end,
function()
_0x594A.Text = _G._stpBindPretty(_G._stp_tpKeyName)
_0x594A.BackgroundColor3 = _0x5F39.C.BTN
pcall(_0xA1B5)
end)
end)
end
local _0x0C04, _0x4994, _0xFE98
local function _0xC030()
local _0x10A1 = _0xCAC6 and _G.MonsterStealMode or nil
if _0x0C04 then
local _0x035A = (_0x10A1 =="priority")
_0x0C04.Text ="PRIORITY: ".. (_0x035A and"ON"or"OFF")
_0x0C04.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x0C04.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
if _0x4994 then
local _0x035A = (_0x10A1 =="nearest")
_0x4994.Text ="NEAREST: ".. (_0x035A and"ON"or"OFF")
_0x4994.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x4994.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
end
local function _0xA7D5(_0x3523)
if _0x3523 =="nearest"then
if _0xCAC6 and _G.MonsterStealMode =="nearest"then
_0xCAC6 = true
_G.MonsterStealMode ="priority"else
_0xCAC6 = true
_G.MonsterStealMode ="nearest"end
else
if _0xCAC6 and _G.MonsterStealMode == _0x3523 then
_0xCAC6 = false
_G.MonsterStealMode = nil
else
_0xCAC6 = true
_G.MonsterStealMode = _0x3523
end
end
_0xC030()
_0xA1B5()
_0x521A("AUTO STEAL", _0xCAC6 and string.upper(_G.MonsterStealMode) or"OFF")
end
_0x0C04 = _0x1384("PRIORITY: OFF", 86, _0xF333, function() _0xA7D5("priority") end)
do
_0x0C04.Size = UDim2.new(1, -66, 0, 36)
local _0xB31E = _0xEB67(_0xF333, 86,"\u{2699}", 16)
_0xB31E.MouseButton1Click:Connect(function()
if _0xFE98 then _0xFE98() end
end)
end
_0x4994 = _0x1384("NEAREST: OFF", 130, _0xF333, function() _0xA7D5("nearest") end)
do
_G._stpFireNearKey = function() _0xA7D5("nearest") end
_0x4994.Size = UDim2.new(1, -66, 0, 36)
local _0x594A = _0xEB67(_0xF333, 130, (_G._stpBindPretty and _G._stpBindPretty(_G.MonsterNearestKey)) or _G.MonsterNearestKey)
_0x594A.MouseButton1Click:Connect(function()
if not _G._stpListenBind then return end
_0x594A.Text ="..."; _0x594A.BackgroundColor3 = _0x5F39.C.ACCENT
_G._stpListenBind(
function(_0xCCD6) _G.MonsterNearestKey = _0xCCD6 end,
function()
_0x594A.Text = _G._stpBindPretty(_G.MonsterNearestKey)
_0x594A.BackgroundColor3 = _0x5F39.C.BTN
pcall(_0xA1B5)
end)
end)
_0xD50F.InputBegan:Connect(function(input, gp)
if gp or _G._stp_listening then return end
local _0x5F52 = _G.MonsterNearestKey
if not _0x5F52 or _G._stpBindIsSide(_0x5F52, 4) or _G._stpBindIsSide(_0x5F52, 5) then return end
if _G._stpInputMatches(input, _0x5F52) then _0xA7D5("nearest") end
end)
end
_0xC030()
local _0x5CAB
local function _0x311A(_0xCF75, _0xDA7B, _0x995A, _0x8E8D, _0xC2E4, getV, setV, _0x6CEC)
_0x6CEC = _0x6CEC or 1
local function _0xE48A(_0x4210)
if _0x6CEC < 1 then return string.format("%.2f", _0x4210) end
return tostring(math.floor(_0x4210 + 0.5))
end
return _0x5F39.slider({
_0xCF75 = _0xCF75, _0xDA7B = _0xDA7B, _0x995A = _0x995A, _0x8E8D = _0x8E8D, _0xC2E4 = _0xC2E4, _0x6CEC = _0x6CEC,
get = getV, _0x9162 = setV,
onChange = function(_0x4210, final)
if final then _0xA1B5(); _0x521A(_0xDA7B, _0xE48A(_0x4210)) end
end,
})
end
local function _0x88F1()
if _0x5CAB and _0x5CAB.Parent then
_0x5CAB.Visible = not _0x5CAB.Visible
if _0x5CAB.Visible and not _G._stp_pos["settings"] then
_0x5CAB.Position = UDim2.fromOffset(_0xF333.AbsolutePosition.X + _0xF333.AbsoluteSize.X + 10, _0xF333.AbsolutePosition.Y)
end
return
end
local _0xDEEB
_0x5CAB, _0xDEEB = _0x5F39.panel({
_0x4130 ="TPSettings", _0xE70F ="MONSTER TP SETTINGS", _0x6926 = 270, _0x4BF4 = 480, _0xCF75 = _0xCAAA,
onDrop = function(_0x1F95) _0x7D48("settings", _0x1F95) end,
})
_0xB1DC("settings", _0x5CAB,
_0xF333.AbsolutePosition.X + _0xF333.AbsoluteSize.X + 10, _0xF333.AbsolutePosition.Y)
_0x311A(_0xDEEB,"TP Speed (fixed)", 0, 40, 200,
function() return 80 end, function(_0x4210) _G.TPVelocity = 80 end, 5)
_0x311A(_0xDEEB,"Climb Speed", 48, 100, 250,
function() return _G.MonsterClimb end, function(_0x4210) _G.MonsterClimb = _0x4210 end, 5)
_0x311A(_0xDEEB,"CFrame Speed", 96, 100, 900,
function() return _G.MonsterCFrameSpeed end, function(_0x4210) _G.MonsterCFrameSpeed = _0x4210 end, 10)
_0x311A(_0xDEEB,"Clone Delay", 144, 0.05, 0.75,
function() return _G.LandingDelay end, function(_0x4210) _G.LandingDelay = _0x4210 end, 0.05)
_0x311A(_0xDEEB,"100 Studs Base Speed", 192, 20, 400,
function() return _G.MonsterCloseSpeed end, function(_0x4210) _G.MonsterCloseSpeed = _0x4210 end, 5)
_0x311A(_0xDEEB,"Auto Steal Timing", 240, 0, 60,
function() return _G.StealHoldReleaseStuds end, function(_0x4210) _G.StealHoldReleaseStuds = _0x4210 end, 1)local _0x3AFE, _0xAE7C
local function _0x3A61()
local _0x10A1 = tostring(_G.MonsterTPMode or"flash"):lower()
if _0x3AFE then
local _0x035A = (_0x10A1 ~="clone")
_0x3AFE.Text = _0x035A and"FLASH TP ★ RECOMMENDED"or"FLASH TP"_0x3AFE.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x3AFE.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
if _0xAE7C then
local _0x035A = (_0x10A1 =="clone")
_0xAE7C.Text = _0x035A and"CLONE TP: ON"or"CLONE TP"_0xAE7C.BackgroundColor3 = _0x035A and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0xAE7C.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
end
_0x3AFE = _0x1384("FLASH TP ★ RECOMMENDED", 250, _0xDEEB, function()
_G.MonsterTPMode ="flash"if type(_G.MonsterCfg) =="table"then _G.MonsterCfg.tpMode ="flash"end
_0x3A61()
_0xA1B5()
_0x521A("TP MODE","Flash TP (Recommended)")
end)
_0xAE7C = _0x1384("CLONE TP", 278, _0xDEEB, function()
_G.MonsterTPMode ="clone"if type(_G.MonsterCfg) =="table"then _G.MonsterCfg.tpMode ="clone"end
_0x3A61()
_0xA1B5()
_0x521A("TP MODE","Clone TP")
end)
_G.MonsterTPMode = tostring(_G.MonsterTPMode or"flash"):lower()
if _G.MonsterTPMode ~="clone"and _G.MonsterTPMode ~="flash"then
_G.MonsterTPMode ="flash"end
_0x3A61()
local _0x06AF
_0x06AF = _0x1384("AUTO TP: ".. ((_G.MonsterAutoTP ~= false) and"ON"or"OFF"), 306, _0xDEEB, function()
_G.MonsterAutoTP = not (_G.MonsterAutoTP ~= false)
_0x06AF.Text ="AUTO TP: ".. ((_G.MonsterAutoTP ~= false) and"ON"or"OFF")
_0xA1B5()
_0x521A("AUTO TP", (_G.MonsterAutoTP ~= false) and"ON"or"OFF")
end)
local _0x9871 = {"Flying Carpet","Cupid's Wings","Santa's Sleigh","Witch's Broom","Waverider"}
local function _0x4D6D()
local _0x9A9D = _G.MonsterCarpetTool
if type(_0x9A9D) =="string"and _0x9A9D ~=""then return _0x9A9D end
return _0x9871[1]
end
local _0x9845
_0x9845 = _0x1384("TP TOOL: ".. _0x4D6D(), 338, _0xDEEB, function()
local _0x277B, _0xBAAF = _0x4D6D(), 1
for _0xF83B, _0x1308 in ipairs(_0x9871) do if _0x1308 == _0x277B then _0xBAAF = _0xF83B; break end end
local _0x7AE5 = _0x9871[(_0xBAAF % #_0x9871) + 1]
if _G.MonsterSetCarpetTool then pcall(_G.MonsterSetCarpetTool, _0x7AE5)
else _G.MonsterCarpetTool = _0x7AE5 end
_0x9845.Text ="TP TOOL: ".. _0x7AE5
_0xA1B5()
_0x521A("TP TOOL", _0x7AE5)
end)
local _0xF892 = _0x5F39.textbox({
_0xCF75 = _0xDEEB, _0x995A = 374, _0x4BF4 = 26,
placeholder ="Priority Sound ID...", text = tostring(_G.MonsterPrioritySoundID or""),
})
_0xF892.FocusLost:Connect(function()
_G.MonsterPrioritySoundID = _0xF892.Text
_0xA1B5()
_0x521A("SOUND ID", (_0xF892.Text ~=""and _0xF892.Text) or"cleared")
end)
end
do
local _0x4C65 = _0x5F39.screen("MonsterStealTargetUI")
_0x4C65.IgnoreGuiInset = false
_0x4C65.DisplayOrder = 0
local _0x1BCF, _0x8B07 = _0x5F39.panel({
_0x4130 ="StealTarget", _0xE70F ="MONSTER TARGET", _0x6926 = 262, _0x4BF4 = 360, _0xCF75 = _0x4C65,
onDrop = function(_0x1F95) _0x7D48("stealtarget", _0x1F95) end,
})
_0xB1DC("stealtarget", _0x1BCF, 300, 200)
_0x1564(_0x1BCF, _0x1BCF,"stealtarget")
local _0xDFB8 = _0x5F39.scroll({ _0xCF75 = _0x8B07, _0x995A = 0, _0xE891 = 6 })
local _0x73EB = Instance.new("UIListLayout", _0xDFB8)
_0x73EB.SortOrder = Enum.SortOrder.LayoutOrder
_0x73EB.Padding = UDim.new(0, 4)
local _0xD7B8 = Instance.new("UIPadding", _0xDFB8)
_0xD7B8.PaddingTop = UDim.new(0, 4); _0xD7B8.PaddingBottom = UDim.new(0, 4)
_0xD7B8.PaddingLeft = UDim.new(0, 4); _0xD7B8.PaddingRight = UDim.new(0, 4)
_0x73EB:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
_0xDFB8.CanvasSize = UDim2.new(0, 0, 0, _0x73EB.AbsoluteContentSize.Y + 8)
end)
local _0x82A1, _0x5A03 = {}, nil
local function _0xF731()
local _0xD2E2 = _G.MonsterStealTargetUID
for _0xBB24, _0x091B in pairs(_0x82A1) do
if _0x091B.row.Parent then
_0x091B.sel(_0xBB24 == _0xD2E2)
end
end
end
local function _0xB32B(_0x9F13)
local function _0xDCC5(_0x4210)
_0x4210 = tonumber(_0x4210) or 0
if _0x4210 >= 1e9 then return string.format("%.1fB", _0x4210 / 1e9) end
if _0x4210 >= 1e6 then return string.format("%.1fM", _0x4210 / 1e6) end
if _0x4210 >= 1e3 then return string.format("%.1fK", _0x4210 / 1e3) end
return tostring(math.floor(_0x4210))
end
for _0xEE2A, _0x9A9D in ipairs(_0xDFB8:GetChildren()) do
if _0x9A9D:IsA("Frame") then _0x9A9D:Destroy() end
end
_0x82A1 = {}
for _0xF83B, _0x0CE5 in ipairs(_0x9F13) do
local _0xBB24 = _0x9030(_0x0CE5)
local _0x4853, _0xCCEC = _0x5F39.row({ _0xCF75 = _0xDFB8, _0x4BF4 = 36 })
_0x4853.Size = UDim2.new(1, -4, 0, 36)
_0x4853.LayoutOrder = _0xF83B
_0x82A1[_0xBB24] = { _0x4853 = _0x4853, _0x94D4 = _0xCCEC }
local _0xAD73 = _0x5F39.label({ _0xCF75 = _0x4853, _0xB5EF = 0, _0x995A = 3, _0x6926 = 34, _0x4BF4 = 17, bold = true, _0x0A45 = 12,
align = Enum.TextXAlignment.Center,
_0x3AB9 = _0x0CE5._pri and _0x5F39.C.ACCENT or _0x5F39.C.ACCENT2, text ="#".. _0xF83B })
_0x5F39.label({ _0xCF75 = _0x4853, _0xB696 = UDim2.fromOffset(38, 3), size2 = UDim2.new(1, -44, 0, 17),
bold = true, _0x0A45 = 13, text = _0x0CE5.name or"?"})
local _0x5990 = (_0x0CE5.mutation and _0x0CE5.mutation ~="None") and _0x0CE5.mutation or nil
local _0x73BF = _0x5F39.label({ _0xCF75 = _0x4853, _0xB696 = UDim2.fromOffset(38, 20), size2 = UDim2.new(1, -44, 0, 13),
_0x0A45 = 11, muted = true, text = _0xDCC5(_0x0CE5.mps) .."/s"})
if _0x5990 then
_0x73BF.RichText = true
local _0x9A9D = _0x5F39.C.ACCENT2
_0x73BF.Text = string.format('%s/s  <font color="rgb(%d,%d,%d)"><b>%s</b></font>',
_0xDCC5(_0x0CE5.mps), math.floor(_0x9A9D.R * 255), math.floor(_0x9A9D.G * 255), math.floor(_0x9A9D.B * 255), _0x5990)
end
local _0xD3CB = Instance.new("TextButton", _0x4853)
_0xD3CB.Size = UDim2.new(1, 0, 1, 0)
_0xD3CB.BackgroundTransparency = 1
_0xD3CB.Text =""_0xD3CB.MouseButton1Click:Connect(function()
if _G.MonsterStealTargetUID == _0xBB24 then
_0xE6DC()
_0x521A("TARGET","cleared")
else
_G.MonsterStealTargetUID = _0xBB24
_G.MonsterStealTarget = _0x0CE5
_G.MonsterTPSyncActive = true
_0x521A("TARGET", _0x0CE5.name or"?")
task.spawn(function()
local _0x2764 = _0xEB6E()
local _0xFB69 = _0xC954(_0x0CE5.slot, _0x0CE5.position and _0x0CE5.position.Y)
if _0xFB69 > _0x2764 + 1 then return end
if _0x0CE5.position then
local _0xA88B = _0x9350.Character
local _0xBA18 = _0xA88B and _0xA88B:FindFirstChild("HumanoidRootPart")
if _0xBA18 and (_0x0CE5.position - _0xBA18.Position).Magnitude > 35 then return end
pcall(_0x02E9, _0x0CE5.position, _0x0CE5.slot)
end
end)
end
_0xF731()
end)
end
end
_0xDE41 = function()
if not (_0x1BCF and _0x1BCF.Visible) then return end
local _0xC3B6, _0x9F13 = pcall(_0x69F4)
if not _0xC3B6 or type(_0x9F13) ~="table"then return end
local _0xD2E2, _0x2C14, _0x8849 = _G.MonsterStealTargetUID, false,""for _0xEE2A, _0x0CE5 in ipairs(_0x9F13) do
local _0x0FD3 = _0x9030(_0x0CE5)
_0x8849 = _0x8849 .. _0x0FD3 .."|"if _0x0FD3 == _0xD2E2 then _0x2C14 = true end
end
if _0xD2E2 and _0xD2E2 ~=""and not _0x2C14 then _0xE6DC() end
if _0x8849 ~= _0x5A03 then _0x5A03 = _0x8849; _0xB32B(_0x9F13) end
_0xF731()
end
task.spawn(function()
while _0x1BCF and _0x1BCF.Parent do
pcall(_0xDE41)
task.wait(0.4)
end
end)
end
local _0xF353
_0xFE98 = function()
if _0xF353 and _0xF353.Parent then
_0xF353.Visible = not _0xF353.Visible
if _0xF353.Visible and not _G._stp_pos["priority"] then
_0xF353.Position = UDim2.fromOffset(_0xF333.AbsolutePosition.X + _0xF333.AbsoluteSize.X + 10, _0xF333.AbsolutePosition.Y)
end
return
end
local function _0xE326(_0x1244) return tostring(_0x1244):lower():gsub("[%s%-_'%.]","") end
local _0xA8F2 ="brainrot"local function _0xC629()
if _0xA8F2 =="mutation"then
if type(_G.SHARED_MUTATION_ITEMS) ~="table"then _G.SHARED_MUTATION_ITEMS = {} end
return _G.SHARED_MUTATION_ITEMS
end
if type(_G.SHARED_PRIORITY_ITEMS) ~="table"then _G.SHARED_PRIORITY_ITEMS = {} end
return _G.SHARED_PRIORITY_ITEMS
end
local function _0x4C11()
if _0xA8F2 =="mutation"then return _G.MonsterMutationDefault or {} end
return _G.MonsterPriorityDefault or {}
end
local function _0x7AC4()
local _0x4033 = _0xC629()
if #_0x4033 == 0 then
local _0x7F59 = _0x4C11()
for _0xF83B = 1, #_0x7F59 do _0x4033[_0xF83B] = _0x7F59[_0xF83B] end
end
return _0x4033
end
local function _0xDD56()
if _0xA8F2 =="mutation"then
_G.MonsterMutVersion = (_G.MonsterMutVersion or 0) + 1
else
_G.MonsterPriVersion = (_G.MonsterPriVersion or 0) + 1
end
_0xA1B5()
end
local function _0x266F(newList, alsoDefault)
local _0x4033 = _0x7AC4()
table.clear(_0x4033)
local _0x1DDC = {}
for _0xEE2A, _0x4210 in ipairs(newList) do
if type(_0x4210) =="string"then
local _0x1244 = _0x4210:gsub("^%s+",""):gsub("%s+$",""):lower()
local _0x498A = _0xE326(_0x1244)
if _0x1244 ~=""and not _0x1DDC[_0x498A] then _0x1DDC[_0x498A] = true; _0x4033[#_0x4033 + 1] = _0x1244 end
end
end
if alsoDefault then
local _0x7F59 = {}
for _0xF83B = 1, #_0x4033 do _0x7F59[_0xF83B] = _0x4033[_0xF83B] end
if _0xA8F2 =="mutation"then _G.MonsterMutationDefault = _0x7F59
else _G.MonsterPriorityDefault = _0x7F59 end
end
_0xDD56()
end
local function _0x06E0(text)
if type(text) ~="string"or text ==""then return nil end
local _0x0AF9 = {}
local _0xC3B6, _0xD080 = pcall(function() return _0xC9EF:JSONDecode(text) end)
if _0xC3B6 and type(_0xD080) =="table"then
for _0xEE2A, _0x4210 in ipairs(_0xD080) do
if type(_0x4210) =="string"and _0x4210 ~=""then _0x0AF9[#_0x0AF9 + 1] = _0x4210 end
end
if #_0x0AF9 > 0 then return _0x0AF9 end
end
for _0x1244 in text:gmatch('"([^"]*)"') do
if _0x1244 ~=""then _0x0AF9[#_0x0AF9 + 1] = _0x1244 end
end
if #_0x0AF9 > 0 then return _0x0AF9 end
for _0x1244 in text:gmatch("[^,\r\n]+") do
_0x1244 = _0x1244:gsub("^%s+",""):gsub("%s+$","")
if _0x1244 ~=""then _0x0AF9[#_0x0AF9 + 1] = _0x1244 end
end
return (#_0x0AF9 > 0) and _0x0AF9 or nil
end
local function _0x1F54()
for _0xEE2A, fn in ipairs({ getclipboard, get_clipboard, getrbxclipboard }) do
if type(fn) =="function"then
local _0xC3B6, _0x0B51 = pcall(fn)
if _0xC3B6 and type(_0x0B51) =="string"and _0x0B51 ~=""then return _0x0B51 end
end
end
return nil
end
local _0xE26C = {}
local function _0xA270()
if _0xE26C[_0xA8F2] then return _0xE26C[_0xA8F2] end
local _0x9162, _0x0AF9 = {}, {}
local function _0x3E51(_0x1308)
if type(_0x1308) =="string"and _0x1308 ~=""then
local _0x498A = _0x1308:lower()
if not _0x9162[_0x498A] then _0x9162[_0x498A] = true; _0x0AF9[#_0x0AF9 + 1] = _0x498A end
end
end
if _0xA8F2 =="mutation"then
for _0xEE2A, _0x1308 in ipairs(_G.MonsterMutationDefault or {}) do _0x3E51(_0x1308) end
else
for _0xEE2A, _0x1308 in ipairs(_G.MonsterPriorityDefault or {}) do _0x3E51(_0x1308) end
pcall(function()
local _0xE93E = _0xB825:FindFirstChild("Datas")
local _0x7C50 = _0xE93E and _0xE93E:FindFirstChild("Animals")
if not _0x7C50 then return end
local _0xA55B = require(_0x7C50)
if type(_0xA55B) ~="table"then return end
for _0x46CA, _0xC4C7 in pairs(_0xA55B) do
if type(_0xC4C7) =="table"then _0x3E51(_0xC4C7.DisplayName or _0x46CA)
elseif type(_0x46CA) =="string"then _0x3E51(_0x46CA) end
end
end)
end
table.sort(_0x0AF9)
_0xE26C[_0xA8F2] = _0x0AF9
return _0x0AF9
end
local _0xB32B, _0x499B, _0xBF1C, _0xB891
local _0xE380, _0xF2CE
local _0x0F1A, _0x292E
_0xF353 = _0x5F39.panel({
_0x4130 ="PriorityList", _0xE70F ="MONSTER PRIORITY", _0x6926 = 262, _0x4BF4 = 360, _0xCF75 = _0xCAAA,
onDrop = function(_0x1F95) _0x7D48("priority", _0x1F95) end,
})
_0xB1DC("priority", _0xF353,
_0xF333.AbsolutePosition.X + _0xF333.AbsoluteSize.X + 10, _0xF333.AbsolutePosition.Y)
_0x1564(_0xF353, _0xF353,"priority")
_0x0F1A = _0x5F39.smallButton({ _0xCF75 = _0xF353, text ="BRAINROT", _0xB696 = UDim2.fromOffset(8, 38), textSize = 11 })
_0x0F1A.Size = UDim2.new(0.5, -10, 0, 22)
_0x292E = _0x5F39.smallButton({ _0xCF75 = _0xF353, text ="MUTATIONS", _0xB696 = UDim2.new(0.5, 2, 0, 38), textSize = 11 })
_0x292E.Size = UDim2.new(0.5, -10, 0, 22)
_0xF2CE = function()
local _0xA7CF = (_0xA8F2 =="brainrot")
_0x0F1A.BackgroundColor3 = _0xA7CF and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x0F1A.TextColor3 = _0xA7CF and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
local _0x69C9 = (_0xA8F2 =="mutation")
_0x292E.BackgroundColor3 = _0x69C9 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x292E.TextColor3 = _0x69C9 and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
local _0x4B8B = _0x5F39.textbox({ _0xCF75 = _0xF353, _0xB696 = UDim2.new(0, 8, 0, 68), size2 = UDim2.new(1, -74, 0, 26),
placeholder ="add a brainrot...", text =""})
_0x4B8B.ClipsDescendants = true
_0x4B8B.ZIndex = 3
local _0xB50F = _0x5F39.smallButton({ _0xCF75 = _0xF353, text ="ADD", _0xB696 = UDim2.new(1, -64, 0, 68), _0x6926 = 56, _0x4BF4 = 26 })
_0xB50F.BackgroundColor3 = _0x5F39.C.ACCENT
_0xB50F.ZIndex = 3
local _0x95D7 = Instance.new("Frame", _0xF353)
_0x95D7.Position = UDim2.new(0, 8, 0, 96)
_0x95D7.Size = UDim2.new(1, -74, 0, 0)
_0x95D7.BackgroundColor3 = _0x5F39.C.ROW
_0x95D7.BorderSizePixel = 0
_0x95D7.Visible = false
_0x95D7.ZIndex = 5
_0x95D7.ClipsDescendants = true
_0x5F39.corner(_0x95D7, 7); _0x5F39.stroke(_0x95D7)
local _0xDD64 = Instance.new("UIListLayout", _0x95D7)
_0xDD64.SortOrder = Enum.SortOrder.LayoutOrder
_0xB891 = function()
_0x95D7.Visible = false
for _0xEE2A, _0x9A9D in ipairs(_0x95D7:GetChildren()) do
if _0x9A9D:IsA("TextButton") then _0x9A9D:Destroy() end
end
end
_0xBF1C = function()
for _0xEE2A, _0x9A9D in ipairs(_0x95D7:GetChildren()) do
if _0x9A9D:IsA("TextButton") then _0x9A9D:Destroy() end
end
local _0x731D = _0xE326(_0x4B8B.Text)
if _0x731D ==""then _0x95D7.Visible = false; return end
local _0x505F = _0xA270()
local _0x1308, _0xB818 = 0, 6
for _0xEE2A, _0x4130 in ipairs(_0x505F) do
if _0xE326(_0x4130):find(_0x731D, 1, true) then
_0x1308 = _0x1308 + 1
local _0xCCD6 = Instance.new("TextButton", _0x95D7)
_0xCCD6.Size = UDim2.new(1, 0, 0, 22)
_0xCCD6.BackgroundColor3 = _0x5F39.C.ROW
_0xCCD6.BorderSizePixel = 0
_0xCCD6.AutoButtonColor = true
_0xCCD6.Text ="  ".. _0x4130
_0xCCD6.TextXAlignment = Enum.TextXAlignment.Left
_0xCCD6.TextColor3 = _0x5F39.C.TEXT
_0xCCD6.Font = _0x5F39.FONT
_0xCCD6.TextSize = 12
_0xCCD6.ZIndex = 6
_0xCCD6.LayoutOrder = _0x1308
_0xCCD6.MouseButton1Click:Connect(function()
_0x4B8B.Text = _0x4130
_0xB891()
_0x499B()
end)
if _0x1308 >= _0xB818 then break end
end
end
if _0x1308 == 0 then _0x95D7.Visible = false
else _0x95D7.Visible = true; _0x95D7.Size = UDim2.new(1, -74, 0, _0x1308 * 22) end
end
local _0xF5C5 = _0x5F39.label({ _0xCF75 = _0xF353, _0xB696 = UDim2.new(0, 10, 1, -30), _0x6926 = 60, _0x4BF4 = 24, _0x0A45 = 11, muted = true })
local _0x9819 = _0x5F39.smallButton({ _0xCF75 = _0xF353, text ="IMPORT", _0xB696 = UDim2.new(1, -162, 1, -30), _0x6926 = 78, _0x4BF4 = 24, textSize = 11 })
local _0x7B9D = _0x5F39.smallButton({ _0xCF75 = _0xF353, text ="RESET", _0xB696 = UDim2.new(1, -80, 1, -30), _0x6926 = 72, _0x4BF4 = 24, textSize = 11 })
_0x7B9D.BackgroundColor3 = _0x5F39.C.DANGER
local _0xDFB8 = _0x5F39.scroll({ _0xCF75 = _0xF353, _0x995A = 100, _0xE891 = 38 })
local _0x73EB = Instance.new("UIListLayout", _0xDFB8)
_0x73EB.SortOrder = Enum.SortOrder.LayoutOrder
_0x73EB.Padding = UDim.new(0, 3)
local _0xD7B8 = Instance.new("UIPadding", _0xDFB8)
_0xD7B8.PaddingTop = UDim.new(0, 4); _0xD7B8.PaddingBottom = UDim.new(0, 4)
_0xD7B8.PaddingLeft = UDim.new(0, 4); _0xD7B8.PaddingRight = UDim.new(0, 4)
_0x73EB:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
_0xDFB8.CanvasSize = UDim2.new(0, 0, 0, _0x73EB.AbsoluteContentSize.Y + 8)
end)
_0xB32B = function()
for _0xEE2A, _0x9A9D in ipairs(_0xDFB8:GetChildren()) do
if _0x9A9D:IsA("Frame") then _0x9A9D:Destroy() end
end
local _0x0F12 = _0x7AC4()
_0xF5C5.Text = #_0x0F12 .." items"for _0xF83B, _0x4130 in ipairs(_0x0F12) do
local _0x4853 = _0x5F39.row({ _0xCF75 = _0xDFB8, _0x4BF4 = 26 })
_0x4853.Size = UDim2.new(1, -4, 0, 26)
_0x4853.LayoutOrder = _0xF83B
_0x5F39.label({ _0xCF75 = _0x4853, _0xB5EF = 0, _0x995A = 0, _0x6926 = 26, _0x4BF4 = 26, bold = true, _0x0A45 = 10,
align = Enum.TextXAlignment.Center, _0x3AB9 = _0x5F39.C.ACCENT2, text = tostring(_0xF83B) })
_0x5F39.label({ _0xCF75 = _0x4853, _0xB696 = UDim2.fromOffset(28, 0), size2 = UDim2.new(1, -112, 1, 0),
_0x0A45 = 11, text = _0x4130 })
local function _0x8D7E(_0xBC91, xoff, col)
local _0xCCD6 = _0x5F39.smallButton({ _0xCF75 = _0x4853, text = _0xBC91, _0xB696 = UDim2.new(1, xoff, 0.5, -10), _0x6926 = 24, _0x4BF4 = 20, textSize = 13 })
_0xCCD6.BackgroundColor3 = col
return _0xCCD6
end
local _0x92DF = _0x8D7E("\u{25B2}", -82, _0x5F39.C.BTN)
local _0x4B9F = _0x8D7E("\u{25BC}", -56, _0x5F39.C.BTN)
local _0xBFF1 = _0x8D7E("\u{00D7}", -28, _0x5F39.C.DANGER)
_0xBFF1.TextSize = 18
_0x92DF.MouseButton1Click:Connect(function()
if _0xF83B > 1 then
_0x0F12[_0xF83B], _0x0F12[_0xF83B - 1] = _0x0F12[_0xF83B - 1], _0x0F12[_0xF83B]
_0xDD56(); _0xB32B()
end
end)
_0x4B9F.MouseButton1Click:Connect(function()
if _0xF83B < #_0x0F12 then
_0x0F12[_0xF83B], _0x0F12[_0xF83B + 1] = _0x0F12[_0xF83B + 1], _0x0F12[_0xF83B]
_0xDD56(); _0xB32B()
end
end)
_0xBFF1.MouseButton1Click:Connect(function()
table.remove(_0x0F12, _0xF83B)
_0xDD56(); _0xB32B()
end)
end
end
_0x499B = function()
local _0x4210 = _0x4B8B.Text
if type(_0x4210) ~="string"then return end
_0x4210 = _0x4210:gsub("^%s+",""):gsub("%s+$","")
if _0x4210 ==""then return end
local _0x0F12 = _0x7AC4()
local _0x46CA = _0xE326(_0x4210)
for _0xEE2A, _0x091B in ipairs(_0x0F12) do
if _0xE326(_0x091B) == _0x46CA then
_0x521A("PRIORITY","already in list"); _0x4B8B.Text =""; _0xB891(); return
end
end
_0x0F12[#_0x0F12 + 1] = _0x4210:lower()
_0x4B8B.Text =""_0xB891()
_0xDD56(); _0xB32B()
_0x521A("PRIORITY","+ ".. _0x4210)
end
_0xB50F.MouseButton1Click:Connect(_0x499B)
_0x4B8B:GetPropertyChangedSignal("Text"):Connect(_0xBF1C)
_0x4B8B.FocusLost:Connect(function(enterPressed)
if enterPressed then _0x499B() end
task.delay(0.15, function() if _0xB891 then _0xB891() end end)
end)
_0x7B9D.MouseButton1Click:Connect(function()
local _0x0F12 = _0x7AC4()
table.clear(_0x0F12)
for _0xF83B = 1, #(_G.MonsterPriorityDefault or {}) do _0x0F12[_0xF83B] = _G.MonsterPriorityDefault[_0xF83B] end
_0xDD56(); _0xB32B()
_0x521A("PRIORITY","default list")
end)
_0x9819.MouseButton1Click:Connect(function()
local _0xE761 = Instance.new("Frame", _0xF353)
_0xE761.Size = UDim2.new(1, -12, 1, -82)
_0xE761.Position = UDim2.new(0, 6, 0, 76)
_0xE761.BackgroundColor3 = _0x5F39.C.PANEL
_0xE761.BorderSizePixel = 0
_0xE761.ZIndex = 10
_0x5F39.corner(_0xE761, 8); _0x5F39.stroke(_0xE761, _0x5F39.C.ACCENT)
local _0xEA68 = _0x5F39.textbox({ _0xCF75 = _0xE761, _0xB696 = UDim2.new(0, 6, 0, 6), size2 = UDim2.new(1, -12, 1, -44),
placeholder ='paste JSON: ["headless horseman", ...]', text = _0x1F54() or""})
_0xEA68.MultiLine = true
_0xEA68.TextYAlignment = Enum.TextYAlignment.Top
_0xEA68.TextWrapped = true
_0xEA68.Font = Enum.Font.Code
_0xEA68.ZIndex = 11
local _0x13D8 = _0xEA68:FindFirstChildOfClass("UIPadding")
if _0x13D8 then _0x13D8.PaddingRight = UDim.new(0, 6); _0x13D8.PaddingTop = UDim.new(0, 4) end
local function _0xCAAC(_0xBC91, xoff, col)
local _0xCCD6 = _0x5F39.smallButton({ _0xCF75 = _0xE761, text = _0xBC91, _0xB696 = UDim2.new(0, xoff, 1, -36), _0x6926 = 112, _0x4BF4 = 30 })
_0xCCD6.BackgroundColor3 = col
_0xCCD6.ZIndex = 11
return _0xCCD6
end
local _0x39F3 = _0xCAAC("IMPORT", 6, _0x5F39.C.ACCENT)
local _0xA192 = _0xCAAC("CANCEL", 122, _0x5F39.C.BTN)
_0x39F3.MouseButton1Click:Connect(function()
local _0x4D27 = _0x06E0(_0xEA68.Text)
if not _0x4D27 or #_0x4D27 == 0 then
_0x521A("IMPORT","no valid names"); return
end
_0x266F(_0x4D27, true)
_0xB32B()
_0xE761:Destroy()
_0x521A("IMPORT", #_0x7AC4() .." items loaded")
end)
_0xA192.MouseButton1Click:Connect(function() _0xE761:Destroy() end)
end)
_0xE380 = function(tab)
if tab == _0xA8F2 then return end
_0xA8F2 = tab
_0x4B8B.Text =""_0x4B8B.PlaceholderText = (tab =="mutation") and"add a mutation..."or"add a brainrot..."if _0xB891 then _0xB891() end
_0xF2CE()
_0xB32B()
end
_0x0F1A.MouseButton1Click:Connect(function() _0xE380("brainrot") end)
_0x292E.MouseButton1Click:Connect(function() _0xE380("mutation") end)
_0xF2CE()
_0xB32B()
enddo
local _0xFDAE
local function _0x8918()
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
_0xFDAE.Text = (_0x3523 =="clone") and"GEAR: CLONE"or"GEAR: FLASH"_0xFDAE.BackgroundColor3 = _0x5F39.C.BTN_ON
_0xFDAE.TextColor3 = Color3.fromRGB(0, 0, 0)
end
_0xFDAE = _0x1384("GEAR: FLASH", 174, _0xF333, function()
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
_G.MonsterTPMode = (_0x3523 =="clone") and"flash"or"clone"if type(_G.MonsterCfg) =="table"then _G.MonsterCfg.tpMode = _G.MonsterTPMode end
_0x8918()
pcall(_0xA1B5)
_0x521A("TP GEAR", string.upper(_G.MonsterTPMode))
end)
_0x8918()
end
_0x1384("TP SETTINGS", 218, _0xF333, function()
_0x88F1()
end)
task.delay(1.5, function()
_0x556B()
end)
endtask.spawn(function()
task.wait(5)
local _0x422E = game:GetService("Players")
local _0x9350 = _0x422E.LocalPlayer
while not _0x9350 do task.wait(); _0x9350 = _0x422E.LocalPlayer end
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x5F39 = _G.MonsterUI
if not _0x5F39 then return end
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("MonsterMainSettings")
if _0x388C then _0x388C:Destroy() end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name ="MonsterMainSettings"_0xCAAA.ResetOnSpawn = false
_0xCAAA.IgnoreGuiInset = true
_0xCAAA.DisplayOrder = 140
pcall(function() _0xCAAA.Parent = _0x1E5D end)
if not _0xCAAA.Parent then _0xCAAA.Parent = _0x0B32 endlocal _0xF333, _0xDEEB = _0x5F39.panel({
_0x4130 ="MonsterSettings",
_0xE70F ="MONSTER HUB",
_0x6926 = 390,
_0x4BF4 = 620,
_0xB5EF = 24,
_0x995A = 54,
_0xCF75 = _0xCAAA,
closable = true,
onClose = function()
_0xF333.Visible = false
end,
})
_0xF333.BackgroundTransparency = 0
_0xF333.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xF333.Visible = falselocal _0x6C8D ="ALL"local _0x6B73 =""local _0x25BE = {}
local _0xD47F = Instance.new("Frame", _0xDEEB)
_0xD47F.BackgroundTransparency = 1
_0xD47F.Size = UDim2.new(1, -12, 0, 76)
_0xD47F.Position = UDim2.fromOffset(6, 2)
local _0xC312 = Instance.new("TextBox", _0xD47F)
_0xC312.Size = UDim2.new(1, 0, 0, 30)
_0xC312.Position = UDim2.fromOffset(0, 0)
_0xC312.BackgroundColor3 = _0x5F39.C.ROW
_0xC312.BorderSizePixel = 0
_0xC312.Font = _0x5F39.FONT
_0xC312.TextSize = 13
_0xC312.TextColor3 = _0x5F39.C.TEXT
_0xC312.PlaceholderColor3 = _0x5F39.C.MUTED
_0xC312.PlaceholderText ="Search settings..."_0xC312.ClearTextOnFocus = false
_0xC312.Text =""_0x5F39.corner(_0xC312, 7)
_0x5F39.stroke(_0xC312, _0x5F39.C.STROKE, 1)
local _0x260E = Instance.new("UIPadding", _0xC312)
_0x260E.PaddingLeft = UDim.new(0, 10)
local _0xA8E5 = {}
local _0x28B9 = {"ALL","MOVEMENT","STEAL","SURVIVAL","VISUAL","KEYBINDS","UTILITY","TELEPORT"}
local _0xA80D = Instance.new("ScrollingFrame", _0xD47F)
_0xA80D.BackgroundTransparency = 1
_0xA80D.BorderSizePixel = 0
_0xA80D.Position = UDim2.fromOffset(0, 36)
_0xA80D.Size = UDim2.new(1, 0, 0, 36)
_0xA80D.ScrollBarThickness = 3
_0xA80D.ScrollingDirection = Enum.ScrollingDirection.X
_0xA80D.CanvasSize = UDim2.fromOffset(#_0x28B9 * 94, 0)
local _0xA8F7 = Instance.new("UIListLayout", _0xA80D)
_0xA8F7.FillDirection = Enum.FillDirection.Horizontal
_0xA8F7.Padding = UDim.new(0, 5)
_0xA8F7.SortOrder = Enum.SortOrder.LayoutOrder
local function _0xE47B()
for _0xEE2A, _0x2F01 in ipairs(_0x25BE) do
local _0x3848 = _0x6C8D =="ALL"or _0x2F01.category == _0x6C8D
local _0x37A4 = _0x6B73 ==""or string.find(string.lower(_0x2F01.text), _0x6B73, 1, true) ~= nil
_0x2F01.object.Visible = _0x3848 and _0x37A4
end
for _0xEE2A, _0x2F01 in ipairs(_0xA8E5) do
local _0x5D86 = _0x2F01.name == _0x6C8D
_0x2F01.button.BackgroundColor3 = _0x5D86 and _0x5F39.C.BTN_ON or _0x5F39.C.BTN
_0x2F01.button.TextColor3 = _0x5D86 and _0x5F39.C.BG or _0x5F39.C.TEXT
end
end
for _0xEE2A, _0x4130 in ipairs(_0x28B9) do
local _0xCCD6 = _0x5F39.smallButton({_0xCF75 = _0xA80D, _0x6926 = 88, _0x4BF4 = 30, text = _0x4130, textSize = 10})
_0xA8E5[#_0xA8E5 + 1] = {_0x4130 = _0x4130, button = _0xCCD6}
_0xCCD6.MouseButton1Click:Connect(function()
_0x6C8D = _0x4130
_0xE47B()
end)
end
_0xC312:GetPropertyChangedSignal("Text"):Connect(function()
_0x6B73 = string.lower(_0xC312.Text or"")
_0xE47B()
end)local _0xDFB8 = _0x5F39.scroll({ _0xCF75 = _0xDEEB, _0x995A = 82, _0xE891 = 40 })
_0xDFB8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xDFB8.BackgroundTransparency = 0
local _0x9207 = Instance.new("UIListLayout", _0xDFB8)
_0x9207.SortOrder = Enum.SortOrder.LayoutOrder
_0x9207.Padding = UDim.new(0, 7)
local _0xC5B6 = Instance.new("UIPadding", _0xDFB8)
_0xC5B6.PaddingTop = UDim.new(0, 4)
_0xC5B6.PaddingBottom = UDim.new(0, 8)
_0xC5B6.PaddingLeft = UDim.new(0, 2)
_0xC5B6.PaddingRight = UDim.new(0, 2)
local _0xA25A = _G.HubCfg and _G.HubCfg.get("mainSettings") or {}
_0xA25A.states = type(_0xA25A.states) =="table"and _0xA25A.states or {}
local _0x6151 = {}
local function _0xACC8()
if _G.HubCfg then pcall(function() _G.HubCfg.save() end) end
end
local _0x8FB2 = 0
local _0xEE47 ="MOVEMENT"local function _0x26EF(object, _0xDA7B)
_0x25BE[#_0x25BE + 1] = {
object = object,
_0x6C8D = _0xEE47,
text = string.lower(tostring(_0xDA7B or""))
}
_0xE47B()
end
local function _0x358C()
_0x8FB2 = _0x8FB2 + 1
return (_0x8FB2 - 1) * 48
end
local function _0x4586(_0xBC91)
local _0x1FCA = _0x5F39.label({
_0xCF75 = _0xDFB8,
text = _0xBC91,
bold = true,
_0x0A45 = 12,
_0x4BF4 = 30,
_0x995A = _0x358C(),
_0x3AB9 = _0x5F39.C.ACCENT,
})
_0x1FCA.LayoutOrder = _0x8FB2
_0x1FCA.Size = UDim2.new(1, -12, 0, 30)
_0x1FCA.TextSize = 13
_0x26EF(_0x1FCA, _0xBC91)
return _0x1FCA
end
local function _0xFB34(_0xDA7B, get, _0x9162)
local _0x3A0A = _0xA25A.states[_0xDA7B]
local _0x15D4 = { _0xDA7B = _0xDA7B, get = get, _0x9162 = _0x9162, touched = false }
_0x6151[#_0x6151 + 1] = _0x15D4
if type(_0x3A0A) =="boolean"then
local _0x81F9
local _0xC3B6 = pcall(function() _0x81F9 = get() end)
if _0xC3B6 and type(_0x81F9) =="boolean"and _0x81F9 ~= _0x3A0A then pcall(_0x9162) end
end
local _0x995A = _0x358C()
local _0xCCD6, _0x6388
local function _0xDE41()
local _0x035A = false
pcall(function() _0x035A = get() and true or false end)
_0xCCD6.Text = _0xDA7B .. (_0x035A and"  · ON"or"  · OFF")
_0x6388(_0x035A)
_0xCCD6.TextColor3 = _0x035A and Color3.fromRGB(0, 0, 0) or _0x5F39.C.TEXT
end
_0xCCD6, _0x6388 = _0x5F39.button({
_0xCF75 = _0xDFB8,
_0x995A = 0,
_0x4BF4 = 42,
text = _0xDA7B,
onClick = function()
_0x15D4.touched = true
pcall(_0x9162)
local _0xC3B6, _0x26C5 = pcall(get)
if _0xC3B6 and type(_0x26C5) =="boolean"then
_0xA25A.states[_0xDA7B] = _0x26C5
_0xACC8()
end
_0xDE41()
end,
})
_0xCCD6.LayoutOrder = _0x8FB2
_0xCCD6.Size = UDim2.new(1, -12, 0, 42)
_0xCCD6.TextSize = 13
_0xDE41()
_0x26EF(_0xCCD6, _0xDA7B)
return _0xCCD6, _0xDE41
end_0xEE47 ="MOVEMENT"_0x4586("── MOVEMENT ──")
_0xFB34("Walk Speed",
function() return _G.WS and _G.WS.enabled end,
function()
if _G.setWalkSpeedEnabled then
local _0x035A = not (_G.WS and _G.WS.enabled)
_G.MonsterWSEnabled = _0x035A
_G.setWalkSpeedEnabled(_0x035A)
end
end)
_0xFB34("Carpet Speed",
function() return _G.MonsterCarpetSpeedEnabled == true end,
function()
if _G.toggleCarpetSpeed then pcall(_G.toggleCarpetSpeed)
elseif _G.setCarpetSpeed then pcall(_G.setCarpetSpeed, not (_G.MonsterCarpetSpeedEnabled == true)) end
end)
_0xFB34("Float",
function() return _G.FloatEnabled == true or (_G.floatOn == true) end,
function()
if _G.toggleFloat then pcall(_G.toggleFloat)
elseif _G.setFloat then pcall(_G.setFloat, not (_G.FloatEnabled == true or _G.floatOn == true)) end
end)
_0xFB34("Infinite Jump",
function() return _G.InfiniteJumpEnabled == true end,
function()
if _G.setInfiniteJump then
pcall(_G.setInfiniteJump, not (_G.InfiniteJumpEnabled == true))
end
end)_0xEE47 ="STEAL"_0x4586("── STEAL ──")
_0xFB34("Invisible Steal",
function()
if _G.ElysiumInvisIsEnabled then
local _0xC3B6, _0x4210 = pcall(_G.ElysiumInvisIsEnabled)
if _0xC3B6 then return _0x4210 and true or false end
end
return _G.invisibleStealEnabled == true
end,
function()
if _G.ElysiumInvisToggle then pcall(_G.ElysiumInvisToggle)
elseif _G.toggleInvisibleSteal then pcall(_G.toggleInvisibleSteal) end
end)
_0xFB34("Auto Invis During Steal",
function() return _G.AutoInvisDuringSteal == true end,
function()
_G.AutoInvisDuringSteal = not (_G.AutoInvisDuringSteal == true)
if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.AutoInvisDuringSteal = _G.AutoInvisDuringSteal end
end)
_0xFB34("Auto Recover Lagback",
function() return _G.AutoRecoverLagback == true end,
function()
_G.AutoRecoverLagback = not (_G.AutoRecoverLagback == true)
if _G.ElysiumInvisConfig then _G.ElysiumInvisConfig.InvisRecoverLagback = _G.AutoRecoverLagback end
end)_0xEE47 ="SURVIVAL"_0x4586("── SURVIVAL ──")
_0xFB34("Anti Ragdoll",
function() return _G.AntiRagdollEnabled == true or _G.antiKnockbackEnabled == true end,
function()
local _0x035A = not (_G.AntiRagdollEnabled == true or _G.antiKnockbackEnabled == true)
if _G.toggleAntiRagdoll then pcall(_G.toggleAntiRagdoll, _0x035A)
elseif _0x035A and _G.enableAntiKnockback then pcall(_G.enableAntiKnockback)
elseif (not _0x035A) and _G.disableAntiKnockback then pcall(_G.disableAntiKnockback) end
end)
_0xFB34("Anti Turret",
function() return _G.AntiTurretEnabled == true end,
function()
_G.AntiTurretEnabled = not (_G.AntiTurretEnabled == true)
if _G.setAntiTurret then pcall(_G.setAntiTurret, _G.AntiTurretEnabled) end
end)_0xEE47 ="VISUAL"_0x4586("── VISUAL ──")
_0xFB34("X-Ray",
function() return _G.XRayEnabled == true end,
function()
if _G.toggleXRay then pcall(_G.toggleXRay)
elseif _G.setXRay then pcall(_G.setXRay, not (_G.XRayEnabled == true)) end
end)
_0xFB34("Subspace Mine ESP",
function() return _G.SubspaceMineESP ~= false end,
function()
_G.SubspaceMineESP = not (_G.SubspaceMineESP ~= false)
if _G.refreshMineESP then pcall(_G.refreshMineESP) end
end)_0xEE47 ="TELEPORT"_0x4586("── TELEPORT ──")
_0xFB34("TP Mode: Clone",
function() return tostring(_G.MonsterTPMode or"flash"):lower() =="clone"end,
function()
local _0x3523 = tostring(_G.MonsterTPMode or"flash"):lower()
_G.MonsterTPMode = (_0x3523 =="clone") and"flash"or"clone"if type(_G.MonsterCfg) =="table"then _G.MonsterCfg.tpMode = _G.MonsterTPMode end
end)_0xEE47 ="UTILITY"_0x4586("── UTILITY ──")
local _0x5508 = _0x5F39.button({
_0xCF75 = _0xDFB8,
_0x995A = 0,
_0x4BF4 = 42,
text ="Open Priority List",
onClick = function()
local _0xA673 = _0x9350:FindFirstChild("PlayerGui")
local _0x0CE5 = (_0xA673 and _0xA673:FindFirstChild("PriorityList"))
or (_0x1E5D and _0x1E5D:FindFirstChild("PriorityList"))
if _0x0CE5 then _0x0CE5.Visible = not _0x0CE5.Visible end
end,
})
_0x5508.LayoutOrder = (function() _0x8FB2 = _0x8FB2 + 1; return _0x8FB2 end)()
_0x5508.Size = UDim2.new(1, -12, 0, 42)
_0x5508.TextSize = 13
_0x26EF(_0x5508,"Open Priority List")
local _0x0C94 = _0x5F39.button({
_0xCF75 = _0xDFB8,
_0x995A = 0,
_0x4BF4 = 42,
text ="Open TP Settings",
onClick = function()
if type(_G.MonsterOpenTpSettings) =="function"then pcall(_G.MonsterOpenTpSettings)
elseif type(_0x88F1) =="function"then pcall(_0x88F1) end
end,
})
_0x0C94.LayoutOrder = (function() _0x8FB2 = _0x8FB2 + 1; return _0x8FB2 end)()
_0x0C94.Size = UDim2.new(1, -12, 0, 42)
_0x0C94.TextSize = 13
_0x26EF(_0x0C94,"Open TP Settings")local _0xE891 = Instance.new("Frame", _0xDEEB)
_0xE891.BackgroundTransparency = 1
_0xE891.BorderSizePixel = 0
_0xE891.AnchorPoint = Vector2.new(0, 1)
_0xE891.Position = UDim2.new(0, 6, 1, -6)
_0xE891.Size = UDim2.new(1, -12, 0, 40)
_0x5F39.button({
_0xCF75 = _0xE891,
_0x995A = 0,
_0x4BF4 = 40,
text ="SHOW ALL",
onClick = function()
_0x6C8D ="ALL"_0x6B73 =""_0xC312.Text =""_0xE47B()
for _0xEE2A, _0x9A9D in ipairs(_0xDFB8:GetChildren()) do
if _0x9A9D:IsA("Frame") or _0x9A9D:IsA("TextButton") or _0x9A9D:IsA("TextLabel") then
if _0x9A9D:GetAttribute("OrvynSearchHidden") thenend
_0x9A9D.Visible = true
end
end
end,
}).Size = UDim2.new(0.48, -4, 0, 40)
local _0x536A = _0x5F39.button({
_0xCF75 = _0xE891,
_0x995A = 0,
_0x4BF4 = 40,
text ="HIDE",
onClick = function() _0xF333.Visible = false end,
})
_0x536A.Size = UDim2.new(0.48, -4, 0, 40)
_0x536A.Position = UDim2.new(0.52, 4, 0, 0)local _0x4EF0 = Instance.new("ScreenGui")
_0x4EF0.Name ="MonsterSettingsGear"_0x4EF0.ResetOnSpawn = false
_0x4EF0.IgnoreGuiInset = true
_0x4EF0.DisplayOrder = 141
pcall(function() _0x4EF0.Parent = _0x1E5D end)
if not _0x4EF0.Parent then _0x4EF0.Parent = _0x0B32 end
local _0xB31E = _0x5F39.smallButton({
_0xCF75 = _0x4EF0,
_0x6926 = 52, _0x4BF4 = 52,
text ="⚙",
textSize = 18,
onClick = function()
_0xF333.Visible = not _0xF333.Visible
end,
})
_0xB31E.Position = UDim2.new(0, 14, 0.5, -26)
_0xB31E.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xB31E.BackgroundTransparency = 0
_0x5F39.stroke(_0xB31E, _0x5F39.C.STROKE, 1)
_G.MonsterOpenSettings = function()
_0xF333.Visible = true
end
_G.MonsterToggleSettings = function()
_0xF333.Visible = not _0xF333.Visible
end
end)task.spawn(function()
task.wait(2.5)
local _0x422E = game:GetService("Players")
local _0x307D = game:GetService("RunService")
local _0x9D61 = game:GetService("TweenService")
local _0xD50F = game:GetService("UserInputService")
local _0x9350 = _0x422E.LocalPlayer
while not _0x9350 do
task.wait()
_0x9350 = _0x422E.LocalPlayer
end
local _0x0B32 = _0x9350:WaitForChild("PlayerGui")
local _0x1E5D = (gethui and gethui()) or game:GetService("CoreGui") or _0x0B32
local _0x43A2 ="https://media.base44.com/images/public/6aedfabeacb8d81493f5d945/48c2c69f0_Screenshot2026-11-06201044.png"local _0x692D ="monster_hub_logo.png"local function _0xA18E()
if isfile and isfile(_0x692D) then
local _0xC3B6, _0xA55B = pcall(readfile, _0x692D)
if _0xC3B6 and type(_0xA55B) =="string"and #_0xA55B > 5000 then
return true
end
end
local _0x90BB = (type(request) =="function"and request)
or (type(http_request) =="function"and http_request)
or (syn and type(syn.request) =="function"and syn.request)
or (http and type(http.request) =="function"and http.request)
if not _0x90BB then
return false
end
local _0xC3B6, _0x4895 = pcall(_0x90BB, { Url = _0x43A2, Method ="GET"})
if not _0xC3B6 or type(_0x4895) ~="table"then
return false
end
local _0xDEEB = _0x4895.Body or _0x4895.body
if type(_0xDEEB) ~="string"or #_0xDEEB < 5000 then
return false
end
if writefile then
pcall(writefile, _0x692D, _0xDEEB)
return true
end
return false
end
local function _0x8CF6()
if type(getcustomasset) ~="function"then
return nil
end
if not _0xA18E() then
return nil
end
local _0xC3B6, _0xA6CA = pcall(getcustomasset, _0x692D)
if _0xC3B6 and type(_0xA6CA) =="string"and #_0xA6CA > 0 then
return _0xA6CA
end
return nil
end
pcall(function()
local _0x388C = _0x1E5D:FindFirstChild("MonsterLogoUI")
if _0x388C then
_0x388C:Destroy()
end
end)
local _0xCAAA = Instance.new("ScreenGui")
_0xCAAA.Name ="MonsterLogoUI"_0xCAAA.ResetOnSpawn = false
_0xCAAA.IgnoreGuiInset = true
_0xCAAA.DisplayOrder = 999999
_0xCAAA.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
_0xCAAA.Parent = _0x1E5D
end)
if not _0xCAAA.Parent then
_0xCAAA.Parent = _0x0B32
end
local _0xC637 = Instance.new("Frame")
_0xC637.Name ="LogoCard"_0xC637.AnchorPoint = Vector2.new(0.5, 1)
_0xC637.Position = UDim2.new(0.5, 0, 1, -18)
_0xC637.Size = UDim2.fromOffset(380, 130)
_0xC637.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xC637.BackgroundTransparency = 0
_0xC637.BorderSizePixel = 0
_0xC637.Parent = _0xCAAA
Instance.new("UICorner", _0xC637).CornerRadius = UDim.new(0, 14)
local _0x1295 = Instance.new("UIStroke", _0xC637)
_0x1295.Thickness = 2
_0x1295.Transparency = 0.15
local _0x2182 = Instance.new("Frame")
_0x2182.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_0x2182.BorderSizePixel = 0
_0x2182.Size = UDim2.fromOffset(100, 110)
_0x2182.Position = UDim2.fromOffset(10, 10)
_0x2182.ClipsDescendants = true
_0x2182.Parent = _0xC637
Instance.new("UICorner", _0x2182).CornerRadius = UDim.new(0, 12)
local _0x71A8 = Instance.new("UIStroke", _0x2182)
_0x71A8.Thickness = 2
_0x71A8.Transparency = 0.1
local _0x224F = Instance.new("ImageLabel")
_0x224F.Name ="Logo"_0x224F.BackgroundTransparency = 1
_0x224F.Size = UDim2.fromScale(1, 1)
_0x224F.Position = UDim2.fromScale(0, 0)
_0x224F.ScaleType = Enum.ScaleType.Fit
_0x224F.Parent = _0x2182
task.spawn(function()
local _0xA6CA = _0x8CF6()
if _0xA6CA then
_0x224F.Image = _0xA6CA
else
pcall(function()
_0x224F.Image = _0x43A2
end)
end
end)
local _0xE70F = Instance.new("TextLabel")
_0xE70F.Name ="Title"_0xE70F.BackgroundTransparency = 1
_0xE70F.Position = UDim2.fromOffset(122, 16)
_0xE70F.Size = UDim2.new(1, -134, 0, 38)
_0xE70F.Font = Enum.Font.GothamBlack
_0xE70F.TextSize = 28
_0xE70F.Text ="MONSTER HUB"_0xE70F.TextXAlignment = Enum.TextXAlignment.Left
_0xE70F.TextYAlignment = Enum.TextYAlignment.Center
_0xE70F.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xE70F.TextStrokeTransparency = 0.35
_0xE70F.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xE70F.Parent = _0xC637
local _0xEC71 = _0xE70F:Clone()
_0xEC71.Name ="TitleGlow"_0xEC71.TextTransparency = 0.5
_0xEC71.TextStrokeTransparency = 1
_0xEC71.ZIndex = _0xE70F.ZIndex - 1
_0xEC71.Position = _0xE70F.Position + UDim2.fromOffset(0, 2)
_0xEC71.Parent = _0xC637
local _0xBC7D = Instance.new("TextLabel")
_0xBC7D.Name ="Credits"_0xBC7D.BackgroundTransparency = 1
_0xBC7D.Position = UDim2.fromOffset(122, 58)
_0xBC7D.Size = UDim2.new(1, -134, 0, 36)
_0xBC7D.Font = Enum.Font.GothamMedium
_0xBC7D.TextSize = 13
_0xBC7D.TextXAlignment = Enum.TextXAlignment.Left
_0xBC7D.TextYAlignment = Enum.TextYAlignment.Top
_0xBC7D.TextColor3 = Color3.fromRGB(190, 190, 200)
_0xBC7D.TextStrokeTransparency = 0.55
_0xBC7D.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_0xBC7D.TextWrapped = true
_0xBC7D.Text ="https://discord.gg/KWmXUsKpk"_0xBC7D.Parent = _0xC637
local _0x49DB = Instance.new("Frame")
_0x49DB.Size = UDim2.new(1, -134, 0, 3)
_0x49DB.Position = UDim2.fromOffset(122, 108)
_0x49DB.BorderSizePixel = 0
_0x49DB.Parent = _0xC637
Instance.new("UICorner", _0x49DB).CornerRadius = UDim.new(1, 0)
local _0xDB1D = 0
_0x307D.RenderStepped:Connect(function(dt)
if not _0xC637.Parent then
return
end
_0xDB1D = (_0xDB1D + dt * 0.32) % 1
local _0x9A9D = Color3.fromHSV(_0xDB1D, 0.9, 1)
local _0x18B6 = Color3.fromHSV((_0xDB1D + 0.12) % 1, 0.85, 1)
_0xE70F.TextColor3 = _0x9A9D
_0xEC71.TextColor3 = _0x18B6
_0x1295.Color = _0x9A9D
_0x71A8.Color = _0x9A9D
_0x49DB.BackgroundColor3 = _0x9A9D
end)
local _0x1501 = _0xC637.Position
_0xC637.Position = UDim2.new(0.5, 0, 1, 40)
_0xC637.BackgroundTransparency = 1
_0x9D61:Create(_0xC637, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
Position = _0x1501,
BackgroundTransparency = 0,
}):Play()
do
local _0x809F, _0xFF4F, _0x2AE1
_0xC637.Active = true
_0xC637.InputBegan:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0x809F = true
_0xFF4F = _0xF83B.Position
_0x2AE1 = _0xC637.Position
end
end)
_0xC637.InputEnded:Connect(function(_0xF83B)
if _0xF83B.UserInputType == Enum.UserInputType.MouseButton1 or _0xF83B.UserInputType == Enum.UserInputType.Touch then
_0x809F = false
end
end)
_0xD50F.InputChanged:Connect(function(_0xF83B)
if not _0x809F then
return
end
if _0xF83B.UserInputType == Enum.UserInputType.MouseMovement or _0xF83B.UserInputType == Enum.UserInputType.Touch then
local _0x7F59 = _0xF83B.Position - _0xFF4F
_0xC637.Position = UDim2.new(_0x2AE1.X.Scale, _0x2AE1.X.Offset + _0x7F59.X, _0x2AE1.Y.Scale, _0x2AE1.Y.Offset + _0x7F59.Y)
end
end)
end
end)do
local _0x307D = game:GetService("RunService")
local _0xF370 = game:GetService("Workspace")
_G.AntiTurretEnabled = _G.AntiTurretEnabled == true
local _0x7156
local function _0xEC66(_0xFBF2)
for _0xEE2A, obj in ipairs(_0xFBF2:GetDescendants()) do
if obj:IsA("BasePart") then
local _0x1308 = obj.Name
if _0x1308:find("Turret", 1, true) or _0x1308:find("Sentry", 1, true) then
obj.LocalTransparencyModifier = 1
obj.CanCollide = false
end
end
end
end
local function _0xD78F()
if _0x7156 then _0x7156:Disconnect(); _0x7156 = nil end
end
local function _0xE52E()
if _0x7156 then return end
local _0xAACA = 0
_0x7156 = _0x307D.Heartbeat:Connect(function(dt)
if not _G.AntiTurretEnabled then return end
_0xAACA += dt
if _0xAACA < 0.35 then return end
_0xAACA = 0
pcall(_0xEC66, _0xF370)
end)
end
_G.setAntiTurret = function(_0x035A)
_G.AntiTurretEnabled = _0x035A and true or false
if _G.AntiTurretEnabled then _0xE52E() else _0xD78F() end
end
if _G.AntiTurretEnabled then _0xE52E() end
end
