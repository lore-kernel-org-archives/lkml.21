Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575627;
	b=ASJYxqrsM4/bzvaZOaxGGdPovgv1ROpKE8X65x0bcuMOG62EUyycpKMo/xTXi+00ulKm
	 KDyO/aVTGEyYjBfVnpwINTCJD4AdBufiXFAEo4sdAXhaM10cZuXPZFLzXfusW3Q7ok442
	 XBXmuwTbwlINjJy+V9COJ201g/Dq8CFirwQXo3zO395s/KDT9JdY6rba/1SFAU3nlx7Tr
	 j5YTsqGzVjqN/RlBqWTpS6j4+EyqtinlhW6ERFjkz1WsMn4WNGdv6fjzJQpvjvpEBBfjV
	 cOrHxpIcFRnk8fpNZMFUW9JwActPVEHlTfur6fiE9MD9RN1e/4qDSP6Ft96QcywZ33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x//R5m1YXi9sQvZTEhoNVYxg3TgTpK2B+ehF3R1HtGI=;
	b=eMk7VXTcb/1rLWrmU0PPrBx9MS+cTBJrKFmA5si8TU8CYFQCntbXAUB0ONGtIuj4VE3/
	 fHj5Sc3r1McvdmFPWU1TTl9BIYtMt8Vp4v7FNTKZumjMt/oN28vqRm3giNshbl+ox3E4P
	 G3VTAC9DhYFY1IOj3gebXjLN0ICy7B6dyMIVlDpr5+v2kpPfwuf9FN262Kr0Xs3Qf1IP7
	 eBEnuxvPLtT/Tc6hzg+oFMYtmmnb3BJs9Jkac3oAfYdZzTYNYfB26erQG9tehcPifBNnB
	 +iEbdu2NxVwOtrynx2TJ56VPyeaPrdoUGAsUpFUwmRGrUbonA5Ie5I5tf+tCBWQnLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QONRLshr;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB8F606A69C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB8F606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QONRLshr
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862b9c2e78aso1356581a34.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575626; x=1797180426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x//R5m1YXi9sQvZTEhoNVYxg3TgTpK2B+ehF3R1HtGI=;
        b=QONRLshr+kjSMh8JyQhTWDiq9gqYis4KuyB96sAQ73LdKPsLTVUejmXFbbNR1KJNSJ
         g7MpTdNLLvpUQGAjrm0uA5HPd4EK2ZzQGWpe3LWUE9Z/KOfeC3DuAZOwBvvwJcgoeMr4
         YtfPmAELc5wFyhldmlwK+X8SDUzSWv5tw6WLn8Jx8EYH7Q2/uT2x4IOeJmgM8kSGaNAd
         uJKPdGuRj4DpqQleA1fyelG2jHVRVmPuJA3Cm9bPitWYkMz3n0/5o+g8J3bg67MHgQEy
         FvvZVek/R5GCghXmmx+6tWTYiZ5GGdm+dlmXXHovmNO2JcreOf4Bf9us5lfPNIVtWuIN
         xPeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575626; x=1797180426;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x//R5m1YXi9sQvZTEhoNVYxg3TgTpK2B+ehF3R1HtGI=;
        b=zkEUovfurcm8ca52Dy/YXLGNb+AToavio/2KIxC/A9FaS3rfBcTYdn3Su/4iOXEN5N
         kmCN6D5gbUC8nPcBCv+fvqqbwvTM28wnXBL3hiDGtmwGO48MGOuWsc5wSx3LNsKXBH9Z
         PqhryknF6u6b42auLaGVNKzEqf6CDqSHR2ayASsekE2oFTKX+JplcjPWmGcir53uAvlv
         svWhqBKVxVb1DDbBz/BGMW7ojpgSm6AswXNvbARHxNtKF/+ypOg4v7ON/lYclqclFTro
         YvdEq5Ql0MCLuqh0RytQV8KcZPu2HfTuPpk/8Qpj8JsnTK1W1zshvfs70gKUtjhkCaoz
         xaRw==
X-Forwarded-Encrypted: i=1; AL+hErFh/yNV9mubaA6iVFbniGQGb4CxjFlzxVP2QmBe2Ns+JqjFXfc1DVNcuVNL3gbBNwu0ATOhRHrquTjNxiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KmBl5jg/VktNR+JjhGhhiwnxggBSogHkdZResOG7gPdzk2Coo
	mIfv5hRGERlNeCgVMehK73omjWooahz/rT61tJDvQfqSbH5InHcFQLs7LA11JXGxDD0=
X-Gm-Gg: AZFdTZeqg4+Qg74f543rpFe+aCrhRcEBzbzj3A74lDWWGxNzfB+/a8JxKt+xHwoGT/2
	66T/P8amQjtyunb/MGq/9vgF2IjtXTqRd0hnRocqqg0Wdc+QBE28Ln+nO2DiQOLgv1eBn0SnZqM
	bdoK3ss3MPg+9bYg7TCTdgdp1F/FewiRiShvsCBoqYPXonr9yAUyP/QiQKX3e1RI8ugVcWFyvIz
	Hi6YR44uxtA7fHbfz2Y25Qk50Gk7inSrQFPhAtH0GsRwtkpLtvWyhf0dM+ay3cDtSI2yAr3J/Sj
	JS/GxZUUH8linuLw/moDMo5teKputEP/SCpI4Vp2aq3iCCv7w/vyyNXEvEMkpCAJyXhtB6++/17
	pGD9NKFlefDGi+FMpCQ4xi7SriIHIwCFmjMKPGglk+eWHr2UImo+R2tjRCLShJ6nVQMYJwKVfOV
	PyFge98MfyHdu99OgdCknQpVc3W4nJuQ5DsmhQMaOaozN3GBYd9BltP8EawprUSmILtbVe3I6oS
	0ClH+XxpQWaQbU9THq2RLFIEEtQYee/EGcRSYeGgYHVMDfs1H9x1RbYYDBsxRIlhXjpkV9qx4Sb
	Cvqfex/qyEpxhW8lqyu+0WR5Fbr1hg/GvNmFb+zyTiaTRA==
X-Received: by 2002:a05:6830:4c18:b0:862:c4ae:7fca with SMTP id 46e09a7af769-863f8a0db53mr8728678a34.26.1796575626173;
        Sun, 06 Dec 2026 08:47:06 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:04 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 16/21] ALSA: mixer_audient: Add a step size to integer controls
Date: Sun,  6 Dec 2026 10:46:00 -0600
Message-ID: <20261206164605.3509988-17-mrwillporter@gmail.com>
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

The iD14 level controls use s16 values in 1/256 dB. Expose them in
1 dB steps, matching the volume knob's adjustment. Let a control type
give a step size: the control then counts steps from the minimum, as
the generic USB mixer does with the RANGE resolution. A device value
between two steps reads as the nearest step, clamped to the maximum.
Types without a step size keep the device value.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 57 ++++++++++++++++++++++++++++++---------
 1 file changed, 45 insertions(+), 12 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 56a9b9c04b369..12b430ebed9e3 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -53,6 +53,7 @@ static const struct snd_audient_ctrl_type {
 		long integer;
 	} max;		/* for booleans holds physical int value for true */
 	u32 init;	/* hardware and cache are initialized to this value */
+	unsigned int res;	/* integers: device units per control step, 0 = 1 */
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

