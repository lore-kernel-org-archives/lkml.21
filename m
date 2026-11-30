Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057116;
	b=vir99nD2w9U3Ryp4oh1kmK+LMlXuTl0xf91FgJgz2ARnPYUGnV8UtBve740Ws10PkucH
	 vGpgGvj0iJhBmYF6VMeQo+Mt7PNeKTRt5VQB0Zhu1Qhl075THYW/Ne4sUbRNelN/qKFPw
	 kL4cIwjkevuzAEheHyDhtSz2k/JWjqo+aVwOBI2q9jCKUwDKj/bmv8RHbjcobCctuhFJd
	 ojM1r+uWa7hzGVBiSO4rCxO2reqHQfytw64dNnfqrNcqxwg/Y/Z1sW6C8HyZ9tEgRdNS5
	 8MC+TtV2hRwEP+jUHcXRhbomybCLUbVG4+Z0zKUgH9BrfIqSTdaGSYUaDGtpuYpkv3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
	b=E04lLIAsA9ZMsD06QEFBmqc7NFTNv3m5QkxK+gFkbA2pzLHRAL14Yr7+6mFHVXacsrBB
	 /JEXWP7JpO4yvI4E/C3LwmvxQh0paEJOWDrtwz7vWxMiq8xUh8uO6kZyx5qSCQwef2xHd
	 vGP3opOCKuQy/aeCW8aJhwUMIETEk1QX86r7A61pYiEIegxYGNdMAyMv3rDGjMqOB8OHh
	 HVylXGyFrDAzTejRfi0cdIngmPxSfsv0D18hN95HQro5Tvo7oN9PHhhaj+b5jkoYkNGBT
	 zIW/FFhTYYlP5/LssbdHVTX3tvok/qAU7xadO97NRJ7L6aLtqQcwijyF7xjA9wLe9hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkPR0IC;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABD8606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABD8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWkPR0IC
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4bd734cf350so6135122fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057115; x=1796661915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=yWkPR0ICIkzoSaf+GzM9UW8CKf+z0aGCsf3KihK/PMua5sy29MqUpNAqlhwuZIe3lO
         n7Gv/FqnHqeNOnKGPffoZufANiA96/3vr9WrfNs0S5LBH/s9m9uT0WlADmKHJwIfyR9J
         L/39U6V3LhC0sVcw4XobuZbhXPYnqUo38nu9mIGs0Up9CFupZvODi3p7zneEpFxVlpmS
         ekfBAgD2STqUF+3GTCh8EGEqzAH2eJG2cRPl1KjUjiKn1MV+C/PktEP5BrAeupAfTpC+
         aNKXTaol0TFlh/nvRQKyM6Q1nr5WNM1a8dL2LMfjcDOHehwdBNYFna/xF7w02GA6vR2F
         p8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057115; x=1796661915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hza6mPfl16Jx4dGI4NtiUPguCTO4gtVvI7ZLc0SygHQ=;
        b=trAt7tUAUzYo1ugDyiso+Pfe+K/KzHEiBC21rcskwedHvDNKfy6svHP3C4dEyIjs7H
         VfKD2liUUJA+PPelLs4iV1MOfBkyhYdBxpTktWH0sPJcGeppiE9+Cly8LTdeAKuH/Ypt
         4jK6g6bnYEJIbrRhDq9gunD8sN0po5YaZZOQteyP7UP3K0KTL1EHir/M40p3OmQuotAP
         78EBIe0Ni/ktIgnL270NdHw1FuC5MT/lPbi32DmCZj3abvg43O67r9dHLSrrxsRGXeKK
         oy3eelP0+C1XM7kDZxlLxC9yArh3avCoVoZ+XG4bCheqtlvuWMIamTp0AkTFX2Qc5An6
         gRRQ==
X-Forwarded-Encrypted: i=1; AL+hErEuyHK+3jJouX4iF29Fy3LGFp8drftMpel6qhCnKzS9hRYiCGsrLYzr5ZhjWqWdzuErEX8rzoATbN0GnVs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lf5QMUZ8+0IaWB9ScBHvXctckNMOrAA5epccxwufMICQOkoIr
	qbXwQzilYVfIJpz3INDMDS9oDmtDCPi2FzPVg2VHC/biLd3nFK0CliJ6
X-Gm-Gg: AZFdTZfCy1aDN3ABJX/BtQ3LzdJJkC24ixirqRmtm3AwbmQ1AQ7pzHuj87A/7woHK1f
	M8FJYhKfJP/l3UtL9ORdvoD6Hko8zeMcbcw81tvZhcl0wiTCyBVe9svbfOJCo2wAEEEd8oMxXKu
	CC7OxG6+DHhQ7aab8BgPInUx9cDm3IvcCISGmS6GIwPek/QtrBj7amcusKIo7Ib0z3GgdZclxBb
	Q15n6BY8ISge0DPvg4UXDnU9dPiY2WhOL0ipn7aCnLJrLPAG/POQWTNsc/Lu4NmQhPT+15hyPnm
	FfUR0LgQ83UkmL9w4tcEChB3XhDGJWbqL8gJ7cxGZEVng1aBdqI2JPVdiRoE7OBCDQTrAw+gAzT
	eMW73lo5eawfV64+UicoxsoMjOhE1IB2YGr8ySJChCMaABoV8SO9tDMk+fpxgAeNgwSuC+C2dow
	yG/GoaU9wpKbUINkA4rlsjDd8JXj5zrQE249so4ENJbAY89kAvLAVaIZjWpTgjfyno4Gf8Q+FUL
	EA5Bh2e9aqOMqTKYw7I3rRMTfuxyjNFp3st
X-Received: by 2002:a05:6870:8244:b0:4ad:6502:7643 with SMTP id 586e51a60fabf-4bc82991307mr35410869fac.14.1796057114886;
        Mon, 30 Nov 2026 08:45:14 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:14 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 10/21] ALSA: mixer_audient: Allow arbitrary boolean control values
Date: Mon, 30 Nov 2026 10:44:17 -0600
Message-ID: <20261130164428.2930348-11-mrwillporter@gmail.com>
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

In preparation of id14 support, allow arbitrary values for true and false
of boolean switches. This also rids us of the tedious invert flag.

Signed-off-by: Christian Ruppert <arc@gmx.li>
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

