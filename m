Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036394;
	b=IUqazYDMKeLWs8kEkbxwhB588rgNrwDQHS1QO1ex/hGaOVuFvaf4XdHbfv+6mthkyed7
	 LIPC4MqRdWiy+/BXn9CnwMr6vsKi4B2cBNheIcPi6WUtoCpKqd3AcfZUC80riAvgc6cmK
	 yyQyKN2kfzYGsZ7VdvDPpOcFlti3gLdlthAsEB8aVGaEFhZ/GLs84/ryVBNOnczQPEgAN
	 SdKUoV8C85fyTuHiIIv0clRJjS+RW7Ltkn36D/TdUmRAlyT3td+r/zBf13/89DhYFcTJT
	 MowVynkuNzy6PExLursga8G4FXCXszV6VK8ytrI+1exb3vyouFJPpy4APkP9zHjx3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Reply-To:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=Fa/0x0psHKeow7AEqnfD2uSBf/cdPJKFdrW4KFmMPRc=;
	b=U/OCN4zudHCdN4r4cz2Z75YqgP9pZiHb2/KNpw9vBS7N3eiGK3NWdgiOzoQ9Sqqo9FwF
	 6brHWOaxaKxT8NWpj44EMxy3soZRO0w+O8PDbNBjmYcKy7BGNCz7gkp4wj8LWVm6BuhWi
	 ZXovUtjLZQ0a1MD1VVqOxWbbX7/NQM7NXGxBu9ZVhnlwaC26u7WL7K5CYcqQPq+fAsklT
	 1kJY+MG3naXWlmHb9xLKRm8yaq9o5oCQJoHrJQeXBOisuwS3VUUmPZiV4roe6NBoXYsZh
	 pRwcydhbImSUTbxF40Rhe6YZcG60i1n0YysoqP3FbMXZPKTIYU+NZdzDQ68M7k2DAxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mvista.com;
	spf=pass smtp.mailfrom=mvista.com;
	dkim=pass header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=V5G2UyCg;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A490F606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A490F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mvista.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mvista.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mvista.com header.i=@mvista.com header.a=rsa-sha256 header.s=google header.b=V5G2UyCg
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-51484a13149so1474670fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798036392; x=1798641192; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:reply-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fa/0x0psHKeow7AEqnfD2uSBf/cdPJKFdrW4KFmMPRc=;
        b=V5G2UyCgEVjyWJTobTmHc9C9JcnagmC1W53G3Df4bUnC2YClxVBa/2BFalMtxslRVi
         rX2pGlMh9Oma481MIqcI4P2FMuqzWxQMDdixcRpefj/CAbgY+N9hRapEXZAUs+a9xfAp
         aurMls+ugPZyVoXIInRvIR2juMUjmEaenpLWw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036392; x=1798641192;
        h=content-disposition:content-type:mime-version:reply-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fa/0x0psHKeow7AEqnfD2uSBf/cdPJKFdrW4KFmMPRc=;
        b=IsEroC0tLKxt3rKz63+GYjo3Dz9RmVK52z5xoORyo54IrEKxhz7KHcpDs9iGBRtSQZ
         bIChQu+EgoY/LpaezD9d74D3nLVmKeU2X3lduDlYzwPSzfUzLHjF2Tcx68W2OsvGrevh
         9dUukHaN1GOmWLtHrCVSC9aadJQnZAj4Nsv5Lx/7ODbA8+u5GPqi50Nv0+IXFH7B43gX
         kPtlExsMH1beKzmtklIs4KD4yDUWwHAtLO/xp3AYBHWfaECkaws08DflciuqGBFAHX8a
         zt6/Q8LaTQxC4Cem/UsmdyO8Y2DRtn4hxY6bCY9SZwONfsfjMfZWj52mMHdeMh4pWE6p
         58og==
X-Gm-Message-State: AB4q+uE34W6wxaytb5iYdla+NeSQMcM3Z7dx6dvOnYDNxzhp6dVhPtyU
	IApLy6s6xvKmfiIKEgnsstGM4deUUVkhP009C9Ub1262KGN7N0hcNU0kQ+zXztghVqrac5OINk6
	6l/1Ghls=
X-Gm-Gg: AZFdTZfkoPckEh1ee601D4drbzT3dDjI49RD7NFKodYFUERFseporNbe6OeMvB2Nr4K
	ID7oE3TPnMrVw0hhTHhyrrUq7wfTYCpOaYb6x1Wggh/5CX9KyZcvDyV8n/4NGAr8661YqAzVlbK
	gY1XwybFlmP37Yh2dKQDfIkDUFerWcijZadzzULW/9w/uNrX8GoGtjYR0ltfutRHzbdUy69fI+H
	dub0ZKpLZznLugeNvEHtWxiL6cvj3vQK5KBG3c/KJwRyMSqGmIrQu0BkIJQn9w3pM9xIjw8i1p4
	shesdNCj1c8Bs7bQJemK6KM0C4x+fP+cc+1F8n36SVpiSN4MbKMbTAmDPAcfdrvb1DhepU1BDV6
	WqvJrk/QREjoU2xLvBw2NGxfXqGAcrV5idTEwuJJjpcAY9+D62/OESaho2Et/0W8YiFObstTqIu
	UQl+A1LCOFh6K1xdylFdGtl5Ute0R1GU8CNMgdRtNmsWP0SeREuX+/8Cw8zuoF856BudHTPp8YI
	IWC204gTadcB+AtG2B2l+naM0JTNE7R4rgLRIAWCTetpgj6TpObKm4YmbNzsi9+MhZNsjR96yjr
	1Rect+kmyr70fbsoVYzCfYy4hBKqxe5xUa/gI0CKstlUegWzNNTQZASHF2qjbf0ACDXiFu2VmEa
	5wA1VdxOqMumB
X-Received: by 2002:a05:6808:5397:b0:4d6:9133:cff3 with SMTP id 5614622812f47-589a3960c57mr3048395b6e.26.1798036392509;
        Wed, 23 Dec 2026 06:33:12 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:2f32:e466:d3ef:5b82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589ef84f814sm3763841b6e.2.2026.12.23.06.33.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:33:10 -0800 (PST)
Date: Wed, 23 Dec 2026 08:33:07 -0600
From: Corey Minyard <cminyard@mvista.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel <linux-kernel@vger.kernel.org>,
	openipmi-developer@lists.sourceforge.net
Subject: [GIT PULL] IPMI bug fixes for 7.5
Message-ID: <ayvbowP08WEK7QGd@mail.minyard.net>
Reply-To: cminyard@mvista.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
	micalg=sha-256; boundary="BYFhNuGyYN3O4AO9"
Content-Disposition: inline


--BYFhNuGyYN3O4AO9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Note: My gpg key expired and has changed.

The following changes since commit c339f4010dea8b0d754f84ace70cd1b089878ef8:

  Merge tag 'platform-drivers-x86-v7.4-1' of git://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86 (2026-10-28 07:36:32 -1000)

are available in the Git repository at:

  https://github.com/cminyard/linux-ipmi.git tags/for-linus-7.5-1

for you to fetch changes up to eecd158fbf8ab790be161d623c0f2a963171d62a:

  ipmi: bt_sm: Replace deprecated strcpy with strscpy (2026-12-22 17:32:11 -0600)

----------------------------------------------------------------
ipmi: Add probe-retry capability on a failure, plus lots of various fixes

If the initial probe fails, add the optional ability to continue to
retry the probe periodically based on a module parameter.  This way
if a BMC was failed at startup but later came up, it would work.

Plus a bunch of miscellaneous fixes.

----------------------------------------------------------------
Anh Nguyen Hoang (1):
      ipmi:msghandler: Put the interface on the BMC changed retry

Ashutosh Yadav (2):
      char: ipmi: Replace deprecated strcpy with strscpy
      ipmi: bt_sm: Replace deprecated strcpy with strscpy

Breno Leitao (1):
      ipmi:kcs: Rate limit the invalid state warning

Corey Minyard (2):
      ipmi:si: Initialize IPMI devices on an ordered workqueue
      ipmi:si: Allow a probe failure to be retried

Deepak Gudiseva (1):
      ipmi:ssif: Stop the thread before shutting down the timers

Dmitry Torokhov (1):
      ipmi: ssif: use 4-argument i2c_smbus_read_block_data()

Eric Yun Lin Chiang (2):
      ipmi: ssif_bmc: keep received bytes inside the part buffer
      ipmi: ipmb_dev_int: initialise event handler read bytes

Jiangtian Feng (1):
      ipmi: ssif_bmc: Fix response loss on empty read polling

Shakeel Butt (1):
      ipmi:msghandler: Free queued requests of a destroyed user

Weidong Wang (1):
      ipmi: ipmb: Limit received direct messages to the rsp buffer

 drivers/char/ipmi/Kconfig           |  13 +++++
 drivers/char/ipmi/ipmb_dev_int.c    |   6 +++
 drivers/char/ipmi/ipmi_bt_sm.c      |   2 +-
 drivers/char/ipmi/ipmi_ipmb.c       |  16 +++++-
 drivers/char/ipmi/ipmi_kcs_sm.c     |   3 +-
 drivers/char/ipmi/ipmi_msghandler.c |  42 +++++++++++++++
 drivers/char/ipmi/ipmi_si_intf.c    |  50 ++++++++++++++----
 drivers/char/ipmi/ipmi_ssif.c       |  44 ++++++++--------
 drivers/char/ipmi/ipmi_watchdog.c   |  12 ++---
 drivers/char/ipmi/ssif_bmc.c        | 100 ++++++++++++++++++++++++++++++++++--
 10 files changed, 245 insertions(+), 43 deletions(-)


--BYFhNuGyYN3O4AO9
Content-Type: application/x-pkcs7-signature
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIINIQYJKoZIhvcNAQcCoIINEjCCDQ4CAQExDzANBglghkgBZQMEAgEFADALBgkqhkiG9w0B
BwGgggpVMIIFXzCCBEegAwIBAgIQD/rh8xorQzw9muFtZDtYizANBgkqhkiG9w0BAQsFADBl
MQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGlnaUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGln
aWNlcnQuY29tMSQwIgYDVQQDExtEaWdpQ2VydCBBc3N1cmVkIElEIFJvb3QgRzIwHhcNMTkw
OTIzMTIyNTMyWhcNMzQwOTIzMTIyNTMyWjBqMQswCQYDVQQGEwJVUzEVMBMGA1UEChMMRGln
aUNlcnQgSW5jMRkwFwYDVQQLExB3d3cuZGlnaWNlcnQuY29tMSkwJwYDVQQDEyBEaWdpQ2Vy
dCBBc3N1cmVkIElEIENsaWVudCBDQSBHMjCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoC
ggEBAOqxRa06rLwKBvrDb/qQ8RtXfeKA9o0A42oZbLF4GYr4Xdt9JE8r3PJRIOUZD1U3mEln
4S/aZoS54Q+5Ecs3q2GGT/Z82VeAPLeGvJoT0LS5t/zXeUcbMuDFWgyj33kiesnuusnOWvpI
SoxN+oBH4oo0+oUiHI65mMjMAlb93x6sabh9kKvHQvHC4x2u7wYv5+NXjnbOhJS/1NjGq+ug
LMXeldFMz0O5qFIDpn3aQGU0htyJQ2SZyxEqlUrgunsrYj9wgfW7XuhAi2j0y5d9oMT0SuVe
KFFnQhTEk5B3fq+OBOW0AU2JdW1r929UtRbAr8RpLt05WI2G2RNVVlHYaU0CAwEAAaOCAgQw
ggIAMB0GA1UdDgQWBBSlYiBQ3LtbV5etI4814lRsqX75TjAfBgNVHSMEGDAWgBTOw0q5mVXy
uNtgv6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwTAYDVR0lBEUwQwYIKwYBBQUHAwIGCCsG
AQUFBwMEBgorBgEEAYI3CgMEBgorBgEEAYI3FAICBgorBgEEAYI3CgMMBgkqhkiG9y8BAQUw
EgYDVR0TAQH/BAgwBgEB/wIBADA0BggrBgEFBQcBAQQoMCYwJAYIKwYBBQUHMAGGGGh0dHA6
Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBFBgNVHR8EPjA8MDqgOKA2hjRodHRwOi8vY3JsMy5kaWdp
Y2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURSb290RzIuY3JsMIHOBgNVHSAEgcYwgcMwgcAG
BFUdIAAwgbcwKAYIKwYBBQUHAgEWHGh0dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9DUFMwgYoG
CCsGAQUFBwICMH4MfEFueSB1c2Ugb2YgdGhpcyBDZXJ0aWZpY2F0ZSBjb25zdGl0dXRlcyBh
Y2NlcHRhbmNlIG9mIHRoZSBSZWx5aW5nIFBhcnR5IEFncmVlbWVudCBsb2NhdGVkIGF0IGh0
dHBzOi8vd3d3LmRpZ2ljZXJ0LmNvbS9ycGEtdWEwDQYJKoZIhvcNAQELBQADggEBAHZrbCQC
o3MAIqR0kekGYrC70EAGRDRq11COufNEXhcpv3YH6BMhUoVinPPNgfo5HPrZAFrLK/KPXYdJ
dgkASGsINabAfY2ljUaJwKlpIewwjS6KuGEn59MgidaAUPh6lbetIoRsLhCqCzAnX1aL99fj
CMf4NMWLUC8TqotnnrKNuw4JSjx4fcQs+U5T1bbgnyDx+8ybONuIEDvinHdKDu2VjoECzez2
y/1IVTPlh57zBfjHJQFqLWzHdou8M+ucdJtr2swXII6s3nkq4pfEn7KnbzMS9quFSuyOGILc
g/3qVwaHNLM5R+8nB5gPI5+u5Uh56w1i+9Ds1pjYAiTHdeUwggTuMIID1qADAgECAhAImztE
U4o9odkEsuVgiJc8MA0GCSqGSIb3DQEBCwUAMGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxE
aWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lD
ZXJ0IEFzc3VyZWQgSUQgQ2xpZW50IENBIEcyMB4XDTI0MDUwMzAwMDAwMFoXDTI2MDUwNjIz
NTk1OVowQjEcMBoGA1UEAwwTY21pbnlhcmRAbXZpc3RhLmNvbTEiMCAGCSqGSIb3DQEJARYT
Y21pbnlhcmRAbXZpc3RhLmNvbTCCASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAJm1
ZE9brEiQnF7EKiV+aYzHyqPFJ+z1wwdJ4wvNiwUCgXJejBxFj04Z7A62Yx6Sp59vfjbo05eA
IOyaLOFp3vbMBQAe8Qe4XrFv7wPcKZxwS+sgCuBvNs4NVGKYGjiKZW8WPq9ZcEl5BM8BLMrl
rchAUHJJcMdcEJUsed6rIB//EtnGOe74/vR1Tz3sN1WzC1Wa9COvcbLgVvWC/o4WysUfC9+f
9/5JzAiib7U7S/iRigkmEahibZgYKB7y6F1v9hxUwHxfa7GtJ8cv6LtRcPLhAO86GgXMfpgq
k3fxzQu8uwACpINbmQNLcRzg6mHFDYRK3mFp4puUnHO5EUJ8RgUCAwEAAaOCAbYwggGyMB8G
A1UdIwQYMBaAFKViIFDcu1tXl60jjzXiVGypfvlOMB0GA1UdDgQWBBQiHrUOKuj1vJe3OXAz
gOP5Qbl2FTAeBgNVHREEFzAVgRNjbWlueWFyZEBtdmlzdGEuY29tMBQGA1UdIAQNMAswCQYH
Z4EMAQUBATAOBgNVHQ8BAf8EBAMCBaAwHQYDVR0lBBYwFAYIKwYBBQUHAwIGCCsGAQUFBwME
MIGLBgNVHR8EgYMwgYAwPqA8oDqGOGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2Vy
dEFzc3VyZWRJRENsaWVudENBRzIuY3JsMD6gPKA6hjhodHRwOi8vY3JsNC5kaWdpY2VydC5j
b20vRGlnaUNlcnRBc3N1cmVkSURDbGllbnRDQUcyLmNybDB9BggrBgEFBQcBAQRxMG8wJAYI
KwYBBQUHMAGGGGh0dHA6Ly9vY3NwLmRpZ2ljZXJ0LmNvbTBHBggrBgEFBQcwAoY7aHR0cDov
L2NhY2VydHMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZElEQ2xpZW50Q0FHMi5jcnQw
DQYJKoZIhvcNAQELBQADggEBADkBdRyx41eUGmsYXBXt3WCsYeDr26rJL7lbx2PvqaZyRCJm
J9CN2TljF0YHsXSPU+un1RfUlYz+PtcNFIqNuSf3N5fGU0bEpSzXozd/nZ32yWFLkd5CzYyN
F1xrpbyP2a87jKM0uqEHXZFl7NPiAfEchjFCddciHTOXjN66L+kJ/ZsOoNJLG8yFN401EGew
Nk8z/hJjWqR7DG0/YWn9h7jQ5SmqkqyhLwTO9s6KoByacWuKpKWSc/DaOuWmROlROrOA1hD8
0sKqC6jGeLxNpiYzSwBy8qKF0weZdhcHUeO1HOm1csrvWl1UghnlR7SLir3bb5LiesTVvSuR
Q3aDywAxggKQMIICjAIBATB+MGoxCzAJBgNVBAYTAlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJ
bmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xKTAnBgNVBAMTIERpZ2lDZXJ0IEFzc3Vy
ZWQgSUQgQ2xpZW50IENBIEcyAhAImztEU4o9odkEsuVgiJc8MA0GCWCGSAFlAwQCAQUAoIHk
MBgGCSqGSIb3DQEJAzELBgkqhkiG9w0BBwEwHAYJKoZIhvcNAQkFMQ8XDTI2MTIyMzE0MzMw
N1owLwYJKoZIhvcNAQkEMSIEIGpx+EMnQJder1gotfcbQLdUVNYRkl6h/ckeFqHc/noHMHkG
CSqGSIb3DQEJDzFsMGowCwYJYIZIAWUDBAEqMAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIw
CgYIKoZIhvcNAwcwDgYIKoZIhvcNAwICAgCAMA0GCCqGSIb3DQMCAgFAMAcGBSsOAwIHMA0G
CCqGSIb3DQMCAgEoMA0GCSqGSIb3DQEBAQUABIIBAC1UGLdaUKWpZoTnOu/64nxKkBpyJO1C
Jx6frzzAhT98IJCIKKnxT9N6Lu1gVSbzs3HuyOTAg1+CmW2xruK7E/ipMsbDYkNAA3JBJLAM
u9XGS2s0+EkY0hgmsAOED0fEEE18WIs/t6ENfBhCHxu5TXos5/ngX4kuIyC+Tnt9AA0vpdPx
ywopwVJJWrsjdBvlIJA/MLOfuPdTKZNooO3IYgtAv9BmMEBFejSrcdRdjJpPGx/olYGAoDrC
am0IKpyKXFfrwsR+KQVogPE7lLweU34h/ankpUpyRUxbYIl9prsQeRP/1zmdjYX6N3bZhDM2
8Eh+2uhzILBQo6FA92zDwGs=

--BYFhNuGyYN3O4AO9--
