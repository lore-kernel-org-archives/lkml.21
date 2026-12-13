Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138276;
	b=WU9837r5Agk2gqQcR+cVtVWM1HTld4MWi2BJliONnV/fHdYdPhQjQHi6Pu+3jMXjo2y7
	 ktDRgWumChTENTWqHSeDDOOS+I2qSPbgDT2Mgu8RjaVIoa4A6+U74clsDUzYAfRggMEz+
	 mZBmWNJrFn+qewlB5H3anYo7o5GwOJ0Kd8RzPqlw77nl6GF+IRrGlVz+VKLIx8gDCr9Sz
	 J+6Ivp44Ypb8WLS+gtM1IH4eXSlqWGY/3TKh5DXfhyFgaMZOWloRvkWqhfvX5NYFn37Dq
	 lHd88oMzkkPsULmQLiBuJKeIPYLyOfDTJJhJT7Ir/329h0M/PPXVDKHLzMttKedweUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
	b=M8hNPFEomrdAGGCExPDJ1mt7OZQINxHGK2GyqtPhshH67sljqTn3lY/uGOlyNjS+p41x
	 cbqNlENXnLvQhhKcLvhgCkjpJ9VCLSsGmN3dP9C1+fezNo2rObrpndtK4FIqN1brkWARk
	 Yi0Yevg4gByAF/BpuSkbNeBLWJgBQxGBN0JVnphzV84uX6keJaHT8ui1MthmQErhWNQTS
	 +tIEqowBMsJ79NvXOOwf3uIUB5jmoUgBNpJMytc606by5dsgGG1O29MN4MMHekmmDBNds
	 VsdeQzj7qGajlgSHaJBrV1+xW79TZaQyxl28Mh4TOzb5fUBsDk0sS/s5QHAqFF6g4Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9mMMde9;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18186606A684
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18186606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9mMMde9
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad1db7e31so1409513eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138275; x=1797743075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=k9mMMde9IxyDHZ/f7jgtgz67M4plZ5BO2WglP6PdAFlPkgp2jEugAMyDIrBllhryDD
         N9VGfUDS+nU0MwtojAnsVoFWm9Grq7SmS4VlEce2EXe2r4qwESMTNeW5IbTmUdXXXPu8
         QuofO3pnSnKlJdsixV7zkl/3gT5NbeWR12RY1lIJhwxGSOQy4hfsl1cPNUC/siT5so1+
         Ht/6ZA/aIXmWeSoOt+PTHPOOTFXSyaw1j0qfdo5JukkQpWwbbucJniQJDWCJI3hpvzZq
         hl4+oD/ZInwHyoYiE/a9KSd+uIemImE/avhgzqrFQp/6q6rgu5/EVimkSGN0U7IdWnuG
         JWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138275; x=1797743075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=081/68gN+VRZJ2XCXH7RNDG7HPlEBJnIIR0B4s6qqVo=;
        b=sjduUPq1vPkp8uEaK++rhYU6Is+tx6RZlIngCJOC/CiVvNDmzh33uOhJSBmQiRcxF0
         +QbMqh9IRZNh4DG055I8TgIFpcKat7zwIfAegCh0e35OXdbAvQq/Rchox9sCLR7iFDHR
         8Xkc+fgQR6l3SoBjxj2XMKHsQ0HyNlWb841sblAuMX0SLAkk/G6brqFGKGf3OrObZvfH
         1DlguRl/4tTVABmC7+BoTov517OtJx+gcErrTFCDRVjbbAzpOk4/i+coWAydkZLX7YGQ
         Ln0hxCbJZOuvTwg3yqNvPOoKVAZwRbMpqoRWiiw3wYK7+mX01a/xebwSY6ZdJ9PcOFbY
         KlmA==
X-Forwarded-Encrypted: i=1; AL+hErF2pnSwVyOE7efbUOwixhb3y2xRceabqlzzUukz0m7ib4BzhJUyLGEe3Pb6P/K5XgnfsTYp+U7MZMV5QsQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M0Iv4yhPhHKJ4cJ+hJgyOYqxAXOvG8B6INC9uKZDnT8c78Jh4
	tDbZq2mo0mL9uNJvOhFsBQhXUsrc9uMKEZJxwDnI5/4N2L6zYsfiBfbW
X-Gm-Gg: AZFdTZdWCgr6PvRRH82yuw971aT65ffZFrvAoPbHAkJwlKDyKVuaGhcLkS62KPByeF7
	6KWIJzo/PmCJHdfJJx7gZQBoy8fM3F9+5IBkwmKkS5X9fTA8/LDpSq5dNuFdzUx0f8vN9R7TNUX
	hT8j94KGxC/DwOxp6Q7tJDB3iMgL4i4aX9CzJppB7itH/JpOAnyxCll4FJUj7PJaGHqxQtygG4d
	986vtWc6WxW0ubbFZqOMQpOf//rdegwr9W+b5RxpLh9AIsF9AvGcTGaJ6uskX+g0fJ3QjlooJQB
	EBRxeavRrz7RU/a9sHQ2wR4QrI0u9KgugUh/54L+YO3qap6k00IC37jS/9pfdi7XkDmscmmioSr
	02tCv8vEOQhhErKk3XeH53PntWv0STCT6fGu6r/Hhjc7a1sL2awBJC5c2JDft0vor02QMKQwE6D
	dDiJtf5h2eFF0CNO+rH+nempus4sUDufWJZ8xsjbndQqhhz5vo5o+gt8MprO/PFo0yIjA35t8Fz
	ErTEPSKumMPHMp85vT5EylT0l6VxaQHF2g6gDLRddqMx9Ia7yPhdlTnSLlagaRtgWjiTwAO5EbB
	81akClEYUT19/qUt5IiE5CpmGQN+PX0Q8DRdmghsO3+PmpQ=
X-Received: by 2002:a05:6820:88b:b0:71a:d6ae:502f with SMTP id 006d021491bc7-71c5bf8f508mr2566928eaf.40.1797138275018;
        Sat, 12 Dec 2026 21:04:35 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:33 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 17/22] ALSA: mixer_audient: Add enumerated controls
Date: Sat, 12 Dec 2026 23:03:29 -0600
Message-ID: <20261213050334.4145299-18-mrwillporter@gmail.com>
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

The iD14 has selectors with a fixed set of device values: output
routing, mono mode, the iD key function, talkback source and the
digital input mode. Add an enumerated control type with a value list.

A get of a device value outside the list returns -EIO. Mapping it to
an item would show a wrong value: on the iD14, an unknown routing
value shown as Main Mix could hide a route that bypasses the speaker
volume, cut and dim. A write-only value that no transfer has
confirmed reads as the init value, as a write-only switch reads off.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 139 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 134 insertions(+), 5 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 0e0c3f3c052cd..dfb800289fb61 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -42,6 +42,25 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 #define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 #define SND_AUDIENT_CTYPE_FLAGS_CACHE		BIT(3)
 
+/*
+ * An enumerated control: item i sends values[i]. A get of a device value
+ * outside the list returns -EIO; it does not show a wrong item.
+ */
+struct snd_audient_enum {
+	const char *const *texts;
+	const u32 *values;
+	unsigned int items;
+};
+
+#define SND_AUDIENT_ENUM(name, texts_, ...)				\
+	static const u32 name##_values[] = { __VA_ARGS__ };		\
+	static const struct snd_audient_enum name = {			\
+		.texts = texts_,					\
+		.values = name##_values,				\
+		.items = ARRAY_SIZE(name##_values),			\
+	};								\
+	static_assert(ARRAY_SIZE(texts_) == ARRAY_SIZE(name##_values))
+
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
 	unsigned long flags;
@@ -54,6 +73,7 @@ static const struct snd_audient_ctrl_type {
 	} max;		/* for booleans holds physical int value for true */
 	u32 init;	/* hardware and cache are initialized to this value */
 	unsigned int res;	/* integers: device units per step, 0 = raw value */
+	const struct snd_audient_enum *enumeration;
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -539,23 +559,128 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	return changed;
 }
 
+/* The item index of a device value, or -EIO if the value is not in the list */
+static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
+{
+	unsigned int item;
+
+	for (item = 0; item < e->items; item++)
+		if (e->values[item] == value)
+			return item;
+
+	return -EIO;
+}
+
+static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
+				    struct snd_ctl_elem_value *ctl_val)
+{
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
+
+	const unsigned int nchan = snd_audient_kctl_channels(kctl);
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+
+	unsigned int i;
+
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
+
+	for (i = 0; i < hwchan; i++) {
+		u32 val;
+		int item;
+		int ret;
+
+		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
+		if (ret == -ENODATA)	/* unknown write-only value: init */
+			val = ctype->init;
+		else if (ret < 0)
+			return ret;
+
+		item = snd_audient_enum_item(ctype->enumeration, val);
+		if (item < 0)
+			return item;
+
+		ctl_val->value.enumerated.item[i] = item;
+	}
+
+	for (; i < nchan; i++)
+		ctl_val->value.enumerated.item[i] = 0;
+
+	return 0;
+}
+
+static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
+				    struct snd_ctl_elem_value *ctl_val)
+{
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
+
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const struct snd_audient_enum *const e = ctype->enumeration;
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+
+	unsigned int i;
+	int changed = 0;
+
+	for (i = 0; i < hwchan; i++)
+		if (ctl_val->value.enumerated.item[i] >= e->items)
+			return -EINVAL;
+
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
+
+	for (i = 0; i < hwchan; i++) {
+		const unsigned int item = ctl_val->value.enumerated.item[i];
+		int ret;
+
+		ret = snd_audient_raw_set_one(elem, ctype, base + i,
+					      e->values[item], false);
+		if (ret < 0)
+			return ret;
+
+		if (ret)
+			changed = 1;
+	}
+
+	return changed;
+}
+
 static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 			    struct snd_ctl_elem_info *uinfo)
 {
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
 
-	uinfo->type = ctype->type;
-	uinfo->count = snd_audient_kctl_channels(kctl);
-
-	if (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN) {
+	switch (ctype->type) {
+	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+		return snd_ctl_enum_info(uinfo,
+					 snd_audient_kctl_channels(kctl),
+					 ctype->enumeration->items,
+					 ctype->enumeration->texts);
+	case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
 		uinfo->value.integer.min = 0;
 		uinfo->value.integer.max = 1;
-	} else {
+		break;
+	default:
 		uinfo->value.integer.min = snd_audient_int_min(ctype);
 		uinfo->value.integer.max = snd_audient_int_max(ctype);
+		break;
 	}
 
+	uinfo->type = ctype->type;
+	uinfo->count = snd_audient_kctl_channels(kctl);
+
 	return 0;
 }
 
@@ -592,6 +717,10 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		knew.get = snd_ctl_audient_boolean_get;
 		knew.put = snd_ctl_audient_boolean_set;
 		break;
+	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+		knew.get = snd_ctl_audient_enum_get;
+		knew.put = snd_ctl_audient_enum_set;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.47.3

