Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279709;
	b=ySH4dulakBGlDNd8242S/Qgmf7sQLM98yrjv+BNkwytiIdpz1hbOzNkloaSJk3/v/ngY
	 jTsoS3Y6RC2xAFDXDitzUsCGCeTL9A4IoD0aanRuv/cwNMX7syLYXWtZQ28dDgZCBYuZj
	 WGpubAFwI2Ht28q94y5S8UZIHwWpnRX5sZM0m086Qva9XfKLFAVCkgLj4NxjqqfvtcrT9
	 fg6CqYwy5hnejtMCGV+js8yOxOIq/pyKry+lswe37g0QaTX6aIwuH2yAKe3/Dinppfd2i
	 lTuet2+OSLvhvDqAiuJhRlH8yWbN1mtUImmGLTaLIAq5l9nUJhKzs8U+oqPhbFgYS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
	b=XP7503NftvycguNhWq5zRoO5KyJpEW2BmXl+64uuJkmeaWk7ZXMFO6wXrviDc9IIDjbX
	 FBHvoas+AgmTP5dvoxT2PaqKkvVaAE1uqub6gEFu03sPKYYufjPoZtSRMNCw9Rx+qk/nm
	 rmLzgLuSTNf7iwBvgwRjdDZkK+eQwEE2uLRuR9bJ63Qs9bPbca9OvQNxTr6T8uwtN2jso
	 fvfRgfnqWMaDKlmZSZK2YM07SkNk8kmpFEUFbcKZwFUKr7VBb67CzuklqgfW9hz5S0KJB
	 c9EInAnSvV8yGLy/ms0UC76sfyquYW+T02UXSxR7YZxbIrzUU0hX1OUCfhL5d/k3QVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0bigirO;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F378606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F378606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q0bigirO
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a070781f63so6680858b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279707; x=1796884507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=q0bigirOM0IXXr/47GwDwEvlXExxb1VVv5j6cA1poq4KMqHdkz+QTxR0RT0CS7NN8y
         04BRhY9liCXdcexUnNtoEQDYbyARWiW1n8uX6PAoxJpzL+I7wefbk7hsw+3TDovAi1ub
         asEZgJsAZ0ehzJoTWni6gA3rkUi6W6Ss8aaf+Z38R0a+o7Dm8nElqzVj2V8hq3uRsM5u
         X7dtACZvXtpVpQPd+GEpZ/AjtQKR1mKqegqXRB0wDc74MG9BS5HlwpGD3jtcCUcx6aXj
         +FeLdLpW0A1dXPymUr6pD7Xvi6eU62OJVK4ho+dGQ/H27ogmTNfa3YyLveBCev8yM/Ok
         +2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279707; x=1796884507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9VxlA4HIi9lsB1fXgqCryTMcank9UUPkZPrGgWzYQWE=;
        b=jRySfVvebZYQft1YdFJ3N2nSFCowrYVWJJfDi2clzafY1TZATBrAhy8chRb9XpJs+7
         7ONza+keo5eCVi5VXbWZXYiSfeDZqDHRSVZRkkpfi2YqrtidJJJIy2kZUFzFoE8pyTA4
         XVjSrsiBAtgk+J+BbgBuvtmOg3XBZPwRazjXojR07TRTgdP+jFDJu4qKCDcVCvoFRy55
         xP4ypz00fK4DO0RZ+vgofe+/Y4pKdKVQS69efTSUZ4CPyJVaAWPePP39ys1Z6qhyChrE
         d+NZo67gH5ad5oeWt549/cd2Vjhv5HHtvFqEy1VzFC/qBMPCz7JmBUKae9PbLZaYNQOx
         Ny6Q==
X-Forwarded-Encrypted: i=1; AL+hErEiXOAdi30dtB5Sjpk/5/PaY9zm/Eq1MlwPFhB4/hPSS8JTQVeMGafimtbGU9YrQmmk/DmZ5hFo+tyCZgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z95KzG8u+ZZnPLvtFgBRYSN3kevKdU3OI+T7tRL7eJ7VCUchsX4
	q7g8Uh6ZeYF1r7uaN8nVaVjg5eRtARN9ZgIGAip91c6repNFdmi85w4Y
X-Gm-Gg: AZFdTZcmZ2RkGHhjD6pFrxcM1iFDCP+GvEM6/pQ2qMZks0cV81lq8yMt+8fLlgJKlDB
	ZL8dW1nC5lN7XsLIPQhq2zpvibD4sq0nIdKLLsZpmf31BXBlVC8emXprD1rGZQW9TefL+n5Ps4K
	2Qxh9ByXDV5RNUbUpb7Etrpk18Own/KY+12ivZ1GrT0he1nfAmDeDbRk3mlCz6jM+lwJBT0eM0D
	cw8t2ZLwrlvg+boZ9GVm6eT16U2Hbc+hLvnVPjjIhVGUI75BIVMjtbqnAeeO9cUSeofm4DqFzgV
	LZUlEdoCyoN1ji9LD9hVem1alEo/lCUEyVbKZjkYrerlXi6TN8xWeKFBqUehlNZ0jItA2ouGsOJ
	mfLHzcnYJwMtu6k0WRvVncGuWDWz64W5ERNcYRPNB7PW7QoasbeYYL+KHiWeA3fRgwZ/x/UkuUB
	SySWbF2IL+J8CU0QRDRhZcpWuzmolz/SHcGtTEdd7Z9FVTZ6lXJ00XbF5E9RJBa2XrEwMYw1bYd
	IGJx1pZDMa2qBXdKK4Zy5c5VA4RXln140N1/KlbtKLfk6+0Tj8yCdQcqV1TH15dLdczrJ+AF1J1
	DTe+fwi14VDQYR4t1d9PD5YSEds+ZnmMmRiVPfNJ3bxKPNXCwzAm29jXU/vYkF3p12yXq7nBlf5
	taIh6BGhacqaiZEE7vHFOJpsgyCMwCGCQriEb7gDuP5No
X-Received: by 2002:a05:6a00:1817:b0:8a0:5f63:5521 with SMTP id d2e1a72fcca58-8c8792bef60mr41237902b3a.8.1796279707448;
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:35:07 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 2/2] ASoC: bcm2835-i2s: Check clock enable return value
Date: Thu,  3 Dec 2026 13:34:34 +0700
Message-ID: <20261203063435.13517-3-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203063435.13517-1-phucduc.bui@gmail.com>
References: <20261203063435.13517-1-phucduc.bui@gmail.com>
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

bcm2835_i2s_start_clock() ignores the return value of
clk_prepare_enable() and marks the clock as prepared even on failure,
so bcm2835_i2s_stop_clock() later disables a clock that was never
enabled.

Return the error and only set clk_prepared on success. Propagate it
from .hw_params, and skip clearing the FIFOs in
bcm2835_i2s_clear_fifos(), which cannot be done without the clock.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/bcm/bcm2835-i2s.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/sound/soc/bcm/bcm2835-i2s.c b/sound/soc/bcm/bcm2835-i2s.c
index 68be1ded6f93..f367ca070e3a 100644
--- a/sound/soc/bcm/bcm2835-i2s.c
+++ b/sound/soc/bcm/bcm2835-i2s.c
@@ -125,22 +125,29 @@ struct bcm2835_i2s_dev {
 	int					clk_rate;
 };
 
-static void bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
+static int bcm2835_i2s_start_clock(struct bcm2835_i2s_dev *dev)
 {
 	unsigned int provider = dev->fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK;
+	int ret;
 
 	if (dev->clk_prepared)
-		return;
+		return 0;
 
 	switch (provider) {
 	case SND_SOC_DAIFMT_BP_FP:
 	case SND_SOC_DAIFMT_BP_FC:
-		clk_prepare_enable(dev->clk);
+		ret = clk_prepare_enable(dev->clk);
+		if (ret) {
+			dev_err(dev->dev, "Failed to enable clock: %d\n", ret);
+			return ret;
+		}
 		dev->clk_prepared = true;
 		break;
 	default:
 		break;
 	}
+
+	return 0;
 }
 
 static void bcm2835_i2s_stop_clock(struct bcm2835_i2s_dev *dev)
@@ -154,6 +161,7 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 				    bool tx, bool rx)
 {
 	int timeout = 1000;
+	int ret;
 	uint32_t syncval;
 	uint32_t csreg;
 	uint32_t i2s_active_state;
@@ -173,8 +181,11 @@ static void bcm2835_i2s_clear_fifos(struct bcm2835_i2s_dev *dev,
 
 	/* Start clock if not running */
 	clk_was_prepared = dev->clk_prepared;
-	if (!clk_was_prepared)
-		bcm2835_i2s_start_clock(dev);
+	if (!clk_was_prepared) {
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return;
+	}
 
 	/* Stop I2S module */
 	regmap_update_bits(dev->i2s_regmap, BCM2835_I2S_CS_A_REG, off, 0);
@@ -424,7 +435,9 @@ static int bcm2835_i2s_hw_params(struct snd_pcm_substream *substream,
 			dev->clk_rate = bclk_rate;
 		}
 
-		bcm2835_i2s_start_clock(dev);
+		ret = bcm2835_i2s_start_clock(dev);
+		if (ret)
+			return ret;
 	}
 
 	/* Setup the frame format */
-- 
2.43.0

