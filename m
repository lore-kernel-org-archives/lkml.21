Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138273;
	b=vfWX4XdRBDPI9eXrHqExFNPMShrgBAHbrqQq/JQEGnGrqoC2yNAeGeIaJTI2ydS2iGb4
	 IgT67dxVe3nzRsF8dU50Sx1rY/m0OICAj8Cg6j/V7wkITTTDxYgK/mak2H7tWPz0IdR0e
	 79e2+S1Yd6QlTbeANCkwnD++V/lKgtCt+QJlmsmSCEyUuIIWLxq4WKcR44LghrDn0bsDi
	 GK/9IX/FgXyi609nAbrIQsFf922D68y2cgPQ6k+No/09/9SbGWSpTGgbYUsdWHZQXFcnS
	 v4Rr0h9CqgUg83qg/f2xJwt/ckLxiu0oGbF6IpDXdjiREFJsO9M6kZC3hE+Gqny/yXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
	b=ctTK9Z4XowDg1ooo17BZzeTdT30M3Ymdn89i0GlbBWa/cRZV/eXt94NqpCEsPrbX7cK2
	 G9IkosFdTzXv1CiFTLLqz4IXp8OVG5bTwdlYrkqT/OF9hRegKutDHCPs7ddoycfvBREYQ
	 4xMvFckbo6Or1U/ZGSqZLbUYvJeG/JrMXtXin3p5/JkKiBX68LNYIBtFISUCptBqJ2CJt
	 EqVYGcBIgD6L0bN7Z8IsFjK8K8iR6QxdNdJq9HJmdFEpYNQFGD9557qqctX+ysYJhj9Ud
	 RSxbr+eWIUjw9nuqHq7JvQpbbhSLNuXVeuAcbRrko6A+mT6FxXT+A1k0l4Z7y4/p04g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEOlp+m6;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12948606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12948606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEOlp+m6
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-716c0217635so2984065eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138272; x=1797743072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
        b=zEOlp+m6zbLLL6KsxOXV7FHr0gLKbSqS+bVfX0CHfpzff5xbSpyj07RNPF+LDu3xq1
         /fb5aTfrreiffMs+xXlVRatNEOrvvwtF2DJpEm4+94AHXHWLdbbLN9jBroFwi/X21j4g
         q0u1UzlQ5ZPCU3YttuIgg3wGBbiqADNgRiXqKo/h0DxGt8YjRahxEFH86XD23dF8J2B+
         P2Ee89wutfNCcu85/dIPD7l9+2fMH5xftkuR2ERHxva7bpK2MRaETH35WEiULZ9EmQT2
         Qgfu3HxoM9pdJHLUsJXH/R62qOqtTS25YtN0cR5c6sglvtrApA2EtHhpR6xTbVp8xpqZ
         bdmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138272; x=1797743072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k9LX6hFqUKyALAFBZ4vppf9MXWidMOvhldQIok7KgcU=;
        b=Ib30+hESbQtjxQgO+kb+LuusSaq0puAi0KdYu/EAQD9dnjLyogKPwOQWFIWKDIoX/y
         gjrG0v6fui9kdvhyvlrgzfWPKQHY1LHRikqcxS0/HddENb1sGRUF4nmOmdild+6Ef6JZ
         oUWGpvdiVCxbNeEwv6uyHegVKJfIHUscSjCIr4epd7GNv9xEXDDEAiK/gpRHWLHy325b
         l9//B9WMGZ+6DrU12BcK2k0Yt5Ie5qevJJfluu4dFg7BS3Cv01VUwCOepyorY2oN6hKv
         OPaW7WldUUXbu9ftlq5gMOpzgZGoltXOqFACCDCQ8c7nKHIkaN5EL3aGQ7kjIhfisH2m
         HIDg==
X-Forwarded-Encrypted: i=1; AL+hErFWUG3ds2H0zxtwu2JFdD52MmobJh6i+hEtlbCrSm35pT31B+sCU7EPUDY5tVnyAXOz/HoZx1qIeVCgbEs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kyaCESWSIHDp4UzOnPam+QQpk7v+Lki05kBXLOAuMNtytnuAj
	trc/CMzJZ+XdHBzG7v6s+8J+kSHJ5U+dKDLmPwltCdlLI+upPcPACV6O
X-Gm-Gg: AZFdTZetnhz2Pu+G7UF078CYqeI0wbk1eWkaKNPgwmhfFhgg1Sd6O/v8NUm39Loar09
	8pX/2vPmLSooFwnTQ91ACOeLHPRxk5seBZLSArNzndiVhpVucYKujlY2UfFtkS/zHFhalJIj1TJ
	vpRAJq987ytnnIAGb4Tg9caje5m8vDcVlJ7EjBl/aDLdYKTeZdbCRcagYsG0t94M+Zk7fRzuZ5v
	mXwjuo9raCdTjcdyWhRlcskFSAICZ/5Vlaa8A+/1vDL/SbW0M7rs2eUEfCf9vpZpserbVK5YdH5
	yNuxwgQjIrQnAF539ZYX+p3oVY2ZR6g5JCzQUTvLgQPMmcqBeNR1Hxe4tkcUL+5a8ZW+T6V1/K6
	IDjARLbxtMxwg4K001RjNo/kEnMZzKuMeMODZTaIpBsUMxCwHRVwpiZfZl0gbZpMhHn6b/k4hZo
	yYeaCqH4CqpYtih+Xp4h4MmQiGG7dY/zWnH9bGo518nkGGg5tz1parFHiJE5iyeBNAjw7jKGypD
	ir3yZ+OOZu2Kt7c/fOsIllQ3kIEVbQ/+diU3p9RaZxLMY6G7t0NTlJkeBH+PYkDL6gTMTXY1bwj
	3ZaUX42K5C6o9BglrwCmMPGDXRGvg8IGybVcPDXN+xivzg==
X-Received: by 2002:a05:6820:1394:b0:715:21d1:b87 with SMTP id 006d021491bc7-71c5b4b4204mr2914932eaf.0.1797138272055;
        Sat, 12 Dec 2026 21:04:32 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:30 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 16/22] ALSA: mixer_audient: Add a step size to integer controls
Date: Sat, 12 Dec 2026 23:03:28 -0600
Message-ID: <20261213050334.4145299-17-mrwillporter@gmail.com>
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

The iD14 level controls use s16 values in 1/256 dB. Expose them in
1 dB steps, matching the volume knob's adjustment. Let a control type
give a step size: the control then counts steps from the minimum, as
the generic USB mixer does with the RANGE resolution. A device value
between two steps reads as the nearest step, clamped to the maximum.
Types without a step size keep the device value.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 57 ++++++++++++++++++++++++++++++---------
 1 file changed, 45 insertions(+), 12 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 56a9b9c04b369..0e0c3f3c052cd 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -53,6 +53,7 @@ static const struct snd_audient_ctrl_type {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	u32 init;	/* hardware and cache are initialized to this value */
+	unsigned int res;	/* integers: device units per step, 0 = raw value */
 	const unsigned int *tlv;
 	u8 unit;
 	u8 sel;
@@ -418,6 +419,41 @@ static int snd_ctl_audient_boolean_set(struct snd_kcontrol *kctl,
 	return changed;
 }
 
+/*
+ * With a step size (res), an integer control counts steps from min:
+ * 0 ... (max - min) / res. Without one it shows the device value.
+ */
+static inline long
+snd_audient_int_max(const struct snd_audient_ctrl_type *ctype)
+{
+	return ctype->res ? (ctype->max.integer - ctype->min.integer) / ctype->res
+			  : ctype->max.integer;
+}
+
+static inline long
+snd_audient_int_min(const struct snd_audient_ctrl_type *ctype)
+{
+	return ctype->res ? 0 : ctype->min.integer;
+}
+
+static long snd_audient_int_to_ctl(const struct snd_audient_ctrl_type *ctype,
+				   long val)
+{
+	val = clamp(val, ctype->min.integer, ctype->max.integer);
+	if (!ctype->res)
+		return val;
+
+	/* round a device value between two steps to the nearest one */
+	return min(DIV_ROUND_CLOSEST(val - ctype->min.integer, (long)ctype->res),
+		   snd_audient_int_max(ctype));
+}
+
+static inline long
+snd_audient_int_from_ctl(const struct snd_audient_ctrl_type *ctype, long val)
+{
+	return ctype->res ? ctype->min.integer + val * ctype->res : val;
+}
+
 static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 				   struct snd_ctl_elem_value *ctl_val)
 {
@@ -448,17 +484,12 @@ static int snd_ctl_audient_integer_get(struct snd_kcontrol *kctl,
 		else if (ret < 0)
 			return ret;
 
-		if (val < ctype->min.integer)
-			val = ctype->min.integer;
-
-		if (val > ctype->max.integer)
-			val = ctype->max.integer;
-
-		ctl_val->value.integer.value[i] = val;
+		ctl_val->value.integer.value[i] =
+			snd_audient_int_to_ctl(ctype, val);
 	}
 
 	for (; i < nchan; i++)
-		ctl_val->value.integer.value[i] = ctype->min.integer;
+		ctl_val->value.integer.value[i] = snd_audient_int_min(ctype);
 
 	return 0;
 }
@@ -480,7 +511,8 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	for (i = 0; i < hwchan; i++) {
 		long val = ctl_val->value.integer.value[i];
 
-		if ((val < ctype->min.integer) || (val > ctype->max.integer))
+		if (val < snd_audient_int_min(ctype) ||
+		    val > snd_audient_int_max(ctype))
 			return -EINVAL;
 	}
 
@@ -491,7 +523,8 @@ static int snd_ctl_audient_integer_set(struct snd_kcontrol *kctl,
 	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
-		s32 val = ctl_val->value.integer.value[i];
+		s32 val = snd_audient_int_from_ctl(ctype,
+						   ctl_val->value.integer.value[i]);
 		int ret;
 
 		ret = snd_audient_raw_set_one(elem, ctype, base + i, val,
@@ -519,8 +552,8 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 		uinfo->value.integer.min = 0;
 		uinfo->value.integer.max = 1;
 	} else {
-		uinfo->value.integer.min = ctype->min.integer;
-		uinfo->value.integer.max = ctype->max.integer;
+		uinfo->value.integer.min = snd_audient_int_min(ctype);
+		uinfo->value.integer.max = snd_audient_int_max(ctype);
 	}
 
 	return 0;
-- 
2.47.3

