Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676010;
	b=V70C9/5HYsWKo9AMRFVKJZcAIQM/L2IrCw5/NHN2HzGnrIP1EXDZHF3Nlnkko2uOJeiz
	 IbI5u6U4zFA8K6mpEAeIzaiS5F4r/DuH6kp7Pej28gwBTfKOLVvh75+8HJQLygcFrxdOK
	 hRTwA5mqWEhx/0VOALu+DVguLlUpx4SUpnbx+dBaQl0rAGkdVdZt+3YT4VhkCN7AZq4wP
	 pF+7qNMwFo+D1Ylz6CCnLZ9bCx5/awqnL9Xw8PJf2xd/ExsiyBnbFoJxpGCoS8DyPaUFv
	 7CpqRgovlMe7uUFN9v1aVM55C3OXq160yfYtecVp30qfr8I3YkQ0PdbmaP2yxH/gRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
	b=Oah1xMPmPwawmBqq4M9gC/kX/js1zP3irt65ViMS9wYBXHDbrggIVEhGJOcbIYctiZ/X
	 M3tL99ER6YXKt6Uuo7zPtj+nl2WQdaKUlGneXJENZZpE0J4AwdNMiecJawHdoaD5Qjr9f
	 yZKIxyaArrLGVxW7YaMIgE1gRJXueTDF4H2CH7LIBHrDRY5F+WJRDp3Pwh5e1XE2JiFa9
	 Wb/gfb1Eq0vdXREhitFAwGhkWUxKMw6Y3mOs/UKM3R65fXiMy72I/JjzhlqFPsCObDP+q
	 1Mf6MhQejF8RwTAx8K46VlwJavsLKI+hM8ZZ4TpzAZkyduUhoOSYfyUQRh0Tz/MrQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q84KLdVb;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD06606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:26:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD06606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q84KLdVb
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1678156a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676009; x=1798280809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
        b=q84KLdVbHJxuf0Uwlyk20f/wXeGQXFGjQFJU7V8XY8B440fJ8HBNJwYsac+iFbtzor
         GHJZqPVWAGV53P2LF5zC+iDReJmnAzg/YlqewyAj6oz1RpieThdFALiDCfHSwEItfwTX
         1P+J9EGfHhEscBhV9ib71np8BuMH3XwxAkhWuxUwO6rOn1Q2oQ+Dsmgnc7ge4GDy97WN
         pemGapK9XUb3AUHnO7vwHn79N3c/VgmmZHhGri4XYxaFR9Iki26vJuisiYK++VD+Hpii
         nh6284Pwp6cOAxJU7Lj0E15D+HOZGmQiOfzu/27OOqQ3yYwp7EQp1y2irru5Npj0981K
         JMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676009; x=1798280809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJtI6is9HBgOTxtCWLWWbSnrUz1TNVJf+gAJ0GhmhP0=;
        b=jDTJe6JS8tQ4NoQS33GdyxMVNuT1xhbPMt83xyDn7n7EFLqYADMsN7zEcvs5uNpY4x
         0aELqrv9wOZ+6v0VbXnoCYpq7gPx/kc7LOwRaqwkcCJchvkyn4a/HIXz7tisekSO7z2s
         bW37KnH4KlSpSy/fL7E51F+vFvyBJjYT8u9yN8664ulDGiNHHpF9+7cEYpFik5+qB4aM
         pr8l285FEVGlDDX8UHiH0e44dYyhc/lnp/KLuH7Og0Z/G57/p0FBFFxlqsEx5zaci2Ax
         tMoSBjHoEfcHln0aH1puoMMLCAmDzf630dp5htWkXhiC70F2q6Q2FHfygM5dbTs4JFiX
         EJaw==
X-Forwarded-Encrypted: i=1; AL+hErEQxxqb7QF+Lgp/A3te+9CnAB5CXK7kw8QvGG+0KRmnPIPb6Z7WmjxW8GqhXl/xfiqW9OpFtjE9H6keKYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG466+H+2fff3iYifbUUlOxG2liFX8L//rEwYo2qI51L6x6UprC
	dwxdyr7pF79rxUqTLUp8wUNrzPOfHGTUfFGrMugikBhrn6digdvKozFY
X-Gm-Gg: AZFdTZfiuk6cc0bYqwd3aMN2JzAPBs+wIB3TeINttdt36zRf1hNjInxedEQ3/gz/CLf
	C74CnF6ILdST9gY8FOXKO1sidHp1neDYvyGnyvPSf6mn3aikSOgKuVThDhEUYzX1Ue0MDJBWutR
	5/8L/pC5U/1WMyqHziagiguG7nEXOmdxwWIzHY6K8u6BMBQ8xxlu1tnNqubCqRq6eGCNauRteyA
	9u7V8NvBGpXbOApVPuGLzobKznyXkdO5EYWOl4Woc4w+IZIrfZhkitmc+T/Kr3UFBNj502TCRu2
	FANTjU4M3w6ubmV0z+wz0g8lOMfkEbFGT7FJb2CbTtHeRferRsYXgIYBuVoD/lwNnhglocyv6Zn
	dS15x1PkzIbOALrao2oh4W/gx9NJTNbMDgj3dJ7pibVnEpVAXRyBWJjXUenNSbvrDlm70dW7vCN
	u//32N0Dns8/mMGcZIdAjJ9T4Sd2xlUwINN0O/IepFWHpD+19hlRcJhQvDnMPUfMO8l8cqe2kGV
	SchRcmPZTKPVZUir71NxkPyWPjFmbcDFl0UzKoGQlShoPzw2LRu82P6D/osIDAAHHuUZOoz9cuD
	edoMnmeRuHkvBK2gljay2BaNo7z4lFJEI1eWIwFS3evaxLSPg+sqljSuzl2Wt1Vrau2qMzYB41R
	sZlpPxIxz2RqriIA/1ZULPLQqYFYmHQm7qfTFQiew6BMuudh5BWTjJMMYeTwLMynYRG7dkoiRHm
	orbMZLbl876ZS7KjIlI2F2
X-Received: by 2002:a17:90b:5907:b0:3b9:bf0f:8c12 with SMTP id 98e67ed59e1d1-3b9bf0fa35bmr489786a91.17.1797676008760;
        Sat, 19 Dec 2026 02:26:48 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm2313673a91.1.2026.12.19.02.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:26:47 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 3/4] leds: is31fl32xx: Move pwm frequency setting to init_regs()
Date: Sat, 19 Dec 2026 18:26:31 +0800
Message-ID: <20261219102632.120327-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219102632.120327-1-jerrysteve1101@gmail.com>
References: <20261219102632.120327-1-jerrysteve1101@gmail.com>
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

commit a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
swapped the order of is31fl32xx_parse_dt() and is31fl32xx_init_regs().

This causes the PWM frequency configuration programmed in
is31fl32xx_parse_dt() to be overwritten by the register reset
operation performed in is31fl32xx_init_regs().

Move the PWM frequency setting logic from is31fl32xx_parse_dt() to
is31fl32xx_init_regs() and separates device tree parsing from hardware
initialization.

Fixes: a18983b95a61 ("leds: is31f132xx: Add support for is31fl3293")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/leds/leds-is31fl32xx.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/drivers/leds/leds-is31fl32xx.c b/drivers/leds/leds-is31fl32xx.c
index 934028925cbb..d031a86c66f3 100644
--- a/drivers/leds/leds-is31fl32xx.c
+++ b/drivers/leds/leds-is31fl32xx.c
@@ -61,6 +61,7 @@ struct is31fl32xx_priv {
 	const struct is31fl32xx_chipdef *cdef;
 	struct i2c_client *client;
 	unsigned int num_leds;
+	bool pwm_22khz;
 	struct is31fl32xx_led_data leds[];
 };
 
@@ -353,6 +354,13 @@ static int is31fl32xx_init_regs(struct is31fl32xx_priv *priv)
 	if (ret)
 		return ret;
 
+	if ((cdef->output_frequency_setting_reg != IS31FL32XX_REG_NONE) && priv->pwm_22khz) {
+		ret = is31fl32xx_write(priv, cdef->output_frequency_setting_reg,
+				       IS31FL32XX_PWM_FREQUENCY_22KHZ);
+		if (ret)
+			return ret;
+	}
+
 	/*
 	 * Set enable bit for all channels.
 	 * We will control state with PWM registers alone.
@@ -427,20 +435,9 @@ static struct is31fl32xx_led_data *is31fl32xx_find_led_data(
 static int is31fl32xx_parse_dt(struct device *dev,
 			       struct is31fl32xx_priv *priv)
 {
-	const struct is31fl32xx_chipdef *cdef = priv->cdef;
 	int ret = 0;
 
-	if ((cdef->output_frequency_setting_reg != IS31FL32XX_REG_NONE) &&
-	    device_property_read_bool(dev, "issi,22khz-pwm")) {
-
-		ret = is31fl32xx_write(priv, cdef->output_frequency_setting_reg,
-				       IS31FL32XX_PWM_FREQUENCY_22KHZ);
-
-		if (ret) {
-			dev_err(dev, "Failed to write output PWM frequency register\n");
-			return ret;
-		}
-	}
+	priv->pwm_22khz = device_property_read_bool(dev, "issi,22khz-pwm");
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct led_init_data init_data = {};
-- 
2.56.1

