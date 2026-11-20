B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=9.85
@EndOfDesignText@
#Region Shared Files
#CustomBuildAction: folders ready, %WINDIR%\System32\Robocopy.exe,"..\..\Shared Files" "..\Files"
'Ctrl + click to sync files: ide://run?file=%WINDIR%\System32\Robocopy.exe&args=..\..\Shared+Files&args=..\Files&FilesSync=True
#End Region

'Ctrl + click to export as zip: ide://run?File=%B4X%\Zipper.jar&Args=%PROJECT_NAME%.zip

Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
#If B4A
	Private Input As EditText
	Private Destination As EditText
	Private Active As Boolean
	Private PendingActivate As Boolean
	Private WapPushDenied As Boolean
	Private MmsDenied As Boolean
	Private compactLayout As Boolean
	Private contentLeft As Int
	Private contentW As Int
	Private pnlStatus As Panel
	Private lblStatusDot As Label
	Private lblStatus As Label
	Private btnActivate As Label
	Private btnSave As Label
	Private btnLog As Label
	Private btnExit As Label
	Private btnLang As Label
	Private btnHelp As Label
	Private logOverlay As Panel
	Private logCard As Panel
	Private logScroll As ScrollView
	Private logText As Label
	Private btnLogToggle As Label
	Private logOverlayBuilt As Boolean
	Private logTimer As Timer
	Private aboutOverlay As Panel
	Private aboutCard As Panel
	Private aboutScroll As ScrollView
	Private aboutText As Label
	Private aboutOverlayBuilt As Boolean
	Private dotRadius As Int
	Private cBg As Int
	Private cText As Int
	Private cMuted As Int
	Private cHint As Int
	Private cFieldBg As Int
	Private cFieldBorder As Int
	Private cPrimary As Int
	Private cAccent As Int
	Private cGreen As Int
	Private cAmber As Int
	Private cRed As Int
	Private cOrange As Int
#End If
End Sub

Public Sub Initialize

End Sub

'This event will be called once, before the page becomes visible.
Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
#If B4A
	InitColors
	compactLayout = Root.Height < 600dip
	Dim side As Int
	If compactLayout Then
		side = 16dip
	Else
		side = 20dip
	End If
	contentW = Min(Root.Width - side * 2, 560dip)
	contentLeft = (Root.Width - contentW) / 2

	Root.Color = cBg
	SetStatusBarColor
	BuildHeader
	BuildContent

	Input.Text = SmsConfig.SendersText
	Destination.Text = SmsConfig.DestinationsText
	Active = SmsConfig.IsActive
	RefreshUi
#End If
End Sub

Private Sub B4XPage_Appear
#If B4A
	If Active Then
		CallSubDelayed(Starter, "ShowActiveNotification")
		Dim rp As RuntimePermissions
		If WapPushDenied = False And rp.Check(rp.PERMISSION_RECEIVE_WAP_PUSH) = False Then
			rp.CheckAndRequest(rp.PERMISSION_RECEIVE_WAP_PUSH)
		Else If MmsDenied = False And rp.Check(rp.PERMISSION_RECEIVE_MMS) = False Then
			rp.CheckAndRequest(rp.PERMISSION_RECEIVE_MMS)
		End If
	End If
#End If
End Sub

#If B4A
Private Sub InitColors
	cBg = Colors.RGB(244, 247, 251)
	cText = Colors.RGB(15, 23, 42)
	cMuted = Colors.RGB(100, 116, 139)
	cHint = Colors.RGB(148, 163, 184)
	cFieldBg = Colors.RGB(243, 246, 251)
	cFieldBorder = Colors.RGB(219, 227, 239)
	cPrimary = Colors.RGB(37, 99, 235)
	cAccent = Colors.RGB(6, 182, 212)
	cGreen = Colors.RGB(52, 211, 153)
	cAmber = Colors.RGB(251, 191, 36)
	cRed = Colors.RGB(239, 68, 68)
	cOrange = Colors.RGB(249, 115, 22)
End Sub

Private Sub BuildHeader
	Dim headerH As Int
	Dim tileSize As Int
	Dim tileLeft As Int
	Dim tileTop As Int
	Dim tileRadius As Int
	Dim titleLeft As Int
	Dim titleTop As Int
	Dim titleH As Int
	Dim titleSize As Int
	Dim subtitleTop As Int
	Dim subtitleH As Int
	Dim subtitleSize As Int
	Dim chipTop As Int
	Dim chipW As Int
	Dim chipH As Int
	Dim chipRadius As Int
	Dim chipPadding As Int
	Dim dotSize As Int

	If compactLayout Then
		headerH = 112dip
		tileSize = 48dip
		tileLeft = contentLeft + 14dip
		tileTop = 14dip
		tileRadius = 14dip
		titleLeft = tileLeft + tileSize + 12dip
		titleTop = 12dip
		titleH = 26dip
		titleSize = 18
		subtitleTop = 38dip
		subtitleH = 18dip
		subtitleSize = 10.5
		chipTop = 72dip
		chipW = 196dip
		chipH = 30dip
		chipRadius = 15dip
		chipPadding = 12dip
		dotSize = 6dip
	Else
		headerH = 158dip
		tileSize = 64dip
		tileLeft = contentLeft + 20dip
		tileTop = 20dip
		tileRadius = 18dip
		titleLeft = tileLeft + tileSize + 16dip
		titleTop = 22dip
		titleH = 32dip
		titleSize = 22
		subtitleTop = 56dip
		subtitleH = 20dip
		subtitleSize = 11.5
		chipTop = 102dip
		chipW = 214dip
		chipH = 34dip
		chipRadius = 17dip
		chipPadding = 14dip
		dotSize = 8dip
	End If
	dotRadius = dotSize / 2

	Dim header As Panel
	header.Initialize("")
	Root.AddView(header, 0, 0, Root.Width, headerH)
	Dim gradient As GradientDrawable
	gradient.Initialize("TL_BR", Array As Int (cPrimary, cAccent))
	header.Background = gradient

	Dim decoSize As Int
	If compactLayout Then
		decoSize = 160dip
	Else
		decoSize = 200dip
	End If
	Dim deco As Panel
	deco.Initialize("")
	Dim decoBg As ColorDrawable
	decoBg.Initialize(Colors.ARGB(24, 255, 255, 255), decoSize / 2)
	deco.Background = decoBg
	header.AddView(deco, Root.Width - decoSize + 40dip, -decoSize / 2, decoSize, decoSize)

	Dim tile As Panel
	tile.Initialize("")
	Dim tileBg As ColorDrawable
	tileBg.Initialize(Colors.White, tileRadius)
	tile.Background = tileBg
	tile.Elevation = 2dip
	Root.AddView(tile, tileLeft, tileTop, tileSize, tileSize)

	Dim icon As ImageView
	icon.Initialize("")
	icon.Bitmap = LoadBitmap(File.DirAssets, "app_icon.png")
	icon.Gravity = Gravity.FILL
	Dim iconInset As Int
	If compactLayout Then
		iconInset = 5dip
	Else
		iconInset = 6dip
	End If
	tile.AddView(icon, iconInset, iconInset, tileSize - iconInset * 2, tileSize - iconInset * 2)

	Dim textW As Int = contentLeft + contentW - titleLeft - 16dip

	Dim lblTitle As Label
	lblTitle.Initialize("")
	lblTitle.Text = SmsConfig.Tr("brand")
	lblTitle.TextColor = Colors.White
	lblTitle.TextSize = titleSize
	lblTitle.Typeface = Typeface.DEFAULT_BOLD
	lblTitle.SingleLine = True
	lblTitle.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
	Root.AddView(lblTitle, titleLeft, titleTop, textW, titleH)

	Dim lblSubtitle As Label
	lblSubtitle.Initialize("")
	lblSubtitle.Text = SmsConfig.Tr("subtitle")
	lblSubtitle.TextColor = Colors.ARGB(200, 255, 255, 255)
	lblSubtitle.TextSize = subtitleSize
	lblSubtitle.SingleLine = True
	lblSubtitle.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
	Root.AddView(lblSubtitle, titleLeft, subtitleTop, textW, subtitleH)

	pnlStatus.Initialize("")
	Dim chipBg As ColorDrawable
	chipBg.Initialize2(Colors.ARGB(48, 255, 255, 255), chipRadius, 1dip, Colors.ARGB(64, 255, 255, 255))
	pnlStatus.Background = chipBg
	Root.AddView(pnlStatus, tileLeft, chipTop, chipW, chipH)

	lblStatusDot.Initialize("")
	lblStatus.Initialize("")
	lblStatus.TextColor = Colors.White
	lblStatus.Typeface = Typeface.DEFAULT_BOLD
	lblStatus.SingleLine = True
	lblStatus.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
	If compactLayout Then
		lblStatus.TextSize = 11
	Else
		lblStatus.TextSize = 12
	End If
	pnlStatus.AddView(lblStatusDot, chipPadding, (chipH - dotSize) / 2, dotSize, dotSize)
	pnlStatus.AddView(lblStatus, chipPadding + dotSize + 8dip, 0, chipW - chipPadding * 2 - dotSize - 8dip, chipH)

	Dim langW As Int
	Dim langH As Int
	Dim langTop As Int
	If compactLayout Then
		langW = 46dip
		langH = 30dip
		langTop = 14dip
	Else
		langW = 52dip
		langH = 34dip
		langTop = 20dip
	End If
	btnLang.Initialize("LangToggle")
	btnLang.Text = SmsConfig.Tr("lang_other")
	btnLang.TextColor = Colors.White
	btnLang.Typeface = Typeface.DEFAULT_BOLD
	btnLang.Gravity = Gravity.CENTER
	btnLang.SingleLine = True
	btnLang.TextSize = 12
	Dim langBg As ColorDrawable
	langBg.Initialize2(Colors.ARGB(48, 255, 255, 255), langH / 2, 1dip, Colors.ARGB(64, 255, 255, 255))
	btnLang.Background = langBg
	Root.AddView(btnLang, Root.Width - langW - 16dip, langTop, langW, langH)

	Dim helpTop As Int = langTop + langH + 8dip
	btnHelp.Initialize("Help")
	btnHelp.Text = SmsConfig.Tr("help_btn")
	btnHelp.TextColor = Colors.White
	btnHelp.Typeface = Typeface.DEFAULT_BOLD
	btnHelp.Gravity = Gravity.CENTER
	btnHelp.SingleLine = True
	btnHelp.TextSize = 12
	Dim helpBg As ColorDrawable
	helpBg.Initialize2(Colors.ARGB(48, 255, 255, 255), langH / 2, 1dip, Colors.ARGB(64, 255, 255, 255))
	btnHelp.Background = helpBg
	Root.AddView(btnHelp, Root.Width - langW - 16dip, helpTop, langW, langH)
End Sub

Private Sub BuildContent
	Dim headerH As Int
	Dim cardTop As Int
	Dim cardGap As Int
	Dim btnGap As Int
	Dim btnH As Int
	Dim secondaryGap As Int
	Dim secondaryH As Int
	Dim footerGap As Int
	Dim footerH As Int
	Dim bottomPad As Int

	If compactLayout Then
		headerH = 112dip
		cardTop = headerH + 12dip
		cardGap = 12dip
		btnGap = 12dip
		btnH = 46dip
		secondaryGap = 10dip
		secondaryH = 40dip
		footerGap = 10dip
		footerH = 24dip
		bottomPad = 10dip
	Else
		headerH = 158dip
		cardTop = headerH + 18dip
		cardGap = 16dip
		btnGap = 18dip
		btnH = 54dip
		secondaryGap = 12dip
		secondaryH = 46dip
		footerGap = 14dip
		footerH = 28dip
		bottomPad = 16dip
	End If

	Dim btnTop As Int = Root.Height - bottomPad - footerH - footerGap - secondaryH - secondaryGap - btnH
	Dim cardsAvail As Int = btnTop - btnGap - cardTop - cardGap
	Dim cardH As Int
	If compactLayout Then
		cardH = Max(92dip, Min(200dip, cardsAvail / 2))
	Else
		cardH = Max(96dip, Min(240dip, cardsAvail / 2))
	End If

	BuildCard(cardTop, cardH, 0)
	BuildCard(cardTop + cardH + cardGap, cardH, 1)
	BuildButton(btnTop, btnH)
	BuildSecondaryButtons(btnTop + btnH + secondaryGap, secondaryH)
	BuildFooter(Root.Height - bottomPad - footerH, footerH)
End Sub

Private Sub BuildCard (T As Int, H As Int, CardIndex As Int)
	Dim card As Panel
	card.Initialize("")
	Root.AddView(card, contentLeft, T, contentW, H)
	Dim cardBg As ColorDrawable
	If compactLayout Then
		cardBg.Initialize(Colors.White, 18dip)
	Else
		cardBg.Initialize(Colors.White, 20dip)
	End If
	card.Background = cardBg
	card.Elevation = 2dip

	Dim accentColor As Int
	If CardIndex = 0 Then
		accentColor = cPrimary
	Else
		accentColor = cAccent
	End If
	Dim accent As Panel
	accent.Initialize("")
	Dim accentBg As ColorDrawable
	accentBg.Initialize(accentColor, 2dip)
	accent.Background = accentBg

	Dim labelTop As Int
	Dim accentTop As Int
	Dim labelSize As Int
	If compactLayout Then
		accentTop = 12dip
		labelTop = 8dip
		labelSize = 13
	Else
		accentTop = 15dip
		labelTop = 12dip
		labelSize = 14
	End If
	card.AddView(accent, 16dip, accentTop, 4dip, 18dip)

	Dim lblCard As Label
	lblCard.Initialize("")
	If CardIndex = 0 Then
		lblCard.Text = SmsConfig.Tr("senders_title")
	Else
		lblCard.Text = SmsConfig.Tr("destinations_title")
	End If
	lblCard.TextColor = cText
	lblCard.TextSize = labelSize
	lblCard.Typeface = Typeface.DEFAULT_BOLD
	lblCard.SingleLine = True
	lblCard.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
	card.AddView(lblCard, 30dip, labelTop, contentW - 46dip, 24dip)

	If compactLayout = False Then
		Dim helper As Label
		helper.Initialize("")
		If CardIndex = 0 Then
			helper.Text = SmsConfig.Tr("senders_helper")
		Else
			helper.Text = SmsConfig.Tr("destinations_helper")
		End If
		helper.TextColor = cMuted
		helper.TextSize = 10
		helper.SingleLine = True
		helper.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
		card.AddView(helper, 30dip, 36dip, contentW - 46dip, 16dip)
	End If

	Dim field As EditText
	field.Initialize("")
	field.SingleLine = False
	field.Gravity = Gravity.TOP + Gravity.LEFT
	field.TextColor = cText
	field.HintColor = cHint
	Dim fieldBg As ColorDrawable
	fieldBg.Initialize2(cFieldBg, 12dip, 1dip, cFieldBorder)
	field.Background = fieldBg

	Dim fieldTop As Int
	Dim fieldH As Int
	If compactLayout Then
		fieldTop = 40dip
		fieldH = H - fieldTop - 12dip
		field.TextSize = 13
		field.Padding = Array As Int (10dip, 8dip, 10dip, 8dip)
		If CardIndex = 0 Then
			field.Hint = SmsConfig.Tr("senders_hint_compact")
		Else
			field.Hint = SmsConfig.Tr("destinations_hint_compact")
		End If
	Else
		fieldTop = 58dip
		fieldH = H - fieldTop - 14dip
		field.TextSize = 14
		field.Padding = Array As Int (12dip, 10dip, 12dip, 10dip)
		If CardIndex = 0 Then
			field.Hint = SmsConfig.Tr("senders_hint")
		Else
			field.Hint = SmsConfig.Tr("destinations_hint")
		End If
	End If
	card.AddView(field, 16dip, fieldTop, contentW - 32dip, fieldH)

	If CardIndex = 0 Then
		Input = field
	Else
		Destination = field
	End If
End Sub

Private Sub BuildButton (T As Int, H As Int)
	btnActivate.Initialize("Activate")
	btnActivate.TextColor = Colors.White
	btnActivate.Typeface = Typeface.DEFAULT_BOLD
	btnActivate.Gravity = Gravity.CENTER
	btnActivate.SingleLine = True
	If compactLayout Then
		btnActivate.TextSize = 14
	Else
		btnActivate.TextSize = 15
	End If
	Root.AddView(btnActivate, contentLeft, T, contentW, H)
End Sub

Private Sub BuildSecondaryButtons (T As Int, H As Int)
	Dim gap As Int
	If compactLayout Then
		gap = 10dip
	Else
		gap = 12dip
	End If
	Dim buttonW As Int = (contentW - gap * 2) / 3

	btnSave.Initialize("Save")
	btnSave.Text = SmsConfig.Tr("save")
	btnSave.TextColor = cPrimary
	btnSave.Typeface = Typeface.DEFAULT_BOLD
	btnSave.Gravity = Gravity.CENTER
	btnSave.SingleLine = True
	If compactLayout Then
		btnSave.TextSize = 13
	Else
		btnSave.TextSize = 14
	End If
	Dim saveBg As ColorDrawable
	saveBg.Initialize2(Colors.White, H / 2, 1dip, cFieldBorder)
	btnSave.Background = saveBg
	Root.AddView(btnSave, contentLeft, T, buttonW, H)

	btnLog.Initialize("OpenLog")
	btnLog.Text = SmsConfig.Tr("log")
	btnLog.TextColor = cMuted
	btnLog.Typeface = Typeface.DEFAULT_BOLD
	btnLog.Gravity = Gravity.CENTER
	btnLog.SingleLine = True
	btnLog.TextSize = btnSave.TextSize
	Dim logBg As ColorDrawable
	logBg.Initialize2(Colors.White, H / 2, 1dip, cFieldBorder)
	btnLog.Background = logBg
	Root.AddView(btnLog, contentLeft + buttonW + gap, T, buttonW, H)

	btnExit.Initialize("Exit")
	btnExit.Text = SmsConfig.Tr("exit")
	btnExit.TextColor = cRed
	btnExit.Typeface = Typeface.DEFAULT_BOLD
	btnExit.Gravity = Gravity.CENTER
	btnExit.SingleLine = True
	btnExit.TextSize = btnSave.TextSize
	Dim exitBg As ColorDrawable
	exitBg.Initialize2(Colors.White, H / 2, 1dip, Colors.RGB(254, 202, 202))
	btnExit.Background = exitBg
	Root.AddView(btnExit, contentLeft + (buttonW + gap) * 2, T, contentW - (buttonW + gap) * 2, H)
End Sub

Private Sub BuildFooter (T As Int, H As Int)
	Dim lblPrivacy As Label
	lblPrivacy.Initialize("Privacy")
	lblPrivacy.Text = SmsConfig.Tr("privacy_link")
	lblPrivacy.TextColor = cPrimary
	lblPrivacy.TextSize = 11
	lblPrivacy.Gravity = Gravity.CENTER
	lblPrivacy.SingleLine = True
	Root.AddView(lblPrivacy, contentLeft, T, contentW, H)
End Sub

Private Sub BuildDebugOverlay
	logOverlay.Initialize("LogOverlayDismiss")
	logOverlay.Color = Colors.ARGB(170, 15, 23, 42)
	' Must exceed the cards' elevation, otherwise Android draws them above the overlay.
	logOverlay.Elevation = 24dip
	Root.AddView(logOverlay, 0, 0, Root.Width, Root.Height)
	logOverlay.Visible = False

	Dim cardW As Int = contentW
	Dim cardH As Int = Root.Height - 64dip
	If cardH > 620dip Then cardH = 620dip
	Dim cardTop As Int = (Root.Height - cardH) / 2

	logCard.Initialize("LogCard")
	Dim cardBg As ColorDrawable
	cardBg.Initialize(Colors.White, 18dip)
	logCard.Background = cardBg
	logCard.Elevation = 8dip
	logOverlay.AddView(logCard, contentLeft, cardTop, cardW, cardH)

	Dim title As Label
	title.Initialize("")
	title.Text = SmsConfig.Tr("debug_title")
	title.TextColor = cText
	title.Typeface = Typeface.DEFAULT_BOLD
	title.TextSize = 16
	title.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL

	Dim toggleW As Int = 100dip
	btnLogToggle.Initialize("LogToggle")
	btnLogToggle.Gravity = Gravity.CENTER
	btnLogToggle.SingleLine = True
	btnLogToggle.Typeface = Typeface.DEFAULT_BOLD
	btnLogToggle.TextSize = 11
	Dim toggleBg As ColorDrawable
	toggleBg.Initialize2(Colors.White, 13dip, 1dip, cFieldBorder)
	btnLogToggle.Background = toggleBg
	logCard.AddView(btnLogToggle, cardW - 16dip - toggleW, 10dip, toggleW, 26dip)

	logCard.AddView(title, 16dip, 12dip, cardW - 32dip - toggleW - 8dip, 24dip)

	Dim hint As Label
	hint.Initialize("")
	hint.Text = SmsConfig.Tr("debug_hint")
	hint.TextColor = cMuted
	hint.TextSize = 10
	hint.SingleLine = False
	logCard.AddView(hint, 16dip, 36dip, cardW - 32dip, 26dip)

	Dim btnH As Int = 42dip
	Dim gap As Int = 10dip
	Dim buttonsTop As Int = cardH - 12dip - btnH
	Dim textTop As Int = 70dip
	Dim textH As Int = buttonsTop - 10dip - textTop

	Dim fieldBg As ColorDrawable
	fieldBg.Initialize2(cFieldBg, 10dip, 1dip, cFieldBorder)
	logScroll.Initialize(textH)
	logScroll.Background = fieldBg
	logCard.AddView(logScroll, 16dip, textTop, cardW - 32dip, textH)
	logText.Initialize("")
	logText.SingleLine = False
	logText.TextSize = 10
	logText.TextColor = cText
	logText.Typeface = Typeface.MONOSPACE
	logText.Gravity = Gravity.TOP + Gravity.LEFT
	logText.Padding = Array As Int (10dip, 8dip, 10dip, 8dip)
	logScroll.Panel.AddView(logText, 0, 0, cardW - 32dip, textH)

	Dim bw As Int = (cardW - 32dip - gap * 2) / 3
	AddLogButton("LogCopy", SmsConfig.Tr("copy"), cPrimary, 16dip, buttonsTop, bw, btnH)
	AddLogButton("LogClear", SmsConfig.Tr("clear"), cRed, 16dip + bw + gap, buttonsTop, bw, btnH)
	AddLogButton("LogClose", SmsConfig.Tr("close"), cMuted, 16dip + (bw + gap) * 2, buttonsTop, cardW - 32dip - (bw + gap) * 2, btnH)
	logOverlayBuilt = True
	RefreshLogToggle
End Sub

Private Sub AddLogButton (EventName As String, Text As String, TextColor As Int, L As Int, T As Int, W As Int, H As Int)
	Dim b As Label
	b.Initialize(EventName)
	b.Text = Text
	b.TextColor = TextColor
	b.Typeface = Typeface.DEFAULT_BOLD
	b.Gravity = Gravity.CENTER
	b.SingleLine = True
	b.TextSize = 13
	Dim bg As ColorDrawable
	bg.Initialize2(Colors.White, H / 2, 1dip, cFieldBorder)
	b.Background = bg
	logCard.AddView(b, L, T, W, H)
End Sub

Private Sub BuildAboutOverlay
	aboutOverlay.Initialize("AboutDismiss")
	aboutOverlay.Color = Colors.ARGB(170, 15, 23, 42)
	aboutOverlay.Elevation = 24dip
	Root.AddView(aboutOverlay, 0, 0, Root.Width, Root.Height)
	aboutOverlay.Visible = False

	Dim cardW As Int = contentW
	Dim cardH As Int = Root.Height - 64dip
	If cardH > 620dip Then cardH = 620dip
	Dim cardTop As Int = (Root.Height - cardH) / 2

	aboutCard.Initialize("AboutCard")
	Dim cardBg As ColorDrawable
	cardBg.Initialize(Colors.White, 18dip)
	aboutCard.Background = cardBg
	aboutCard.Elevation = 8dip
	aboutOverlay.AddView(aboutCard, contentLeft, cardTop, cardW, cardH)

	Dim closeW As Int = 90dip
	Dim title As Label
	title.Initialize("")
	title.Text = SmsConfig.Tr("about_title")
	title.TextColor = cText
	title.Typeface = Typeface.DEFAULT_BOLD
	title.TextSize = 16
	title.Gravity = Gravity.LEFT + Gravity.CENTER_VERTICAL
	aboutCard.AddView(title, 16dip, 12dip, cardW - 32dip - closeW - 8dip, 24dip)

	Dim btnAboutClose As Label
	btnAboutClose.Initialize("AboutClose")
	btnAboutClose.Text = SmsConfig.Tr("close")
	btnAboutClose.TextColor = cMuted
	btnAboutClose.Typeface = Typeface.DEFAULT_BOLD
	btnAboutClose.Gravity = Gravity.CENTER
	btnAboutClose.SingleLine = True
	btnAboutClose.TextSize = 12
	Dim closeBg As ColorDrawable
	closeBg.Initialize2(Colors.White, 13dip, 1dip, cFieldBorder)
	btnAboutClose.Background = closeBg
	aboutCard.AddView(btnAboutClose, cardW - 16dip - closeW, 10dip, closeW, 26dip)

	Dim privacyH As Int = 34dip
	Dim privacyTop As Int = cardH - 12dip - privacyH
	Dim scrollTop As Int = 48dip
	Dim scrollH As Int = privacyTop - 12dip - scrollTop

	aboutScroll.Initialize(scrollH)
	aboutCard.AddView(aboutScroll, 16dip, scrollTop, cardW - 32dip, scrollH)
	aboutText.Initialize("")
	aboutText.SingleLine = False
	aboutText.TextSize = 12.5
	aboutText.TextColor = cText
	aboutText.Gravity = Gravity.TOP + Gravity.LEFT
	aboutText.Padding = Array As Int (4dip, 4dip, 4dip, 4dip)
	aboutText.Text = SmsConfig.Tr("about_body")
	aboutScroll.Panel.AddView(aboutText, 0, 0, cardW - 32dip, scrollH)

	Dim btnPrivacy As Label
	btnPrivacy.Initialize("Privacy")
	btnPrivacy.Text = SmsConfig.Tr("privacy_link")
	btnPrivacy.TextColor = cPrimary
	btnPrivacy.Typeface = Typeface.DEFAULT_BOLD
	btnPrivacy.Gravity = Gravity.CENTER
	btnPrivacy.SingleLine = True
	btnPrivacy.TextSize = 12
	Dim privBg As ColorDrawable
	privBg.Initialize2(Colors.White, privacyH / 2, 1dip, cFieldBorder)
	btnPrivacy.Background = privBg
	aboutCard.AddView(btnPrivacy, 16dip, privacyTop, cardW - 32dip, privacyH)

	aboutOverlayBuilt = True
End Sub

Private Sub Help_Click
	If aboutOverlayBuilt = False Then BuildAboutOverlay
	aboutOverlay.Visible = True
	aboutOverlay.BringToFront
	Sleep(0)
	Dim su As StringUtils
	Dim h As Int = su.MeasureMultilineTextHeight(aboutText, aboutText.Text)
	If h < aboutScroll.Height Then h = aboutScroll.Height
	aboutText.Height = h
	aboutScroll.Panel.Height = h
	aboutScroll.ScrollPosition = 0
End Sub

Private Sub AboutDismiss_Click
	aboutOverlay.Visible = False
End Sub

Private Sub AboutCard_Click

End Sub

Private Sub AboutClose_Click
	aboutOverlay.Visible = False
End Sub

Private Sub OpenLog_Click
	If logOverlayBuilt = False Then BuildDebugOverlay
	RefreshLogToggle
	logOverlay.Visible = True
	logOverlay.BringToFront
	LoadLogText
	If logTimer.IsInitialized = False Then logTimer.Initialize("LogTimer", 2000)
	logTimer.Enabled = True
End Sub

' Keeps the newest entries on screen while the log window is open.
Private Sub LogTimer_Tick
	If logOverlay.Visible Then
		LoadLogText
	Else
		logTimer.Enabled = False
	End If
End Sub

Private Sub StopLogTimer
	If logTimer.IsInitialized Then logTimer.Enabled = False
End Sub

Private Sub B4XPage_Disappeared
#If B4A
	StopLogTimer
#End If
End Sub

' Shows the newest entries reliably: a tail of the log goes into a scroll view
' and is scrolled to the bottom, so the latest lines are always on screen.
Private Sub LoadLogText
	Dim full As String = SmsConfig.DebugLogText
	Dim su As StringUtils
	If full.Length = 0 Then
		If SmsConfig.IsLoggingEnabled Then
			logText.Text = SmsConfig.Tr("no_messages")
		Else
			logText.Text = SmsConfig.Tr("logging_off")
		End If
		logText.Height = logScroll.Height
		logScroll.Panel.Height = logScroll.Height
		logScroll.ScrollPosition = 0
		Return
	End If
	Dim lines() As String = Regex.Split(CRLF, full)
	Dim start As Int = Max(0, lines.Length - 150)
	Dim sb As StringBuilder
	sb.Initialize
	For i = start To lines.Length - 1
		If sb.Length > 0 Then sb.Append(CRLF)
		sb.Append(lines(i))
	Next
	logText.Text = sb.ToString
	Sleep(0)
	Dim h As Int = su.MeasureMultilineTextHeight(logText, logText.Text)
	If h < logScroll.Height Then h = logScroll.Height
	logText.Height = h
	logScroll.Panel.Height = h
	Sleep(0)
	logScroll.ScrollPosition = h
End Sub

Private Sub LogOverlayDismiss_Click
	logOverlay.Visible = False
	StopLogTimer
End Sub

Private Sub LogCard_Click

End Sub

Private Sub LogClose_Click
	logOverlay.Visible = False
	StopLogTimer
End Sub

Private Sub LogCopy_Click
	Try
		Dim full As String = SmsConfig.DebugLogText
		If full.Length = 0 Then full = SmsConfig.Tr("empty")
		Dim jo As JavaObject
		jo.InitializeContext
		Dim cm As JavaObject = jo.RunMethod("getSystemService", Array("clipboard"))
		Dim cd As JavaObject
		cd.InitializeStatic("android.content.ClipData")
		Dim clip As JavaObject = cd.RunMethod("newPlainText", Array("SMS Forwarder log", full))
		cm.RunMethod("setPrimaryClip", Array(clip))
		ToastMessageShow(SmsConfig.Tr("toast_log_copied"), True)
	Catch
		Log("LogCopy_Click: " & LastException)
		ToastMessageShow(SmsConfig.Tr("toast_log_copy_failed"), True)
	End Try
End Sub

Private Sub LogToggle_Click
	Dim enabled As Boolean = Not(SmsConfig.IsLoggingEnabled)
	SmsConfig.SetLoggingEnabled(enabled)
	RefreshLogToggle
	If enabled Then
		ToastMessageShow(SmsConfig.Tr("toast_logging_on"), True)
	Else
		ToastMessageShow(SmsConfig.Tr("toast_logging_off"), True)
	End If
	LoadLogText
End Sub

Private Sub RefreshLogToggle
	If SmsConfig.IsLoggingEnabled Then
		btnLogToggle.Text = SmsConfig.Tr("log_on")
		btnLogToggle.TextColor = cGreen
	Else
		btnLogToggle.Text = SmsConfig.Tr("log_off")
		btnLogToggle.TextColor = cMuted
	End If
End Sub

Private Sub LogClear_Click
	SmsConfig.ClearDebugLog
	LoadLogText
	ToastMessageShow(SmsConfig.Tr("toast_log_cleared"), True)
End Sub

Private Sub RefreshUi
	If Active Then
		lblStatus.Text = SmsConfig.Tr("status_on")
		SetRoundedColor(lblStatusDot, cGreen, dotRadius)
		SetButtonGradient(cRed, cOrange)
		btnActivate.Text = SmsConfig.Tr("activate_stop")
	Else
		lblStatus.Text = SmsConfig.Tr("status_off")
		SetRoundedColor(lblStatusDot, cAmber, dotRadius)
		SetButtonGradient(cPrimary, cAccent)
		btnActivate.Text = SmsConfig.Tr("activate_start")
	End If
End Sub

Private Sub LangToggle_Click
	If SmsConfig.Language = "ru" Then
		SmsConfig.SetLanguage("en")
	Else
		SmsConfig.SetLanguage("ru")
	End If
	RebuildUi
End Sub

' Rebuilds the page so every label follows the selected language.
Private Sub RebuildUi
	Dim senders As String = Input.Text
	Dim destinations As String = Destination.Text
	Root.RemoveAllViews
	logOverlayBuilt = False
	aboutOverlayBuilt = False
	BuildHeader
	BuildContent
	Input.Text = senders
	Destination.Text = destinations
	Active = SmsConfig.IsActive
	RefreshUi
	If Active Then CallSubDelayed(Starter, "ShowActiveNotification")
End Sub

Private Sub SetRoundedColor (View1 As View, Color1 As Int, Radius1 As Int)
	Dim cd As ColorDrawable
	cd.Initialize(Color1, Radius1)
	View1.Background = cd
End Sub

Private Sub SetButtonGradient (StartColor As Int, EndColor As Int)
	Dim gradient As GradientDrawable
	gradient.Initialize("TL_BR", Array As Int (StartColor, EndColor))
	gradient.CornerRadius = btnActivate.Height / 2
	btnActivate.Background = gradient
End Sub

Private Sub SetStatusBarColor
	Try
		Dim jo As JavaObject
		jo.InitializeContext
		Dim window As JavaObject = jo.RunMethod("getWindow", Null)
		window.RunMethod("setStatusBarColor", Array(cPrimary))
	Catch
		Log("SetStatusBarColor: " & LastException)
	End Try
End Sub

Private Sub Activate_Click
	If Active Then
		Deactivate
		ToastMessageShow(SmsConfig.Tr("toast_forward_off"), True)
		Return
	End If

	Dim senders As List = SmsConfig.ParseEntries(Input.Text)
	Dim destinations As List = SmsConfig.ParseEntries(Destination.Text)
	If senders.Size = 0 Then
		xui.MsgboxAsync(SmsConfig.Tr("need_sender"), SmsConfig.Tr("msgbox_title"))
		Return
	End If
	If CountNumbers(destinations) = 0 Then
		xui.MsgboxAsync(SmsConfig.Tr("need_destination"), SmsConfig.Tr("msgbox_title"))
		Return
	End If

	PendingActivate = True
	RequestNextPermission
End Sub

Private Sub Save_Click
	SaveSettings
	ToastMessageShow(SmsConfig.Tr("toast_saved"), True)
End Sub

Private Sub Exit_Click
	Deactivate
	ExitApplication
End Sub

Private Sub Privacy_Click
	Dim i As Intent
	i.Initialize(i.ACTION_VIEW, "https://voloptika.ru/privacy/smsfwd.html")
	StartActivity(i)
End Sub

Private Sub Deactivate
	SaveSettings
	Active = False
	SmsConfig.SetActive(False)
	RefreshUi
	CallSub(Starter, "HideNotification")
End Sub

Private Sub RequestNextPermission
	Dim rp As RuntimePermissions
	If rp.Check(rp.PERMISSION_RECEIVE_SMS) = False Then
		rp.CheckAndRequest(rp.PERMISSION_RECEIVE_SMS)
	Else If WapPushDenied = False And rp.Check(rp.PERMISSION_RECEIVE_WAP_PUSH) = False Then
		rp.CheckAndRequest(rp.PERMISSION_RECEIVE_WAP_PUSH)
	Else If MmsDenied = False And rp.Check(rp.PERMISSION_RECEIVE_MMS) = False Then
		rp.CheckAndRequest(rp.PERMISSION_RECEIVE_MMS)
	Else If rp.Check(rp.PERMISSION_SEND_SMS) = False Then
		rp.CheckAndRequest(rp.PERMISSION_SEND_SMS)
	Else If GetSdkVersion >= 33 And rp.Check(rp.PERMISSION_POST_NOTIFICATIONS) = False Then
		rp.CheckAndRequest(rp.PERMISSION_POST_NOTIFICATIONS)
	Else
		FinishActivation
	End If
End Sub

Private Sub GetSdkVersion As Int
	Dim jo As JavaObject
	jo.InitializeStatic("android.os.Build$VERSION")
	Return jo.GetField("SDK_INT")
End Sub

Private Sub B4XPage_PermissionResult (Permission As String, Result As Boolean)
	Dim rp As RuntimePermissions
	If Permission = rp.PERMISSION_POST_NOTIFICATIONS Then
		If Result = False Then
			ToastMessageShow(SmsConfig.Tr("toast_notifications"), True)
		End If
		If PendingActivate Then FinishActivation
		Return
	End If

	If Permission = rp.PERMISSION_RECEIVE_WAP_PUSH And Result = False Then
		WapPushDenied = True
		If PendingActivate Then
			ToastMessageShow(SmsConfig.Tr("toast_wap_denied"), True)
			RequestNextPermission
		End If
		Return
	End If

	If Permission = rp.PERMISSION_RECEIVE_MMS And Result = False Then
		MmsDenied = True
		If PendingActivate Then
			ToastMessageShow(SmsConfig.Tr("toast_mms_denied"), True)
			RequestNextPermission
		End If
		Return
	End If

	If PendingActivate = False Then Return
	If Result = False Then
		PendingActivate = False
		xui.MsgboxAsync(SmsConfig.Tr("need_permissions"), SmsConfig.Tr("msgbox_title"))
		Return
	End If
	RequestNextPermission
End Sub

Private Sub FinishActivation
	PendingActivate = False
	SaveSettings
	Active = True
	SmsConfig.SetActive(True)
	RefreshUi
	CallSubDelayed(Starter, "ShowActiveNotification")
	ToastMessageShow(SmsConfig.Tr("toast_forward_on"), True)
End Sub

Private Sub SaveSettings
	SmsConfig.SaveSenders(Input.Text)
	SmsConfig.SaveDestinations(Destination.Text)
End Sub

Private Sub CountNumbers (Entries As List) As Int
	Dim count As Int
	For Each entry As String In Entries
		If SmsConfig.CleanNumber(entry).Length > 0 Then count = count + 1
	Next
	Return count
End Sub
#End If
