Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138268;
	b=gJBs9P6kUriiTxrzLiZO52BLIpmVSuFv8NVf2EmOdbLYit3znXC8RmOHvYgPlM0Q8RSA
	 PqbQb5eCWa+CHa0fqkg5NjworcRsTe2SjxP/+nKVnUuhFk5fzhAO1HfVRZTZlz7sVtn+T
	 hg3lmRPDbgFsYDoahPb7f76zmlrtJOhvwujSnUPqZ2kvRHhPqw8ed9N/JFUVMaMiYBpTi
	 2HorkbywhBXau/PpcIkqxjRBiNrMeTG/478GTRz9kcqIjqUhl0gpcuN9B0cZZqwIXRKgk
	 NfObyxeZkJ8/B7sdAcjU+Pk7l83mPJi+yWpsJVlrCDkVLQ/ISj/CF1Y09sqI/asNB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gik1KsjLDbg/sjDohI/MOBcyxFqeZOBlvNl3eVG0dJY=;
	b=mZvSgf+Uz5sFvMPC8M7T9aCLxc25rM4ZGrchJ+n+G38TVdMWB8l3SLvgWskjaLHeaHgb
	 5h/z7yehX72CfUtX+XsdMXi1geEdWv5B1svIU1beMTOMFGYbfpPWTWE2UpXZrX1411Lfa
	 5hd4dVjg4L5XILG/ImVzxvse/rAjVQG8QoAKWXpYznZJmB2F0L8P21eklA0Dv7NgRGsFZ
	 LIQ1PeQd+E9qoHc31yxJwUa6or+L2CPQGZfliSklxowiOZ4X6eWgoZRdAFdt7yZ1a2Tco
	 bgHx0N4WkGDziLWYaKpTMLWH0smDsYFBxAaL/6XEh5uGgDnTyv1AN3THIBMEKBD7BAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fACkw02O;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53482606A68D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53482606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fACkw02O
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71bf012f440so1491382eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138266; x=1797743066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gik1KsjLDbg/sjDohI/MOBcyxFqeZOBlvNl3eVG0dJY=;
        b=fACkw02OEJ0UL5ng6uW/Hus7h5UpZ7mHwFnmchR0Gl4J+qof9l7M5xBB3/XBCiGVi2
         UnTZSs7N33sXJWa0CImHJFG9TTZrMI7GCrRQM9s8svff/RqkGDAdo993ohkPu1bL5hU5
         bPqMmRBi4Wi/kzSAEIPPEnmlYdRAdeEO15rxho3Z3RZsS3ycRCrJou+Sbt2JZc1vD3Vu
         8dXN+gQouyi9ITj/CdOCVEVmGtkZPzXabrBj+RRr2XmknAmqSAEQI8k9+lgypJoeGEuE
         5PPZOtFq/j7pMSRfECJXfQ8tGbQ3Ma5VOVzKfWPIHVxo4O+qJUJziYBfjy5eRIZyjCWl
         /NTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138266; x=1797743066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gik1KsjLDbg/sjDohI/MOBcyxFqeZOBlvNl3eVG0dJY=;
        b=PBBaAeAhfGPnbr8eYlNxI0BKkTF+JUQ2Ux4jDBoM/myM3n3j2cSyK/GYdAHBwZmaeY
         PHz/yUusKUFRKmSzjZbvfpfXPpUiVO8KM5UJci3F4QpkePHLEwyNxJ+8x4HPyn1D5qRg
         ot5NSD/3w5p6pQ4353saAFxIgDoObzX/TsRbnSlNO8xZsc/a4zRKhFFc8F4qMj6/1Asz
         6toKlXhOFnOrN2N8wBvIWM99cBNdg4HnuKHB3KTmmvI/MGRoS72QfUk9YqmUikpV5WLn
         qLbrdYdCsOBp4twiKQAWWAS6cLd9ugZvNzc8bdKOB7vmxJjMNMqLfvDlg5bXmjAtWSR+
         l2/g==
X-Forwarded-Encrypted: i=1; AL+hErEMqXTN1MVbKDXW6Ad9KCbKpUTDIy25aHyCrHoYMugu/SEGbuv6f41MnJHAsr/oy8Lfs1CI0RcAsdi/S1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ahaqBJtqLoCutySCPB/1AbGEFs5+q59Wz2C9Oq2Pw+LGz6kCX
	iuHFXRqTCZBYeWh9qMeCtxtENZovwqW/OWEZCTcwBGrEQcjwqw//ftvo
X-Gm-Gg: AZFdTZeObgy7n3GNE7+4jJBeovoSZyBYyz6EqqfJvcOc6Fb+RhF35rlIJDPMOg6YFWx
	o4EdAsqtRfgypkV5lsQPppvNHczQldPW16iGpCX++t/oZmaiRsQgLmj8oGEmVIP1+UCDZCVbLqa
	1YQzRApkqbu/qSXMdfjgT0/yXiaI6ILEQIiskdsZotIqzmyvon8tcYFFBO76jbdrRS3BV6B5sDY
	xiQJGcnAyUzZDe8afrdGpncdPyN1EPcq0fUyAqF9nMMFUfRRM2qifRLotSlfc2rrmGI4hS7gK1v
	RY0x6EA7O/uR15AuxDXDrF7nLmSpcPkHIAoMfxEzlKYIQjtPg7+Y1mhGglfynI4PnXjf2iStpL4
	aOmIRJSjalVrVEYjjRNjgkWrxSPwpW6CyGj5BrW7HgYBbcLrxCTlMMjtVCUQfb9PQnj7E9q8fq/
	/7xB40CTQuNs7Su+tW7rM6iaPLPqmnsIBr6OdA02RsnDmQw7IUchse4JJssxPKxXxKp3+Kn6xa4
	b5pG5D9bApSXfixKSCvcpRLvmTjKZ3pYXzVkxNqtrgWSs1zmMoUbiCjb3gw6DS1zQH3y9jPd9yV
	x1P9LVHEZd55V5N+xba5Z3Gr2HjQ3RaBiwtp1j6exY7gl7X4BlrUv721ooA7uphrRXY=
X-Received: by 2002:a05:6820:f025:b0:713:da3b:8b2d with SMTP id 006d021491bc7-71c6238e152mr2557587eaf.29.1797138266171;
        Sat, 12 Dec 2026 21:04:26 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:25 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 14/22] ALSA: mixer_audient: add control value caching
Date: Sat, 12 Dec 2026 23:03:26 -0600
Message-ID: <20261213050334.4145299-15-mrwillporter@gmail.com>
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

In preparation of id14 support, add control value caching.

The iD14 has write-only controls: a GET on them stalls or returns a
value that is not the control's. The driver must keep the value it last
wrote and return that on a get. The EVO4 did not need a cache: all its
values are readable, and most are volatile.

On the EVO4 the driver now caches the mixer. Cached controls lose the
volatile flag, a UAC2 status interrupt clears the cached value, and
mixer->lock serializes the transfers and the cache.

sashiko-bot found a race on elem->cached. The status interrupt clears a
cache bit without that lock. A get that reads the device at the same
time then sets the bit again and keeps a stale value. The generic
USB mixer has the same pattern. A separate RFC will fix it in the
drivers that have it.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Co-developed-by: Will Porter <mrwillporter@gmail.com>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 144 +++++++++++++++++++++++++++-----------
 1 file changed, 105 insertions(+), 39 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index bdfcb7fcf531b..6c625b4734c47 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -40,6 +40,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
 #define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
+#define SND_AUDIENT_CTYPE_FLAGS_CACHE		BIT(3)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -51,7 +52,7 @@ static const struct snd_audient_ctrl_type {
 	union {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
-	u32 init;
+	u32 init;	/* hardware and cache are initialized to this value */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -91,7 +92,8 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_MIXER] = {
 		.type = SNDRV_CTL_ELEM_TYPE_INTEGER,
-		.flags = SND_AUDIENT_CTYPE_FLAGS_SIGNED,
+		.flags = SND_AUDIENT_CTYPE_FLAGS_SIGNED
+			 | SND_AUDIENT_CTYPE_FLAGS_CACHE,
 		.len = 2,
 		.min.integer = -128 * 256,
 		.max.integer = 6 * 256,
@@ -285,14 +287,33 @@ static inline int snd_audient_set_cur(struct usb_mixer_interface *mixer,
 }
 
 
-static int snd_audient_raw_get_one(struct usb_mixer_interface *const mixer,
+static int snd_audient_raw_get_one(struct usb_mixer_elem_info *const elem,
 			const struct snd_audient_ctrl_type *const ctype,
-			const u8 cidx, u32 *const value)
+			const unsigned int cidx, u32 *const value)
 {
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
 	int ret;
 	__le32 buf = 0;
 	s32 val;
 
+	if (cidx >= MAX_CHANNELS)
+		return -EINVAL;
+
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE) {
+		if (test_bit(cidx, elem->cached)) {
+			*value = elem->cache_val[cidx];
+
+			return ctype->len;
+		} else if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+			/*
+			 * GET_BROKEN controls are write-only: an invalid
+			 * cache entry does not trigger a GET.
+			 */
+			return -ENODATA;
+		}
+	}
+
+
 	ret = snd_audient_get_cur(mixer, ctype, cidx, &buf);
 	if (ret < 0)
 		return ret;
@@ -304,43 +325,55 @@ static int snd_audient_raw_get_one(struct usb_mixer_interface *const mixer,
 
 	*value = val;
 
+	set_bit(cidx, elem->cached);
+	elem->cache_val[cidx] = val;
+
 	return ret;
 }
 
-static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
+static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const elem,
 			const struct snd_audient_ctrl_type *const ctype,
-			const u8 cidx, const u32 value)
+			const unsigned int cidx, const u32 value, bool force)
 {
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
 	int ret;
 	u32 val;
 
-	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+	if (cidx >= MAX_CHANNELS)
+		return -EINVAL;
+
+	if (force) {
 		val = !value;		/* just make it different */
 	} else {
-		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-		if (ret < 0)
+		ret = snd_audient_raw_get_one(elem, ctype, cidx, &val);
+		if (ret == -ENODATA)	/* GET_BROKEN and not cached yet */
+			val = !value;	/* just make it different */
+		else if (ret < 0)
 			return ret;
 	}
 
-	if (val != value) {
+	force = force || (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
+
+	if (force || (val != value)) {
 		__le32 buf = cpu_to_le32(value);
 
 		ret = snd_audient_set_cur(mixer, ctype, cidx, &buf);
 		if (ret < 0)
 			return ret;
 
-		return 1;
+		set_bit(cidx, elem->cached);
+		elem->cache_val[cidx] = value;
 	}
 
-	return 0;
+	return val != value;
 }
 
 
 static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 				       struct snd_ctl_elem_value *ctl_val)
 {
-	struct usb_mixer_elem_list *const list = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = list->mixer;
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
 
 	const unsigned int nchan = snd_audient_kctl_channels(kctl);
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
@@ -353,13 +386,17 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
 
-		ret = snd_audient_raw_get_one(mixer, ctype, base + i, &buf);
-		if (ret < 0)
+		ret = snd_audient_raw_get_one(elem, ctype, base + i, &buf);
+		if (ret == -ENODATA)	/* unknown write-only value: off */
+			buf = ctype->min.integer;
+		else if (ret < 0)
 			return ret;
 
 		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
@@ -375,8 +412,8 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 				       struct snd_ctl_elem_value *ctl_val)
 {
-	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *mixer = list->mixer;
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
 
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
@@ -389,13 +426,16 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
 							  : ctype->min.integer;
 		int ret;
 
-		ret = snd_audient_raw_set_one(mixer, ctype, base + i, buf);
+		ret = snd_audient_raw_set_one(elem, ctype, base + i, buf,
+					      false);
 		if (ret < 0)
 			return ret;
 
@@ -409,8 +449,8 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 				   struct snd_ctl_elem_value *ctl_val)
 {
-	struct usb_mixer_elem_list *const list = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = list->mixer;
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *const mixer = elem->head.mixer;
 
 	const unsigned int nchan = snd_audient_kctl_channels(kctl);
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
@@ -423,13 +463,17 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		s32 val;
 		int ret;
 
-		ret = snd_audient_raw_get_one(mixer, ctype, base + i, &val);
-		if (ret < 0)
+		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
+		if (ret == -ENODATA)	/* unknown write-only value: minimum */
+			val = ctype->min.integer;
+		else if (ret < 0)
 			return ret;
 
 		if (val < ctype->min.integer)
@@ -450,8 +494,8 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 				   struct snd_ctl_elem_value *ctl_val)
 {
-	struct usb_mixer_elem_list *list = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *mixer = list->mixer;
+	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
+	struct usb_mixer_interface *mixer = elem->head.mixer;
 
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
@@ -471,12 +515,15 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
+	/* serializes the transfers and the cache, also between gets */
+	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		s32 val = ctl_val->value.integer.value[i];
 		int ret;
 
-		ret = snd_audient_raw_set_one(mixer, ctype, base + i, val);
+		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
+					      false);
 		if (ret < 0)
 			return ret;
 
@@ -517,6 +564,8 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 	struct snd_kcontrol *kctl;
 	struct usb_mixer_elem_info *elem;
 
+	int ret;
+
 	knew.iface = SNDRV_CTL_ELEM_IFACE_MIXER;
 	knew.name = ctrl->name;
 	knew.info = snd_ctl_audient_info;
@@ -524,7 +573,9 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 						   ctrl->hwchannels);
 	knew.tlv.p = ctype->tlv;
 	knew.access = SNDRV_CTL_ELEM_ACCESS_READWRITE
-			| SNDRV_CTL_ELEM_ACCESS_VOLATILE
+			| ((ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
+			   ? 0
+			   : SNDRV_CTL_ELEM_ACCESS_VOLATILE)
 			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
 	switch (ctype->type) {
@@ -540,13 +591,30 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		return -EINVAL;
 	}
 
+	elem = kzalloc_obj(*elem);
+	if (!elem)
+		return -ENOMEM;
+
+	elem->head.mixer = mixer;
+	elem->channels = ctrl->channels;
+	elem->head.id = ctype->unit;
+	elem->control = ctype->sel;
+	elem->get_cur_broken = (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
+			&& (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
+
+	/*
+	 * A failed probe transfer must not fail the card: warn and keep the
+	 * control.
+	 * We don't initialize the cache: This will be done implicitly when
+	 * the control is first successfully accessed.
+	 */
 	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_INIT_HW) {
 		int i;
 
 		for (i = 0; i < ctrl->hwchannels; i++) {
-			int ret = snd_audient_raw_set_one(mixer, ctype,
-							  ctrl->val_offs + i,
-							  ctype->init);
+			ret = snd_audient_raw_set_one(elem, ctype,
+						      ctrl->val_offs + i,
+						      ctype->init, true);
 			if (ret < 0)
 				usb_audio_warn(mixer->chip,
 					       "%s: cannot set channel %d (%d)\n",
@@ -554,22 +622,20 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 		}
 	}
 
-	elem = kzalloc_obj(*elem);
-	if (!elem)
-		return -ENOMEM;
-
-	elem->head.mixer = mixer;
-	elem->channels = ctrl->channels;
-
 	kctl = snd_ctl_new1(&knew, elem);
 	if (!kctl) {
-		kfree(elem);
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto free_elem;
 	}
 
 	kctl->private_free = snd_usb_mixer_elem_free;
 
 	return snd_usb_mixer_add_control(&elem->head, kctl);
+
+free_elem:
+	kfree(elem);
+
+	return ret;
 }
 
 
-- 
2.47.3

