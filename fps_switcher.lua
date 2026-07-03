-- FPS Switcher para Roblox (Synapse X / Autoexecute)
-- Alterna o limite de FPS entre 60 e 240 usando setfpscap
-- Cole este arquivo na pasta autoexecute do Synapse X

local FPS_PADRAO = 60   -- FPS que será definido ao entrar no jogo
local FPS_ALTO   = 240  -- FPS original que voltará depois

local DELAY_SEGUNDOS = 5  -- Tempo em segundos antes de voltar para 240

-- Função segura para definir FPS (compatível com Synapse X)
local function setFPS(fps)
    if setfpscap then
        setfpscap(fps)
    elseif Settings and Settings.Rendering then
        -- Fallback via UserGameSettings
        local ok, err = pcall(function()
            Settings.Rendering.FrameRateManager = 0
        end)
    end

    -- Método alternativo via UserGameSettings
    pcall(function()
        local ugs = UserSettings():GetService("UserGameSettings")
        ugs.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
    end)
end

-- Aplica o FPS desejado e notifica no chat local
local function aplicarFPS(fps)
    setfpscap(fps)
    game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
        Text = string.format("[FPS Switcher] Limite de FPS definido para: %d", fps),
        Color = Color3.fromRGB(0, 200, 100),
        Font = Enum.Font.GothamBold,
        FontSize = Enum.FontSize.Size18,
    })
end

-- Espera o jogo carregar completamente
if not game:IsLoaded() then
    game.Loaded:Wait()
end

task.wait(2) -- Aguarda a interface do jogo inicializar

-- Define para 60 FPS ao entrar
aplicarFPS(FPS_PADRAO)
print(string.format("[FPS Switcher] Definido para %d FPS. Voltando para %d em %ds...", FPS_PADRAO, FPS_ALTO, DELAY_SEGUNDOS))

-- Aguarda o delay e volta para 240
task.wait(DELAY_SEGUNDOS)
aplicarFPS(FPS_ALTO)
print(string.format("[FPS Switcher] Voltou para %d FPS.", FPS_ALTO))
