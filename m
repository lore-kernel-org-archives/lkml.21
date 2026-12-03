Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302065;
	b=TffUUKf9M+ZiE7aRMugzrysjmNHqXD5eN8J6Wpg1Wz7Ck6AMf2B3R7FFXtOnJ+6YWIY4
	 IBKv1VgRcNX6eokQT6n7gV2DEB1pfKKgGVIM7anChgvfCYa2q9X0QwtXJ2OH98PoI2eVe
	 j2S71FqcyFa4Zt1cK1qz+U/aLBMKOEfp+DkjNSAqzgV5rym7NjArl/+Sy9N5mOn+8SrlG
	 QWs8AFnpEflKdfvTQ6uaTerhP0VgAwx/IoGiql+mBphTAmgwXZ3guuMT2Wm1Ys5aHCw2M
	 INBzoQ6uEfEkOIMF0cZyVy47eRMG/JF9OiqoVaoaOyrmiOCxJvBe44fGnh+Rd03dPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
	b=uOi1/+RELd9I9cBAxmrBiRgTfPeLlzMsUwkIfutbT4VAq6pcNYZSGbDaufXWtSmWpPm+
	 /lsXiShYkmlzuEXy7nf9xyQ3bwa5QPfFKn9CS9Gp1uLDh7OZ2wg4LBO745jpCqpdBML1u
	 AHoL0FqS+BPWjn2sSXJtA2KFubs/peh7uk+jdDe+tt46kN1wgak4+D+/G8ARQVV5Rr7dT
	 GwSmJM7PS5a6FRXaFo+cm3wecJC8jj/XpbuYOuQPN7jc8CiTzwyCjqYeFkmQwnOrWxmqO
	 NGoBHplcEsDGNTe/2z6dN+PLmrD8iopOM3OCUiKz95NGyzWc7XMPtxJQwuhQmV7n8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/joMze";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941FF606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/joMze
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so7338453f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302063; x=1796906863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=GM/joMzeMR43+PoTo4eoi1rjm+GckS0FsxcO/p+n5ceLFeJfh4neArCW3F62vBa6kA
         xEEXzwAG6xkcrzi+cPs1XS0L77JYCjsoOE48w21+qrzl5wWa5xxa/zK56S3pF7oXQhaj
         4+9cgXwJzod0YolI6iVojEf9tJaz0KkTtK/XPhDMSFmlrJgQLX9yWwavf6LYP/SNV4z3
         37rL+CVwwRC5ncZA9GHAWOVafmuOpJvTuJL5Bv96o/WoFWbnRrsXFtXqJsduY6ARSUrK
         HsxS5ryoVvOulN6crU+4KFdU2JltapBK1Ksn3611EWBlyM+JgtdyZQqsnjwcIjt4cUR6
         flCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302063; x=1796906863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=js2z4ZYpODRpIRv3LwT6OYxBdphkEZMHOBzyyHho9G0=;
        b=jWfnvApXIPMHhmy/0PzTnvt071HzXC3smc+KKo5/aPOUsxjhW2U5g3Q9rc4NT9vqBq
         zPWBr+IlZ9xzAK0ZiLoUhw7IyPPPx4hrOS1DlGMupWrHixp3C3ie7p4R8xeEY848ySHv
         yxqyUef6HjDxiAfiXoy1vxNpBS3kbY1QqrJ4iUewL70tSg6zeipZ93g9Xq3NCRZkFrTQ
         jGeiuwB10t+9BRmJlNYK07/BUzGw8xSXl086qDvh5TFa0iBruHlUSL9CWdJS3w3f+W9J
         PfsAehYJLHGE0IOdRmpdRQb3xPVT4LZempwlYsiLMKPvbQZ7DIuno/dryLV63Ain0BLm
         IR9w==
X-Forwarded-Encrypted: i=1; AL+hErFXJZ1c4XtNlXW/tsjh1i1m+/CyAZqpvLo092vHCgprp971hicQR9QCWMYmp16j33/toXHv0aogZ+st1s8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ScjDSYmA+2RAc+DpN/800gyYJKcmv2m9i3Pc9Yhhw8fT/xYIJ
	Hz0jXAd86opY7WwaTIW7so9LIU7sZjx8F5PL1ZXmoTX4Uk9SHGpaXiiX
X-Gm-Gg: AZFdTZdVFOnjMPfeanhX3I0UuiEVNbGpxtTYFGyRgmUMkLYeavZAS0pyABtAjZPk+Ts
	4azKR3ZDUYOmMy0vdLmYZ2F8zjnzDJ4oFLyaGWMhy/aqt0ZA3/BaQzBFqLl8BWCRCuX0/TBt1wS
	53iFurpG669V7RqDYwVB0q5k1oCl0UK2XL13rI5C4iaG4jw/zqDf4VJVvFpdcA8NffXqba3L36T
	il/1FD7RAg5hI0QXux/xJOt4Wu6oqleus1xdY5eeMxdxqlsAm9rDzIle4zVdS2Y7Gdnxdb/x7Lr
	XdlvG/wmGlHazwNW6gsWTCcxrl9nOQ5eQaAjqkh79rn67tdAQMOllXLZ6ea+m/sg8hqnjzjMRLU
	ZtpQNKIqtTGlu7sV7hK9BgQ5LGbb/M+KMBwukm57Hg3AMDr1GEg0P/7phMOIabJJ+/wmT4g3N2W
	JVGNg2RT3R1W6nhLA+kfHeUurYAj03XuAz7rSx3YDscXgRhVtJw26RqkOSNlMZzlgzcNNVCSfwQ
	dooeFQi589ZwaHfMfchuMUfJcukxdoS6bfHUV3G1avQOxKB38aiHEPw7OGpecMAA4ekcTCAjpr8
	T4uCceBu3QGh4l2tq+of6YTYGYxdWT6UO/g=
X-Received: by 2002:a05:6000:2512:b0:4b7:75cf:37fc with SMTP id ffacd0b85a97d-4b775cf386amr57090774f8f.52.1796302062920;
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:33 +0100
Message-ID: <20261203124733.2101884-8-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The codec needs an internal clock of 256 * fs, which the prescalers can
only divide from MCLK. From 25 MHz, 48 kHz and 44.1 kHz both play at
48.8 kHz.

Handle MCLK in the driver as nau8822 does: when the system clock asked
for with mclk-fs differs from MCLK, make it with the PLL. MCLK is
enabled while the codec is out of standby.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 38 +++++++++++++++++++++++++++++++++++++-
 sound/soc/codecs/nau8810.h |  1 +
 2 files changed, 38 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index a27fa63a2887..311dfa8eea74 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -13,6 +13,7 @@
 #include <linux/moduleparam.h>
 #include <linux/kernel.h>
 #include <linux/init.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/pm.h>
 #include <linux/i2c.h>
@@ -608,11 +609,26 @@ static int nau8810_set_sysclk(struct snd_soc_dai *dai,
 {
 	struct snd_soc_component *component = dai->component;
 	struct nau8810 *nau8810 = snd_soc_component_get_drvdata(component);
+	unsigned long mclk_freq;
 
 	nau8810->clk_id = clk_id;
 	nau8810->sysclk = freq;
+
+	if (nau8810->mclk) {
+		mclk_freq = clk_get_rate(nau8810->mclk);
+		if (mclk_freq != freq) {
+			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
+				NAU8810_SCLK_MCLK, mclk_freq, freq);
+			if (ret) {
+				dev_err(component->dev, "Failed to set PLL\n");
+				return ret;
+			}
+			nau8810->clk_id = NAU8810_SCLK_PLL;
+		}
+	}
+
 	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
-		freq, clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
+		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
 
 	return 0;
 }
@@ -803,11 +819,26 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 		break;
 
 	case SND_SOC_BIAS_PREPARE:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_ON) {
+			int ret = clk_prepare_enable(nau8810->mclk);
+
+			if (ret) {
+				dev_err(nau8810->dev,
+					"Failed to enable MCLK: %d\n", ret);
+				return ret;
+			}
+		}
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
 		break;
 
 	case SND_SOC_BIAS_STANDBY:
+		if (nau8810->mclk &&
+		    snd_soc_dapm_get_bias_level(dapm) != SND_SOC_BIAS_OFF)
+			clk_disable_unprepare(nau8810->mclk);
+
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN,
 			NAU8810_IOBUF_EN | NAU8810_ABIAS_EN);
@@ -922,6 +953,11 @@ static int nau8810_i2c_probe(struct i2c_client *i2c)
 		return PTR_ERR(nau8810->regmap);
 	nau8810->dev = dev;
 
+	nau8810->mclk = devm_clk_get_optional(dev, "mclk");
+	if (IS_ERR(nau8810->mclk))
+		return dev_err_probe(dev, PTR_ERR(nau8810->mclk),
+				     "Error getting MCLK\n");
+
 	regmap_write(nau8810->regmap, NAU8810_REG_RESET, 0x00);
 
 	return devm_snd_soc_register_component(dev,
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 33cf0d599c17..c0f81402f293 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -280,6 +280,7 @@ struct nau8810_pll {
 struct nau8810 {
 	struct device *dev;
 	struct regmap *regmap;
+	struct clk *mclk;
 	struct nau8810_pll pll;
 	int sysclk;
 	int clk_id;
-- 
2.56.0

