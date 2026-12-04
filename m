Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365022;
	b=EagnO7Mu7cRIM2n3XtmcA5hePR90YabZ+ftp7t/upttoogu4O1q9/6FqasaHZmQF/uCM
	 Wug+IzwAXXhKGGACrl4gQjPQ4/PiL/YWmxMSBBc/2XHZUUgSjE4sElw1IxPcztzpQEya9
	 ZG4A3kZ5vaMHwaOMt1U09DxVcmiBhzVWfJxPpRcbQ+zxIBElWPuzBdRflAjvixrcJRR57
	 5ZGAH36Elyz+bMY+tk1u8tuU9oh6Akk77CA+h4I3M7mO6iS18PkdLXj5FPkLS3xMURXwa
	 CG6DpYMRPt+xfbZL4/1KXXsRz/Yk8RwNaLXaiCGnDJCW1njQsffQxZgX9pyLI4CV5sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
	b=nrr7E0NFBD67KS1PsWJ1ldvHxpkhUJekvdUCQoHWPJxDtNKe6YoXtmi+XT3bFXRhN/BS
	 enjWCzhv8Nfg+wU1mAnUDafZuwahYheUj88LE3cv2UqTVNSXPuz4DRw171sQIwd2rY/I9
	 XCY+pzr/23qGzjZWDLRgR/dd36VwfLPRg7zNfB4pd2rtYNY215SPcux44h5FIjkBMjV9Q
	 7qG+opoB5eGsKFBYUikqBtHwzJLNO96pTyz5VPmgJ9DYjAqQqUVlaPGwMGAL1f0ZU6XIf
	 IqsPVC9lQ3ky4Cols9QLH6yvGoFL9hN7p2VwWU2BM87bOtevyt6h86Tj98jR3XPdkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHjDrqLU;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B74606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2B74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHjDrqLU
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c31369ae36so342378e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 22:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365020; x=1796969820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
        b=qHjDrqLU5dXQ2xattMyuOEjL7mLzoDn/QXUjsnoUp7zqltc77LsFaWl4JocqvxFh3o
         kwDQE/vNnCFNmuWcTqevgsajTVOX7tewRNugCca8ZwstLNxTSloBTjBgQOtrH7mKivbI
         XZkYniIrol1XG/1L2TEVz73EhvEikaPaCfZd2j1zUvWN1Pq0A3f4Wrca+ElnEy4pZtK0
         +ge5PUCQDMVGOpsMXjP5fywLjsaSkXdE8xudH2IRWGehV29fWQnoiMPobmg0sIYSd/hy
         yrPeeQ8xMyFoH6xWiy3gpamnC9PEg/+0dfGl+qkQH4C82qSxvm0kB3UFyowp90gSd4gT
         KIkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365020; x=1796969820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gyt5llSTZGxojpQoWqSug5jot2tOIRqKp6QiwMUphcs=;
        b=dEHlRGFWhKP2ALCuMgrMFLNWNACnZioxsR5ycLcVv6j/0W/+lT1angvRselMuuT15b
         sNPmq1Ht+WTx7kpI6+Xe4ZgaoCd7rPDkVedlx1hmle20dgQXTixNZ3T93ZODAvbxcKGT
         xjRxX1K8exv2/TuOVqf0n9geaP/GEKI13bxI62n+Cx2ZeRIUeU6j9IZ277eyd4y8DUMM
         Ghq8aPw+mO3IYqnWgC5j6h1OeTwNEjWOhXw4p3AAGXFQfaugjgvbKkRf0w9SKJkfN9M1
         lv+FAjK4e0M0IQ/19lm0c9UrGaUMNc7jqI5CW3wB+6MiCf2hQxmwrM3R65gzErZuVj6r
         SjRQ==
X-Forwarded-Encrypted: i=1; AL+hErFzJFXFe6WEkd5LYcfNY95g+N1+Fz7sLofGri07ZqX7J885aX8+LsUX/rqbfsDun6NaC4EVCvVliOWFe0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DhgukF5hgteGbuP6BiMdDYtxQAeLJKW6urmMYbv8HnJq35psO
	jEUglD9l44JtmrZLNkMqScQjJ3u7aKSIsxvcSCEj4/rP7vK5bQAln/1G
X-Gm-Gg: AZFdTZd2AL2/whRSTMpwKPOI5BJDc0wbdCbYqCVYD1yDhq4NQPSFGT5aripCgPwfNk6
	VI3WBP2VHzncwnlY10+qn2D2F8pcKt+/CClNhqlROzpZON/4JYl7+iWJKDaG7+pMvBQFf/Alo8+
	z6E0LJVYiLG31cTcgPxahV+UT1tLElbYcQv7cpGOt+qIEK01OJd7V5aQer0z0VGqjWcNHgWqSjS
	yFcki8149cWZb7uf2FR+wtMUbzk0w0EL7I6vZaAdByADtRS5zGrNoiACp01o8VFRUIR1rMSPQjE
	9aQzVuMjPrYV2hh9LDRZ8jr6Y/s9zfkPe+0dxJpMaVA2WW2K3X72wVr6Il8PBrJJWgIomjhEPy5
	bRg0+pCb7QZ0NdkhoD32daG4Gb9VFQ82jWdjrhK/kTjxcDQwyquvLyV7kU/p52Da4mAJpSp2YNi
	QvXc3XSyPAOgtIR/fhotyJou8T9E4nYzsmDsx/uuY/F+wN7x8p7AZgvOUeifIAlubW5ly0DbHxV
	yI4vysGALD1r0IZPJaPteUDXxlG0+miRPhVPeS7snVjl3BBHlZlJcdncL5MDOB/Q/n377b73qw6
	DTMtLO/9CY6S1qY5DpKRio8fkhGqyALThDTy9iOl9JwBTdutOI8LGv46tTrhZBubsqWp1oCHtji
	5oA6PZhKiZ6PzKZw725V+vrtXUNOvsJ0=
X-Received: by 2002:a05:6512:1591:b0:5c3:2330:d723 with SMTP id 2adb3069b0e04-5c38615b3e6mr239792e87.15.1796365020101;
        Thu, 03 Dec 2026 22:17:00 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a91aa8sm358569e87.61.2026.12.03.22.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:16:59 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] leds: lm3533: Support getting LED sources from DT
Date: Fri,  4 Dec 2026 08:16:42 +0200
Message-ID: <20261204061642.40608-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204061642.40608-1-clamor95@gmail.com>
References: <20261204061642.40608-1-clamor95@gmail.com>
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

Add support for the standard `led-sources` device tree property to
configure the mapping between control banks and physical low-voltage LED
(LVLED) outputs.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/leds/leds-lm3533.c | 62 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/drivers/leds/leds-lm3533.c b/drivers/leds/leds-lm3533.c
index 25b2a9225af9e..90fd9a331e2b2 100644
--- a/drivers/leds/leds-lm3533.c
+++ b/drivers/leds/leds-lm3533.c
@@ -22,10 +22,20 @@
 #define LM3533_LVCTRLBANK_MIN		2
 #define LM3533_LVCTRLBANK_MAX		5
 #define LM3533_LVCTRLBANK_COUNT		4
+#define LM3533_LVLED_COUNT		5
+#define LM3533_LVLED_INDEX_MAX		4
 #define LM3533_RISEFALLTIME_MAX		7
 #define LM3533_ALS_CHANNEL_LV_MIN	1
 #define LM3533_ALS_CHANNEL_LV_MAX	2
 
+#define LM3533_REG_OUTPUT_CONF1			0x10
+#define   OUTPUT_CONF1_SHIFT			2
+#define   OUTPUT_LVLED_MASK			0x3
+#define   OUTPUT_CONF1_PREP(x)			(((x) << OUTPUT_CONF1_SHIFT) & 0xff)
+#define LM3533_REG_OUTPUT_CONF2			0x11
+#define   OUTPUT_CONF2_SHIFT			6
+#define   OUTPUT_CONF2_PREP(x)			(((x) >> OUTPUT_CONF2_SHIFT) & 0xff)
+
 #define LM3533_REG_CTRLBANK_BCONF_BASE		0x1b
 #define LM3533_REG_PATTERN_ENABLE		0x28
 #define LM3533_REG_PATTERN_LOW_TIME_BASE	0x71
@@ -622,8 +632,60 @@ static const struct attribute_group *lm3533_led_attribute_groups[] = {
 
 static int lm3533_led_setup(struct lm3533_led *led)
 {
+	struct device *dev = led->cb.dev;
+	u32 leds[LM3533_LVLED_COUNT] = { };
+	u32 output_cfg_shift = 0;
+	u32 output_cfg_val = 0;
+	u32 output_cfg_mask = 0;
+	int num_leds;
 	int ret;
 
+	/*
+	 * If led-sources property is not set then either this Control Bank uses
+	 * its default LVLED or is not linked to any LVLED at all.
+	 */
+	num_leds = device_property_count_u32(dev, "led-sources");
+	if (num_leds > LM3533_LVLED_COUNT)
+		return dev_err_probe(dev, -EINVAL,
+				     "Number of LED sources exceeds maximum %d: %d\n",
+				     LM3533_LVLED_COUNT, num_leds);
+
+	if (num_leds < 0)
+		num_leds = 0;
+
+	if (num_leds > 0) {
+		ret = device_property_read_u32_array(dev, "led-sources", leds, num_leds);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get led-sources\n");
+	}
+
+	for (int i = 0; i < num_leds; i++) {
+		if (leds[i] > LM3533_LVLED_INDEX_MAX)
+			return dev_err_probe(dev, -EINVAL,
+					     "LVLED index exceeds maximum %d: %d\n",
+					     LM3533_LVLED_INDEX_MAX, leds[i]);
+
+		output_cfg_shift = leds[i] * 2;
+		output_cfg_val |= led->id << output_cfg_shift;
+		output_cfg_mask |= OUTPUT_LVLED_MASK << output_cfg_shift;
+	}
+
+	if (num_leds) {
+		/* LVLED1, LVLED2 and LVLED3 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF1,
+					 OUTPUT_CONF1_PREP(output_cfg_mask),
+					 OUTPUT_CONF1_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+
+		/* LVLED4 and LVLED5 */
+		ret = regmap_update_bits(led->regmap, LM3533_REG_OUTPUT_CONF2,
+					 OUTPUT_CONF2_PREP(output_cfg_mask),
+					 OUTPUT_CONF2_PREP(output_cfg_val));
+		if (ret)
+			return ret;
+	}
+
 	ret = lm3533_ctrlbank_set_max_current(&led->cb, led->max_current);
 	if (ret)
 		return ret;
-- 
2.53.0

