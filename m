Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180039;
	b=WlJIDDTTAXUD27Bwgxt6M0J7SnApPsfb8HJfm7udIsSNgUa1+9El6EsnJVwREovKOIPk
	 HAGhw9afmw0Uu4z1C55082GZVIXQlvGmFSa3+AarvdYH7wWVwlHTzs8Jlp+09yT10ljGP
	 TF3Ju+ldoQ2wLnBTjpOIE538Up4R45Q6akSEAYqW+K/wLv1u+SNF0/3mPsGaoBEUwH2X7
	 jYvPEOP59WHbXUBdxi+CjYctexMsRzdCeAxqNAfIMGfVoBv6r+w1KgLyRYXhnhDNx8bIh
	 1LN2eEGJKVjqnffr0iIDuFDxj1jyrfaswTbInyO3K/jjQQEAQNrNDUpMaHECR/ashAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P72uagoVIw6CJ9CNI7LFJrJlKryItoDFl8HXMMjNwH8=;
	b=lanSfNF6IGSYFCFszbLY6E/BzN7pJI2iP7ZPjqPW1LuzS15+g3zAnR8s+3PbUGMPRqoM
	 fCEDLY1CM5dul0f3NQ9Um2ZwAQkoI3xiQW1LAmRBnvwkzKFrlJjsBLKOOz8wK8St5ewd2
	 0sK8ZtgkPBXRPnmhMepYfrJgsNI8OEQXz4VAkMitbiysl8/R3URoi8tNA3EXABZVLwE+a
	 /z5SLAQWo39cmPf+2xew3LBogooRBn0QX/2RxDoun6BGg7dB54ZSi9u12/nWLxqw0wpVr
	 kR01LkQPUAa2juc5rRAwNGpzHJFBW+Cn9zZw3gnRIlF9vFNS941gCXgFsLKOEnO/VtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z2+6/98r";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0EC606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0EC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z2+6/98r
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so5177112eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180037; x=1798784837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P72uagoVIw6CJ9CNI7LFJrJlKryItoDFl8HXMMjNwH8=;
        b=z2+6/98r5ZHVqp71HfcbG5b1D3bTvCS9VUYL8XEqeQQozBC6HgIuxuvkOiKcphvRlW
         3U7bmoQKQ65AQXytQhPPFHObZO6VE3L4UIKPhcmed1ytIjB46SyuCmH1A86hgbpUOuTk
         nKV0Ig5flkyIIlI91WbnEpYlv2lfoGl4tg/irLi1JYBt/fP9wwNWZXAxHFcphHWLNEKE
         yBoXd04gsfPyJM6TCX48GXQvwWNroODMINTqoftvak2EMeJA72RVtnMkWqtYVg6kbbXv
         3wMlaeDwItL2lUp+UcgXTD5viXd1bEOpoO8KMlL1vtRAtCxZU9lOIdBN9Tu219Qx46SG
         W9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180037; x=1798784837;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P72uagoVIw6CJ9CNI7LFJrJlKryItoDFl8HXMMjNwH8=;
        b=INqzzWVDb4HO1eakrfKBO9KRuwQUWStoeS/oA6sV0rVUBQzpk12GcLDjfM3thoEbR7
         wlbG9Uc9izAwQ8SmEs0fbxJaSB/f/8Y6q9+RjfP+Vdw29XMoeUbJp1jkOqBM7QJljx2I
         W29+ivseSKkZ10ibPFc7zxtB/9o+lIvlH2spdClLCh5n1dJ0j/sABgUXxGgqkZ5jC1Y2
         sBetJ1d5gkFvuKumg3J5LduVJPQK2dOf/8hAeHw7BRVSIp4AnrTr06OeaCVYuUOCcjiJ
         BfD4KOF0nww5wrTdCacYymudEcY78OkWoS1AKCKo+GRQelZp+gAb3vg1eA/uOtBtAt9t
         CepQ==
X-Forwarded-Encrypted: i=1; AL+hErGIHAi4ApsaI33zdyfWXDNaDbrhlvLk+8IypH+7ILgjPvz+fiadnwep5xJPvlbs0BvNfLNLrqagfT3QuFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcwJd156VHAuQjNyz+iJQb5LMhFdDJ9IZKR0mu8h3PPhR2z/1L
	N6OElKywWjzt/WSfA6IVL5T3xZGk+9ayWNhApAd1op+axYFB8WG86L+9
X-Gm-Gg: AZFdTZeoMhMZ209Bmcq0sHEMvwzNXIGJROVxJ852BR/180lcFfHmHgRAi3lAgJS28lk
	225rV7GXebG30JCg3ZG2ASC7roQcCn5fNEn8GYtIwefKmq0kLzZXP7oeRflc8UwAw0UlDoGOeuD
	P7gm6QPfzmjjm3/9Jyk4hxH2iviym8ohl1zyW9+lu4l/b+LaKHLG0atHAz/vkaYWPqXFPXMkdrK
	0rajep+nuppMo0lNuCLy1ePb8FxFpo4oJv681dVUBvJB7T7flUasFSeXjD0LHRLVM0f/h+jikfS
	/ceEmyJsuzxPgdmtfH570rFYcaHMrml6LMJH2WCqDe2oQJZYLz5J0Z7D9csulQVJksHmD2ejAem
	SRhvyNoi9v+rBBrYj2/l8CLQyJCo/s7/X/RhIFtnZ7SHsGuVwYj6lu+1COzRL/cZ2FOtWsIGB/1
	i736h23Aai/pxYL3u+Sqxk+JvQevbcHI2lpBCyqhOdsaUnSKT2siXk8UsEqn6jPCijO0JRlnaUF
	DjnmF/LqUBuIRpLilXTgqnUtNDy+WVEaEWdpXzJHAqeKwgH99ToGZ5ujZXX3zYvfz6NRNsAiAVa
	eXT/f3sgtdXk2drQrE3gGfeWfrLjGLJ4rWXVJyTogS6atUNUwcNpcSMvFuefYbao1DswWcIeqeo
	jQR4oKt6jg8FxcYYiJgJAhP7h22ZKMuVNyLZwRX0QIpp9CbkW9Y/6ByK0e1cmrg==
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr19163740eec.8.1798180037325;
        Thu, 24 Dec 2026 22:27:17 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm20876903eec.28.2026.12.24.22.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:27:16 -0800 (PST)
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
Subject: [PATCH] ASoC: rt715-sdca: Fix event generation in gain and switch put
Date: Fri, 25 Dec 2026 15:27:10 +0900
Message-ID: <20261225062710.716222-1-sammiee5311@gmail.com>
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

Compare with the current register value instead, as rt722-sdca does,
and use the update_bits() result for the switches. This fixes three
event_spurious failures in mixer-test.

Fixes: 20d17057f0a8 ("ASoC: rt715-sdca: Add RT715 sdca vendor-specific driver")
Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
Tested on a Dell Latitude 9420 (rt714). Writing the same new value to
FU02 and then FU06 Capture Volume gave no event for FU06 before this
patch, and gives one now. mixer-test goes from 6 to 3 failures. The
other 3 are about out of range values.

The hardware test was on an earlier base, and on for-7.5 the patch is
only build tested.

I prepared this with Claude Code.

 sound/soc/codecs/rt715-sdca.c | 66 ++++++++++++++++-------------------
 sound/soc/codecs/rt715-sdca.h |  4 ---
 2 files changed, 31 insertions(+), 39 deletions(-)

diff --git a/sound/soc/codecs/rt715-sdca.c b/sound/soc/codecs/rt715-sdca.c
index 503c7715843ea..26329c65b3523 100644
--- a/sound/soc/codecs/rt715-sdca.c
+++ b/sound/soc/codecs/rt715-sdca.c
@@ -127,6 +127,23 @@ static inline unsigned int rt715_sdca_get_gain(unsigned int reg_val,
 	return reg_val;
 }
 
+/*
+ * Report whether writing @val to @reg changes the gain, by comparing it
+ * with the current register value of this control.
+ */
+static int rt715_sdca_gain_changed(struct rt715_sdca_priv *rt715,
+				   unsigned int reg, unsigned int val)
+{
+	unsigned int old;
+	int ret;
+
+	ret = regmap_read(rt715->mbq_regmap, reg, &old);
+	if (ret < 0)
+		return ret;
+
+	return old != val;
+}
+
 /* SDCA Volume/Boost control */
 static int rt715_sdca_set_amp_gain_put(struct snd_kcontrol *kcontrol,
 		struct snd_ctl_elem_value *ucontrol)
@@ -139,17 +156,13 @@ static int rt715_sdca_set_amp_gain_put(struct snd_kcontrol *kcontrol,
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
+		ret = rt715_sdca_gain_changed(rt715, mc->reg + i, gain_val);
+		if (ret < 0)
+			return ret;
+		k_changed |= ret;
 		ret = regmap_write(rt715->mbq_regmap, mc->reg + i, gain_val);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
@@ -174,17 +187,13 @@ static int rt715_sdca_set_amp_gain_4ch_put(struct snd_kcontrol *kcontrol,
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
+		ret = rt715_sdca_gain_changed(rt715, reg_base + i, gain_val);
+		if (ret < 0)
+			return ret;
+		k_changed |= ret;
 		ret = regmap_write(rt715->mbq_regmap, reg_base + i,
 				gain_val);
 		if (ret != 0) {
@@ -210,18 +219,14 @@ static int rt715_sdca_set_amp_gain_8ch_put(struct snd_kcontrol *kcontrol,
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
+		ret = rt715_sdca_gain_changed(rt715, reg, gain_val);
+		if (ret < 0)
+			return ret;
+		k_changed |= ret;
 		ret = regmap_write(rt715->mbq_regmap, reg, gain_val);
 		if (ret != 0) {
 			dev_err(component->dev, "%s: Failed to write 0x%x=0x%x\n",
@@ -349,7 +354,6 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
 	struct snd_ctl_elem_value *ucontrol)
 {
 	struct snd_soc_component *component = snd_kcontrol_chip(kcontrol);
-	struct rt715_sdca_priv *rt715 = snd_soc_component_get_drvdata(component);
 	struct rt715_sdca_kcontrol_private *p =
 		(struct rt715_sdca_kcontrol_private *)kcontrol->private_value;
 	unsigned int val[4] = {0}, val_mask, i, k_changed = 0;
@@ -360,23 +364,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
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
@@ -388,11 +382,13 @@ static int rt715_sdca_put_volsw(struct snd_kcontrol *kcontrol,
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

