Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429946;
	b=Eflr2G5Y009BOVKbSgii+EDFx1pCnLTPjiPb4bZsakRosGQXAn33M7LkKBfTUBm2zJVc
	 O7hpYyEp6Vnx8sNx2nnznoQNgkVrlrPazYNumiNMUaYc/IiADM6chlqX1pLwB6OmKiZ00
	 IIcX0eEaTmbZ5IytuJMYmw6ewbQu22trX4wy68DQz0OInMdlXUezCfpbaq+K9EY1JyRzZ
	 T6ubMJj5Q1/D5+62j19Dqo8X+hLcpJnP82YJn57gJNbQyYjaDWgWOe4IY3Bcnyjwr5vHj
	 5CiRlHyP3ikYGlDjNLeZQy3PUcKboIrUYSt3pYG5UtGZYVwdCrCGoEqvKLtkmOkBzQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
	b=SIPKaJeWaO/yRkTg7S85XXTC9CPy7IJ7IbYCChN4HDW7wMqfGzEnuOmoDflsXwITBcIG
	 p/3JEXM9Szncrjzzc7C4zNsLjrS5vo9qmQSYOolLHdyeTW6mT65arVx8rQayqexoIzlCR
	 31W3j8RwXiyHWcgdZuy/POYvZrvoeLH5bMHsyZ3gU+pnpDCltW2NgZXpmtPuu0gAfxxnX
	 Hg++IlujtlA5KFi76iNGhkhjlZKnHq96YJotO7GV7gAjSx3rsn7cKoJJmRjmAysirnwDX
	 xOeXaZby3HQmGzZ+mXiw6e56LXtIE+zdaS0ya+zh4I+JifWYDufze4YyVJMN8p+UWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biauj8d0;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1F960A3815
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1F960A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biauj8d0
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so1341789b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429945; x=1798034745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=biauj8d0WhVnT/qM9fcNLD7bdkXVVGmfo5tvu7PQfMRELorDNWYN0Z/jnPVdkbc4mU
         119TTFecNZK+0U9j9hPPirs57DJT0QELXQPTlYTaT7gdX0pADI/199MswUZjpr86DTTm
         iqZ03HmTL4Eeh5mp3jKrhnGLAUubRHVsc87isjKO4Ul0W6bIR442x7pkBTBAs29xlloU
         KuETpSKUB3wAOCR61jlZj3uStAwWe05yU0CISL9hx/q++0drckQ0jPesvmkXkssCPu4O
         1+K/xACtL7VK2UgArsnf6iA4a4rR177LMxldM9/v7eWwh7xzpYzW3YPoKhmZfyMp1o6v
         Axow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429945; x=1798034745;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B4g56IfTS1tf+6L3n0vC4lKar0DGlkJ0QWFwvYZaU5Y=;
        b=XLZ14O8d7BgnLQDKoEsEiMckgSmDZjcrlQBg2dEAvcwdKscIJLQtmOhCt45mjcCw9T
         jHBwNeC7MNyHlfDHxvHCJ7+Lbt5FRIfKIT3aODll7RneHss1pxm7GeLJChEiT4F0AZE6
         odGdtWBnayuc0FIs5/aAsIsPYrbNp7yotmOT810qPIvLu0JlR6dyhqXvwcovPjXdTdkv
         D7WdPSXbF50QdoHYWE+KtsOblF9Z4we0fCu7QgTwEgqdqm4ggMrcMVmRKSjBLpMXDWi+
         AC9aSmJsVgiyajFwkhOCyIhXegp0wpa8N3yovX+TQetiKtqST2SJhpLrscFluBCwYnst
         Iqfw==
X-Forwarded-Encrypted: i=1; AL+hErH0adJsm+kZUy9Sc9KE4WuMMj5RD8asn3szWFpHtc9uXuJWNnGU/Yy7bkyvusdH5X4XPAAonj/QtllVNMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa5cC0Q6Yi9275xGJNA3Ob4+hkr9knxTbZpPZgbrxdOTwRcW2J
	8c4GUJ4yJyi+MkuhBKfqy5xZvF7wPxlijHuzh/UuPo0JgHj0YIHPGX1s
X-Gm-Gg: AZFdTZf8FJ2B0qTNz0n3tXIt7jMfsoID05UO6WE2J8PmWHpZUmd4k6vjQADJDLXEyps
	0oXZKV2m2CFPRyx1/07xVqudmZyBZAxe1SMFQLrM+tex+ruCVHImC3tHbzluThbtrnixkshcZth
	+FT4TbRtfxXbqwVWmEKhAoKX1aghSCPnbyJIZcHg1D8bAqSd6zCAhHI/FyHOv6IW8iYK5UgaGiY
	Ba/NiY8CGI+nTCSd/dKq6TXtV5f7DzeEw8PG3ZzM28EVh+K3yovP2VLKB3G13jkOsPc9VIGIrr1
	LDOU8EwU0Tjl59SQWjd0Y74RrSfRsKuIHQW5xOT0sMRHE5XKxhzDBPBZWLGjSdSto+2rX9xlUE1
	JrMkyHfuVJraq0AZtzVSk2zDQyA+gbbl2MhALf1bVccf/0CqBR5Nd82KH2vtti+4r9XZlUbx25y
	nTISslh6mYgWwinUL4f7GraHLIjZRiDtRcDt08vuELoT45ZcDcAmc6jWsx88ofLAtaspJL46ykE
	gCwa62sFOg87rTX4K3whU/a+UUQ+lSOCitHzz6EgTq5YEhCXa1M2SCan0zIo5xsKs8wVZNFklDd
	QuSpmeE75k68Jt5QzKLiCLcdcAo13Nu64/VuxQ8PRjcnzP0WQU06kcfGMqPJiKkFLtU=
X-Received: by 2002:a05:6820:20a:b0:719:1ad8:a34a with SMTP id 006d021491bc7-71f6d36dd33mr2330416eaf.67.1797429944611;
        Wed, 16 Dec 2026 06:05:44 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:44 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 15/22] ALSA: mixer_audient: Create matrix programmatically
Date: Wed, 16 Dec 2026 08:05:02 -0600
Message-ID: <20261216140510.908450-16-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

