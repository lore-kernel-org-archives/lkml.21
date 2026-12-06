Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575624;
	b=RwGaRKBRhmVYuaZVjBjYOoKgHddDFPttBHwArvw/ZT27VcEGBycu+8i/aajPQ6WS/zBD
	 l9gGqdiPsdCgXS9Po25+Y6vSfkQ+tUMFWix7+sxCF7EQdsRxEhB5o1bjW6cP23hBlQJPy
	 8E60deb5IAmSwAhu2AokQFBJkzGppxLRjuJlcJbmv1mPye+g506o083gaIT8k30+o9atL
	 tjHuF9Y+GZ9n4IQtwXkxeGcEprhWayqq4todpnK0uPPN0R41nXK/1PczQ8R/Wpw6wvbHZ
	 L8H/T2E2p2NKAi0mDkeBmepwX3vR9j734ft7Q2u/rtD5HcROr5UjHtrchsrE+zwfxQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
	b=z4KcWkv18m1e08boyWe3QJuM/MDudEJHTIgE6anGlc+dQ799DeLQX4I2d6rP9jmqoj16
	 1zZdbALFin3+urYp+A9gpv5Y/SpY8CwN5J3BD4jq6pNFP8vQ5i1zmNxdz/Mf6mCypTBQa
	 dboTKrNBHVUHUnO+qgNcU3izBDL/Wvj9MmTKxSdx0ldMytc9JekV8FhJf5j+BKbeR8pVL
	 wLTyO5I4hbjkMpuZ6bl+moVeeotclURaWI+Di728ZFBCH9+dIOx40ay5YBuaDxr1C0gFI
	 ki75OPuDBk3v9Wbts1ksqPDZpfkvbEQC589OmS0bZfxjf7shNt300c96VEgsjBimJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls5WXbey;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42570606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42570606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ls5WXbey
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so1529087eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575623; x=1797180423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
        b=ls5WXbeyv87hJSgKt+6z3AmdFzgY4HU/lzm4B7Ccm/ZsAjC6ugMWTVbLCVBClZPt7L
         iM2cTktW7QR6XNucHdlQeECFcYFidEw0p+Vay6IydFk2nUNCD/M1CQDt4FSqdbM3lIOB
         voMc/4Cee45/bwTkjEff+LbLkXkBhUj8v7Gplz+++qD3mvfG8TG26ETmfbyUgYd+Vo5C
         1Xp3nuK/bWfUTdTXwo8weqMIkAjNEUfpNlsJU9hOvz5G70I0tNPTlzXYXEaEaSwSAlBR
         Ttnh2TFVXKrePMZdxyGNre9ix8SicxccbLOXm57OKk6W/g3K1sXbkcxR1DKevDShSNyR
         b+Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575623; x=1797180423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NV3NMQTqOGv9mAxFoCotDbqXuCBpwzu1WzLgecZDMDg=;
        b=GKoCtoEwXpL3r8iPrPGi1mIrpIP1xQgjyZezt2T2XyBQ7f/PEo9c9guK02Tn6bc7TY
         fGhhDaJUN1d3EmxulhVbfNbM3Z2e9maKC+7vicczVTe9CtJ8AJz0xyYJ1v0ZAerwO3l7
         kCMpwR2TJlmw6iBSz7PAg+HEpC1PXUc6IlC/uVr2DvliMPoq07FQvmnGF2+eYDicGgWM
         dDME5l6+iIWjmS0fhd7gWNzitgpCEpJO2zdcHoAd7BvqdLaP9B45BI5jEH6LBiDLBgZU
         ++szZoZ/pVBGJDIfkBggV3eEWTwk9oHjX9c25T4JR7Kyi18QI7RzUAgxOWvI/qHhNhGP
         8eJA==
X-Forwarded-Encrypted: i=1; AL+hErHpRkoLN6Wqd8GBfXRKmc1Huea7f/b86p8hThu/X4MtAGolF1hVDHk31gB3oJUBQsgvHSyM41JdKmWhalE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EIcRMrFBjYoRo863xXgOMUJAHCS2hQZgwEnsdu9gs/KQlw7uE
	Qy+1sOAfw5EC7seerylUj8OfGSeo5h68g1mBO+gK1zwME9gWuR8yEd1B
X-Gm-Gg: AZFdTZfR4dclCN3aF2JgS52fZZzQlhZpMiR1vBxfKSDDK/bvqUUdRGI+2APXlUnA00J
	0+v1A6oQjTmPYajZrvLfeG9fY0WFdLagdVgcfrVB6zNZkH5RPLOGjk/WhNR5QfOzQlQ32yMmGJN
	R+MlpXBHdeMoPo1GbdJe7xY4uhtZQCiWfRp+WdbPJmhvqyV58MV3DerBaC7ecCJ4Y2ecueU2YAk
	4N1Ei7hmniL/nrp54qeFdTs0UtMqelYdRkQ73a0pEzZ4c0PEZmK9tsvSMQJa48rNzJo1M8jr5nD
	XoTJLUWAH/YiUqSGvsiut+U0ZCtBPB8bH/CiNMMl7rUxraBPYgHifVIimgHcTE6MvuSvPc6M9lJ
	dEvnaZu+jlPK4CEPhQY4BPfjeSUPMvRjgzp03HfsqH+opfjmi5qmknJ+BRrL4GCY5qy8upLy41H
	+Sz14J55iGNFFfhPKVGIWWYyj23t+Tz/CqzMMlcZKlrJPZlOMJH0Cak71hdkXiZ2gUr3DsczbEP
	jlEZBZ6amXqh4SruVSBIOZo4xmGdW8fS0CBoVVdyuMJG7iWf+ZUu+S4ZVAUHl53GWPMX8UTl3k/
	HyUB7XT0tUu/9ZaaETHyR1XScTi1lm1A2sYsNi+B3xDRgw==
X-Received: by 2002:a05:6820:a289:20b0:71b:bfc0:11e3 with SMTP id 006d021491bc7-71bf2089ca6mr4379835eaf.45.1796575623246;
        Sun, 06 Dec 2026 08:47:03 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:01 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 15/21] ALSA: mixer_audient: Create matrix programmatically
Date: Sun,  6 Dec 2026 10:45:59 -0600
Message-ID: <20261206164605.3509988-16-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Most Audient devices seem to have a similar mixer matrix with many
identical channels. The only difference between devices seems to be
the matrix' dimension. Create it programmatically in a loop rather
than from the controls table.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 77 +++++++++++++++++----------------------
 1 file changed, 34 insertions(+), 43 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 6c625b4734c47..56a9b9c04b369 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -105,7 +105,7 @@ static const struct snd_audient_ctrl_type {
 
 
 struct snd_audient_ctrl {
-	char *name;
+	const char *const name;
 	enum snd_audient_type type;
 	unsigned int channels;
 	unsigned int hwchannels;
@@ -134,48 +134,6 @@ static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 		.hwchannels = 1,
 		.val_offs = 0,
 	},
-	{
-		.name = "Mic 1 Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 0,
-	},
-	{
-		.name = "Mic 2 Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 2,
-	},
-	{
-		.name = "Master Left Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 4,
-	},
-	{
-		.name = "Master Right Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 6,
-	},
-	{
-		.name = "Loopback Left Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 8,
-	},
-	{
-		.name = "Loopback Right Capture Volume",
-		.type = SND_AUDIENT_TYPE_MIXER,
-		.channels = 2,
-		.hwchannels = 2,
-		.val_offs = 10,
-	},
 	{
 		.name = "Mic 1 Phantom Capture Switch",
 		.type = SND_AUDIENT_TYPE_PHANTOM,
@@ -193,13 +151,27 @@ static const struct snd_audient_ctrl snd_audient_evo4_controls[] = {
 	{ 0 }, /* sentinel */
 };
 
+static const char *const snd_audient_evo4_matrix[] = {
+	"Mic 1 Capture Volume",
+	"Mic 2 Capture Volume",
+	"Master Left Capture Volume",
+	"Master Right Capture Volume",
+	"Loopback Left Capture Volume",
+	"Loopback Right Capture Volume",
+	NULL
+};
+
 static const struct audient_devinfo {
 	u32 usb_id;
 	const struct snd_audient_ctrl *controls;
+	const char *const *const matrix_names;
+	const unsigned int matrix_channels;
 } audient_devinfo[] = {
 	{
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = snd_audient_evo4_controls,
+		.matrix_names = snd_audient_evo4_matrix,
+		.matrix_channels = 2,
 	},
 	{ 0 } /* sentinel */
 };
@@ -645,6 +617,8 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 	const struct audient_devinfo *info;
 	const struct snd_audient_ctrl *ctrl;
 
+	int i;
+
 	for (info = audient_devinfo; info->controls; info++)
 		if (info->usb_id == mixer->chip->usb_id)
 			break;
@@ -659,5 +633,22 @@ int snd_audient_controls_create(struct usb_mixer_interface *mixer)
 			return ret;
 	}
 
+	if (info->matrix_names) {
+		for (i = 0; info->matrix_names[i]; i++) {
+			const struct snd_audient_ctrl c = {
+				.name = info->matrix_names[i],
+				.type = SND_AUDIENT_TYPE_MIXER,
+				.channels = info->matrix_channels,
+				.hwchannels = info->matrix_channels,
+				.val_offs = i * info->matrix_channels,
+			};
+
+			const int ret = snd_audient_add_ctrl(mixer, &c);
+
+			if (ret < 0)
+				return ret;
+		}
+	}
+
 	return 0;
 }
-- 
2.47.3

