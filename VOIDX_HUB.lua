--[[
    VOIDX HUB | Roblox Studio
    LocalScript para StarterPlayer > StarterPlayerScripts
    Interface informativa; não automatiza ações nem lê dados privados de outros jogos.

    Dados dinâmicos:
      - Player.Name / DisplayName
      - leaderstats (se o próprio jogo disponibilizar)
      - Attributes do jogador (se o próprio jogo disponibilizar)
      - FPS e ping aproximado do cliente

    Para integrar no seu próprio jogo, publique os atributos abaixo no Player:
      Level, Bounty, Beli, Fragments
    Ou use uma pasta leaderstats com esses valores.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local CONFIG = {
    Name = "VOIDX HUB",
    Version = "3.0.0",
    Accent = Color3.fromRGB(224, 38, 55),
    AccentDark = Color3.fromRGB(130, 20, 34),
    Background = Color3.fromRGB(8, 8, 11),
    Panel = Color3.fromRGB(17, 17, 22),
    Panel2 = Color3.fromRGB(29, 27, 33),
    Text = Color3.fromRGB(244, 241, 255),
    Muted = Color3.fromRGB(157, 153, 174),
    Green = Color3.fromRGB(94, 220, 151),
    Red = Color3.fromRGB(255, 105, 119),
    UpdateInterval = 1,
}

local oldGui = PlayerGui:FindFirstChild("VoidXHub")
if oldGui then oldGui:Destroy() end

local function create(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties or {}) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function corner(parent, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function stroke(parent, color, transparency, thickness)
    create("UIStroke", {
        Color = color or CONFIG.Accent,
        Transparency = transparency or 0.65,
        Thickness = thickness or 1,
    }, parent)
end

local function padding(parent, amount)
    create("UIPadding", {
        PaddingTop = UDim.new(0, amount),
        PaddingBottom = UDim.new(0, amount),
        PaddingLeft = UDim.new(0, amount),
        PaddingRight = UDim.new(0, amount),
    }, parent)
end

local function label(parent, text, size, color, font)
    return create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text or "",
        TextColor3 = color or CONFIG.Text,
        TextSize = size or 14,
        Font = font or Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Size = UDim2.new(1, 0, 0, (size or 14) + 8),
        AutomaticSize = Enum.AutomaticSize.None,
    }, parent)
end

local function button(parent, text, height)
    local item = create("TextButton", {
        AutoButtonColor = true,
        BackgroundColor3 = CONFIG.Panel2,
        BorderSizePixel = 0,
        Text = text,
        TextColor3 = CONFIG.Text,
        TextSize = 12,
        TextWrapped = true,
        Font = Enum.Font.GothamMedium,
        Size = UDim2.new(1, 0, 0, height or 38),
    }, parent)
    corner(item, 9)
    return item
end

local gui = create("ScreenGui", {
    Name = "VoidXHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, PlayerGui)

local floating = create("TextButton", {
    Name = "OpenButton",
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 22, 0.42, 0),
    Size = UDim2.fromOffset(54, 54),
    BackgroundColor3 = CONFIG.AccentDark,
    BorderSizePixel = 0,
    Text = "VX",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 19,
    Font = Enum.Font.GothamBlack,
    ZIndex = 20,
}, gui)
corner(floating, 18)
stroke(floating, CONFIG.Accent, 0.15, 2)

local main = create("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(760, 500),
    BackgroundColor3 = CONFIG.Background,
    BorderSizePixel = 0,
    Visible = true,
}, gui)
corner(main, 16)
stroke(main, CONFIG.Accent, 0.35, 1.4)

local scale = create("UIScale", {Scale = 1}, main)
local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    if viewport.X < 650 or viewport.Y < 520 then
        scale.Scale = math.clamp(math.min(viewport.X / 790, viewport.Y / 550), 0.48, 0.88)
    else
        scale.Scale = 1
    end
end
updateScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local top = create("Frame", {
    Name = "Topbar",
    Size = UDim2.new(1, 0, 0, 62),
    BackgroundColor3 = CONFIG.Panel,
    BorderSizePixel = 0,
}, main)
corner(top, 16)

local topMask = create("Frame", {
    Position = UDim2.new(0, 0, 1, -14),
    Size = UDim2.new(1, 0, 0, 14),
    BackgroundColor3 = CONFIG.Panel,
    BorderSizePixel = 0,
}, top)

local brand = label(top, "VOIDX", 20, CONFIG.Text, Enum.Font.GothamBlack)
brand.Position = UDim2.fromOffset(20, 7)
brand.Size = UDim2.fromOffset(120, 25)

local subtitle = label(top, "ADVANCED INTERFACE  •  " .. CONFIG.Version, 10, CONFIG.Muted, Enum.Font.GothamBold)
subtitle.Position = UDim2.fromOffset(21, 32)
subtitle.Size = UDim2.fromOffset(180, 18)

local liveStatus = label(top, "● CLIENT ONLINE", 10, CONFIG.Green, Enum.Font.GothamBold)
liveStatus.AnchorPoint = Vector2.new(1, 0)
liveStatus.Position = UDim2.new(1, -62, 0, 21)
liveStatus.Size = UDim2.fromOffset(125, 20)
liveStatus.TextXAlignment = Enum.TextXAlignment.Right
liveStatus.Visible = false


local performance = label(top, "FPS --  |  PING --", 10, CONFIG.Muted, Enum.Font.GothamBold)
performance.AnchorPoint = Vector2.new(1, 0.5)
performance.Position = UDim2.new(1, -104, 0.5, 0)
performance.Size = UDim2.fromOffset(145, 24)
performance.TextXAlignment = Enum.TextXAlignment.Right

local minimize = create("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -52, 0.5, 0),
    Size = UDim2.fromOffset(28, 28),
    BackgroundColor3 = CONFIG.Panel2,
    BorderSizePixel = 0,
    Text = "—",
    TextColor3 = CONFIG.Text,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
}, top)
corner(minimize, 8)

local close = create("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -16, 0.5, 0),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = Color3.fromRGB(54, 35, 62),
    BorderSizePixel = 0,
    Text = "×",
    TextColor3 = CONFIG.Text,
    TextSize = 22,
    Font = Enum.Font.GothamMedium,
}, top)
corner(close, 9)

local sidebar = create("Frame", {
    Position = UDim2.fromOffset(14, 76),
    Size = UDim2.new(0, 158, 1, -90),
    BackgroundColor3 = CONFIG.Panel,
    BorderSizePixel = 0,
}, main)
corner(sidebar, 12)
padding(sidebar, 10)

local searchBox = create("TextBox", {
    Name = "Search",
    PlaceholderText = "Pesquisar abas...",
    Text = "",
    ClearTextOnFocus = false,
    BackgroundColor3 = CONFIG.Panel2,
    BorderSizePixel = 0,
    TextColor3 = CONFIG.Text,
    PlaceholderColor3 = CONFIG.Muted,
    TextSize = 11,
    Font = Enum.Font.Gotham,
    Size = UDim2.new(1, 0, 0, 34),
}, sidebar)
searchBox.LayoutOrder = 0
corner(searchBox, 8)
padding(searchBox, 9)

local navArea = create("ScrollingFrame", {
    Name = "Navigation",
    Position = UDim2.fromOffset(0, 42),
    Size = UDim2.new(1, 0, 1, -42),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = CONFIG.Accent,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, sidebar)
local navLayout = create("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, navArea)

local footer = label(main, "VOIDX HUB  •  CLIENT UI  •  " .. CONFIG.Version, 9, CONFIG.Muted)
footer.AnchorPoint = Vector2.new(1, 1)
footer.Position = UDim2.new(1, -16, 1, -4)
footer.Size = UDim2.fromOffset(250, 14)
footer.TextXAlignment = Enum.TextXAlignment.Right

local content = create("Frame", {
    Position = UDim2.fromOffset(184, 76),
    Size = UDim2.new(1, -198, 1, -90),
    BackgroundTransparency = 1,
}, main)

local pageTitle = label(content, "HOME", 19, CONFIG.Text, Enum.Font.GothamBold)
pageTitle.Position = UDim2.fromOffset(2, 0)
pageTitle.Size = UDim2.new(1, -4, 0, 30)

local pageHint = label(content, "Visão geral da sua sessão.", 11, CONFIG.Muted)
pageHint.Position = UDim2.fromOffset(3, 29)
pageHint.Size = UDim2.new(1, -6, 0, 20)

local pageHolder = create("ScrollingFrame", {
    Position = UDim2.fromOffset(0, 56),
    Size = UDim2.new(1, 0, 1, -56),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = CONFIG.Accent,
    CanvasSize = UDim2.fromOffset(0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, content)
local pageLayout = create("UIListLayout", {
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, pageHolder)

local pages = {}
local navButtons = {}
local navIndex = 0
local currentPage = nil

local function clearPage()
    for _, child in ipairs(pageHolder:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end

local function makeCard(titleText, description)
    local card = create("Frame", {
        BackgroundColor3 = CONFIG.Panel,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -5, 0, 80),
        AutomaticSize = Enum.AutomaticSize.Y,
    }, pageHolder)
    corner(card, 11)
    padding(card, 12)
    local title = label(card, titleText, 13, CONFIG.Text, Enum.Font.GothamBold)
    title.Size = UDim2.new(1, 0, 0, 21)
    local body = label(card, description or "", 11, CONFIG.Muted)
    body.Position = UDim2.fromOffset(0, 24)
    body.Size = UDim2.new(1, 0, 0, 0)
    body.AutomaticSize = Enum.AutomaticSize.Y
    body.TextWrapped = true
    body.TextYAlignment = Enum.TextYAlignment.Top
    card.Size = UDim2.new(1, -5, 0, 44)
    return card, title, body
end

local function makeStatGrid(entries)
    local wrap = create("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, -5, 0, 142),
    }, pageHolder)
    local grid = create("UIGridLayout", {
        CellSize = UDim2.new(0.5, -6, 0, 64),
        CellPadding = UDim2.fromOffset(10, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, wrap)
    for index, entry in ipairs(entries) do
        local tile = create("Frame", {
            BackgroundColor3 = CONFIG.Panel,
            BorderSizePixel = 0,
            LayoutOrder = index,
        }, wrap)
        corner(tile, 10)
        padding(tile, 10)
        local name = label(tile, entry[1], 10, CONFIG.Muted, Enum.Font.GothamMedium)
        name.Size = UDim2.new(1, 0, 0, 16)
        local value = label(tile, entry[2], 17, CONFIG.Text, Enum.Font.GothamBold)
        value.Position = UDim2.fromOffset(0, 20)
        value.Size = UDim2.new(1, 0, 0, 25)
        entry.ValueLabel = value
    end
    return entries
end

local function addPage(name, hint, icon, builder)
    pages[name] = {Hint = hint, Icon = icon, Build = builder}
    navIndex += 1
    local nav = create("TextButton", {
        Name = name .. "Button",
        LayoutOrder = navIndex,
        BackgroundColor3 = CONFIG.Panel,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 34),
        Text = icon .. "   " .. name,
        TextColor3 = CONFIG.Muted,
        TextSize = 11,
        Font = Enum.Font.GothamSemibold,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
    }, navArea)
    padding(nav, 9)
    corner(nav, 8)
    navButtons[name] = nav
    nav.MouseButton1Click:Connect(function()
        if currentPage == name then return end
        currentPage = name
        clearPage()
        pageTitle.Text = name:upper()
        pageHint.Text = hint
        for other, buttonObject in pairs(navButtons) do
            local active = other == name
            buttonObject.BackgroundColor3 = active and Color3.fromRGB(54, 38, 76) or CONFIG.Panel
            buttonObject.TextColor3 = active and CONFIG.Text or CONFIG.Muted
        end
        builder()
        pageHolder.CanvasPosition = Vector2.zero
    end)
end


searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(searchBox.Text)
    for name, nav in pairs(navButtons) do
        local visible = query == "" or string.find(string.lower(name), query, 1, true) ~= nil
        nav.Visible = visible
    end
end)

local function findValue(name)
    local attribute = LocalPlayer:GetAttribute(name)
    if attribute ~= nil then return tostring(attribute) end
    local statsFolder = LocalPlayer:FindFirstChild("leaderstats")
    if statsFolder then
        local value = statsFolder:FindFirstChild(name)
        if value and (value:IsA("StringValue") or value:IsA("IntValue") or value:IsA("NumberValue")) then
            return tostring(value.Value)
        end
    end
    return "—"
end

local homeStats = {}
local refreshStats
local fpsValue, pingValue
local function buildHome()
    homeStats = makeStatGrid({
        {"LEVEL", findValue("Level")},
        {"BOUNTY", findValue("Bounty")},
        {"BELI", findValue("Beli")},
        {"FRAGMENTS", findValue("Fragments")},
    })
    local _, _, identity = makeCard("JOGADOR", LocalPlayer.DisplayName .. "  •  @" .. LocalPlayer.Name)
    identity.Name = "PlayerIdentity"
    local _, _, status = makeCard("DESEMPENHO", "FPS: calculando...  |  Ping: calculando...")
    fpsValue, pingValue = status, status
    makeCard("DADOS DISPONÍVEIS", "Os valores aparecem quando o jogo disponibiliza Attributes ou leaderstats. O hub não inventa valores ausentes.")
    makeCard("SESSÃO", "Interface local ativa. Nenhuma ação automática é executada.")
end

addPage("HOME", "Visão geral da sua sessão.", "⌂", buildHome)

addPage("FARM", "Guias e recomendações por faixa de nível.", "✦", function()
    makeCard("COMO ESCOLHER O FARM", "Priorize a quest mais próxima do seu nível, com inimigos que você consiga derrotar rapidamente. Compare tempo por missão, deslocamento e XP recebido.")
    makeCard("FAIXAS DE PROGRESSÃO", "Início: complete quests da ilha atual. Meio: avance para a próxima área liberada quando as missões renderem menos XP. Final: compare quests de alto nível, chefes disponíveis e eventos.")
    makeCard("FRUTAS PARA FARM", "Frutas com dano em área, alcance e mobilidade costumam facilitar o PvE. Considere domínio, custo de energia e facilidade de acertar NPCs.")
    makeCard("ESTILOS E EQUIPAMENTOS", "Use o estilo de luta que você já domina e que combine com sua distribuição de atributos. Priorize sobrevivência e dano consistente.")
    makeCard("MASTERY E QUESTS", "Acompanhe o domínio da fruta/arma no próprio jogo. Alterne o alvo final da missão quando quiser evoluir uma habilidade específica.")
    makeCard("RECOMENDAÇÃO PERSONALIZADA", "Quando Level estiver disponível em Attributes ou leaderstats, use-o como referência. Este guia não consulta dados privados do Blox Fruits.")
end)


addPage("QUESTS", "Planejamento de evolução e missões.", "⚑", function()
    makeCard("ROTA DE PROGRESSÃO", "Escolha uma missão compatível com seu nível atual. Compare XP recebido, tempo para concluir, distância até o NPC e dificuldade dos inimigos. A melhor rota é a que você consegue repetir com consistência.")
    makeCard("ANTES DE COMEÇAR", "Confira se está na ilha correta, se a missão está ativa e se seus atributos combinam com sua forma principal de causar dano. Evite trocar de rota a cada poucos minutos.")
    makeCard("EVOLUÇÃO EFICIENTE", "Complete a missão até o fim, agrupe inimigos quando for seguro e aproveite chefes apenas quando estiverem disponíveis naturalmente. Não existe um número universal de nível ideal para cada jogador.")
    makeCard("DOMÍNIO", "Se quiser evoluir o domínio de uma fruta ou arma, use-a no alvo final da missão quando isso fizer sentido. Confira o progresso no próprio inventário.")
    makeCard("DICA", "Os nomes e requisitos de quests podem mudar com atualizações. Confirme os detalhes dentro do Blox Fruits.")
end)

addPage("BOSSES", "Guia de preparação para chefes.", "♜", function()
    makeCard("PREPARAÇÃO", "Antes de enfrentar um chefe, confira sua vida, energia, habilidades disponíveis e se o equipamento está adequado. Se estiver difícil, aumente sua consistência antes de tentar novamente.")
    makeCard("ESCOLHA DE BUILD", "Para PvE, dano confiável, alcance e sobrevivência costumam ser mais importantes do que combos difíceis. Ajuste seus atributos ao estilo que realmente usa.")
    makeCard("RECOMPENSAS", "Recompensas, chances de drop e tempos de reaparecimento podem mudar. Consulte o próprio jogo ou fontes oficiais atualizadas; este painel não inventa valores.")
    makeCard("EM GRUPO", "Combine quem vai chamar o chefe, quem causa dano e quem ajuda a equipe. Respeite as regras do servidor e evite atrapalhar outros jogadores.")
    makeCard("RASTREAMENTO", "O hub não procura chefes no mapa, não lê objetos privados e não informa posições em tempo real.")
end)

addPage("CHECKLIST", "Marque etapas que você já concluiu.", "☑", function()
    makeCard("SEU PROGRESSO", "Esta lista é local e serve como lembrete. As marcações não são enviadas ao jogo e podem ser perdidas ao fechar a interface.")
    local tasks = {
        "Conferir a missão adequada ao meu nível",
        "Revisar atributos e equipamento",
        "Verificar domínio da fruta ou arma",
        "Preparar barco e recursos para o mar",
        "Conferir requisitos da próxima evolução",
        "Revisar minha build antes de PvP",
    }
    for _, taskName in ipairs(tasks) do
        local item = button(pageHolder, "□   " .. taskName, 36)
        local checked = false
        item.MouseButton1Click:Connect(function()
            checked = not checked
            item.Text = (checked and "✓   " or "□   ") .. taskName
            item.TextColor3 = checked and CONFIG.Green or CONFIG.Text
            item.BackgroundColor3 = checked and Color3.fromRGB(35, 48, 43) or CONFIG.Panel2
        end)
    end
end)

addPage("SEA", "Referência de eventos marítimos.", "≈", function()
    makeCard("SEA BEAST", "Evento marítimo encontrado no oceano. Prepare dano consistente, mobilidade e espaço para desviar. A disponibilidade depende das condições do servidor.")
    makeCard("LEVIATHAN", "Atividade marítima avançada que exige preparação e cooperação. Confira os requisitos atuais dentro do jogo antes de organizar a viagem.")
    makeCard("TERRORSHARK", "Ameaça marítima que pode surgir durante exploração no mar. Mantenha recursos de cura e evite iniciar o confronto sem preparação.")
    makeCard("DICAS DE EXPLORAÇÃO", "Viaje com a equipe, observe o ambiente e confira avisos oficiais do jogo. O hub não rastreia eventos nem revela posições ocultas.")
    makeCard("STATUS", "Detecção automática desativada: um LocalScript externo ao projeto do jogo não possui acesso legítimo aos estados internos do Blox Fruits.")
end)

addPage("MIRAGE", "Informações sobre Mirage Island e Race V4.", "☾", function()
    makeCard("MIRAGE ISLAND", "A ilha é um evento especial do Terceiro Mar. Explore o oceano em equipe e observe as condições do jogo; a aparição não é garantida.")
    makeCard("BLUE GEAR", "O Blue Gear está ligado à progressão da Race V4. Siga as etapas e pistas apresentadas pelo próprio jogo.")
    makeCard("RACE V4", "A evolução depende dos requisitos e testes do jogo. Verifique raça, progresso e condições necessárias antes de iniciar.")
    makeCard("LUA E VISIBILIDADE", "O ciclo da lua pode ser relevante para certas etapas. Use os sinais visuais oficiais do jogo, sem depender de leitura de objetos privados.")
    makeCard("DETECÇÃO", "Status: indisponível neste modo Studio. A ilha só será identificada se o seu próprio projeto publicar um atributo/objeto público para isso.")
end)

addPage("FRUITS", "Comparação informativa de frutas e builds.", "❖", function()
    makeCard("PARA FARM", "Procure dano em área, alcance, mobilidade e baixo esforço para acertar grupos. O desempenho real muda conforme domínio, atributos e estilo de jogo.")
    makeCard("PARA PvP", "Considere combos, alcance, controle, mobilidade e dificuldade de execução. Uma fruta forte nas mãos de um jogador pode não ser a melhor para todos.")
    makeCard("BUILDS", "Distribua atributos de acordo com sua estratégia. Evite dividir pontos sem um objetivo; teste a build em situações diferentes.")
    makeCard("HABILIDADES", "Confira cooldowns, alcance e consumo de energia dentro do jogo. Reworks e balanceamentos podem alterar recomendações.")
    makeCard("COMPARAÇÃO", "Farm: dano em área + mobilidade. PvP: controle + combo + domínio. Não existe uma escolha universalmente melhor.")
    makeCard("COMO DECIDIR", "Teste a fruta com seu nível de domínio, sua distribuição de atributos e sua conexão. Uma fruta considerada forte pode não funcionar bem se você não gostar do estilo de jogo.")
    makeCard("ATUALIZAÇÕES", "Balanceamentos e reworks mudam o desempenho das frutas. Trate listas de tier como referência, não como regra definitiva.")
end)


addPage("PROFILE", "Resumo local da conta e da sessão.", "◉", function()
    makeCard("IDENTIDADE", LocalPlayer.DisplayName .. "  •  @" .. LocalPlayer.Name)
    makeCard("USER ID", tostring(LocalPlayer.UserId))
    makeCard("CONTA", "A idade da conta e outras informações podem não estar disponíveis em todos os contextos. Consulte as configurações oficiais do Roblox.")
    makeCard("ESTATÍSTICAS DO JOGO", "Level: " .. findValue("Level") .. "  |  Beli: " .. findValue("Beli") .. "  |  Fragments: " .. findValue("Fragments"))
    makeCard("PRIVACIDADE", "Este painel mostra somente informações básicas do próprio jogador e valores publicados pelo seu próprio jogo.")
end)

addPage("ABOUT", "Informações e créditos do projeto.", "ⓘ", function()
    makeCard("VOIDX HUB", "Interface de jogador para Roblox Studio, com visual escuro, detalhes vermelhos e navegação por categorias.")
    makeCard("VERSÃO", CONFIG.Version)
    makeCard("DESENVOLVIMENTO", "Projeto em LocalScript. Componentes visuais são criados localmente no PlayerGui.")
    makeCard("LIMITES", "Não injeta código, não executa scripts externos, não contorna sistemas de segurança e não automatiza ações em experiências de terceiros.")
    makeCard("SUPORTE", "Para usar em uma experiência própria, publique atributos e leaderstats no Player. O painel lê apenas esses dados públicos.")
end)

addPage("SETTINGS", "Preferências visuais e desempenho.", "⚙", function()
    local _, _, themeText = makeCard("TEMA", "Tema escuro com detalhes roxos — identidade padrão do VOIDX HUB.")
    local toggle = button(pageHolder, "Ocultar interface", 38)
    toggle.MouseButton1Click:Connect(function()
        main.Visible = false
        floating.Visible = true
    end)
    local accentButton = button(pageHolder, "Alternar intensidade roxa", 38)
    local bright = false
    accentButton.MouseButton1Click:Connect(function()
        bright = not bright
        local color = bright and Color3.fromRGB(190, 145, 255) or CONFIG.Accent
        for _, object in ipairs(gui:GetDescendants()) do
            if object:IsA("UIStroke") then object.Color = color end
        end
        floating.BackgroundColor3 = bright and Color3.fromRGB(130, 76, 210) or CONFIG.AccentDark
    end)
    local scaleButton = button(pageHolder, "Redimensionar interface", 38)
    local large = false
    scaleButton.MouseButton1Click:Connect(function()
        large = not large
        scale.Scale = large and math.max(0.55, scale.Scale * 0.9) or 1
        updateScale()
    end)
    makeCard("DESEMPENHO", "Atualizações de FPS e ping usam intervalo de 1 segundo. Não há loops de varredura de mapa nem automação de combate.")
    local resetButton = button(pageHolder, "Centralizar janela", 38)
    resetButton.MouseButton1Click:Connect(function()
        main.Position = UDim2.fromScale(0.5, 0.5)
    end)
    local refreshButton = button(pageHolder, "Atualizar dados do jogador", 38)
    refreshButton.MouseButton1Click:Connect(function()
        refreshStats()
        refreshButton.Text = "Dados atualizados"
        task.delay(1.2, function()
            if refreshButton and refreshButton.Parent then
                refreshButton.Text = "Atualizar dados do jogador"
            end
        end)
    end)
    makeCard("PRIVACIDADE", "O hub não envia dados, não usa webhooks e não solicita permissões externas.")
    makeCard("COMPATIBILIDADE", "Feito como LocalScript para Roblox Studio. Em jogos de terceiros, o painel só consegue mostrar informações que o cliente recebe legitimamente.")
end)

-- Dragging: mouse e toque, limitado à janela.
local dragging, dragInput, dragStart, startPosition
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

local floatingDrag, floatingStart, floatingPosition
floating.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        floatingDrag = true
        floatingStart = input.Position
        floatingPosition = floating.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then floatingDrag = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if floatingDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - floatingStart
        floating.Position = UDim2.new(
            floatingPosition.X.Scale, floatingPosition.X.Offset + delta.X,
            floatingPosition.Y.Scale, floatingPosition.Y.Offset + delta.Y
        )
    end
end)

local function showHub()
    main.Visible = true
    floating.Visible = false
end
floating.MouseButton1Click:Connect(showHub)
minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    floating.Visible = true
end)
close.MouseButton1Click:Connect(function()
    main.Visible = false
    floating.Visible = true
end)

-- FPS e ping aproximado; atualiza somente uma vez por segundo.
local frames = 0
local lastFpsUpdate = os.clock()
local currentFps = 0
RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()
    if now - lastFpsUpdate >= 1 then
        currentFps = math.floor(frames / (now - lastFpsUpdate) + 0.5)
        frames = 0
        lastFpsUpdate = now
    end
end)

local function readPing()
    local ok, result = pcall(function()
        local network = Stats:FindFirstChild("Network")
        if not network then return nil end
        local serverStats = network:FindFirstChild("ServerStatsItem")
        if not serverStats then return nil end
        local item = serverStats:FindFirstChild("Data Ping")
        if not item then return nil end
        local value = item:GetValueString()
        return tostring(value)
    end)
    return ok and result or nil
end

refreshStats = function()
    if not main.Parent then return end
    for _, entry in ipairs(homeStats) do
        entry.ValueLabel.Text = findValue(({LEVEL = "Level", BOUNTY = "Bounty", BELI = "Beli", FRAGMENTS = "Fragments"})[entry[1]] or entry[1])
    end
    local fpsText = tostring(currentFps) .. " FPS"
    local pingText = readPing() or "indisponível"
    performance.Text = "FPS " .. tostring(currentFps) .. "  |  PING " .. pingText
    if fpsValue and fpsValue.Parent then
        fpsValue.Text = "FPS: " .. fpsText .. "  |  Ping: " .. pingText
    end
end

-- HOME como página inicial.
currentPage = "HOME"
pageTitle.Text = "HOME"
pageHint.Text = pages.HOME.Hint
navButtons.HOME.BackgroundColor3 = Color3.fromRGB(54, 38, 76)
navButtons.HOME.TextColor3 = CONFIG.Text
pages.HOME.Build()
task.spawn(function()
    while gui.Parent do
        refreshStats()
        task.wait(CONFIG.UpdateInterval)
    end
end)

print("[VOIDX HUB] Interface carregada. Versão " .. CONFIG.Version)
