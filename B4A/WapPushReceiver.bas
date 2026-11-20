B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Receiver
Version=9.85
@EndOfDesignText@

Sub Process_Globals

End Sub

' Receives WAP Push messages broadcast by the telephony stack as WAP_PUSH_RECEIVED.
' Non-MMS pushes require RECEIVE_WAP_PUSH; MMS notifications (application/vnd.wap.mms-message)
' require RECEIVE_MMS. Both permissions are declared and requested at runtime.
Private Sub Receiver_Receive (FirstTime As Boolean, StartingIntent As Intent)
	Try
		Dim from As String = SmsConfig.WapPushSender(StartingIntent)
		Dim lines As List = SmsConfig.WapPushDebugLines(StartingIntent, from)
		Dim isActive As Boolean = SmsConfig.IsActive
		lines.Add("active: " & isActive)
		If StartingIntent.Action <> "android.provider.Telephony.WAP_PUSH_RECEIVED" Then
			lines.Add("result: ignored, unexpected action")
		Else If isActive = False Then
			lines.Add("result: ignored, forwarding is off")
		Else
			Dim senders As List = SmsConfig.LoadSenders
			lines.Add("senders: " & SmsConfig.EntriesToText(senders))
			Dim allowed As Boolean = SmsConfig.IsSenderAllowed(from, senders)
			lines.Add("sender matched: " & allowed)
			If allowed = False Then
				lines.Add("result: ignored, sender is not in the list")
			Else
				Dim body As String = SmsConfig.DescribeWapPush(StartingIntent, from)
				Dim destinations As List = SmsConfig.LoadDestinations
				lines.Add("destinations: " & SmsConfig.EntriesToText(destinations))
				Dim sent As Int
				For Each entry As String In destinations
					Dim number As String = SmsConfig.CleanNumber(entry)
					If number.Length > 0 Then
						If SmsConfig.SendSms(number, body) Then
							lines.Add("forward " & number & ": ok")
							sent = sent + 1
						Else
							lines.Add("forward " & number & ": failed")
						End If
					End If
				Next
				lines.Add("result: sent to " & sent & " of " & destinations.Size & " entries")
			End If
		End If
		SmsConfig.LogEvent("WAP PUSH", lines)
	Catch
		Log("WapPushReceiver: " & LastException)
	End Try
End Sub
