local client = dofile("tests/client.lua")
local region = client.region

TRAIN, FILTERS, TRAINING_POINTS, RANK = "Train", "Filters", "Training Points: %s", "Rank"

ClassTrainerFrame = {
  TrainButton = region(TRAIN), FilterDropdown = { Text = region("") }, trainingPoints = { text = region("") },
}
function ClassTrainerFrame_Update() ClassTrainerFrame.FilterDropdown.Text:SetText(FILTERS) end
function ClassTrainerFrame_UpdateTrainingPoints() ClassTrainerFrame.trainingPoints.text:SetText(TRAINING_POINTS:format(12)) end
function ClassTrainerFrame_InitServiceButton(button, data)
  button.name:SetText(data.name)
  button.nameSubText:SetText(data.sub)
end

client.load("Windows/TrainerFrame.lua")
client.loadAddOn("Blizzard_TrainerUI")

assert(ClassTrainerFrame.TrainButton.text == "Træn")
ClassTrainerFrame_Update()
assert(ClassTrainerFrame.FilterDropdown.Text.text == "Filtre")
ClassTrainerFrame_UpdateTrainingPoints()
assert(ClassTrainerFrame.trainingPoints.text.text == "Træningspoint: 12")

local button = { name = region(""), nameSubText = region("") }
function button:UpdateNameWidth() self.measured = self.name.text end
ClassTrainerFrame_InitServiceButton(button, { name = "Fireball", sub = "(Rank 3)" })
assert(button.name.text == "Ildkugle", button.name.text)
assert(button.nameSubText.text == "(Rang 3)", button.nameSubText.text)
assert(button.measured == "Ildkugle", "the name width is measured on the Danish text")
ClassTrainerFrame_InitServiceButton(button, { name = "Unknown Spell", sub = "" })
assert(button.name.text == "Unknown Spell" and button.nameSubText.text == "")
print("ok trainer frame")
