Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138270;
	b=BLEfhLByeAvEpNeh/HdFnfwiW2MelWsU/vx6f4yf4rz2URZm8LLxAbxiJx8Q1pRd+Cje
	 bDpqa2h6C+ykCQ4ZLFXd2lcnY6oAj5Kf4R7TfYs2AWzEw9nyTPonn42f4yDZHMC3d6Mkr
	 x3JPihbr1wTzbuf4mV4AOPWLigkMfdk32lEC9wfEOCNPNCsuPgzu4UlfVBAwC63CfXLo3
	 hxvTMy3W3iyDd1MvJKAui4IR3uLH4A6YaZPQS4BS0mVaWXe2BP0NL9NbwlY03zfhMu0rN
	 aQAiICITNMHSAJ7fTXvr+33Bov/wtNuvk/uAG/GO23ZYhCwuCKXPgBe5Ydn7MKVzFLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
	b=Gn7/VgHHq4Qz37jFRsADRHqQlqWQ9RBtZT+48r571tZCKQRv92rHMcr39KCWNrqhCt8H
	 HJ0gMa7QKv6NGwcKYwQ5sEDsx2043Va5zPSTNTEIiUHUQrV3q4kjf4IMju+CmmX9j2eUS
	 pkeax8Sd+G84nvKugHUP/tsC3HYq3kxCR1w/dKcYPkOgv7QiuNFr5Wcn8Tonibc0hPUJR
	 DzlSIgeAMNg2/RnuxT/g6ZgPNUr5UmtfQ1HiPaIQLiZ9q5uTnH6QLQkExY+gWeD0hrayR
	 8R5t8dj+7693fhoq2kA32KjkLo/rL5NsYYpQwi9YfH8402ZFjM0KRXjbUo/zxxyCzOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJk79RKL;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6CF606A682
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6CF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HJk79RKL
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71bb0f27587so1527102eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138269; x=1797743069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=HJk79RKLE4UevwtHOyuHkJJCc/WTSDG7dCUJSmYg2UenNbR+xag+8OV/tWRfAmQaSX
         Y6ClBzERt7u2IA6i72p97f+8NsB6jQ1fpq8LShBjWr4S/pNS7fps3tHxFdpI8ZblrXLf
         JoVfnkA1/OE1hwHkw8B6PpxUYSdmudSKK1euNNzShk6gJQNP2FGcGTJO/qPreAqAOkYP
         vjeBbwJ0eDIg89nFyvHG/YpqcCY80qEsQ1lXJVps+7tfXLAIiC9TvRKaCWVDcav6Jzab
         5FP0g0RUtgkSSh5EZP6weQyaROOob3qDb7Amo3K9fLqHpfrgqilrTzQbG1NcuSmwqVb2
         4EQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138269; x=1797743069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=OoTGdBwvEwA3JlBLxSjFJbWpYhQxRDPN5GDhEZrCGPwRN8GQ4RntJ0WQwoibSHXJWn
         J5NBKcIX5RorqqW4y2mGS2P5B515bBTi9DUns9xPUWyctB3uJR7HfRqDcto2bO7qOJ2e
         i+HUBIDnaC+Vky1rn2NFWbO1RjBd7wZPSYTsbJH9vZZd/TGYEc2HQSc5I6f748rYSn7V
         9JkSuR2TNXh5tDSkN0SzwEovjmWWnlbhzveGmSMuIvrLMgywu/ZMbFjv98SoCCKni3Kj
         /oatXWznBPywTdUEHn8ZdSIoJyEbA/RsFlhxe0VOZrcAbwn78fvmh3PkJyNh4syIhnU1
         +Z4g==
X-Forwarded-Encrypted: i=1; AL+hErGSscN1Ip4GSFNXYDTHS+TkRHstBP/wdescsxfjGujiXHICs3xTQFAUy5kYBaNSpXUS5dj4KPhYjwRjtJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9C4mECXSUr/qI8uFY8+6CuGZ8N/KLUKb/jhGrx7c6yn8eRcEjC
	+i9Dn+uZdta4cqbgqJOSdmOEtsVSv/yGE2Ju8U5GCyopNE6dDL59vwni
X-Gm-Gg: AZFdTZf7ZlDUFWuLPgR0DbLYnBVaeyGgfn5x4vshv/KgGuaugHjNFBGQwKSd8Uv61gW
	Vv7wYRdATYA9ZWh/98L147JcfvZMFcYaw+0gq4vLbg6TqFmJb27SSKGiRDayGpyokTIMUX7XIJw
	pjru+dX95yVf7nO1pJjW5tJKBCFRoDhZSwYYkIFTZwgqgz/Qv6eM+huagv5s4pGfXYBiN9o31Dv
	3keWjT4VuH+lDErjsfkVe2pfkTtvDygiTZ8jsu7xrjYQP3uYQ3Klt6YKzihXROOfgKkd1wH9I/j
	NamUD6+d7/ohEcAN7I+Rlmo5im0N8swi4qZHmLDMKBY1AxGpc6HPlcATq57fQbrkCDO+vemmaa/
	k+/erar4WtOnlFwCTTippSkgjfj6rRlpF/jhtrDhrv0ClEmcXOe5NKmNG3xBQpGO8FiBO9gyQJ5
	bQVkCIvldE5pIfHew25aP8Ah0geiBxYlGGE8N8TqWyG3PzpfL1fAhRr1+DIeKGwHfGL/shWect1
	1pHsI24uiqWmmHSAfVYjolZIYX0rsO1Hr/MtcLMsooTNu8BvdH/GRA4Fjd3JnnFW62eswMN/2QT
	jvdN22WCm66dqz6HrTvkjP8miQkkfhfMAxT1bb6lgn6Nfpm4z70dkguNqc4yKi9KGkME
X-Received: by 2002:a05:6820:221a:b0:71b:8c9:8653 with SMTP id 006d021491bc7-71c623ae4damr2663824eaf.51.1797138269139;
        Sat, 12 Dec 2026 21:04:29 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:27 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 15/22] ALSA: mixer_audient: Create matrix programmatically
Date: Sat, 12 Dec 2026 23:03:27 -0600
Message-ID: <20261213050334.4145299-16-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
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

