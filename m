Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410922;
	b=4t/jOIrksxBKliGOb91l8H9qJXUh4qt6VkG4BekiFlkPMIzkgRXpkyRByG+NXV9g4rBX
	 Z4/10CZSnDjNyh0cnrxkrg8mFRkNJZHBFvrmPTKjD0OrAHZRjVg1nnKM1F/WxQc3Fn00V
	 QXdtCLZ21xvDv57nep7be0A+MHJhTgCMDzKThRX4Ox0H9xnddjr6O/tgjE+EDItZp9KBk
	 QokVYr9OgdaIdfjA4V2xXJegbIDzIon0WQi57j9lxJ3ujvPZilXtvtD2EtjZM9Ut4FfE8
	 4WjEcjzG9ty+L782TViRPXujG0ZBFRze7VQ5zAEfSCqd5aWzKBxQ0ycLF4BaZY/U07Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
	b=tgOXLTNor1W98uRTnxvb9huW4qBYDSlAncr73Xr2xRIvAkyl9I1NDzhrz+vtkhf4uQ1a
	 4im9Dke2atYA1nXDeVw1X8vIBE3oIyOvnT6CdLhg7Qh9LxbhaCc6LtPK/IOG7B8zvCvn1
	 cmyG6jsvfpMS07+FBP63/tOYeJExTvD7h3Hk88bLEOYgBW+MMAb+wKRfPAP/wBy1Cly5L
	 jOKCFkpFgUIf3sL3hoJF0h8E7Squcw+AKYCtKq4e3Oy4gVVtPcrD8D7jwgm4pr8m1YXFR
	 P+zY8IoKjhGF6sJHBkwv3wBLjUSPASTIuLYmcmrhzOy4DTyzFs+A++cUpYvj/bY9KRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAqI3IKw;
	arc=none smtp.remote-ip=74.125.225.132
Received: from mail-wm2-f4.google.com (mail-wm2-f4.google.com [74.125.225.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBDC606A334
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 22:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBDC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAqI3IKw
Received: by mail-wm2-f4.google.com with SMTP id 5b1f17b1804b1-4bd84a945fbso10027575e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410920; x=1799015720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
        b=rAqI3IKwbjdodeQ24szJ6gz4YoOA3Tqwv2LOuXtP9hmTghvS0KLxv6m1Y3qySDGuyM
         p5xxeR+fMNOOGhNGb2S/Fgf3M94i9YYPZlzkD7PmxH8xnQeRoawLdK+p4PlqpaINvleY
         nOFckbjBLxCFAeBopfF4saYKjCrlI7H1mM0RMs0zVoz0bh0cq7clEBBG2uwA4Ckcptpt
         V7Nwj9/Oqv1JATUC4bkf7bnfBDF3DcbQxNM2DXOWbAXTsI3GNC2odNlRlZ3gwS06QIKD
         DBImoHkaFS95qEgaBbFtuPCRY5lQ6Ob1yyboBNdn/0eLhk0b/iWEoY3FH39XzkBJJXPO
         VKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410920; x=1799015720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SriI5PoDhG+mM6cqNxJsE5nO5x0D4BWHAWPqgkHK7sY=;
        b=za6Qf2sNiYPINlFu/exFF/vocfZGQ6w4iLl9sFOSi/QPtQlnjagETwLod3107b5nSQ
         xlvCWmTTG0b81YhBWbX61ZPZxL/lJHUSuOxY1lB/syguo1uU6y6PNaaPByNgNg0/5Hhw
         pVf7H5g/XglZ3jodT/gSkdpEl83r5sjwYKZQndWoeOaErLPU7tMGTPVDvlCbayutjpmC
         W+To2qoH9OiCYZkOihkQ8Ili3jdDaBqCJX9tYttEdXAFXgCn7ol+qgr0pl44D1yU52BJ
         X2zT8lcoySnIfqoMjiEasR4n/5zMMXuCOBvnBMkYeDJNFtCISfDjG/SwHfug6NWp+kSv
         TaaA==
X-Forwarded-Encrypted: i=1; AL+hErE1MIRlo/7+81+zTFWjw8v5/0ECKuJlQFbqTVAwSDgEnoLkCUloBo/eIFgUVIsFGThz86O+n3l33a9/wgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx2YGyrU+AMX8/f8exKznxx7FiJePz6mdLtqOyoTMxiFbbeDEW
	Pnj/NcLw/Z4AGR1UGL5oqE21ivHWKhb+gsS3vUL7tvGKtUIb1Msj6/pR
X-Gm-Gg: AZFdTZdHL2Kb+QLXO+kztsA/qUqKe/knzv25K7NfMyD7y463tF0Bm0Az5iBRoKe1v7a
	04jL0SKXExIxKt4u4TPhfptUvmcgGDAtnZrXP3ITxDcSXhpqvdboxZ/gPNt60jswhQdNmGhaRZV
	NObsgtnnWIlmbRxmwlXHMwgseGrET90nfZVC3YTPajcMb6LvKDaYYHFnvy1fkjfbooP0Ocsd/8b
	S8z1hGgXqDDKr+VMHTZMJV5gMM0/zPQ7yb25qyk1EM/oIBGcwYpLgSvlTU8Y1ZXcx/fEFTFs8V7
	sore3C0qcFBtxmjvpGbOQPEcwPE/QM5Rrt+arNmptqCUdL0l4OB4TY4saXwQPvYxQeYoSDfKZbt
	QQasImba4BgcobKGhdngK8W+8FxW3SakvWE0jpecb7Ux398dp9lGwr8499hn9H++vMl1M0+jhOZ
	FpNRnD/IsZ1Kz7uUDk7pUIAaTqzHeP73hMECE4NQGL36ox3+9qpMqkiDAxERUVI1YdecDOucaOc
	7nfLch0CyBaPRSk9cbE4lz+8rdRjXP2XqPjznfTejit7c04yJL6athPvZ7nItjmbr8EA3dLCtGO
	E1d6lV5ZWg3CtjKhHndGlkqp2dl6mVEIyjFHzjleYD1P/lXwFoZVlbo1g2aPSQaXEHu0GGE6/sV
	ANU8UYlkvzis6AaJ5m8Nm0ar5sJmMr39E
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr215311025e9.35.1798410920013;
        Sun, 27 Dec 2026 14:35:20 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm561511795e9.11.2026.12.27.14.35.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:35:19 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: broonie@kernel.org,
	zhangyi@everest-semi.com
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 00:34:48 +0200
Message-ID: <20261227223450.3282818-2-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227223450.3282818-1-alex092lap@gmail.com>
References: <20261227223450.3282818-1-alex092lap@gmail.com>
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

