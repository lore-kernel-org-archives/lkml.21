Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385214;
	b=cYAQ7PS1dvkFlRlsSwx1oK/YTRnluwOhQnRgdsC+MSb8VNs1mJfqRwNI7M7NsrNJ3K+K
	 M9XvCSXmq5sb1ZHqOUGUgDoXCowkr31bWmZYdd2qRXP2IX+uRGg/qJcwXZX+BRnERzxL6
	 CLBJhxqX7ACx+IQJFRYewAGpeehZo07+Ei6l3aEZp+Cyu99tQLtkYJUjKTW5Q/HPNLL26
	 XKOm2fISBYB/sM0gUurLs3Ol2WJW32ZoWMGvay5l8LU/lVMY16Yjv7v3VbcG5MG72dNrr
	 wj//u8dFDTwgQjcr88rf5tmoy8tOVclSOIrRJ/ACd2Q9irvJc5rZW7Ai8SXaZR8UlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
	b=jhzdxEaMdilUk5WDH1pR+oaaT3dy9ooXDzFhqO1fM+aN5E8bixSN1ulcYQ2EPQW6UwjX
	 eqvGYmL94pCO3UDy6lJMLwLey/ZukQ0oBLFJI8ShV0Q38ForwyUiEv+wp0X5OV/3iqtzw
	 UyFLJ74/HSRzKjM6BL0DdRI7Cd5nBcixeORMqfJupko83p8BWE/tJB74FGgoH6U+2UySj
	 mJS6SUrRDQBqoI1h9X7usgboPcOi7ZHpyjbeyOTsNTq1u2ic49hhnYL+EicH0zU3R37qg
	 RdqTPIBDosij2icSL7lywzlA8hbmB8ZgMlQhtPXZIzpgGPG7FyFNbdpickFb40QSSww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIuRpmYz;
	arc=none smtp.remote-ip=74.125.225.75
Received: from mail-wr2-f11.google.com (mail-wr2-f11.google.com [74.125.225.75])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B98606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 15:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B98606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIuRpmYz
Received: by mail-wr2-f11.google.com with SMTP id ffacd0b85a97d-4ef63edadd5so2086915f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385212; x=1798990012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
        b=JIuRpmYzggAw/71xrNUe2YhnaltmGWxQiD4IaPdaIOobQOtlsSjB/B87Sw2Qw5DKDm
         18yFC/KCvzJC+r5bQbHeaaTttFZi+qfNqsaT9iP7v9quNtdEalG2w4cQzzzFB3R7ERzd
         zvTW7cbj3k481CsEUieQ4v5MQbCoGHYuOb8Vg6NCk0QRjZyI8pit+qI6lvV0KHXLeBbA
         plEP3g7HRwsatR5cA1DPCY/OOYac04WwXZC9dO0o1ivGfKo1DWHOj5kXIDVPEdugs35P
         +DX8WupvLdmcBSDLXMDm44D9T4/06jcms40sI6SEzYzSes40xiJ0UvStTWsHfuY0g4Fe
         jA3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385212; x=1798990012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67De+nMAMScVTCSVSZY3I5G1ISlvyoIBd1tqXtj+nug=;
        b=2VoirLWbp99maBcQOMQtcMN/j+KtorHYDlfY4xPN7BUnO2uT4I3iBL9AXrLIfLBFgZ
         6lNYa61Xx+UnItRWxQcSX0shXVcwWfBiVVE4GNPIaCpj2yQQQ4/B5Ug9IDYdqnfZ0AJc
         SHdaowDbz5lTc0DXjrxsxVqw+a30k2dfJcoe2n4n+dbJzZbqNpDavdm9cFzksji/wF/2
         BTOM0dhFhUs3raZXxjuRGLZ7szWllhhnizceZPIm9utz9cSDA4V/StxoBlBzQJY4bhIw
         44XU9e/M1OOI73mvhaHLsNM41/tT2eXS4scnVptAvDumNSLmJXGYTFC0nZF17y0MTpKk
         OZWQ==
X-Forwarded-Encrypted: i=1; AL+hErF/9PWINu8uZCWasVV3HmD3Pl5zYIey88ZCvhWi6qW6UPy/jz+sXSY/ajaCU0nEQjAZ/3+O174IqHZeGFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7PVcXFS8n2xMFkkiWY1S9/TwBFqv7/K+G6anRK5Zkq4DxaMeX
	JA4sisymyk9cnbzev0SouLF6qGumkbhBX6qKHUrXVtj7BzjLciMXzBV1
X-Gm-Gg: AZFdTZdqiUFoI9D6RUtptQIsLolKz+Jdfe+S4FmfnhElS/tIq9g4UndgSsvRLFwr70x
	lCfU08TlVR5NEel/8GHqnGloxBaknkNrmylDKnYl/R3wvwtY0VEwYQYueEKQ+1LgHvoM26umSjN
	7vbqAE9SDdF2b9h1eTgoY1D31YfRUquOMfWmYfZwziC5Y4Vi2BHzWQrxBcbUUK6hMT5PJ+CVZ0p
	zcqj4BqHDROmLZiAV6pnGgvuw+NQ4ov2+XWXRxOBDEQ5uhH+OhqtogimtaIMXywRXKKmLZHkf88
	7nD2fRDjEwz45YYjjZGOKbn1n5MCUV2jj9rewUpPjBupZKH7yBHRuvymndTqAA84FQOVBItmsEd
	9shY6WakONmsW3dGLO2wF/m2xVzu6o405/PnkHLkmwa9rlOXUIpkbqjZpfSmmzQgkEOefI72FOQ
	9NNr0MKEm7SVP6/5HmlZAHpfYZd6FP0QeCne8eyBfeyofAfv4Ggs/LjYLmmwNYZBAdmPyOVk9dO
	Z7z62F1SxwUGMJxFlIGF/QYQ/cl/QllUHjiJ92ZRz+3vfcv1FvRl2c69QXtqjTv4+YDqeniWqil
	CbYkMFowTVVTS9BovA/0FZXUDtzvpIHq06JHeCM7g3ClBIg0XksiKx7SYs+hO/tB62eAMsmd1Fi
	kFs8zdPQEzaNhKMTK42gAVVAZWshy7sf9ng==
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr30390239f8f.15.1798385212108;
        Sun, 27 Dec 2026 07:26:52 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm34255060f8f.15.2026.12.27.07.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:26:51 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Sun, 27 Dec 2026 17:26:29 +0200
Message-ID: <20261227152631.2812750-2-alex092lap@gmail.com>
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

The last write of es8389_remove() and es8389_i2c_shutdown() clears
ES8389_PULL_DOWN. On the Orange Pi 4 Pro the codec stops answering at I2C
address 0x10 right after it, and its chip ID (0x83 0x89 0x01) reads back
from address 0x12 instead. The address pin probably depends on the internal
pull. The next probe then gets no answer, until power is removed.

Leave the register alone. The codec still answers after all the other
power-down writes.

Found and fixed with an AI coding assistant (Claude). Tested on an
Orange Pi 4 Pro (Allwinner A733) running a 7.4 kernel with out-of-tree
board support, over repeated module loads and unloads, a warm reboot and
two cold starts.

Fixes: 0319c26889f7 ("ASoC: codecs: add support for ES8389")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Co-Authored-By: Claude Sonnet 5.6 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01GpFr6nreDQmHMzB3E6iQA4
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---
 sound/soc/codecs/es8389.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/sound/soc/codecs/es8389.c b/sound/soc/codecs/es8389.c
index 40de047d1872..9b24c7fc609c 100644
--- a/sound/soc/codecs/es8389.c
+++ b/sound/soc/codecs/es8389.c
@@ -1101,8 +1101,6 @@ static void es8389_remove(struct snd_soc_component *component)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
-
 }
 
 static const struct snd_soc_component_driver soc_codec_dev_es8389 = {
@@ -1147,7 +1145,6 @@ static void es8389_i2c_shutdown(struct i2c_client *i2c)
 	regmap_write(es8389->regmap, ES8389_CSM_JUMP, 0x00);
 	regmap_write(es8389->regmap, ES8389_ANA_CTL1, 0x08);
 	regmap_write(es8389->regmap, ES8389_ISO_CTL, 0xC1);
-	regmap_write(es8389->regmap, ES8389_PULL_DOWN, 0x00);
 
 	regulator_bulk_disable(ARRAY_SIZE(es8389_core_supplies), es8389->core_supply);
 }
-- 
2.56.1

