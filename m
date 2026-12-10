Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908993;
	b=IC4K8U/68L/rOTyS6i5cgicmOYHC0VmZrAg27JK54wwSjAME/MC/C1vqpJZFcH8hvHfh
	 01ICfO4LGVTnT2VtMCGax1rM9zQ5EKSnXMQ3uh055szJTtN75wMlAdZyRpKGs7UQwl1cg
	 et/VNHz3ATVTZfqoZ4JbijaI76MZ4HNKqaDEe5i8Y8gv5gZHMPeMOX+qT1P0l8snUT+D8
	 RgqumYJKogEgOZfm4tbl4CKvbcN/IJyXlKum1LtobR2b/psRUoHxVr7a8JMvXEvV5KP+2
	 1MowKkWiXDgC2Q8YxL5aobG1nrOKyO7FXE7zd1sIzH+e3QwiOmgD+5tF/Q1K2SqoL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
	b=LC4g6lBoxW/yhZjFu6ZiFaGonFFODMd5SLz2Z76S9frturdj66uKfmd/JVU3DYkt+hRN
	 pjsfMGtFz3cEF7UiF4BeSdtVN4d2cqM3WCEC1k5I+L1hYQvxiBGJHc7Xu2UyC5R7NRw6r
	 Vnz1R8hyX8yq3ns+RpyQuwNgPd8t4m8WiCN3bUwB6EyRuqr6U+rIHhlY0uhynTTNbjn4p
	 BJyH7Xp0GhAQbSkGW3itMoL6wl72EGHks/6Q1zWEeKk3Na7KVEQjiv7r8Deej0reQKYtD
	 ImEzhXbarYLsnxNrJmyoQkaXfUTcjcY7FCVwJwqqP0hMwxTOG1ro3oM1NF8KUGeQMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Utk3LYf6;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A729D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A729D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Utk3LYf6
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ad047710aso1271091eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908991; x=1797513791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
        b=Utk3LYf6MqiFWcKQpTNgv+s7fOuwEBECaOpIZ/NyNXT8CQKby1+4+CiHnERry+LZx1
         pucb+t5s3xNntQVaeyzGejWfYYnM2k0ER3dwqf6hu7GOMz2M4v4PpiFB14RQH/Yzfup5
         n63j1z6d8NWo54d+b5MeiKLE3L3Ble/7Azjgfz0lLjpD7NLSIkPEU9kpG+5D/zqxUW9U
         8XW91MLzPTReUmmbnvsZ606E82vtfxmB609vPVlWJxmsvYZr2gXqhuqUGIcS/MeBEEyq
         tIbxvCzHU7BuOSQ3nILupdsg8lG8iq/WJECtBP2ZM4WHV1dAGps/bX/QfnocQbZbbjx2
         xKIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908991; x=1797513791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOHfDJ9Gqt7MesGqtAXrcSSenVIHaSOAbohZ9FNaIj4=;
        b=r8bBbPjM+nuGk5BtpwM2iKzvdKtxJLB8dHfHF67wIoBeUy23wb3NWbyYLOlSELPPjL
         W+O9Nki81ANuSaoglf70WESikYnoED6hUCUr2ry6PVIsXJshiKOJ3A0RpekvKgBJ5WVl
         +Ux92M5GbfQDRtcO1vgqh/FvvHt77mrJnNVd0yzshCCIhhgTlAmE/mBUHBGlR9mh6mPy
         yIF3q7syuQ0gfLagoq5OASoUa7LLFh1PR0/kvEaTRJtgwqJAar4S9k0SASN1gpOzk4p7
         ggG+KjxTXnu5TxyShkytsAeRk1aMjLAoJBcae4eGQJl/hDSTguzLxU1sNUpdoMgPPTJp
         qCNA==
X-Forwarded-Encrypted: i=1; AL+hErEWGlcVLgyUDtx2B/6K1YVIlLk83xHMrPxoDauq7UVn8+yNy1nFFmX5ISIrzFWfwz6wkq9ybm/f15oEz1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fiYJbKqf3cKWEw0k2ISLGCjFKMjf7s7jAdyKhyVS1+P/dRbqf
	w6b4HzvdahP/Xz+Rxa+gDliFs6vpCx03TnMD9wipnsBo8mKzLeSu7HDL
X-Gm-Gg: AZFdTZeFhkYjw9/PqBXa/dsIjurrlu0MvkQyus3xWjWFZvfBCdSaW3bTtUPMT1naDMX
	wBQd1S2EGHVEMvQ6NSczhJfM2h6xvomoIrVAwSBAn5eol3Q9CTcEwFg+85adaoXWlxddjBVgJh0
	nFIuL0JFDn3N++1YO9NDjc3lHwgr3ZjaJx0KYWX25Oj2dOO4jpOBrZ/YQssvHcwwVy6yTDTcAbb
	nghzUX3DoWiNHDdkq1/4OysYIEmyTqQUljB2GyeSYquF76wWXr3QDFjr5Oa1fxTg2FedZYNmNkZ
	EzVLbocCc94hUgn9wD/kWoyFACRTiOw5/pgOp2EJP7le1LLAxNxz9eQgzdDVYEaRnsyMidwt1nn
	jkiiTjuNz0/NoUewGT7A7Z1HB0NacOTG4AKkIYIlqPaFctNKEJlhfGLMEmO8nGLn6rXcyPx67wo
	96AkfV+Sh/i1JSiLvnRnDNlhh44IyfhGpluR8vNAEefDEJBsVtcQroqf+9G3mCajlJ656duK9Ah
	OJePmB7s6Mn4OTMUhhYI7pe0bYxGkrXIVPfJ01v6p8X5YIbk5w2Xukx1mmC+ahq0trPJ41/Mi4S
	IyNn3LmnXPjFyfN2dC+5l2VnkdTezbsvIoR08IXBJbs+EVhUxj4h+P989CrYuVfzJU7mPtGLKAA
	sY7I=
X-Received: by 2002:a05:6820:828:b0:71a:facc:5a37 with SMTP id 006d021491bc7-71c29be3db3mr4939825eaf.63.1796908991468;
        Thu, 10 Dec 2026 05:23:11 -0800 (PST)
Received: from MichaelVanPro.localdomain ([66.217.228.142])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2acdb6adsm5336627eaf.13.2026.12.10.05.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:23:11 -0800 (PST)
From: Michael Green <michaelgreen22890@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Green <michaelgreen22890@gmail.com>
Subject: [PATCH] ALSA: hda/hdmi: Add force-connect quirk for HP EliteDesk 800 G6 DM
Date: Thu, 10 Dec 2026 07:23:05 -0600
Message-ID: <20261210132305.8391-1-michaelgreen22890@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BIOS on the HP EliteDesk 800 G6 Desktop Mini (subsystem 103c:8710)
marks the Intel HDMI/DP codec pins as not connected. As a result no
HDMI audio PCM is created and the codec only logs
"HDMI: pin NID 0x6 not registered" when a monitor is attached.

Booting with snd_hda_codec_hdmi.enable_all_pins=1 makes HDMI audio work
on this machine, so add it to force_connect_list as was done for other
HP desktops (103c:870f, 103c:8711, ...).

Signed-off-by: Michael Green <michaelgreen22890@gmail.com>
---
 sound/hda/codecs/hdmi/hdmi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/hdmi/hdmi.c b/sound/hda/codecs/hdmi/hdmi.c
index 355fd3e73..b9a832cde 100644
--- a/sound/hda/codecs/hdmi/hdmi.c
+++ b/sound/hda/codecs/hdmi/hdmi.c
@@ -1553,6 +1553,7 @@ static const struct snd_pci_quirk force_connect_list[] = {
 	SND_PCI_QUIRK(0x103c, 0x8595, "HP EliteDesk 800 G5 Mini", 1),
 	SND_PCI_QUIRK(0x103c, 0x83f3, "HP ProDesk 400", 1),
 	SND_PCI_QUIRK(0x103c, 0x870f, "HP", 1),
+	SND_PCI_QUIRK(0x103c, 0x8710, "HP EliteDesk 800 G6 DM", 1),
 	SND_PCI_QUIRK(0x103c, 0x871a, "HP", 1),
 	SND_PCI_QUIRK(0x103c, 0x8711, "HP", 1),
 	SND_PCI_QUIRK(0x103c, 0x8715, "HP", 1),
-- 
2.47.3

