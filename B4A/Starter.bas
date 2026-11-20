B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Service
Version=9.85
@EndOfDesignText@
#Region  Service Attributes 
	#StartAtBoot: False
	#ExcludeFromLibrary: True
#End Region

Sub Process_Globals
	Private SmsI As SmsInterceptor
	Private Const NOTIFICATION_ID As Int = 101
End Sub

Sub Service_Create
	SmsI.Initialize("SmsI")
	If SmsConfig.IsActive Then ShowActiveNotification
End Sub

Sub Service_Start (StartingIntent As Intent)
	Service.StopAutomaticForeground 'Starter service can start in the foreground state in some edge cases.
	If SmsConfig.IsActive Then ShowActiveNotification
End Sub

Sub SmsI_MessageReceived (From As String, Body As String) As Boolean
	Dim lines As List
	lines.Initialize
	lines.Add("from: [" & From & "]")
	lines.Add("body: [" & Body & "]")
	lines.Add("body length: " & Body.Length)
	Try
		Dim isActive As Boolean = SmsConfig.IsActive
		lines.Add("active: " & isActive)
		If isActive Then
			Dim senders As List = SmsConfig.LoadSenders
			lines.Add("senders: " & SmsConfig.EntriesToText(senders))
			Dim allowed As Boolean = SmsConfig.IsSenderAllowed(From, senders)
			lines.Add("sender matched: " & allowed)
			If allowed Then
				Dim destinations As List = SmsConfig.LoadDestinations
				lines.Add("destinations: " & SmsConfig.EntriesToText(destinations))
				Dim sent As Int
				For Each entry As String In destinations
					Dim number As String = SmsConfig.CleanNumber(entry)
					If number.Length > 0 Then
						If SmsConfig.SendSms(number, Body) Then
							lines.Add("forward " & number & ": ok")
							sent = sent + 1
						Else
							lines.Add("forward " & number & ": failed")
						End If
					End If
				Next
				lines.Add("result: sent to " & sent & " of " & destinations.Size & " entries")
			Else
				lines.Add("result: ignored, sender is not in the list")
			End If
		Else
			lines.Add("result: ignored, forwarding is off")
		End If
	Catch
		lines.Add("error: " & LastException)
		Log("SmsI_MessageReceived: " & LastException)
	End Try
	SmsConfig.LogEvent("SMS", lines)
	Return False
End Sub

Sub Service_TaskRemoved
	'This event will be raised when the user removes the app from the recent apps list.
End Sub

'Return true to allow the OS default exceptions handler to handle the uncaught exception.
Sub Application_Error (Error As Exception, StackTrace As String) As Boolean
	Return True
End Sub

Sub Service_Destroy
	SmsI.StopListening
End Sub

' Keeps the process alive while forwarding is enabled and shows a status bar indicator.
Public Sub ShowActiveNotification
	If SmsConfig.IsActive = False Then
		Service.StopForeground(NOTIFICATION_ID)
		Return
	End If
	Try
		Dim n As Notification
		n.Initialize2(n.IMPORTANCE_LOW)
		n.Icon = "notification_icon"
		n.Sound = False
		n.Vibrate = False
		n.Light = False
		n.OnGoingEvent = True
		n.SetInfo(SmsConfig.Tr("notif_title"), SmsConfig.Tr("notif_text"), Main)
		Service.StartForeground(NOTIFICATION_ID, n)
	Catch
		Log("ShowActiveNotification: " & LastException)
	End Try
End Sub

Public Sub HideNotification
	Try
		Service.StopForeground(NOTIFICATION_ID)
	Catch
		Log("HideNotification: " & LastException)
	End Try
End Sub
