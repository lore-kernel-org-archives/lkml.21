Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575601;
	b=W5pwJmHKaqNzeYHDHR0Oq5pD3GSIwuUPX6rywyIeT+q7vIdAWesCPBmg4Oeto0O3dHQ2
	 EcOuNdkFSkQ8jqJ9sLDcGe0elcZn71gb/FjdBMN1q7/jB23tshm5Gks9TocxUzZaxEWXY
	 Yzt8Hir6kCqbBdkQTEKOt2mN77RnUwE9X++7poHqMSdACDDpuhmh9NdyIr9kGl2AU7nla
	 S1CCGQD2scgu/kjcwCnZkL7W03fDD1+n0ps/DrUw4t0IqYjHittY0iBhNaaxh9b3spkXE
	 rSyGdTZOAytvQtl7NTQsJX1A+8PXSKfmk6ePgYwi8cTu6Q6tuCEzptTHQtmucCXDZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
	b=qu/Ra7LJsK4aRedsDeXtKY920pJcU1vcm5rx1ugJlWncEf7IdI5iOnnMkFd+iSkznHxZ
	 cB0Y5EuTkJuVyZ3v3fvqZzCQeAtFehHjKcGmd2bGQvf+XTss7t30Ohd5XoeAO8iAbYsFu
	 WmaEu9aZBts3MKEZ2omvJNd2gqoKciaFnuheoOYbOzVYo0gexSh0OiCFxGQKhCTFiD9dR
	 9a+JAxF26bIz5+kYj81w8h2UiWlKUX5vA4ZtQnUoHCpxCR/7YoulbUfAST8EDYPUrNpnj
	 Na3lHo5raa7h+osI8v/GwbTCWQsXLJMdURcuiTBiL3n3o7k5r0VZeZREcI6zt/smV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muATQOzL;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F7B606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F7B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=muATQOzL
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-6ddef424972so2219361eaf.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575600; x=1797180400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=muATQOzLzkY9jwMn4SD4HCUGj3dSlgSjVVKFmpofE9vIgPbcIcA/v+9rFBAOP/j0Sq
         9X2YgRbrTMbxT12IwzL7p5QH4bQ9jxZewCB2edieyGe88vGs68U6CfjdIcri/c+HUpur
         UvTszF3DzTmBivOfBH0z8307hj9XY8nRrf7f35+yhFuvnUsbI3jGMgzb1FAM3imXKgnS
         bgHN+SJ8iPVI5jLQ+QwAslCWHgw9RRD53Kki/zI4DTnp0HFpjnU/ALcfKZtFcC9W6NxZ
         +vQ+2UI2e8RGxCuvU1U7i49qLEx9RfdD/kwYRDkIeIhDnV8b91Rq/ZEIZk47wtszpL6C
         EPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575600; x=1797180400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyiQnZKauw9KYg5Q3tBZms2te2swqf4kHl30R10omdk=;
        b=HyIuPJmSmvKIZVvil2P2P2i+XSuWXv9QXK3Qu4763cAUWfKyx0A0Yg960m5C2e5v67
         +IVUMgBU1vGlXIFEBK2rSq8u8JRFhFrw7NKtjBxsg8iaNK/bLXLDBpzktA8pXZPcoh6g
         k9KEtHD6LyC/iINs7KwUHF68f2pTqTyXpyQwNV5Qsw4XY/VGaPwFjxcLl8pEv0P/tZ9C
         19zEujqovXwygMzaB/PRtOuRkDgQF5p4DnPYqa67JSvVKtHCvsn/XmsmhJ5yynBBV0Un
         2Ih2gdKvfEkd+eMzukVP9h5nuWkOJiLUvGo6OyJwj1oEsaQpPYhl0dxCNWo844OsnGBy
         8PrA==
X-Forwarded-Encrypted: i=1; AL+hErHOGsqnWvv9+2L1qzcDMc5sc/kSXvpImj70ixe+kha5b4HJDsKeAr5gHQV+a6ehU2QyER/wDbUzso74s0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6SAuIvE5u2zeNqPl7lpwdNOaippM7/g4tIjm6/QaxcVbuQF7r
	7KNBRb2w9Vwc9m2UXtihlKR6n2KvpSeXGSd5iw/HlAHOKw8FebY47W/e
X-Gm-Gg: AZFdTZeokFttSNiSGFLXb2JBuxZjzVOiHbzEShLYHVc1lGznp6eJvdx8WbxvPqx28Bi
	g2Dhs/zIZc6CmOxZUdQb69qXAitbpREDorm9S8ZIwRFtShCeeqhdrTI5a0K6s9i0xMd1CIKRJhA
	FugqBDo4Y4f4ZDqCKJvsHuyWmecd1vtShyROHOMGBYN8Iiet5qsbGro8sX9h1yVVm3QSdO9Ki1d
	FpMBeQ3oa64Ggt8do0O0ul86EvV3EUwRlgwabJlyReiDh3MVKedzkZ8OratE18MxgM+R2dSX/QV
	64irErnzE32ZLTLkKwXQHPwdTArxHiuKqDcMJdUD86pcf18cSIMOuUgw1zQbhuqcoagJU1uy2hz
	xxEjc/ab6XZyl8vfbRXqwFazlxWkk/EYdFwYubRdWp10o1RrN428WUMBIwRjQLRC+9OmhUwv6Ln
	7NlsaR2vTmVehdyD0KUCmZuDshXonRrVdbkSgsbnyLri3Rlv2NKfdeCk2yyTfi5QcPDLzdg3EEG
	DIDrBHHbqbaL6nQNB0maLD6DKxOLxme02jD61YCDYChuxQhT9qg3gedOyzdQAYWkrsQRZNTCE/c
	A6nxUfk0xMSsVPJN+DW8iMPFzwEGDvf+vZKorCwGe1CJZQ==
X-Received: by 2002:a05:6820:809:b0:71a:f0a6:e2e4 with SMTP id 006d021491bc7-71bf1acf21bmr6169118eaf.8.1796575599980;
        Sun, 06 Dec 2026 08:46:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:38 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 07/21] ALSA: mixer_audient: clarify USB control message definition
Date: Sun,  6 Dec 2026 10:45:51 -0600
Message-ID: <20261206164605.3509988-8-mrwillporter@gmail.com>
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

Previously, base values for wIndex and wValue were directly given in the
control type. Construct them from a unit ID and selector for clarity.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 76 +++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 35 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 2afef52a12d9a..63714d00592c7 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -45,15 +45,15 @@ static const struct snd_audient_ctrl_type {
 		int integer;
 	} max;
 	const unsigned int *tlv;
-	u16 wValue;
-	u16 wIndex;
+	u8 unit;
+	u8 sel;
 } snd_audient_ctypes[SND_AUDIENT_TYPE_NCTYPES] = {
 	[SND_AUDIENT_TYPE_MONITOR] = {
 		.type = SNDRV_CTL_ELEM_TYPE_INTEGER,
 		.min.integer = 0,
 		.max.integer = 127,
-		.wValue = 0x0000,
-		.wIndex = 0x3800,
+		.unit = 0x38,
+		.sel = 0x00,
 		/* no TLV here because we can't describe the cross-fader */
 	},
 	[SND_AUDIENT_TYPE_PHANTOM] = {
@@ -61,31 +61,31 @@ static const struct snd_audient_ctrl_type {
 		.invert = false,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0000,
-		.wIndex = 0x3A00,
+		.unit = 0x3A,
+		.sel = 0x00,
 	},
 	[SND_AUDIENT_TYPE_MUTE] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
 		.invert = true,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0200,
-		.wIndex = 0x3A00,
+		.unit = 0x3A,
+		.sel = 0x02,
 	},
 	[SND_AUDIENT_TYPE_MUTE_OUT] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
 		.invert = true,
 		.min.integer = 0,
 		.max.integer = 1,
-		.wValue = 0x0100,
-		.wIndex = 0x3B00,
+		.unit = 0x3B,
+		.sel = 0x01,
 	},
 	[SND_AUDIENT_TYPE_MIXER] = {
 		.type = SNDRV_CTL_ELEM_TYPE_INTEGER,
 		.min.integer = -128 * 256,
 		.max.integer = 6 * 256,
-		.wValue = 0x0100,
-		.wIndex = 0x3C00,
+		.unit = 0x3C,
+		.sel = 0x01,
 		.tlv = snd_audient_tlv_mixer,
 	},
 };
@@ -209,7 +209,7 @@ const struct snd_audient_ctrl_type *snd_audient_kctl_type(struct snd_kcontrol
 	return &snd_audient_ctypes[kctl->private_value & 0xFF];
 }
 
-static __always_inline u16 snd_audient_kctl_valoffs(struct snd_kcontrol *kctl)
+static __always_inline u16 snd_audient_kctl_cidxoffs(struct snd_kcontrol *kctl)
 {
 	return (kctl->private_value >> 8) & 0xFF;
 }
@@ -233,11 +233,16 @@ static inline u16 snd_audient_kctl_channels(struct snd_kcontrol *kctl)
 #define AUDIENT_REQTYPE_GET (USB_DIR_IN  | USB_TYPE_CLASS \
 					 | USB_RECIP_INTERFACE)
 
+#define U8_U8(HI, LO) ((((u16)(HI)) << 8) | ((LO) & 0xFF))
+
 static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
-				      u16 value, u16 index,
-				      void *buf, size_t len)
+				      const u8 unit, const u8 sel,
+				      const u8 cidx,
+				      void *const buf, const size_t len)
 {
 	struct usb_device *const dev = mixer->chip->dev;
+	const u16 value = U8_U8(sel, cidx);
+	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
 	return snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
 			       UAC2_CS_CUR, AUDIENT_REQTYPE_GET,
@@ -245,10 +250,13 @@ static inline int snd_audient_get_cur(struct usb_mixer_interface *mixer,
 }
 
 static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
-				      u16 value, u16 index,
-				      void *buf, size_t len)
+				      const u8 unit, const u8 sel,
+				      const u8 cidx,
+				      void *const buf, const size_t len)
 {
 	struct usb_device *const dev = mixer->chip->dev;
+	const u16 value = U8_U8(sel, cidx);
+	const u16 index = U8_U8(unit, mixer->hostif->desc.bInterfaceNumber);
 
 	return snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
 			       UAC2_CS_CUR, AUDIENT_REQTYPE_SET,
@@ -266,8 +274,7 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int i;
 
@@ -279,8 +286,8 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 		u32 buf;
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &buf, sizeof(buf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &buf, sizeof(buf));
 		if (ret < 0)
 			return ret;
 
@@ -307,8 +314,7 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int changed = 0;
 	int i;
@@ -325,15 +331,16 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 		if (ctype->invert)
 			buf ^= cpu_to_le32(0x1);
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-				      &rbuf, sizeof(rbuf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &rbuf, sizeof(rbuf));
 		if (ret < 0)
 			return ret;
 
 		if (rbuf != buf) {
 			changed = 1;
 
-			ret = snd_audient_set_cur(mixer, value + i, index,
+			ret = snd_audient_set_cur(mixer, ctype->unit,
+						  ctype->sel, base + i,
 						  &buf, sizeof(buf));
 			if (ret < 0)
 				return ret;
@@ -353,8 +360,7 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int i;
 
@@ -367,8 +373,8 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		s16 val;
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &buf, sizeof(buf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &buf, sizeof(buf));
 		if (ret < 0)
 			return ret;
 
@@ -391,8 +397,7 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const u16 value = ctype->wValue + snd_audient_kctl_valoffs(kctl);
-	const u16 index = ctype->wIndex;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
 	int changed = 0;
 	int i;
@@ -406,15 +411,16 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
 		int ret;
 
-		ret = snd_audient_get_cur(mixer, value + i, index,
-					  &rbuf, sizeof(rbuf));
+		ret = snd_audient_get_cur(mixer, ctype->unit, ctype->sel,
+					  base + i, &rbuf, sizeof(rbuf));
 		if (ret < 0)
 			return ret;
 
 		if (rbuf != buf) {
 			changed = 1;
 
-			ret = snd_audient_set_cur(mixer, value + i, index,
+			ret = snd_audient_set_cur(mixer, ctype->unit,
+						  ctype->sel, base + i,
 						  &buf, sizeof(buf));
 			if (ret < 0)
 				return ret;
-- 
2.47.3

