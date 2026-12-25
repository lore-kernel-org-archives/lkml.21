Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196555;
	b=kgZuApncgoSy0U1698PoL5aw8vf7466CtlWrt5zDFqkrFa1H55g5bxtoR9ltP7lPbUVY
	 8+JRnDHSgZ89c0dSi/9QguJvrSeleL+L8UjZM3GEcJkUW3za/Zs00illdUozCQPtcUgdy
	 3UdLMdpBwOXy9FBVUgoWMMNJ1AVPnUKXHZsDZyvFkAhclmKNgYAgp3MGFA583J3kqZ1u3
	 yMwJPYPAN5zhzSh9mYrS13dHbiv7Jnod9X9etpowhio2pVcTbLW+8fprOScp6OUUpay+t
	 uBqrTRTwXpPYDuAwlrA3ExUJhFe19q31ZQo5TONGPz0Dt7WDB9xNy0En3gOHnvsTpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
	b=pwks7Tv9ESCxuFODmBqIRSpXKzeMXY4S6h46hyo9R8Y0opcjSw5ogUNa8Hf1+qImIoLI
	 Rh4Gka68ImRbf/UK/HE8ApF6SCCd2HAfb2xxygr4EpiQ75uyuJLNR1mupBdFuO55D0yH0
	 0k4FviTWCysSo7I8eUkQRtDth8m8R71dnU8zjgBqVExzzN5bPFH+F9r/3JYWPm3N7P7Lf
	 DsWYEyKvuOZR3OLZuEMaNDpB8YFG9BK65S0s0naFKx+g1wOlGladiuUydVxXovpipdU5y
	 TICf9oP5uXvvH26rdTRiu67qXxGC8LdE4qk6vnMKUgZRrrtDOCe5FYWBGVdTCRJvBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlcOBs22;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289F2606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlcOBs22
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5126042eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196553; x=1798801353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
        b=dlcOBs22xbtzB5LcGR/44OiUsp9+/k2U1IXYJx4tR9wHYWJmD1IMuFH07zVqOMhM7a
         gX2uwzFY1RIdmDF213Dl9CinErZ5JUIHTTN0bUBkApCfv+FSKvTgRDvWeBp2LlluFoPN
         V4zCr4tU91H780+SI8hyY83SozflCi8JdzLe/ESn7DOcvEqkFom+hFjhHen1jPSUB1xO
         N8HcpEtRXo7/D5XMd8ejHRnWCAsRdhimGU+hYDLWnIryM0kfRZ0s7qLUGMXUYaEDL/7R
         s8wgqxKmRlvFWoIuDUltVvLUXmQRzM9yPF5tluYLiESD2JjvMt0Xty0CZ2pR70qxmln4
         tHIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196553; x=1798801353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtSpYkXtb33f55/ulORQTgyA8nkXshPLzFxOtESu/Wc=;
        b=pv7jbD1ifchsP3m3S2J7gfS6jpNR0Er9lOW6BTBeX6ThMy+oDhxDNlojjrxpoL0UCq
         ZH1h4ud9m+GztxqOBwiiY0J1Elpyqa84C1rKBq6S2rHZDQx7zgqO9Ido3DfHWfDZEa17
         LB+1UjwYVtzlHLu+laDGEkkoPFIXREvbxqocvJghBUMF8BzM56A2R0WdgFsHc8YcJHXm
         YPIhDdfbJsAYv4HNJgpYyzLX/FnEaIFmYLlbhzKsJg4Tp4sZ8l9jkeSMClyJcCZX5ihd
         pDFSMz1MHxHnUwdDt4jBI/Z1yaHdNNSa+e4YE8YWRWQrF2+5FkV/Z/cuoVqWax/4DeC3
         zieg==
X-Forwarded-Encrypted: i=1; AL+hErG2YCxkvGrT5lX1R/oMq5OeJ3dJN1F89BNYOpn8SHq3crPDQ/EZBhwp0vcK9kJqyoT7F69mhpNdcLjFPjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG067bo2sQw8Of/NKUXPUVANY6LknvXowcc2WoyQdMcxstS9fJk
	k9QoHxAhKp7mS5r9o8cane37i8XZ+M5flO5fJQy7hOFvZ5Xk6v2BhUFM
X-Gm-Gg: AZFdTZcGEvffmHrSTQGvx238eJ4aR+TcqkJ0saQ68h+0v8hr2499QubEqga0Db+nTPx
	kaxXZVdbR29JJX0UV7XyCrpoXznSspNl3C2tLK6bqFdYTYO8ylxag1JVtW7cwuRxN1IUB2aG8ir
	iOtEUxR021WjvyqYpvQmYWNMvOtH4yshOrtgbODeDB8O1uAzjoMLlYzUa//quwEAOn6Ru9FtN9g
	FC0t+COxaan6/Na9HzmRqfkkEZKWqv0M6lMH9jt0ZxE9XAUg/055tAfDNni4b7GD3lcnvtqeCQT
	ZnSlx9KlpCT4Vo6yXUguF+1mg4c+iQZunTQor6szr+z1GZUvX10iLRtyYDLUSUg+FOdAIpfXgSb
	qwJ+tiJQ+FfYCv2hpc5lnQIcNfT60hgBZbqJ/RlSpUzULGE01K7tuD04giIXqNFwnwdeLHDKTp7
	3YxAQt6dnl4bt998wcs1qLIWITGfbg9KkRv5Ci5QFcj3RlIE6Nb2XlSbeJhjIHEjA0FcbrQfPN1
	1ugf3AkeO0ufrAbO/v7gwhLnHXA05nIYTbMULl0oTU2z2guJIb6L8IZVpdOzfnd4k+eOVOMwVrC
	wUgjfme+DvcM3t5ZjfOlVH0UwDPVB9c4AM4K/i6Kmzi4PrzfU2MRfGPbd7HISyOmXvLwNWJHk0A
	tZMOsrGmu09pASuF6bBnYKddXCnsaa4pPWqduJs+edxuHsyPFWww+YKMpM+lyyA==
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16821282eec.18.1798196552903;
        Fri, 25 Dec 2026 03:02:32 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm21346262eec.8.2026.12.25.03.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:02:32 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: broonie@kernel.org
Cc: oder_chiou@realtek.com,
	shumingf@realtek.com,
	jack.yu@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH v2] ASoC: rt715-sdca: Fix event generation in gain and switch put
Date: Fri, 25 Dec 2026 20:02:26 +0900
Message-ID: <20261225110226.862898-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The volume, boost and switch put callbacks detect a change by comparing
the new values with arrays in the private data. There is one array per
callback, not per control, so FU02 and FU06 Capture Volume share one,
for example. After a write to one control, a write to the other can
report a change when there is none, or miss a real one.

Use regmap_update_bits_check() for the gains and the return value of
snd_soc_component_update_bits() for the switches instead. This fixes
three event_spurious failures in mixer-test.

Fixes: 20d17057f0a8 ("ASoC: rt715-sdca: Add RT715 sdca vendor-specific driver")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
v2:
- Use regmap_update_bits_check() instead of a new helper (Sashiko).
  An unchanged gain is no longer written to the codec.
v1: https://lore.kernel.org/all/20261225062710.716222-1-sammiee5311@gmail.com/

Tested on a Dell Latitude 9420 (rt714) with this change on 7.4-rc1.
Writing the same new value to FU02 and then FU06 Capture Volume gave no
event for FU06 before this patch, and gives one now. The FU02 and FU06
switch failures and the FU06 volume failure in mixer-test are gone. The
gain still takes effect after a runtime suspend and resume.

On for-7.5 the patch is only build tested.

I prepared this with Claude Code.

 sound/soc/codecs/rt715-sdca.c | 53 +++++++++--------------------------
 sound/soc/codecs/rt715-sdca.h |  4 ---
 2 files changed, 14 insertions(+), 43 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
index 503c7715843ea..8b16954fc63d8 100644
--- a/sound/soc/codecs/rt715-sdca.c
+++ b/sound/soc/codecs/rt715-sdca.c
@@ -136,26 +136,21 @@ static int rt715_sdca_set_amp_gain_put(struct snd_kcontrol *kcontrol,
 		(struct soc_mixer_control *)kcontrol->private_value;
 	struct rt715_sdca_priv *rt715 = snd_soc_component_get_drvdata(component);
 	unsigned int gain_val, i, k_changed = 0;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 2; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_2ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 2; i++) {
-		rt715->kctl_2ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_vol_gain(ucontrol->value.integer.value[i], mc->max,
 				mc->shift);
-		ret = regmap_write(rt715->mbq_regmap, mc->reg + i, gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, mc->reg + i,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, mc->reg + i, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -171,27 +166,21 @@ static int rt715_sdca_set_amp_gain_4ch_put(struct snd_kcontrol *kcontrol,
 	unsigned int reg_base = p->reg_base, k_changed = 0;
 	const unsigned int gain_sft = 0x2f;
 	unsigned int gain_val, i;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 4; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_4ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 4; i++) {
-		rt715->kctl_4ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_vol_gain(ucontrol->value.integer.value[i], p->max,
 				gain_sft);
-		ret = regmap_write(rt715->mbq_regmap, reg_base + i,
-				gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, reg_base + i,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, reg_base + i, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -207,27 +196,22 @@ static int rt715_sdca_set_amp_gain_8ch_put(struct snd_kcontrol *kcontrol,
 	unsigned int reg_base = p->reg_base, i, k_changed = 0;
 	const unsigned int gain_sft = 8;
 	unsigned int gain_val, reg;
+	bool changed;
 	int ret;
 
 	for (i = 0; i < 8; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_8ch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
-	for (i = 0; i < 8; i++) {
-		rt715->kctl_8ch_orig[i] = ucontrol->value.integer.value[i];
 		gain_val =
 			rt715_sdca_boost_gain(ucontrol->value.integer.value[i], p->max,
 				gain_sft);
 		reg = i < 7 ? reg_base + i : (reg_base - 1) | BIT(15);
-		ret = regmap_write(rt715->mbq_regmap, reg, gain_val);
+		ret = regmap_update_bits_check(rt715->mbq_regmap, reg,
+					       0xffff, gain_val, &changed);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
 				__func__, reg, gain_val);
 			return ret;
 		}
+		k_changed |= changed;
 	}
 
 	return k_changed;
@@ -349,7 +333,6 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 	struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct rt715_sdca_priv *rt715 = snd_soc_component_get_drvdata(component);
 	struct rt715_sdca_kcontrol_private *p =
 		(struct rt715_sdca_kcontrol_private *)kcontrol->private_value;
 	unsigned int val[4] = {0}, val_mask, i, k_changed = 0;
@@ -360,23 +343,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 	unsigned int invert = p->invert;
 	int err;
 
-	for (i = 0; i < 4; i++) {
-		if (ucontrol->value.integer.value[i] != rt715->kctl_switch_orig[i]) {
-			k_changed = 1;
-			break;
-		}
-	}
-
 	for (i = 0; i < 2; i++) {
-		rt715->kctl_switch_orig[i * 2] = ucontrol->value.integer.value[i * 2];
 		val[i * 2] = ucontrol->value.integer.value[i * 2] & mask;
 		if (invert)
 			val[i * 2] = max - val[i * 2];
 		val_mask = mask << shift;
 		val[i * 2] <<= shift;
 
-		rt715->kctl_switch_orig[i * 2 + 1] =
-			ucontrol->value.integer.value[i * 2 + 1];
 		val[i * 2 + 1] =
 			ucontrol->value.integer.value[i * 2 + 1] & mask;
 		if (invert)
@@ -388,11 +361,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 				val[i * 2]);
 		if (err < 0)
 			return err;
+		k_changed |= err;
 
 		err = snd_soc_component_update_bits(component, reg + 1 + i * 2,
 			val_mask, val[i * 2 + 1]);
 		if (err < 0)
 			return err;
+		k_changed |= err;
 	}
 
 	return k_changed;
diff --git a/sound/soc/codecs/rt715-sdca.h b/sound/soc/codecs/rt715-sdca.h
index e5d6928ecaba3..66e268157d04e 100644
--- a/sound/soc/codecs/rt715-sdca.h
+++ b/sound/soc/codecs/rt715-sdca.h
@@ -30,10 +30,6 @@ struct rt715_sdca_priv {
 	int l_is_unmute;
 	int r_is_unmute;
 	int hw_sdw_ver;
-	int kctl_switch_orig[4];
-	int kctl_2ch_orig[2];
-	int kctl_4ch_orig[4];
-	int kctl_8ch_orig[8];
 };
 
 struct rt715_sdca_kcontrol_private {

base-commit: f0c110f765ceafb3e899298d80b6db61e607f8da
-- 
2.43.0

