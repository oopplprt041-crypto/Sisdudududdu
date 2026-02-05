-- สร้าง Instance หลัก
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner_Main = Instance.new("UICorner")
local Title = Instance.new("TextLabel")
local ToggleBtn = Instance.new("TextButton") -- ปุ่มเปิด/ปิด (พับ)
local ContentFrame = Instance.new("Frame") -- ส่วนเนื้อหาที่จะถูกซ่อน
local InstantTakeBtn = Instance.new("TextButton")
local UICorner_Btn = Instance.new("UICorner")

-- ตั้งค่า ScreenGui
ScreenGui.Name = "GeminiPremiumGUI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- ตั้งค่า MainFrame
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -100, 0.4, -75)
MainFrame.Size = UDim2.new(0, 220, 0, 140) -- ปรับขนาดเล็กน้อย
MainFrame.Active = true
MainFrame.Draggable = true

UICorner_Main.CornerRadius = UDim.new(0, 8)
UICorner_Main.Parent = MainFrame

-- หัวข้อเมนู (Title)
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 10, 0, 0)
Title.Size = UDim2.new(0, 150, 0, 35)
Title.Font = Enum.Font.GothamBold
Title.Text = "Gemini Control"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- ปุ่มพับเมนู (Minimize)
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = MainFrame
ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ToggleBtn.Position = UDim2.new(1, -30, 0, 5)
ToggleBtn.Size = UDim2.new(0, 25, 0, 25)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "_"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14

local UICorner_Min = Instance.new("UICorner")
UICorner_Min.CornerRadius = UDim.new(0, 6)
UICorner_Min.Parent = ToggleBtn

-- ContentFrame (เอาไว้ใส่ปุ่มต่างๆ เพื่อให้พับหายไปได้พร้อมกัน)
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundTransparency = 1
ContentFrame.Position = UDim2.new(0, 0, 0, 35)
ContentFrame.Size = UDim2.new(1, 0, 1, -35)

-- ปุ่ม Instant Take
InstantTakeBtn.Name = "InstantTakeBtn"
InstantTakeBtn.Parent = ContentFrame
InstantTakeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
InstantTakeBtn.Position = UDim2.new(0.1, 0, 0.2, 0)
InstantTakeBtn.Size = UDim2.new(0.8, 0, 0, 45)
InstantTakeBtn.Font = Enum.Font.GothamSemibold
InstantTakeBtn.Text = "Instant Take: OFF"
InstantTakeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InstantTakeBtn.TextSize = 14

UICorner_Btn.CornerRadius = UDim.new(0, 6)
UICorner_Btn.Parent = InstantTakeBtn

-------------------------
-- ระบบพับเมนู (Minimize) --
-------------------------
local isMinimized = false
ToggleBtn.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	if isMinimized then
		ContentFrame.Visible = false
		MainFrame:TweenSize(UDim2.new(0, 220, 0, 35), "Out", "Quart", 0.3, true)
		ToggleBtn.Text = "+"
	else
		MainFrame:TweenSize(UDim2.new(0, 220, 0, 140), "Out", "Quart", 0.3, true)
		task.wait(0.2) -- รอให้ขยายเกือบเสร็จค่อยโชว์ปุ่ม
		ContentFrame.Visible = true
		ToggleBtn.Text = "_"
	end
end)

-------------------------
-- ระบบ Instant Take ----
-------------------------
local isEnabled = false

InstantTakeBtn.MouseButton1Click:Connect(function()
	isEnabled = not isEnabled
	
	if isEnabled then
		InstantTakeBtn.Text = "Instant Take: ON"
		InstantTakeBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 40)
		
		task.spawn(function()
			while isEnabled do
				for _, obj in pairs(workspace:GetDescendants()) do
					if obj:IsA("ProximityPrompt") then
						obj.HoldDuration = 0
					end
				end
				task.wait(1)
			end
		end)
	else
		InstantTakeBtn.Text = "Instant Take: OFF"
		InstantTakeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		
		for _, obj in pairs(workspace:GetDescendants()) do
			if obj:IsA("ProximityPrompt") then
				obj.HoldDuration = 1 -- กลับเป็นค่ามาตรฐาน
			end
		end
	end
end)

