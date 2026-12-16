Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429941;
	b=eGDzrwD5rAxVDnpOI9ntKxYxZYRYvtwXnYiaGINBdFgy6ASZc15jCckNQz731Wun26ZG
	 aoNzlC/cJlPG14/KjxVtc+luG84vhWbyx4mM1gE2diXsJ9EZ0z+vvkrfTjMl8SquN/H9V
	 XzAbxxBiFDMEA1mDXCvK+IS1hlVooHsdtOOU7Dka1S5sRiNAgnJ2ofWovtTiVSmiBXtvM
	 RBv+yVcfpTemOK409cxGOzssf/Y+7zI/agOjVGiFXU6qABC1jvI38btE9ySTc7yUkuF7F
	 JrOqeB8QPSu2DwVf4Ay0c3ciFy5Gpf3R5Vh1Bs4wvlCT44KfPsmaUB5sgAB26B2k92g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
	b=GEXOqvIbcKeOgT0YH0qA7g3Dr1UaUzLfPxmdy1F3rlYq8wpyNHq1CpDmK8y0bzwq4yDi
	 NrnO2u2w+zytTMSwUAJHIViEqLIh3b+1ElYneKrLJRu+UMlmWgSnrSECVKsIYWClDLhU/
	 pmFqxASVtP65co+Mzg42IV83D71rBdl5tRKI9DtqGFe49uAZowTLGNBoWkXDVVv3CPTNn
	 BoNnEud+WBVSse1ILPmNpq6hiX/9yrvZrL8s6RJuyhcKb7jfkz10a5lZsLYawgi9v6Tsd
	 LQ0mwtyDs+STurvDzkAxofCjqnDReQMCk3TYxi/+YWp9XtvrMvNd/28ZJdVof/xfR6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il01P49T;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BA8606A691
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BA8606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il01P49T
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86621a2b4b8so239797a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429940; x=1798034740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=Il01P49T/4cZiqOHXFkTqNdWLf+yS3AHYV08omZfDN8X+Y6BGFRMmEtNsI2qO73Wcg
         wHsODp5uWGkGrhHbHJTLovfIiUHQqbspHOKcU9cgXadRrDg3PbU8wXAo08N/9TuM+qJ0
         DPrt860a+B2EmxZSHazAtEQyfIOQSzQpyfz3TemgwmOwJIXq7bDlU0WYPBtV42B9CByY
         nnX+hwEaH6Hjr1/UcfB5Oc3Ydz/v3Qvs1V9kL2US+hTVuHF6PUt8MBB1Wpub81coFw5U
         0m9Y+mh1uE5nu6bJlcMfVHu4oAazAhkvV5/KuGux/DU4ynlsVnj9h4w3nfj62LkFXQtr
         dGNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429940; x=1798034740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTcc1V841ds3fDPe828S5NO1BYZQF4VJ3m8QVyflyJU=;
        b=Iv6PE+6g/1k1UlT5MU/mGN0bSjmCKHsCiOTVIIK9PAKWcRbySCfBDQ8qINqlZvAJAy
         WqeJfx31bwL7BJRUMAzrO8kRRLlFJPua7eIWib4I0DGTdpqGttH1mOO6IlRG9/fwLnMr
         +waUR2fxvIIfww3vssj8OVM73/cXuEkFn0oNccuBqUewRP+i52NapOU54rL2bEFFVa14
         +THnYQ+ZuoXtIiLATcKOGT4LA2nruSKsok6vcvuPG4JlYQ3aWL/Ts0qOVnBc1KE0+6UD
         pYxl2JJxpbrGHwySatvXZCOmzhpUDZx6nBHoiq6xzCjQ41rbw5WXnls5h7OeeSsFcDws
         Ws3Q==
X-Forwarded-Encrypted: i=1; AL+hErHlvvl81ZqzT6PSOcHbmRzSqq9b8rl0ffraphbcKaKQB2I5c1yViacFmYwczioTmSuEE2xSwaBI01x15lU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuXVSD0eYh03FIOzkuhTvvU6chi6kVK803RsjCiR3e8SlXTMFF
	HYJIS2evvXDDgXmTjTmnaGd8Ktke4/QostixbQVF4TQT/jqo2U01rH6E
X-Gm-Gg: AZFdTZe/PI6/0it+nToEtb7gbbH2k4SBvSzBGZBusCXxFUd9FiMcrWkCzvS16ZqT+qF
	HfWXnkWhK7ocgMNdGBpTINlFXcd6djrU7EzYCO5ZvDU4EX/kgOBli5B3Fnb9rwXwGpPVNI3j7OA
	PYcdKfso53hShQHcWNW66gM6TvNjxdNDOxKq5pUU1x+SSQlf6DqYw7f5HUOwhJJE/f4Xmcf2s+I
	7eWVKBshnsphb5u24qqoxFc1br9BHtrYKPdu5IZa4TCq1vKYGoGtjHGRwrHra+7Dxw9lv/QVW8W
	z99SuRyJaZ8PlW73Dh6+3zK7vkqqG4lAxL6g2uLgC1s47/Cc1EIHWrYgHJKv4LDxdW/oAVxcJeS
	s3xFvDLl51PfbgOPocW4O78u70Thy+k9BNUxsYsbIbMJhCpjsS0wf2KIuAnwwZ15YSeE47WmkyW
	XGuBrglL5IVnQSg4OnqQmXE8kzq+ZaWab87+ZD73xQ7mVxwS9xJJJyGjl9RJ49R+jBNGPs8W6Z/
	doYSca2OV4Qs8pljdSwvsQAo+otElHH5xaeeMTEEviv82hDYjlzVRm5arVHc5q0RXadDblIwRBG
	AlZrM0boY25Vb7XS1V8Qu86nrX+bkCdoNMWO6QR1CGYrruq9/Lz3iQIrFAOQ+7ZL/jk=
X-Received: by 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr1268613eaf.85.1797429939211;
        Wed, 16 Dec 2026 06:05:39 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:38 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 10/22] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Wed, 16 Dec 2026 08:04:57 -0600
Message-ID: <20261216140510.908450-11-mrwillporter@gmail.com>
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

In preparation of id14 support, allow arbitrary values for true and false
of boolean switches. This also rids us of the tedious invert flag.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 43 ++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 23 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 57d856d252716..4b20db9a82e24 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -43,13 +43,12 @@ static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
 	unsigned long flags;
 	size_t len;		/* datatype size, can be 1, 2 or 4 bytes */
-	bool invert;
 	union {
 		int integer;
-	} min;
+	} min;		/* for booleans holds physical int value for false */
 	union {
 		int integer;
-	} max;
+	} max;		/* for booleans holds physical int value for true */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -65,7 +64,6 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = false,
 		.len = 4,
 		.min.integer = 0,
 		.max.integer = 1,
@@ -74,19 +72,17 @@ static const struct snd_audient_ctrl_type {
 	},
 	[SND_AUDIENT_TYPE_MUTE] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3A,
 		.sel = 0x02,
 	},
 	[SND_AUDIENT_TYPE_MUTE_OUT] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
-		.invert = true,
 		.len = 4,
-		.min.integer = 0,
-		.max.integer = 1,
+		.min.integer = 1,
+		.max.integer = 0,
 		.unit = 0x3B,
 		.sel = 0x01,
 	},
@@ -359,16 +355,12 @@ static int snd_ctl_audient_boolean_get(struct snd_kcontrol *kctl,
 		if (ret < 0)
 			return ret;
 
-		ctl_val->value.integer.value[i] = buf ? 1 : 0;
-
-		if (ctype->invert)
-			ctl_val->value.integer.value[i] ^= 0x1;
+		ctl_val->value.integer.value[i] = (buf == ctype->min.integer)
+						  ? false : true;
 	}
 
 	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = ctype->invert
-							? ctype->max.integer
-							: ctype->min.integer;
+		ctl_val->value.integer.value[i] = 0;
 
 	return 0;
 }
@@ -392,12 +384,10 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 		return pm.err;
 
 	for (i = 0; i < hwchan; i++) {
-		u32 buf = ctl_val->value.integer.value[i] ? 1 : 0;
+		u32 buf = ctl_val->value.integer.value[i] ? ctype->max.integer
+							  : ctype->min.integer;
 		int ret;
 
-		if (ctype->invert)
-			buf ^= 0x1;
-
 		ret = snd_audient_raw_set_one(mixer, ctype, base + i, buf);
 		if (ret < 0)
 			return ret;
@@ -485,8 +475,15 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 
 	uinfo->type = ctype->type;
 	uinfo->count = snd_audient_kctl_channels(kctl);
-	uinfo->value.integer.min = ctype->min.integer;
-	uinfo->value.integer.max = ctype->max.integer;
+
+	if (ctype->type == SNDRV_CTL_ELEM_TYPE_BOOLEAN) {
+		uinfo->value.integer.min = 0;
+		uinfo->value.integer.max = 1;
+	} else {
+		uinfo->value.integer.min = ctype->min.integer;
+		uinfo->value.integer.max = ctype->max.integer;
+	}
+
 	return 0;
 }
 
-- 
2.47.3

