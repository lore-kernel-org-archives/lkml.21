Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057126;
	b=0mFcO6tANBBn+gGR/Bx+kpqSU7lSC52QrscceAmPigFip4fE08bPvUdnEk4EK+CsvEd4
	 PAqfKZPNrZqp3EedZ/ngOk/8+MtM+TXpnjLOklcky34AVaMuzs7N93lwjxZh1HiqLIaF/
	 tivV+4oF6eiiiDTqBndRe2v4lbZ+YgOTH78k4neEBmJ4hoOsML2IrZre+T7/T6CgxjpNp
	 bHtCNxCd8bhFzuJfcKqckSHgrJnMN8/Aa1kw+QVbq8mb9Wig/v3UVU9W2KyjVqZbxPtBl
	 f8z9AH2nKvduQlUyJP5c6qDpUu3uvxxOrpxEjV13zvrXb7hHlrht8ZBz7E0dkqdim+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yx3SwA7yQGMRqjKBOf/7D/RddkH6gwcH23HQNG+QpQI=;
	b=A4Rmb5JJNCka1gVgvmfA/IIsKXMeqZx1NXe1bqja2yxHiR6zHuHGkfyzHsmeSR73ybbM
	 VHu9H9ghbUwjgJjv7lgu73vQUAg8n/cWzxe/Uj6TLJaxvRZGfoEalvRIlgb134JWgWFlE
	 pKZDxTFLubWKlQ3S+vjkxXduq39hKZaUXQZwCI1tkaUNQoA7vNVlic65spCcqybJ7HFm6
	 1uQcdYTrwxSV2T1gxsvzLW00uyZ6wBo+VpmUbqJ2Gt7leaWHEoCb6xekAdUIGLn4GzSyh
	 59Ake98X9iBduJVszZv7JgItbtV58Qw2tUIGL8pK1KgOEOGRynDTfRPufaiWOr9NYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAUEqU7J;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EF560A262C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EF560A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IAUEqU7J
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4d02cee5554so1205454fac.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057125; x=1796661925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yx3SwA7yQGMRqjKBOf/7D/RddkH6gwcH23HQNG+QpQI=;
        b=IAUEqU7JzXjbDOAm2MRA46hS08EMleRV52BIeJ3svdcfqqJCsRiQ5XIOZREO9NjtKf
         TvxNtH1StBZOcKGv067jURrBdH8FBrsHitbAPX0bOofYlFA7qdAR+szB6g67EWnyP+WL
         /MF16vRu3EgFCjJO5iX6ehyU07/lVlJ3ZY8xYUPN2/9X7cc1yk5LIqseQ0DpocePGKY8
         cbtUN43esmfkOYpTbTFudAHPSdyECeuBu33hCDQ/FX0Om4/cnlc3h0SNTf/nucBPL2ru
         HGfdAxpre7bWnPfvu7QhOvsFCUzyZ5SL+t4gekKnmB2vulsovqsMOtEHetNjI/xZ0VEF
         8IHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057125; x=1796661925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yx3SwA7yQGMRqjKBOf/7D/RddkH6gwcH23HQNG+QpQI=;
        b=l8fH5k+8JuXZGK+5RYQ1bZkg1lZJwhxbWegA7fIsjmo5yuUgyQX0PV2zPNNm8MpOYZ
         29wQK4NACyErv4ULQ07rdxFMrsBg+eHxn0VjgiePrep4o5HFrRFWR0dX+NAER1ELRJU0
         3gflpbLJxng4NJsaznFUSUlhf4pMuGv+PTH86W0c5ZvGew4lVPP77f9jqwNt92Lt/kNm
         vwdvjdIq54AZMlD65ruh2zjn8JhvvZqqctSa5nDw5Bm4H/b0IZAsMnKzTe//Bi7TGWUF
         fMyXukLLYrGYeClYphuSat4OwgDhrR6PgvNWq1fFm9bDVQvxyRLi3E1vEH1PafdqUHIi
         0n1Q==
X-Forwarded-Encrypted: i=1; AL+hErFFfq6JPxVI9WPUK3NANh7hTfwdtbtktskPDFphTs3X6Rbh7hvslNnFIML6fFffi8k1qY2H1fY2dqMkWB0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NVM9ilf+QWELkg97QLreLwSvTl18gqlD/5o65L4aaE+stQIv1
	4BH6RNGN53tX7vRgdfHbMAI3g+eDQhmt5hOnatU0LhYp41l7cGiDUuyj
X-Gm-Gg: AZFdTZeJEM1eTNje+T759P6e+HBxLsuqe7J9nnYQvxMWnlFuxKE/j1AMvBxBAdly25L
	OTXlp2ZPwPlJMXdgkuNLC1xWpYASiaUgvzYwJUQOFOOWyjFI3ctNo/WQzt1gbQZcPQsQg7EUfVM
	C0XaV9vYdoVIfrqnk56D/7agZCVh9N2pQTz5eKiSr926kRGvxSYC8JAqUFe15MaCbunuwvV+4eP
	gvtJwMYte29O+NU7gRmVoyJmXq0hg5XQoxwYIm55Nx59EZHgR46xLENPTCdprYLTKDvcWE7mHCI
	bTP1fAEgetBHnZiYXI81Fx8pbtVDWGUoKxLqYX9nBY+xC/oUe/k6QE8Q2ms7HiqAiSrgYHF2POG
	qcG9AMtFOu3RIdLMx86R/OnfK9g5pYuXWNV16kej22loEkFKVoSn+5UJz0FWcYRAkGkFju+6GaR
	6WhOxMesP12bfAq/gfpQlO1Xv8QC3s8AAtQjopFhjtBU8PMU6ShrOa46njS5JxbWT5Y0jqR/Zo5
	pH3Wzu8Jl6Aj+vfC6AnR0dVckTh8Reei023tpvZ3xCklE68aDBK7Ik1z/YSIWDCM2JDszF5dvPu
	ZRpw4yl15hh0AEnAseaa/fIVUgYX1NCTRO7ELX1uOMJ4mA==
X-Received: by 2002:a05:6870:b155:b0:4bf:1877:9efc with SMTP id 586e51a60fabf-4bf1877c3b8mr29068283fac.41.1796057125055;
        Mon, 30 Nov 2026 08:45:25 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:24 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 20/21] ALSA: mixer_audient: Unify snd_audient_*_set/get functions for different types
Date: Mon, 30 Nov 2026 10:44:27 -0600
Message-ID: <20261130164428.2930348-21-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

The set/get functions were originally type specific. With more and more
types needed we reached the threshold where it makes sense to merge them
into one function for get and one for set and handle the type differences
in a switch statement. Perform this merge to reduce code duplication.

Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: send no GET for channels the device does not have]
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 304 ++++++++++++--------------------------
 1 file changed, 95 insertions(+), 209 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 62f87283485d0..cc33ccf83c1c2 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -678,83 +678,6 @@ static int snd_audient_raw_set_one(struct usb_mixer_elem_info *const elem,
 }
 
 
-static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
-				       struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int nchan = snd_audient_kctl_channels(kctl);
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int i;
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		u32 buf;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &buf);
-		if (ret == -ENODATA)	/* unknown write-only value: off */
-			buf = ctype->min.integer;
-		else if (ret < 0)
-			return ret;
-
-		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
-						  ? false : true;
-	}
-
-	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = 0;
-
-	return 0;
-}
-
-static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
-				       struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int changed = 0;
-	int i;
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
-							  : ctype->min.integer;
-		int ret;
-
-		ret = snd_audient_raw_set_one(elem, ctype, base + i, buf,
-					      false);
-		if (ret < 0)
-			return ret;
-
-		if (ret)
-			changed = 1;
-	}
-
-	return changed;
-}
-
 /*
  * With a step size (res), an integer control counts steps from min:
  * 0 ... (max - min) / res. Without one it shows the device value.
@@ -773,8 +696,9 @@ snd_audient_int_min(const struct snd_audient_ctrl_type *ctype)
 }
 
 static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
-				   long val)
+				   u32 buf)
 {
+	s32 val = (s32)buf;
 	val = clamp(val, ctype->min.integer, ctype->max.integer);
 	if (!ctype->res)
 		return val;
@@ -784,96 +708,19 @@ static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
 		   snd_audient_int_max(ctype));
 }
 
-static inline long
+static inline u32
 snd_audient_int_from_ctl(const struct snd_audient_ctrl_type *ctype, long val)
 {
-	return ctype->res ? ctype->min.integer + val * ctype->res : val;
-}
+	s32 ret;
 
-static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
-				   struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *const mixer = elem->head.mixer;
-
-	const unsigned int nchan = snd_audient_kctl_channels(kctl);
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int i;
+	if (ctype->res)
+		ret = ctype->min.integer + val * ctype->res;
+	else
+		ret = val;
 
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		s32 val;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
-		if (ret == -ENODATA)	/* unknown write-only value: minimum */
-			val = ctype->min.integer;
-		else if (ret < 0)
-			return ret;
-
-		ctl_val->value.integer.value[i] =
-			snd_audient_int_to_ctl(ctype, val);
-	}
-
-	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = snd_audient_int_min(ctype);
-
-	return 0;
+	return (u32)ret;
 }
 
-static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
-				   struct snd_ctl_elem_value *ctl_val)
-{
-	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
-	struct usb_mixer_interface *mixer = elem->head.mixer;
-
-	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
-	const struct snd_audient_ctrl_type *const ctype
-						= snd_audient_kctl_type(kctl);
-	const u8 base = snd_audient_kctl_cidxoffs(kctl);
-
-	int changed = 0;
-	int i;
-
-	for (i = 0; i < hwchan; i++) {
-		long val = ctl_val->value.integer.value[i];
-
-		if (val < snd_audient_int_min(ctype) ||
-		    val > snd_audient_int_max(ctype))
-			return -EINVAL;
-	}
-
-	CLASS(snd_usb_lock, pm)(mixer->chip);
-	if (pm.err < 0)
-		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
-
-	for (i = 0; i < hwchan; i++) {
-		s32 val = snd_audient_int_from_ctl(ctype,
-						   ctl_val->value.integer.value[i]);
-		int ret;
-
-		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
-					      false);
-		if (ret < 0)
-			return ret;
-
-		if (ret)
-			changed = 1;
-	}
-
-	return changed;
-}
 
 /* The item index of a device value, or -EIO if the value is not in the list */
 static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
@@ -887,8 +734,9 @@ static int snd_audient_enum_item(const struct snd_audient_enum *e, u32 value)
 	return -EIO;
 }
 
-static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
-				    struct snd_ctl_elem_value *ctl_val)
+
+static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
+				       struct snd_ctl_elem_value *ctl_val)
 {
 	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
 	struct usb_mixer_interface *const mixer = elem->head.mixer;
@@ -899,7 +747,7 @@ static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
 						= snd_audient_kctl_type(kctl);
 	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
-	unsigned int i;
+	int i;
 
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
@@ -907,32 +755,57 @@ static int snd_ctl_audient_enum_get(struct snd_kcontrol *kctl,
 	/* serializes the transfers and the cache, also between gets */
 	guard(mutex)(&mixer->lock);
 
-	for (i = 0; i < hwchan; i++) {
-		u32 val;
-		int item;
-		int ret;
-
-		ret = snd_audient_raw_get_one(elem, ctype, base + i, &val);
-		if (ret == -ENODATA)	/* unknown write-only value: init */
-			val = ctype->init;
-		else if (ret < 0)
-			return ret;
-
-		item = snd_audient_enum_item(ctype->enumeration, val);
-		if (item < 0)
-			return item;
+	for (i = 0; i < nchan; i++) {
+		u32 buf = 0;
+		long ret;
+
+		/* channels the device does not have are not read */
+		if (i < hwchan) {
+			ret = snd_audient_raw_get_one(elem, ctype, base + i,
+						      &buf);
+			if (ret == -ENODATA)	/* unknown write-only value */
+				buf = ctype->init;
+			else if (ret < 0)
+				return ret;
+		}
 
-		ctl_val->value.enumerated.item[i] = item;
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
+			if (i >= hwchan)
+				ctl_val->value.integer.value[i] = 0;
+			else if (buf == ctype->min.integer)
+				ctl_val->value.integer.value[i] = false;
+			else
+				ctl_val->value.integer.value[i] = true;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			if (i >= hwchan)
+				ctl_val->value.integer.value[i] =
+					snd_audient_int_min(ctype);
+			else
+				ctl_val->value.integer.value[i] =
+					snd_audient_int_to_ctl(ctype, buf);
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			if (i >= hwchan) {
+				ctl_val->value.enumerated.item[i] = 0;
+			} else {
+				ret = snd_audient_enum_item(ctype->enumeration,
+							    buf);
+				if (ret < 0)
+					return ret;
+
+				ctl_val->value.enumerated.item[i] = ret;
+			}
+			break;
+		}
 	}
 
-	for (; i < nchan; i++)
-		ctl_val->value.enumerated.item[i] = 0;
-
 	return 0;
 }
 
-static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
-				    struct snd_ctl_elem_value *ctl_val)
+static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
+			       struct snd_ctl_elem_value *ctl_val)
 {
 	struct usb_mixer_elem_info *const elem = snd_kcontrol_chip(kctl);
 	struct usb_mixer_interface *const mixer = elem->head.mixer;
@@ -940,15 +813,28 @@ static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
 	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
 	const struct snd_audient_ctrl_type *const ctype
 						= snd_audient_kctl_type(kctl);
-	const struct snd_audient_enum *const e = ctype->enumeration;
 	const u8 base = snd_audient_kctl_cidxoffs(kctl);
 
-	unsigned int i;
+	typeof(ctl_val->value) *const v = &ctl_val->value;
+	const struct snd_audient_enum *const e = ctype->enumeration;
+
 	int changed = 0;
+	int i;
 
-	for (i = 0; i < hwchan; i++)
-		if (ctl_val->value.enumerated.item[i] >= e->items)
-			return -EINVAL;
+
+	for (i = 0; i < hwchan; i++) {
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			if (v->integer.value[i] < snd_audient_int_min(ctype) ||
+			    v->integer.value[i] > snd_audient_int_max(ctype))
+				return -EINVAL;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			if (v->enumerated.item[i] >= e->items)
+				return -EINVAL;
+			break;
+		}
+	}
 
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
@@ -957,11 +843,25 @@ static int snd_ctl_audient_enum_set(struct snd_kcontrol *kctl,
 	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
-		const unsigned int item = ctl_val->value.enumerated.item[i];
+		u32 val;
 		int ret;
 
-		ret = snd_audient_raw_set_one(elem, ctype, base + i,
-					      e->values[item], false);
+		switch (ctype->type) {
+		case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
+			val = v->integer.value[i] ? ctype->max.integer
+						  : ctype->min.integer;
+			break;
+		case SNDRV_CTL_ELEM_TYPE_INTEGER:
+			val = snd_audient_int_from_ctl(ctype,
+						       v->integer.value[i]);
+			break;
+		case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
+			val = e->values[v->enumerated.item[i]];
+			break;
+		}
+
+		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
+					      false);
 		if (ret < 0)
 			return ret;
 
@@ -1024,22 +924,8 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 			   : SNDRV_CTL_ELEM_ACCESS_VOLATILE)
 			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
-	switch (ctype->type) {
-	case SNDRV_CTL_ELEM_TYPE_INTEGER:
-		knew.get = snd_ctl_audient_integer_get;
-		knew.put = snd_ctl_audient_integer_set;
-		break;
-	case SNDRV_CTL_ELEM_TYPE_BOOLEAN:
-		knew.get = snd_ctl_audient_boolean_get;
-		knew.put = snd_ctl_audient_boolean_set;
-		break;
-	case SNDRV_CTL_ELEM_TYPE_ENUMERATED:
-		knew.get = snd_ctl_audient_enum_get;
-		knew.put = snd_ctl_audient_enum_set;
-		break;
-	default:
-		return -EINVAL;
-	}
+	knew.get = snd_ctl_audient_get;
+	knew.put = snd_ctl_audient_set;
 
 	elem = kzalloc_obj(*elem);
 	if (!elem)
-- 
2.47.3

