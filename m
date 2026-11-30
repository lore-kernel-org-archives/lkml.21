Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057123;
	b=xUWZLYG0uXdxo2fMM263W8KmuI3LwSil7/TT6f2KDPVq3DrONG0tYZS/SjM8tnu8Gs6v
	 yt2FyQLu9F9aY7EBTjAmyxw/A5Y3Tzn1XZ+r2fJsH4m+PoKSbMDKcCxFv9sOhQG5b357b
	 EIbzEikWPkFie7e5j7p3wLWoKNjNlkbTH5RinFtVl8hL2YWll5NtKw5qdQWkPSrnUqdTC
	 M71l+E4D0+QMg7hBhJkLfZPk9f7ICOG8zb067oTCRunMNmd4uOWOkg6Sj8XROWAoaxgtt
	 mgQkC55GkL3uHaFLI20Md9LxxPyf2eooPz9SIsF/vqDxBWlkO8Yxe3+KVf3Qfn3x5jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
	b=REJgddvpykA+b48RIrYd/e/wAgI3yHHJh/hZ5aC4ILcTayPsNkzXAS5xNKFVa7X5wzlI
	 +ILw1YAfthBoTv3funLSroio1TDanYMbjqrdSTsnq7guJTa1D3u/zGjvXSFhTWpjiIvUP
	 l9lwLgzrYqzS/9zchVoqVEnYlhHunjCD1oet2nXs/OyV0am67u1hX6gJG/jOdPo0LBGwE
	 ahOo0R/ckXKv7FC6nK3sYPxN1MkeOy4Gj333zF8MJTLVMFiL87Qs4BLxdYMlTM1wK6yhC
	 xOjcfH9aW/1bEAZI4h6gkYlG5xvEysefQtGHvYJfgqe+oampfu5G5gpk5miFmWBK//w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3KAObcH;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D5A606A6A4
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D5A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3KAObcH
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8629fc8ad64so5704233a34.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057122; x=1796661922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
        b=M3KAObcHe4p6fMVjYw/JU9yjHEWoprAlTM8lyqZ+FsfermeWnPpk613SomveoJ1hyv
         7sib/jbI4kOQGYa9sBLWTvtzC0+ODlOm8Lvt7Dcypq9TRkhZFaL7gsqf3+xylFmeBavG
         OR81io9nw0vsZeNnjpp42g6XgZ5LZaOEsqTNfKi0Zt0lzB2zsE54y8TkBxTST1bMgton
         UL2BJL4JvmkTBeQZJ/QOm44uJg2cuhVuaZFbivkXjNraMglQmBes0apLgBZ/Gh/wurRA
         cfSbi3uReauZPCC3bHi63Amy1biNz24YWcvdB9SKNZZrtlwIlN8xYD0PJd+cM2azJTp3
         M5TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057122; x=1796661922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhIlM37b8j5lGa7G3FH4P71UsDNxzjXVBxuRzQjTlsE=;
        b=Pi7bJQprNmpkcxBcUpkR6O8nfFzLYCjB9yasNYkNzR1gjfBo7efCtVX5xGzrCaEeN4
         0jk0tiYv1PUMMDj8QWdQp36qj+wcxbKizdSmmjcVRdWFC9jOwuVsVBIka0VKojZe5U5U
         unnXZf2p+3seuW1o4YVdV7BPZFNcPKnbwITEUQNc/Z+Pxa11UMS3wU/Mum3BOeRGOPiG
         mpToBvUy3utVw344zxZtME4dySD3GWb0h3WdqTM6trThXcXOTroKpYS/P3yWqHIEhyo6
         beVwfWErL7h7SQ4S8G56oZZS4JghyZL0eaaoa6qgw4c932+kPh7wrJC8lYGbD1P1TJhs
         82gw==
X-Forwarded-Encrypted: i=1; AL+hErE73K96hVHPvcbgkNowDM3/r/lz0JbQbN4OVBhvk86GEv+bzG9y/soQNKAK2HoLSa4JStCSh8Wnui26TPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WGz4X5ZGO9GU/pB+HJ2oXFHTULJLH+iwjwWbBDqeJIiNFPfsR
	FYkueMuHpDaMK5mWmqkvlHbqXFyjCYZKnXNDaBQlvuj90EgGXximZshs
X-Gm-Gg: AZFdTZeOooZjJWAs61kwE0ujerF/vweml7ZaCN/8818pvwwSzt8krtwrwcK9ZxOQU0g
	vJnH+vhO8hHBcdo7Dh+gPN+1KLERgKg7niGkM9mPMCoGkUWcuQiOUfOlWD2qrfgyM3p5J2ELxmA
	MKRE4DPPsUBjQRD9HhbyMB1AZYP8fg0MPI/I2Rd9PjAxFkojIy4jidlc93BGDsgbX3y3hcktF5f
	QIz1JuT2IEA8a/TqK9cP2LOjay7YWyhT8/DCbCAuNP5h+PxdZSY3h5ufHctIyMJqxUlsDYEIpBR
	4HoK7GBa6yFEobhrFQt6Y2g6h7MPd0A7fG/6Ytii0/ovt5RxqbULUNaSoLJsGEnWGlL01bYEV9R
	09fgWz6MgjWdpbRvfYOgKNeYOIwUkjMUsiXjgxE38t3NZkpYeGaqNuh0BGwZ0I/Czzc4/pvBO/1
	e/hhhcau0UKscOS6drWksdyFGUm+H0lTYmR2S3uRqBi5sHpjiaP+PMfUc86Pj66ONhjKrA1rJot
	9iejNBCsFR78gzS9Gec/teRNBzoOlNoBC93udroY7BRYOsX+HXnpwAWzuHrAVZAs6+IlpnETLjy
	un4MOzjwSwgqPQCN8FkhzlPgF8Mh5ZsPn0n9q28dCe0zKC9z6bPU8OWeeLzmTdCXuWA=
X-Received: by 2002:a05:6808:1528:b0:4f9:a153:8446 with SMTP id 5614622812f47-57a0980a5eemr35134783b6e.38.1796057121951;
        Mon, 30 Nov 2026 08:45:21 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:21 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 17/21] ALSA: mixer_audient: Add enumerated controls
Date: Mon, 30 Nov 2026 10:44:24 -0600
Message-ID: <20261130164428.2930348-18-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 139 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 134 insertions(+), 5 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 12b430ebed9e3..77f48d9a74917 100644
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
 	unsigned int res;	/* integers: device units per control step, 0 = 1 */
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

