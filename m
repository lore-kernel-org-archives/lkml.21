Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385216;
	b=xIHwdSoRyHTT+RRbNanFOR9E650OFJEd6LvirzEipFgnQmNI9xBd7qTXYR37jWgEiIhn
	 PsZczU0Ei5OMT6QB1343U9oCt97I6Sqk7UOg0xslVJGsTDiRUKmS2yvD+T5o1XxtJn/lV
	 50aonI51/GpQsIGdTQDzHHCwnQz9Ry9t8Ih8nNAHCOTEmzCV16gnUVWju92XEXDnUk/vS
	 +EDftJvACq8vnteY/oWKK6CMj8uevTRN03vpw3Z5dLoTD08iO5+z4cqrcqWeq4mzhWrle
	 J6Irtued3hGK/YJQeLlDhLIa6KNVCqlE1uAtINv0is9fPYP7ALGHiRwlQlkZwjD5gMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
	b=mRm89hC22owQlM7C8KerrTwDNs0d2LKOwFtx2PTSByKsPvzpyrssPU0F0ZQrjuoAyEFj
	 USbcVu2t7GCZpc4sXm1mk4WXtdr1QxIreUd2hLH2NPNf5usdlVK9SdlGy+VD2A7GIzV6y
	 VP1DW5cLTDwNMSdVG4gOKLWq6R3gOArQ0isGC6cqesxpmo6dic4Ug0ywZQ42mxEIraJqb
	 Ecoo92RR08eHJLFbCC6cM3BptUq+DtsA/uhpeDdB4dLZVLuPtrjytDfvcAgct72rZTuzO
	 x6EYclWE67Drbz0fdPrUlXqd5l23qwR3KgC3JoICB7inJs3dUFpkDk5TRIYqTwNPW1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H4TOJjQ/";
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755F9606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4TOJjQ/
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4efa420fb0fso2099038f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385214; x=1798990014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
        b=H4TOJjQ/C2IRrnAJKB8SOsDN+r0LomhKp+Bk6E/KiRBLygMhZmRk42hgyVqwEIWx/d
         NNygbVEnKl7CxGpg0wABTlJjk0BDO+IypvqsIivmKfL+Z/1BW1clTIkkwBUVCuvgUu2e
         Fg6Nh8va0RLAug/ujDgbl1RmRKKU1piyYaV/danYH7PmbBGZQUa+py1sAhQ8cKw77ftu
         FHbGrI4XZ9XsuAFHO+36c+C1n0dAZys1M29KGIQMQ0n6hwjMgStdD1oYiIwFAojAeJ5N
         meyQ3MlYjI2JxMP7GSAxNDxqaCgWq6Zr4kUJwyRhFf49ypMvH2uBjzZNpgYx8m1BX3hJ
         gQQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385214; x=1798990014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OQdC3zdZdCYtrB+QvUqTP8w1RNKwHJfMo08DxAfpQsY=;
        b=B2JKjdDtnbTR1nYyawtTMQU5dXf6jtdTUY1UhM260sihy8H+N5QsqDpNrJOE/1wiv+
         NQu+vrEHmvAfUCc9Dn5p6iQBjMPPeq9nVYmdsVgSY7hqHLiyYIKhxMp5dnrF2+MZ6VjZ
         ettBIHzEK6IVHlmm5UVYXL1xg/S/sW0mtoAaekkPquCH/x1qPHgsZnDH/TywlqMNRfjq
         RoUjMRbSh0m13w6ROjeOIWTnaO3DWNBy447Phs5dCACYUkz1jui6Ap+eS7wnHC4q6b0V
         +1vKH0tg30dckEUY3aOVLzwdFDJiXf4ux5k3uhaOtvmeWn8XrynvcpYJiP/dOQjUP4w1
         HrEA==
X-Forwarded-Encrypted: i=1; AL+hErF7TYHSFE7rC+4cKlRkzFUHKs3ImnslXGg8nUgPxtyqkEdSeu1J/SxGMDdY+XPSauVOzdkpHG4hzOk1PRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0ZYbwe5gRqhA9KfngQsZ3T8nHLBxZvOTx1h9jW/C3nl0BSqlZ
	Lx4tlLUWMPy6xys158hvl0zuJPR+VuY64Ig6GefzP4A+0TSUV5JdYOu+9GXK0A6VAqdPcA==
X-Gm-Gg: AZFdTZfpPycvi/vIxtU0315+aMBAeVduMVnTlWG2sVpMw15FF0EMPUEaZ9UZ0XbMln0
	C1k32hAPtSNewl8Al72UudEmja11oaJODC711jphJN24XHxEhnKk/Ysu0Zw1nDNuFfg6Sl+KA5o
	xVtknWnLqsyIvRL2ZRFKF15Zu81zUIL9uDz4FtucrjIQMJ+A9DBtaqMYyXALoVD8h+rG5UExqTI
	1iv544SztMrpYRb4Dl8HHmULom9GtkBBC95N1gewD/kudUiDso6jUtDtUuAfZz6Vd8Y2K8t58vX
	AwWL+jUuIBXu68FhAHhO+TMpAqdiDgVWVb1ZSEUUVMVdiOZDvIyxDjhUHR+mhkGlM70Rblrl215
	tfLU1kBvZQLHhnUXPFErIQdnnBDdEcxEVjxgtKLUCVzgFYK2+Jl9OnsuGPN2Q5SwtC2ZfrT8NAj
	rEQnfCsC8DmyslAaYqL7iEPliO927FJb8bPr1Xr72Q0oolVKJVpewXj3Xxhp8USECPlphUcTI0b
	32gquf8v88Z7RmCIOr2haOaGu1neQiNkHV1zBysb7xoriZWRbix829EnXXZms2yxnszazD8bna+
	dYAHK/AbEC9He+qaFpza+NIFYA/oaRADhFxWwigW412HrcpmqCZM+0kGdUXsB/SRJH38ZHeJ6IX
	o7pWdfzAICUXGtrYRxwN02wCafm9+2nAJhw==
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr28941549f8f.49.1798385213872;
        Sun, 27 Dec 2026 07:26:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:53 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 2/3] ASoC: codecs: ES8389: release the supplies on removal
Date: Sun, 27 Dec 2026 17:26:30 +0200
Message-ID: <20261227152631.2812750-3-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227152631.2812750-1-alex092lap@gmail.com>
References: <20261227152631.2812750-1-alex092lap@gmail.com>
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

es8389_probe() enables the core supplies, but only the I2C shutdown handler
disables them, so each rebind of the sound card leaves one more enable
behind. The shutdown handler also disables them when the component was
never probed.

Use one power-off helper for both paths, and run it only when the supplies
are on.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads.

Fixes: 59e447ca608b ("ASoC: codecs: ES8389: Add members related to power supply")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 9b24c7fc609c..d5ade43bcaad 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -43,6 +43,7 @@ struct	es8389_private {
 	u8 mclk_src;
 	u8 vddd;
 	int version;
+	bool powered;
 	enum snd_soc_bias_level bias_level;
 };
 
@@ -1081,6 +1082,7 @@ static int es8389_probe(struct snd_soc_component *component)
 		return ret;
 	}
 
+	es8389->powered = true;
 	es8389->hpf_freq = ES8389_HPF_DEFAULT;
 	es8389_init(component);
 	es8389_standby(component);
@@ -1088,9 +1090,10 @@ static int es8389_probe(struct snd_soc_component *component)
 	return 0;
 }
 
-static void es8389_remove(struct snd_soc_component *component)
+static void es8389_power_off(struct es8389_private *es8389)
 {
-	struct es8389_private *es8389 = snd_soc_component_get_drvdata(component);
+	if (!es8389->powered)
+		return;
 
 	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
 	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
@@ -1101,6 +1104,14 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
+
+	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389->powered = false;
+}
+
+static void es8389_remove(struct snd_soc_component *component)
+{
+	es8389_power_off(snd_soc_component_get_drvdata(component));
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1132,21 +1143,7 @@ static const struct regmap_config es8389_regmap = {
 
 static void es8389_i2c_shutdown(struct i2c_client *i2c)
 {
-	struct es8389_private *es8389;
-
-	es8389 = i2c_get_clientdata(i2c);
-
-	regmap_write(es8389->regmap, ES8389_MASTER_MODE, 0x28);
-	regmap_write(es8389->regmap, ES8389_HPSW, 0x00);
-	regmap_write(es8389->regmap, ES8389_VMID, 0x00);
-	regmap_write(es8389->regmap, ES8389_RESET, 0x00);
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0xCC);
-	usleep_range(500000, 550000);//500MS
-	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
-	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
-	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-
-	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
+	es8389_power_off(i2c_get_clientdata(i2c));
 }
 
 static int es8389_i2c_probe(struct i2c_client *i2c_client)
-- 
2.56.1

