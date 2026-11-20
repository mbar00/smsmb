B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=StaticCode
Version=9.85
@EndOfDesignText@

Sub Process_Globals
	Private Const SENDERS_FILE As String = "senders.txt"
	Private Const DESTINATIONS_FILE As String = "destinations.txt"
	Private Const ACTIVE_FILE As String = "active.txt"
	Private Const DEBUG_LOG_FILE As String = "debug_log.txt"
	Private Const DEBUG_LOG_LIMIT As Int = 200000
	Private Const LOG_ENABLED_FILE As String = "logging.txt"
	Private Const LANG_FILE As String = "lang.txt"
End Sub

' Defaults to Russian; "en" switches the whole interface to English.
Public Sub Language As String
	If ReadSetting(LANG_FILE).Trim.ToLowerCase = "en" Then Return "en"
	Return "ru"
End Sub

Public Sub SetLanguage (Value As String)
	If Value = "en" Then
		WriteSetting(LANG_FILE, "en")
	Else
		WriteSetting(LANG_FILE, "ru")
	End If
End Sub

Public Sub Tr (Key As String) As String
	Dim ru As Boolean = Language = "ru"
	Dim body As String
	Select Case Key
		Case "brand"
			Return "SMS Forwarder"
		Case "subtitle"
			If ru Then Return "Автоматическая пересылка SMS"
			Return "Automatic SMS relay"
		Case "lang_other"
			If ru Then Return "EN"
			Return "РУС"
		Case "status_on"
			If ru Then Return "Пересылка включена"
			Return "Forwarding active"
		Case "status_off"
			If ru Then Return "Пересылка выключена"
			Return "Forwarding paused"
		Case "activate_start"
			If ru Then Return "Включить пересылку"
			Return "Start forwarding"
		Case "activate_stop"
			If ru Then Return "Остановить пересылку"
			Return "Stop forwarding"
		Case "senders_title"
			If ru Then Return "Отправители"
			Return "Senders"
		Case "destinations_title"
			If ru Then Return "Пересылать на"
			Return "Forward to"
		Case "senders_helper"
			If ru Then Return "По одному в строке: номер или имя отправителя"
			Return "One per line: number or sender name"
		Case "destinations_helper"
			If ru Then Return "По одному в строке: номер получателя"
			Return "One per line: destination number"
		Case "senders_hint_compact"
			If ru Then Return "Номер или имя, по одному в строке"
			Return "Number or name, one per line"
		Case "destinations_hint_compact"
			If ru Then Return "Номер, по одному в строке"
			Return "Number, one per line"
		Case "senders_hint"
			If ru Then Return "например, +7 900 123-45-67"
			Return "e.g. +7 900 123-45-67"
		Case "destinations_hint"
			If ru Then Return "например, +7 900 765-43-21"
			Return "e.g. +7 900 765-43-21"
		Case "save"
			If ru Then Return "Сохранить"
			Return "Save"
		Case "log"
			If ru Then Return "Лог"
			Return "Log"
		Case "exit"
			If ru Then Return "Выход"
			Return "Exit"
		Case "help_btn"
			If ru Then Return "Инфо"
			Return "Info"
		Case "about_title"
			If ru Then Return "Информация"
			Return "About"
		Case "about_body"
			If ru Then
				body = "Как это работает" & CRLF & CRLF
				body = body & "1. В поле «Отправители» укажите номера или имена отправителей, чьи SMS нужно пересылать — по одному в строке." & CRLF
				body = body & "2. В поле «Пересылать на» укажите номера получателей — по одному в строке." & CRLF
				body = body & "3. Нажмите «Включить пересылку» и разрешите доступ к SMS." & CRLF
				body = body & "4. Входящие SMS от указанных отправителей автоматически пересылаются на указанные номера." & CRLF & CRLF
				body = body & "Пересылка работает в фоне — можно переключать приложения. Входящие SMS остаются во «Входящих»." & CRLF & CRLF
				body = body & "Кнопка «Лог» показывает последние записи. «Копировать» сохраняет весь лог в буфер обмена." & CRLF & CRLF
				body = body & "Разрешения: приём SMS, приём WAP Push и MMS-уведомлений, отправка SMS." & CRLF & CRLF & CRLF & CRLF
				body = body & "Политика конфиденциальности:" & CRLF & "https://voloptika.ru/privacy/smsfwd.html" & CRLF & CRLF & CRLF & CRLF
				body = body & "Все права принадлежат АО ВОЛ-ОПТИКА-ПРО www.voloptika.ru"
				Return body
			End If
			body = "How it works" & CRLF & CRLF
			body = body & "1. In the Senders field, enter the numbers or sender names whose SMS should be forwarded - one per line." & CRLF
			body = body & "2. In the Forward to field, enter the destination numbers - one per line." & CRLF
			body = body & "3. Tap Start forwarding and allow SMS access." & CRLF
			body = body & "4. Incoming SMS from the listed senders are automatically forwarded to the listed numbers." & CRLF & CRLF
			body = body & "Forwarding runs in the background - you can switch apps. Incoming SMS stay in your inbox." & CRLF & CRLF
			body = body & "The Log button shows the latest entries. Copy copies the whole log to the clipboard." & CRLF & CRLF
			body = body & "Permissions: receive SMS, receive WAP Push and MMS notifications, send SMS." & CRLF & CRLF & CRLF & CRLF
			body = body & "Privacy policy:" & CRLF & "https://voloptika.ru/privacy/smsfwd.html" & CRLF & CRLF & CRLF & CRLF
			body = body & "All rights belong to VOL-OPTIKA-PRO JSC www.voloptika.ru"
			Return body
		Case "privacy_link"
			If ru Then Return "Политика конфиденциальности"
			Return "Privacy policy"
		Case "debug_title"
			If ru Then Return "Отладочный лог"
			Return "Debug log"
		Case "debug_hint"
			If ru Then Return "Последние записи. Копируется весь лог."
			Return "Latest entries. Copy copies the whole log."
		Case "log_on"
			If ru Then Return "Лог ВКЛ"
			Return "Logging ON"
		Case "log_off"
			If ru Then Return "Лог ВЫКЛ"
			Return "Logging OFF"
		Case "copy"
			If ru Then Return "Копировать"
			Return "Copy"
		Case "clear"
			If ru Then Return "Очистить"
			Return "Clear"
		Case "close"
			If ru Then Return "Закрыть"
			Return "Close"
		Case "no_messages"
			If ru Then Return "(сообщений пока нет)"
			Return "(no messages yet)"
		Case "logging_off"
			If ru Then Return "(логирование выключено)"
			Return "(logging is off)"
		Case "empty"
			If ru Then Return "(пусто)"
			Return "(empty)"
		Case "toast_forward_on"
			If ru Then Return "Пересылка SMS включена"
			Return "SMS forwarding enabled"
		Case "toast_forward_off"
			If ru Then Return "Пересылка SMS выключена"
			Return "SMS forwarding disabled"
		Case "toast_saved"
			If ru Then Return "Настройки сохранены"
			Return "Settings saved"
		Case "toast_log_copied"
			If ru Then Return "Лог скопирован в буфер обмена"
			Return "Log copied to clipboard"
		Case "toast_log_copy_failed"
			If ru Then Return "Не удалось скопировать лог"
			Return "Could not copy the log"
		Case "toast_log_cleared"
			If ru Then Return "Лог очищен"
			Return "Log cleared"
		Case "toast_logging_on"
			If ru Then Return "Логирование включено"
			Return "Logging enabled"
		Case "toast_logging_off"
			If ru Then Return "Логирование выключено"
			Return "Logging disabled"
		Case "toast_notifications"
			If ru Then Return "Разрешите уведомления, чтобы видеть индикатор в строке состояния"
			Return "Allow notifications to see the status bar indicator"
		Case "toast_wap_denied"
			If ru Then Return "Без этого разрешения пересылка WAP Push недоступна"
			Return "WAP Push forwarding is unavailable without this permission"
		Case "toast_mms_denied"
			If ru Then Return "Без этого разрешения не пересылаются MMS-уведомления"
			Return "MMS notifications are not forwarded without this permission"
		Case "msgbox_title"
			If ru Then Return "Пересылка SMS"
			Return "SMS forwarder"
		Case "need_sender"
			If ru Then Return "Укажите хотя бы одного отправителя."
			Return "Enter at least one sender in the SMS source field."
		Case "need_destination"
			If ru Then Return "Укажите хотя бы один номер для пересылки."
			Return "Enter at least one destination number."
		Case "need_permissions"
			If ru Then Return "Для пересылки нужны разрешения на SMS."
			Return "SMS permissions are required for forwarding."
		Case "notif_title"
			Return "SMS Forwarder"
		Case "notif_text"
			If ru Then Return "Пересылка активна. Нажмите, чтобы открыть."
			Return "Forwarding is active. Tap to open."
	End Select
	Return Key
End Sub

Public Sub SendersText As String
	Return ReadSetting(SENDERS_FILE)
End Sub

Public Sub DestinationsText As String
	Return ReadSetting(DESTINATIONS_FILE)
End Sub

Public Sub SaveSenders (Text As String)
	WriteSetting(SENDERS_FILE, Text)
End Sub

Public Sub SaveDestinations (Text As String)
	WriteSetting(DESTINATIONS_FILE, Text)
End Sub

Public Sub LoadSenders As List
	Return ParseEntries(SendersText)
End Sub

Public Sub LoadDestinations As List
	Return ParseEntries(DestinationsText)
End Sub

' Splits the input on new lines, commas and semicolons.
Public Sub ParseEntries (Text As String) As List
	Dim res As List
	res.Initialize
	If Text.Trim = "" Then Return res
	Dim parts() As String
	parts = Regex.Split("[\r\n,;]+", Text)
	For Each item As String In parts
		Dim s As String = item.Trim
		If s.Length > 0 Then res.Add(s)
	Next
	Return res
End Sub

' Numeric senders are compared by digits only (last 10 digits).
' Text senders (alphanumeric IDs such as SBERBANK) are compared by normalized text:
' case, spaces and punctuation are ignored. An entry of 3 or more letters may also
' be a fragment of the sender ID (SBER matches SBERBANK, MTS matches MTS BANK).
Public Sub IsSenderAllowed (From As String, Senders As List) As Boolean
	Dim f As String = From.Trim
	If f.Length = 0 Then Return False
	Dim fText As String = NormalizeSender(f)
	For Each entry As String In Senders
		Dim e As String = entry.Trim
		If e.Length = 0 Then Continue
		If IsNumericEntry(e) Then
			If NumbersMatch(e, f) Then Return True
		Else
			Dim eText As String = NormalizeSender(e)
			If eText.Length = 0 Or fText.Length = 0 Then Continue
			If eText = fText Then Return True
			If eText.Length >= 3 And fText.Contains(eText) Then Return True
		End If
	Next
	Return False
End Sub

' Keeps only letters and digits and uppercases the result.
Private Sub NormalizeSender (Value As String) As String
	Return Regex.Replace("[^\p{L}\p{N}]", Value.ToUpperCase, "")
End Sub

Private Sub IsNumericEntry (Value As String) As Boolean
	Dim n As String = NormalizeSender(Value)
	If n.Length = 0 Then Return False
	Return Regex.IsMatch("^[0-9]+$", n)
End Sub

' WAP Push stores the originator in the "address" extra on modern Android.
Public Sub WapPushSender (PushIntent As Intent) As String
	For Each name As String In Array As String("address", "originatingAddress", "from")
		If PushIntent.HasExtra(name) Then
			Dim value As Object = PushIntent.GetExtra(name)
			If value <> Null Then
				Dim s As String = value
				If s.Trim.Length > 0 Then Return s.Trim
			End If
		End If
	Next
	Return ""
End Sub

' The WAP Push payload is binary (WBXML service indication or similar), so the
' readable strings embedded in it (message text and links) are extracted.
Public Sub DescribeWapPush (PushIntent As Intent, FromName As String) As String
	Dim who As String = FromName
	If who.Length = 0 Then who = "unknown sender"
	Dim body As String = WapPushBody(PushIntent)
	If body.Length = 0 Then Return "WAP Push from " & who
	Return "WAP Push from " & who & ": " & body
End Sub

Private Sub WapPushBody (PushIntent As Intent) As String
	Dim extra As Object = PushIntent.GetExtra("data")
	If extra = Null Then Return ""
	Dim data() As Byte
	Try
		data = extra
	Catch
		Log("WapPushBody: unexpected payload: " & LastException)
		Return ""
	End Try
	If data.Length = 0 Then Return ""
	Return CleanPayload(data)
End Sub

' The payload is binary (WBXML), so only readable strings and links are kept.
Private Sub CleanPayload (Data() As Byte) As String
	Dim text As String = BytesToString(Data, 0, Data.Length, "UTF-8")
	text = Regex.Replace("\x{FFFD}", text, " ")
	text = Regex.Replace("\p{Cc}", text, " ")
	text = Regex.Replace("\s+", text, " ").Trim
	If text.Length > 300 Then text = text.SubString2(0, 300).Trim & "..."
	Return text
End Sub

' Everything that is known about a WAP Push intent, for the debug log.
Public Sub WapPushDebugLines (PushIntent As Intent, FromName As String) As List
	Dim lines As List
	lines.Initialize
	lines.Add("action: " & PushIntent.Action)
	lines.Add("mime type: " & IntentType(PushIntent))
	lines.Add("address: [" & FromName & "]")
	lines.Add("pduType: " & ExtraText(PushIntent, "pduType"))
	lines.Add("transactionId: " & ExtraText(PushIntent, "transactionId"))
	lines.Add("messageId: " & ExtraText(PushIntent, "messageId"))
	lines.Add("extras: " & ExtrasText(PushIntent))
	Dim extra As Object = PushIntent.GetExtra("data")
	If extra = Null Then
		lines.Add("data: <absent>")
		Return lines
	End If
	Try
		Dim data() As Byte = extra
		lines.Add("data length: " & data.Length)
		lines.Add("data hex: " & BytesToHex(data, 160))
		lines.Add("data text: [" & CleanPayload(data) & "]")
	Catch
		lines.Add("data: unsupported (" & LastException & ")")
	End Try
	Return lines
End Sub

Private Sub IntentType (PushIntent As Intent) As String
	Try
		Dim jo As JavaObject = PushIntent
		Dim t As String = jo.RunMethod("getType", Null)
		Return t
	Catch
		Return "<unavailable>"
	End Try
End Sub

Private Sub ExtraText (PushIntent As Intent, Name As String) As String
	If PushIntent.HasExtra(Name) = False Then Return "<absent>"
	Dim value As Object = PushIntent.GetExtra(Name)
	If value = Null Then Return "<null>"
	Dim s As String = value
	Return s
End Sub

Private Sub ExtrasText (PushIntent As Intent) As String
	Try
		Return PushIntent.ExtrasToString
	Catch
		Return "<unavailable>"
	End Try
End Sub

Private Sub BytesToHex (Data() As Byte, MaxBytes As Int) As String
	Dim sb As StringBuilder
	sb.Initialize
	Dim n As Int = Data.Length
	If n > MaxBytes Then n = MaxBytes
	For i = 0 To n - 1
		Dim b As Int = Bit.And(Data(i), 255)
		Dim h As String = Bit.ToHexString(b)
		If h.Length = 1 Then h = "0" & h
		If sb.Length > 0 Then sb.Append(" ")
		sb.Append(h)
	Next
	If Data.Length > MaxBytes Then sb.Append(" ...")
	Return sb.ToString
End Sub

' Debug log: every incoming message is written here without filtering.
Public Sub LogEvent (Tag As String, Lines As List)
	If IsLoggingEnabled = False Then Return
	Try
		Dim sb As StringBuilder
		sb.Initialize
		sb.Append(DateTime.Date(DateTime.Now) & " " & DateTime.Time(DateTime.Now) & "  " & Tag)
		sb.Append(CRLF)
		For Each line As String In Lines
			sb.Append("  " & line).Append(CRLF)
		Next
		sb.Append(CRLF)
		Dim current As String = DebugLogText
		current = current & sb.ToString
		If current.Length > DEBUG_LOG_LIMIT Then current = current.SubString(current.Length - DEBUG_LOG_LIMIT)
		WriteSetting(DEBUG_LOG_FILE, current)
	Catch
		Log("SmsConfig.LogEvent: " & LastException)
	End Try
End Sub

Public Sub DebugLogText As String
	Return ReadSetting(DEBUG_LOG_FILE)
End Sub

Public Sub IsLoggingEnabled As Boolean
	Return ReadSetting(LOG_ENABLED_FILE).Trim <> "0"
End Sub

Public Sub SetLoggingEnabled (Value As Boolean)
	If Value Then
		WriteSetting(LOG_ENABLED_FILE, "1")
	Else
		WriteSetting(LOG_ENABLED_FILE, "0")
	End If
End Sub

Public Sub ClearDebugLog
	WriteSetting(DEBUG_LOG_FILE, "")
End Sub

Public Sub EntriesToText (Items As List) As String
	Dim sb As StringBuilder
	sb.Initialize
	For Each item As String In Items
		If sb.Length > 0 Then sb.Append(", ")
		sb.Append(item)
	Next
	Return sb.ToString
End Sub

Public Sub CleanNumber (Number As String) As String
	Dim t As String = Number.Trim
	Dim digits As String = Regex.Replace("[^0-9]", t, "")
	If digits.Length = 0 Then Return ""
	If t.StartsWith("+") Then Return "+" & digits
	Return digits
End Sub

' Uses SmsManager directly so long messages are split into several parts.
Public Sub SendSms (Number As String, Text As String) As Boolean
	If Number = "" Or Text = "" Then Return False
	Try
		Dim jo As JavaObject
		jo.InitializeStatic("android.telephony.SmsManager")
		Dim sm As JavaObject = jo.RunMethod("getDefault", Null)
		Dim parts As JavaObject = sm.RunMethod("divideMessage", Array(Text))
		sm.RunMethod("sendMultipartTextMessage", Array(Number, Null, parts, Null, Null))
		Return True
	Catch
		Log("SmsConfig.SendSms: " & LastException)
		Return False
	End Try
End Sub

Public Sub SetActive (Value As Boolean)
	If Value Then
		WriteSetting(ACTIVE_FILE, "1")
	Else
		WriteSetting(ACTIVE_FILE, "0")
	End If
End Sub

Public Sub IsActive As Boolean
	Return ReadSetting(ACTIVE_FILE).Trim = "1"
End Sub

Private Sub NumbersMatch (A As String, B As String) As Boolean
	Dim na As String = Regex.Replace("[^0-9]", A, "")
	Dim nb As String = Regex.Replace("[^0-9]", B, "")
	If na.Length = 0 Or nb.Length = 0 Then Return False
	If na.Length >= 10 And nb.Length >= 10 Then Return na.SubString(na.Length - 10) = nb.SubString(nb.Length - 10)
	Return na = nb
End Sub

Private Sub ReadSetting (FileName As String) As String
	If File.Exists(File.DirInternal, FileName) Then Return File.ReadString(File.DirInternal, FileName)
	Return ""
End Sub

Private Sub WriteSetting (FileName As String, Value As String)
	File.WriteString(File.DirInternal, FileName, Value)
End Sub
