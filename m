Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255483;
	b=uiZ5tznl0F+AI996j2AhWEXtvGzh62BOAqPMjvqQqxxgIcHJXVH5hGwpEF5V5GaGA2kS
	 mKCGQkP87gSAJUnBOZPpfrsdHAKHOpU/eOKCW8OT2UEpVgdNZdt26EKW72DnIA7XBb0In
	 TzbHaJ2x0KnVs1mXFtRC7RqgdGVHPZy8PxcAiqx4WNzbEbE9+cjVerMYWwGdG2L1AVv3u
	 P/FavYf1KwNhamlYpqzfr1b38DzNDFeVfDQ4hTrIYbH7XafiZaEnmmt+994Aqt1v2mFFB
	 +T9o0rC+EkM9P81238GP3IggpcLokRLa7md0h2unIhm4QMKe0nhZX8nGjC8mthOvlpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=SHhW5eZzZBm09Q7A3a6djG5MTkt3BBWd7mTeq28RcNM=;
	b=eBg8u3V5CI9LNECYZRT4F+cFpo99bahaPmKtbbxgZoocjO1+cXvS+xr4PXZtmnDEzN3M
	 nEYyWEHuYmfVnVqnTSb0BBiw2Hhy8tMmGV4xlYGv66nWQakhGNf+cDdfhkCK8EBtJfmlS
	 A0eCLDNkfsewu/UUNcKIBvXMuqdlpQKFufcLRjF+2XaGVxLx1vTadZRbvQcMYAltgHfaS
	 s/eGHPZR54E/UE+xtaAwcL6PQ8+HI/ZZ1DrEHib+47oC6W8vZFsnjPKa8ROveH4U3iYWy
	 /jhWUF5qJEsUwF/a1T2QXPdFpUfjGpmtk4pRKec1fxhSYZYpFh1FmGV8iH1Gq8ioaVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aya.cx;
	spf=pass smtp.mailfrom=aya.cx;
	dkim=pass header.d=aya.cx header.i=@aya.cx header.a=rsa-sha256 header.s=google header.b=be+C2qrA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606F7606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 606F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aya.cx
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aya.cx
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aya.cx header.i=@aya.cx header.a=rsa-sha256 header.s=google header.b=be+C2qrA
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so3508602a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:38:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255481; cv=none;
        d=google.com; s=arc-20260327;
        b=p8eHkrrcBhVcVBVHTR7140+Dw3AbUHNtZ1pziooPEUPEZDE8GmiNfIlduBm208hOdF
         mkx2LDjLcoOJPwKzRr4aU3VJ//IA8NPoUaIlm2+YTaI5ZkVLhEbG7K0ipuyzWBq6cGq0
         305PuDHQ78xC11yy/Q+PGp1F5b5kLuZtSWVGU+YMFP5HHSmrGy8Pu8T8pTWs9q6GTTBW
         lXDVcpx2M4sCh0u95KVkp+aOMXWbKJ28cEsTtyl1Mve49nyUrwMJ7AfonYWTSf65jkqh
         A4r8stu0UDYlGzwlVViUIEmmci1xClIOGkhSVvc37PdOe4+enez4J+aoPvudH8c1LBgI
         E1pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=SHhW5eZzZBm09Q7A3a6djG5MTkt3BBWd7mTeq28RcNM=;
        fh=o8wnM0/0L7QNvkG6tpPMpFJY0B9xEjNsnzH5DTI5+r8=;
        b=AElSmoP3IAZKZ+FaCHGxRaCqe01Poz0LBDwh7Xkg/oOSrlaiq+bnOm3B3mCtO9cYDx
         An88sVQS+CI5YaWtG+nUUcAJb470x96EecS1tFm5sXI+q9ylo7nAaYBImy2K3LT1tN32
         KPwdOH97x79poT8Dd2rX2XNbhzhK00HqKqX00hzeB7p46GHCyDjchdXfCMcb1JHgg1cz
         9AsliVysaxG01E+Yvd+kWNFX3q1HevV2wcMFXFGV/OJcf7FktA+/oVPsCXSbQQl2A7UH
         4wluY5N874nfD/Vi4REe7tnOvV2UPKd7usiQemKb1Yb2vfhYA+fJzS2sfdPeuyLk0Q5V
         QV+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aya.cx; s=google; t=1797255481; x=1797860281; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHhW5eZzZBm09Q7A3a6djG5MTkt3BBWd7mTeq28RcNM=;
        b=be+C2qrAGoFq1F1v20xvYxS3DREbXReSpMR4R34Hfa3ya9dO0hoH4Iio+V3S+V4yvA
         Hq9wHss1p6VGBqxxdE2aWkHGKddkXWlAdd5eKwBPpNPNzEqlJWe7zRx4y5WAkejiCHVE
         pVnlbgeAQKaOHJ2jCBg5ec1A8kjxMygeYG1l9FEaQyX4rIEZb7cRrMrmEw+FZet8QPB1
         fjBEB44l3p3Wb5TRPI4c5U/2G7sgXieXh7aBuo1J20T2wyfEQaNzxza3CiVVUOGwjdbm
         +0k4PAzPaypVzASu1i9oUFUddw0RI1145wTlLmdmxiXsbpWOs5hqALM+8n2jp5Z7xWge
         O6ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255481; x=1797860281;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHhW5eZzZBm09Q7A3a6djG5MTkt3BBWd7mTeq28RcNM=;
        b=sGL0bzFELe6+m4Cf5RuAVQp6CQ28Ow75qKdBVf9BBt5da7vUvAD1I0SNcfJSGamkhv
         rqmlBfumIYSfpm7XmjGQRWTiTwt2PJXTd/Y8/+iOwFxHD0oLNfLObqjI/hdEWOntaB9T
         CWx573xRlqjMxCkPfiY3ye8GPHOTPCSYG1/1aauXu9rWsBlQMJcAoox2xlUD2mli5G8S
         qjWHiuS/XkqGKKG6Yoi70MSFslHaAmvGxP1sGdVH4ULmjSPsNKZn+09b5AjWmy/JUI7z
         l1DhTtb0QIuExcsHoUTp7VqR3mimkKRGAjznHBFhrHLTdMfrqyP/JAqCPo93m6ACazh8
         yhyg==
X-Forwarded-Encrypted: i=1; AL+hErFI4Nb0nvNy87sYjGEfmB8+JAyrxGE2ogud5qQ9RuXBoQZH+OHhKIDb8GatvjSZCLz/D6zRZaLVxdJFu4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfCnYgYZ+FRsSXRVNyIG3OI9YMdsgT5FXNthwhouEzAwhOMRK3
	R8YnxPe81/E1oE5GWlYTpVaaNNP7yBDLLvUNDliJHi1iZ0Vqm5rdpl822Q711LvkYhG9nmt2T08
	qDdswH+TqFvOK8MgxIALNW0C1hINCMZeZhkBAUNDgEQ==
X-Gm-Gg: AZFdTZd6pg7HbE2Sh29m7eAnxzkbvXkfx8vUvotLIpyQtuzbTA2BDBX7y7G4m+eenCB
	ftOt7iAhrdrJwMXPNuryXic9c3hFh68pmjBMzcMSLaiUHnPLoXeA3WvX18ssSziQOimiw2539ul
	YDVuXJaVnny9i9K/W6EPZkK1QFGfoUeRZIyrqdR9MXTBnepBvGWD4EhIKQQ8o7vjUvfghgOet90
	Q3BMIzUE2kAPZ35iZMFgFi6PPbmNglnDlo/GHyOJiLY4GKukvP6hwX/lPsgI1YYdSLpxN+aZEIt
	IntuCsM7Cj6JpJ9sUfY6n1RzHwLj3eLI1DM40q8aZ+8fjrhvhY9cx2Fv4rgiZlYEaKljV8zejiq
	JzYjLN+8MbOa4NJc4Uwps8xlqEipcDSFCJeXprWICxpd5m3Hvobcf7NNBrHc+r1CyFlkt4Ee1Fk
	vDrxl3XU61k/0jz8FTme4noxYoDT+U9v0o1BAqJblKG29kRLarL+v6oRBUDjmJLaflCQzv5aRTt
	ht7yBNFbglGTl+K2KO16rtXhHB3WzuouqKc1CkQri8fJkHThjYcTw==
X-Received: by 2002:a05:6402:2791:b0:6bd:69a:75ae with SMTP id
 4fb4d7f45d1cf-6c3c70374b6mr4186724a12.36.1797255480623; Mon, 14 Dec 2026
 05:38:00 -0800 (PST)
Received: from 614066101783 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 08:37:59 -0500
From: Felipe Sztutman <felipe@aya.cx>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:37:59 -0500
X-Gm-Features: Aa3M54p9lttnw3LqRuJXHttFZd9Wxu7HnjvTi5UiZj2EPJU5MYxqWZw0hWdHisk
Message-ID: <CAO=W+vs2bebg6cEcbP4rHL8=AR4igW7ro4+z-O65u-P3GzO+Ug@mail.gmail.com>
Subject: [PATCH] firewire: ohci: disable MSI on Agere/LSI FW643 rev 08
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The LSI FW643 [TrueFire] (PCI 11c1:5901) rev 08 in an Apple Mac mini
(Late 2012, Macmini6,1) loses interrupts with MSI enabled. The local
node is created when nothing is plugged in, but as soon as a remote
node is attached the controller raises a single busReset event and the
selfIDComplete interrupt never arrives. The bus is left unconfigured:
not even fw0 is created when the driver is loaded with the device
already attached, and no further events are delivered on replug.

Loading firewire_ohci with quirks=0x10 (QUIRK_NO_MSI) makes the
problem go away. The bus completes self-ID immediately and a Sony
DCR-PC9 DV camcorder shows up as fw1, at S100, and captures with
dvgrab.

The quirk table already carries QUIRK_NO_MSI for rev 06 of this chip.
Extend it to rev 08.

Tested on kernel 7.0.0 (Ubuntu) by loading firewire_ohci with
quirks=0x10, which sets the same flag that this entry sets. A kernel
built with this patch has not been tested.

The fault was found with the help of an AI coding assistant (Claude
Code), which read the trace events and suggested the quirk. The patch
was written with its help and reviewed by the submitter.

Signed-off-by: Felipe Sztutman <felipe@aya.cx>
---
 drivers/firewire/ohci.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index c06e8d872..bba67fdf8 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -353,6 +353,9 @@ static const struct {
 	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 6,
 		QUIRK_NO_MSI},

+	{PCI_VENDOR_ID_ATT, PCI_DEVICE_ID_AGERE_FW643, 8,
+		QUIRK_NO_MSI},
+
 	{PCI_VENDOR_ID_CREATIVE, PCI_DEVICE_ID_CREATIVE_SB1394, PCI_ANY_ID,
 		QUIRK_RESET_PACKET},

-- 
2.43.0
