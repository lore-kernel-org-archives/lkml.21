Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575622;
	b=siNFZnTMkt0/0jk94sGi0VCz5VqM6NgaiGaAoqyJIl3vgGTWhZV5PpySubLvJZz7THrk
	 LiCoHTjvWQCApRGCaCI8wZ7ICAEj9XXyqR2p/HALhnEi2yAzSOn7cSRTpk+Uswu+Tf2CI
	 X7Mr48n/WcLUdAUpSLnuhifqu7N6rx5V1QMhIH9EujU1xjp4cH283cd4IEBNAC6Gi6VQi
	 1XtoV5av/ahKn74xhusptvXqFJLBxYiEqDIPMHhzIMJg+2NqG42bWrNXLBWWccIfbqbQY
	 hRvoX9deANkJVFkUdM7pQopayjZronuD15lLE4NzztWxytxowDagPR0K2WsISfiGwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wEQWilFpoeNBm+emrDMIuoCux0u+9HvJnBAcf/JtOaM=;
	b=rMJnJ5MEZWNsOcmTp5OYVmXe48beRbNhLnva2WloTLCNGN+RqYCje+7dRAVwfxtRV1AE
	 T0MLLOMZsCggFFDOxmSoZr+iBHe6ws/iEc3INKxVgpPDC+8MMSdbglIjoVAJQEDhRZ1YK
	 LNe3W6ELWayXZg/DX7/eR3YCvl+sP8O23VlgDWE64WJcltcpirLU9iCqVLb5JQYwl3G7v
	 D1we7k4MzRP4qlVzmiIvqZkkizuHJDiqG9+8od39orrW9g1Bsajp+IFv2VPC5ZlghKJIE
	 9x8wY1qAweIyt/lC90SQ8E6zhdR+OvfBFJwmLmIwuVo3n4jVyD9izo5A/tysUQiUH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtxGcX2;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6CA606A68C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E6CA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQtxGcX2
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862b090e41eso1382066a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575620; x=1797180420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEQWilFpoeNBm+emrDMIuoCux0u+9HvJnBAcf/JtOaM=;
        b=kQtxGcX25xsk31NHlq3GywBNbzf/C+ZVDcJhVvt8PLJvnXwJhjYbaAgl6U1yJPw7xc
         oq+7HxJhxmirXzC/4ipEhbWXvE4RhGbNlQxShWGSlk0yZIBqgRBfFtjY312uvcrBjAS3
         LSo6eqxyfEb0l6Z+OGnD3iRk3yRsXue8Mf+6Wl0CT76HDTaBrkfHLP5wY0dXnEDJQoAF
         XjCohBtkvYNOqiaUr3Gc4p9kc+JyxouYus4FhXYCtDl6wqSm0XPT2SRHMFRahaRYzcMZ
         A4+Ph9KEcI3dOoBLfpE8OA4P4XmhvR+KJo/j1oPHsmWJe+rF/CZFjP4XzdxThUfDMR+h
         citw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575620; x=1797180420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEQWilFpoeNBm+emrDMIuoCux0u+9HvJnBAcf/JtOaM=;
        b=E4yLWPbedDFTrsEZW8Y/8UOnWiDpahf7N1xUrcfq5mCuvkc6q81iPomQ62V5Amsy/m
         +tnB4feDEunqDE4qeqBRptaFsvHUrz9/7maUyrupRnl/od6uVWw9rzV7bSgRD1JtsHnn
         mJ4mYzEJ8SdK65LR1fFgNfie0k6Nx3Q4iMe0BMCt7dSa3Qe5iF0269sOVuhtqMIkE7i1
         TYYXJvU+v5knx6YdaBbqHDogxFv66jXCtprGF6Suit1JHNBt7Am/pTnla1PWvcFfpZlT
         T9SOxk6lXZ3tC0M5hNmy3169V632eTV8DbVkKX4r4M6CoeuclrRMTyQICs++47SVPOwJ
         Scjg==
X-Forwarded-Encrypted: i=1; AL+hErHfjPrbMPpmlv2cAzimUpXvIGaJUniG5nT/tNV411YHMxtcA4Kgrnigz0JJwxzzNxpgMyRDDguhSQyzHN8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QBvMV9clGeU1qH+PB0g08UuHCr3AtxgqFcPudufxE5v5FYCUL
	t4VjfACxErHr7SivKP7xsW/K7ok8lbHKJtwb4G9mYYUYAExPTgvkrz3T
X-Gm-Gg: AZFdTZellqcmJ4Tdd+C4MEsAsTm8b8yUFuLTA3VCrB72PLIcj5fHVgacuFIrIklQSSg
	iQ5Cvw9eYNuPpSG4fOWlko5GlnVN45bOwD+myWvWi64ni8izlFkz1/yEIKg8aiNXV3Dc4NFVzHO
	jpE2mp6MMYYNqJI5YkmCX9iDYW6tPjk30JO2LfGTAoxo2XJs5x7j3fVq+fyazamllAMpeAaNg+w
	AeZomYtx1KeOhgDP0NuEFAQwNM6MhYSNzaZNagRhPrhJ7ueAyfi2Oazdg5kUJEJPIYYV/z1rxqN
	nkUPGnLzgFdf/hyzahEFStw7hruoI34byu3099Nt48rdeveAdkJvuZOmEeQYm0X2cbTrzloUqSA
	oJnAmRK6jqqno3NCMW8ubyQ+sFYVpa+R/l1RoI9EU53AP88cLSLYYpaRUt+VVLfpIakTM+t6H7a
	dZx3S3R4Zif01PyMSRMKvIOhSh1WqlBsc9RH7eNk3ZI1YHF+kevTxgQzxHHH4iZmoTJ0KCLa/ZR
	EW3TwekxdLiAk0J8FSJnWc8Y594fU9Y4HO5OaW/mngZBMYqvXBxd3iSjPYvflq/MqdSBNs463uM
	2JAD0vRbMAemyCELTaZd1rHqvGfzal/d3E1F1GslsfdlpJE=
X-Received: by 2002:a05:6830:3155:b0:862:acfe:9281 with SMTP id 46e09a7af769-863f89a53b7mr7833268a34.15.1796575620359;
        Sun, 06 Dec 2026 08:47:00 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:58 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 14/21] ALSA: mixer_audient: add control value caching
Date: Sun,  6 Dec 2026 10:45:58 -0600
Message-ID: <20261206164605.3509988-15-mrwillporter@gmail.com>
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

In preparation of id14 support, add control value caching.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

