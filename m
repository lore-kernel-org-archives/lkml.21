Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383621;
	b=FigYd0xIKQ5DlFaYH6FmOtyqYxaEg6xErx7guxk1wYY7chTvYFO0um/LGVWt4y7stvBN
	 gw7mo586GKMbEwWcqEPuZtJI/McWy1XAVbFt24/phW4bnuEam+aknhH5cOPv3/dBKwXIA
	 Z/u8xWX6Mpldp+BMt0ZivSF5OBE7SRSoJLEP9zKe0FLKOC+Hkiryhz6uphit9pNK2xH05
	 W4/mH/tiu3DrL6+C66SydPqTFW8ccxnfBisg5rhfOD1D/NwNvMDOxFRjOy1K0zOezo2+i
	 Aky44SBrlkbDiOL9O/9WEzuU8Eo5hZ2JLYDruvn+RKHE9wTdkfLoXQ1hBvR08GsLh7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
	b=20BNx0nieIh7IY4kbHlefverLXh/nLMLG4G7ks1p0MK0gWV8tcxpFhfKqonrwPx/aVpJ
	 zAX578TKjCtZoyGYDz/RS0FTlCiLnUagNKTsdwxIqqIkLqcAH953IXiYZgQw50Wm4Dgau
	 B093nTSiQuuOD7+M8cGIgjjS+s4/JXwNQR5dRDgWknCPgr8zhoDOAHLnH8VeeE9gRJiSM
	 PdkMpIDVUKqlA+V7HgYiZMgZMtOEqSTO2j6u/PhROF1vHdMiFI3vBZaVYutk4czUyVQ+K
	 +GVZsJSODxh0XkyMz6xpZHR//1zS6tp4vgnmnjTG+6ND6bF++VDk39SJW1swXzfnjDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5DIxhX1;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247CF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 247CF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5DIxhX1
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04b676219so6338845ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383620; x=1796988420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
        b=o5DIxhX1h/DRc60Fh0dQhkPY5FxeyU3o7fyvuVh2GE4JPFc2Fy0gKwaTqcsHg358ay
         KdEyV7uzjL2JgTIpLfuGf/TbxRoXFv3o+px+neBr/uiJpsSA4Tb6F71G7+t677Ma0UmG
         gpaTcsouO3HpM/daPjVDXFJftcS0FQHSjDBeknH2aBNFoZK4XkR4akdrvWInzNKwc9ZT
         gGK84MPdXCgKPDZy2QsfXIqDYroH76xMX9YtbwnCCoJRoUEQq1bS80EEh62v7Ske310t
         vFYr7mO3Ug8Dn7TfWPJbbsXvEUPM1MuaFcmwcgxD+yZJimkImlB1o3kEjv1DNxiu5E7A
         DnTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383620; x=1796988420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w65VuNt+6iQsh8j2heXcxxxtqBotie9x/8npLQrDX+g=;
        b=fdA/HeLBN3PxHUs0z0YICJ+BUc7okNe/Ql7LwlJiXgM3+YLLBsqLpYWD78XuspxWcb
         NWQZhl3KIYsIyKP91yd5gbH/TWWV7gbIkjWoPDzpictznRJ1oxo+zazmI2HfbiWmCZxa
         6c2pJvg9HMXLbn4oUm1aumn6FrJXuHpdh0/0EZhb917jNemCwBvRFJCvoLD3G7BhF27r
         uHSgqOjbBlB/CD9ERW6TwFyCpF60zrOQV5Ma4lerlWzPoNkFjRKrc4ro342PnPPy/1DP
         KOCl8eA2BEXbBCSrV/jmjYybxasWtkIJCrjtFNdvYxPavP04ArWaY/Si5J6mTP6ceQOZ
         iyeQ==
X-Forwarded-Encrypted: i=1; AL+hErEEutDsaeuimJU8maO8wzupCQKqOTC60yhWv4TXO9tsY3ETASaVJIjRcGo4esc9d0n6hiDneXkVAMuHBBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa0iI4ZWi2Dl/hOwOUm/ioZ90Gxh80xO7jgTuG0q3L05Ot917M
	bYKQbrZwzj42SRs8cEaz8JrQaGHW44b1lrYBMQWD88OvBrKemo+bQQK8
X-Gm-Gg: AZFdTZersZ+N/6sssgbwJVdYTLkoxSGBXKJtIpZUw5Ag6rL558KtQAzSJauU9xQ4cLF
	vGnwBvCwZ3WBb631X5UawpCSS5baAffdZIfdugEwYB48aihPiFZyUMrFzYlUi2pKXNB2pkxydZ6
	xUumWT6rDX67oZat31QRzMp6/Jit3uFjdSixEElo/NQs1GLKBJF4PJiGDk9FNcOQJKLMXWWESpL
	XEk+kJMMBWzTIzn4Agvi08P3dAA0/Npx16uy5Mt3xjrThyJJ/G73oHurBJSeOnoYvyehNL4kaYW
	OlDFTL4u+B4H8cxHR2dmlYTOiqQ3tmiJg2+/JuNqAE5vzLDrcmDaRo4C9EXmeAdq9j9fSwWtrj3
	lvMx/aZUuI6DmE02rhmas0ePLEqHZ7yLfxYtIqXXliKFGEjhzuQt36jr4hV7F8hrMiyxNJb8+sd
	TRUNechIiMC1ip5btnuhJMz7fNyFBNQQnZ7nhJvC6MpF/LuUf+G5eTiOI7s8IevyG7k45FyGlJ1
	6Qc7JoLoastyTCUuHSQN6D4bsPMaxQwayKnuoKktPOqgRkixOJggU5LPUKX0noTfCrZ/qzAl59d
	i5qi19hlUmS9/3UUs/kfp79Ef3oJCcvEmkpI9DcBAvvYyvoREt58HzsKwD+uhOgRbb0I20XChpT
	Z6LX5nKPNbo0nakdu/pg1JJC97bnZ13XhqG7ko1HHJh7J7Hoe6uvvXOPaeoQJGb0XDQ==
X-Received: by 2002:a17:903:22c2:b0:2ef:e13e:779c with SMTP id d9443c01a7336-2f1b9e66074mr17002425ad.6.1796383620413;
        Fri, 04 Dec 2026 03:27:00 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm10124665ad.25.2026.12.04.03.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:27:00 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: codecs: ak5558: Use devm_pm_runtime_enable()
Date: Fri,  4 Dec 2026 18:26:26 +0700
Message-ID: <20261204112626.63927-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204112626.63927-1-phucduc.bui@gmail.com>
References: <20261204112626.63927-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/ak5558.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/ak5558.c b/sound/soc/codecs/ak5558.c
index f4b3cb6f3c00..9cebcaf8b74c 100644
--- a/sound/soc/codecs/ak5558.c
+++ b/sound/soc/codecs/ak5558.c
@@ -465,6 +465,11 @@ static int ak5558_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = devm_pm_runtime_enable(&i2c->dev);
+	if (ret)
+		return ret;
+	regcache_cache_only(ak5558->regmap, true);
+
 	dev_id = (uintptr_t)of_device_get_match_data(&i2c->dev);
 	switch (dev_id) {
 	case AK5552:
@@ -486,17 +491,9 @@ static int ak5558_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	pm_runtime_enable(&i2c->dev);
-	regcache_cache_only(ak5558->regmap, true);
-
 	return 0;
 }
 
-static void ak5558_i2c_remove(struct i2c_client *i2c)
-{
-	pm_runtime_disable(&i2c->dev);
-}
-
 static const struct of_device_id ak5558_i2c_dt_ids[] __maybe_unused = {
 	{ .compatible = "asahi-kasei,ak5558", .data = (void *) AK5558 },
 	{ .compatible = "asahi-kasei,ak5552", .data = (void *) AK5552 },
@@ -511,7 +508,6 @@ static struct i2c_driver ak5558_i2c_driver = {
 		.pm = pm_ptr(&ak5558_pm),
 	},
 	.probe = ak5558_i2c_probe,
-	.remove = ak5558_i2c_remove,
 };
 
 module_i2c_driver(ak5558_i2c_driver);
-- 
2.43.0

