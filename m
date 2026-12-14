Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221032;
	b=mEOGa0pwvCSoHcEUh61qPh3vTrTd5hdQ+1CUCw/BnlPBNcxHV4TC6SCOJXoFXleIhjeu
	 9UaSwFNvYoxPpOL5sl5Y+ZZT1s0ujQ4/H8aTDV8rRL9+C2/szY9EmXS7R6n+3L9+p6Wf3
	 Pw+Mr0SYwwxyXnkEQt6OG74CGOG2oC3htqvhno6vs9PM8BQyRLBERwCEArdkI3MqUbUQ0
	 0CuwyITGSWAnPYRUtqRaWy6qOqz/SG0W8qk02nuR6bAX/vjAC3ONoFcRRxvOfI5wnmDfj
	 7I/KfHtmtV2Ng86wmOo0CF1dm46ksZ8/HNE4Gt8W+3Fb1ZtzNHbn+VT0iqz/AtMTr8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221032;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
	b=bAll5+q9OQinyat3QJLJvUGjWXPAhEisLAs/NpLSk43fev/996DStUUtZUm6e0RSGqyw
	 5tDwBnnQtGyljHZqwi2O0dLbchK4u7BGzEw2SzNIbc5Ai7DqMz0su7Job+GQgMmeXncjH
	 JHgYdvWZq9/Hc/stHAT6obfV/tQh+mil4/cTHDkzO3r+tCIo7TPFfN3vMLHz4yhfgIP+y
	 Hg26dANDxtTZvKOwvgnBHeQY7nTo8VOMkliy/lMWTVtWPQu8uC2Hr310ub5q+SfF6RFJ5
	 kNOBWpW2cA3pz2BpRiv+6c4d5gy+TgKozVXlVgGJ5p8zZ5bJJfQBfpu+N8HvTt+eOow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h8UlxYqa;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DED606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=h8UlxYqa
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C038C3F332
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:03:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797221030;
	bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=h8UlxYqaGVDmtwAICoZW3IKPr51zq8BoDSN/qdTHxTP+aaJfJRoF8wf8vmJ5V6e5/
	 8sfwOrhfVurMXWyjavxi5WWGsmkOH/VnuyptdyWdC8xORn31gwmj9twfml+HhmVjuX
	 BYRYACtaN8NCUIst/IWzbz9mOYIUDlVyz+IEw6TPLLRHeMgV5KsFma2P60Yyc+Ci+X
	 Z6UubwHgpIOTsTpZsER4+0d+dKxiLIIoGZlHsNkT1TAMRz9xBm9RCFbYfRAIr4Bzwn
	 TwtU/hc6zX/qCLjsDN82yet4aR+/s9B4dRJtNTf/m3tyjP6BiCXzP3tVpIGNKrNOjS
	 CSxn/BVUZh7iPmOKB6vswh88Zed3POHb8o84fpc9LdoV+rQhs2O1Y8PC7Ys7T7qBqo
	 hJFL/0F4glnymVSFT8LXqFebqiotxkBZrGapBQyHKMnzkc+A4ICdWbF7sCvscd0U7I
	 DC2PFs/r6qpUqWL0yUYUYB+AqjzU7Mc8P59clgO+WBVekKt029fd+S2HOhF7L4qHqW
	 VwfGVclJCYCskDYjtUp8d0YTwl3aDwTiiKFnOwFvttZcxnCSCgewhLEMFit5P5cs91
	 LLA/bnL725ngZeL896IHek0SPLsS1SQUTN5hP1mZVfrchMLvcGM/cFqxdWwbiQYjyt
	 CLEqMP3wotIDRxYGdbLVRYTQ=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1623851b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:03:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221029; x=1797825829;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyoxbLaucSpc6QQ17ynyRkcYbHwRl4dzT0KWyXViGWA=;
        b=ocAgKnqqhnwSpMOJHDdd/VVzKkq2Tzc1WsI11lj4kUDDJLuCenwE3DU/nr/gQNtunb
         GprZ84f3JyIjI+ILTM2GzjFeOjT5NpBoJz3lKiMvYMSgXQn4LWFvpVx2wQQ3dzvmCffU
         NOiZp2xh9uAXnO971gI5MXcnEovaf/eD4+8P2tu0pn49NLAfsHox/K9DgpYLD+4sR8EE
         RI/UaFOPEBhUTqpwGZhh3/eRs8t98kquXf//Iphee86tndmEUXSKpnEzO1jk7C1W4VfT
         rWF+sKWfInnS6uGTqxK+L9i2J8wk3iejL71QGPzw2kYqfw9jvJaVziS0v1jhFHKaK/F8
         Mjlw==
X-Gm-Message-State: AB4q+uF5FaybitdA9siOjqZlevq70K0FqRTQOdcpg5XSHak6/HaTcUdj
	7T3whhoPBO1WY+hUBLaDBrltdYLSVjrAlasZzxWVknEZtNA46VS2uwmGUIs9Bh51rOrI6IeRQD4
	kRPitUwGSnW0q8TweuKSP4mb19oOtJinIS5xZT0+QsajXip9Jf7TYhZDA72BFo/VvBN0AnHd4Kx
	j8EdEPmA==
X-Gm-Gg: AZFdTZdElSbivUMvjn3VacO/SyRwAIpE6LaD3Nof+P9XO7DZ3d2XAH3vwUWUUUD5++R
	syfTX4uy/eolGyiyksM3eIToCZhJ4bou1blo2hbdw5u47jQJtQ264AVYMnND/nR+ss/cbQ+uHK4
	gIEKMpVjCf7cdftu9lCuEghjYXWcBDrY3+XULsjWS0sSA6M+54A52GVCSufnxkHDh4JhVHK6T9f
	GMzuvQegZhCPs723n+fbOuf4t1l94mWoS0qY5Lmyy0cDVg1bSQHw2XKRFEYQpIYz9h/1J6Z9BBc
	GKKW2vyETDke3t1k8RHkCoR4EvnSeSUS9QtaQHAVGu9SiCgGPYPkCnHwg8Kaex8jD0YoyrmHmYc
	FFBNkfuLfN8i58sC0FrAW5eAbF3BtReg4Q2HvBzFWzHVO/oCfB12sm3zs0346SmHfINgZHpeqfu
	IPbypDQr7wZBScB92WdiN/SNNFgd2ob+fWgMnnYsbYDeOEwNxa9ZA=
X-Received: by 2002:a05:6a00:3319:b0:8e1:66e5:ae3a with SMTP id d2e1a72fcca58-8e93efe295dmr3244106b3a.46.1797221029138;
        Sun, 13 Dec 2026 20:03:49 -0800 (PST)
X-Received: by 2002:a05:6a00:3319:b0:8e1:66e5:ae3a with SMTP id d2e1a72fcca58-8e93efe295dmr3244101b3a.46.1797221028790;
        Sun, 13 Dec 2026 20:03:48 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm2228840b3a.34.2026.12.13.20.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:03:48 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v2 1/2] ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
Date: Mon, 14 Dec 2026 12:03:39 +0800
Message-ID: <20261214040340.3048851-2-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214040340.3048851-1-chris.chiu@canonical.com>
References: <20261214040340.3048851-1-chris.chiu@canonical.com>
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

The gpiochip callbacks take gc_lock and then resume the device. The
resume path waits for the codec initialization, which can in turn run
GPIO operations under gc_lock, so the two can deadlock until the resume
times out. Resume the device before taking gc_lock.

The callbacks also drop a runtime PM reference when
pm_runtime_resume_and_get() failed, although it already releases the
reference on failure, which underflows the usage count. Only put the
reference when the get succeeded.

Finally, gc_lock is destroyed in the SoundWire remove callback, but the
devm managed gpiochip is only removed afterwards and its consumers can
still use the lock. Initialize the lock with devm_mutex_init() so that
it is destroyed after the gpiochip is gone, and drop the
mutex_destroy() call.

Fixes: e845b86c58e8 ("ASoC: rt712: add GPIOs for LED control")
Signed-off-by: Chris Chiu <chris.chiu@canonical.com>
---
v2:
 - New patch, split out of the LED patch. It fixes problems in the
   existing GPIO callbacks that the LED code would otherwise trigger
 - Init gc_lock with devm_mutex_init() instead of leaving it undestroyed

 sound/soc/codecs/rt712-sdca-sdw.c |  1 -
 sound/soc/codecs/rt712-sdca.c     | 79 ++++++++++++++++++++-----------
 2 files changed, 51 insertions(+), 29 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-sdw.c b/sound/soc/codecs/rt712-sdca-sdw.c
index c0385644cd22..9b445e50e9eb 100644
--- a/sound/soc/codecs/rt712-sdca-sdw.c
+++ b/sound/soc/codecs/rt712-sdca-sdw.c
@@ -393,7 +393,6 @@ static void rt712_sdca_sdw_remove(struct sdw_slave *slave)
 
 	mutex_destroy(&rt712->calibrate_mutex);
 	mutex_destroy(&rt712->disable_irq_lock);
-	mutex_destroy(&rt712->gc_lock);
 }
 
 static const struct sdw_device_id rt712_sdca_id[] = {
diff --git a/sound/soc/codecs/rt712-sdca.c b/sound/soc/codecs/rt712-sdca.c
index d15b1563b9ca..07da63eeeb6c 100644
--- a/sound/soc/codecs/rt712-sdca.c
+++ b/sound/soc/codecs/rt712-sdca.c
@@ -118,14 +118,19 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d\n", __func__, gpio_pin);
 
+	/*
+	 * Resume outside of gc_lock: the resume path may wait for codec
+	 * initialization, which can run GPIO operations under gc_lock.
+	 */
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	/*
 	 * Only support GPIO3 and GPIO4 for now
@@ -137,24 +142,28 @@ static int rt712_sdca_gpio_request(struct gpio_chip *chip, unsigned int offset)
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_LEGACY_CONFIG_CTL0, 0x000c, 0x0004);
 		if (ret < 0)
-			goto io_error;
+			goto unlock;
 		break;
 	default:
 		ret = -EINVAL;
-		goto io_error;
+		goto unlock;
 	}
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_EN_CTL, (1 << gpio_pin), (1 << gpio_pin));
 	if (ret < 0)
-		goto io_error;
+		goto unlock;
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 		RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 
-io_error:
+unlock:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -164,22 +173,26 @@ static int rt712_sdca_gpio_set(struct gpio_chip *chip, unsigned int offset,
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
 
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 
-io_error:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -189,14 +202,15 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 	struct rt712_sdca_priv *rt712 = gpiochip_get_data(chip);
 	struct device *dev = &rt712->slave->dev;
 	unsigned int gpio_pin = offset + 3;
-	int ret;
+	int ret, pm;
 
 	dev_dbg(&rt712->slave->dev, "%s: gpio_pin=%d, value=%d\n", __func__, gpio_pin, value);
 
+	pm = pm_runtime_resume_and_get(dev);
+	if (pm < 0 && pm != -EACCES)
+		return pm;
+
 	mutex_lock(&rt712->gc_lock);
-	ret = pm_runtime_resume_and_get(dev);
-	if (ret < 0 && ret != -EACCES)
-		goto io_error;
 
 	switch (gpio_pin) {
 	case 3:
@@ -204,19 +218,23 @@ static int rt712_sdca_gpio_direction_out(struct gpio_chip *chip,
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_DIRECTION_CTL, (1 << gpio_pin), (1 << gpio_pin));
 		if (ret < 0)
-			goto io_error;
+			goto unlock;
 		ret = rt712_sdca_index_update_bits(rt712, RT712_VENDOR_HDA_CTL,
 			RT712_HDA_GPIO_SET_CTL, (1 << gpio_pin), (!!value << gpio_pin));
 		break;
 	default:
 		ret = -EINVAL;
-		goto io_error;
+		goto unlock;
 	}
 
-io_error:
+unlock:
 	mutex_unlock(&rt712->gc_lock);
-	pm_runtime_mark_last_busy(dev);
-	pm_runtime_put_autosuspend(dev);
+
+	if (!pm) {
+		pm_runtime_mark_last_busy(dev);
+		pm_runtime_put_autosuspend(dev);
+	}
+
 	return ret;
 }
 
@@ -231,11 +249,14 @@ static const struct gpio_chip rt712_sdca_template_chip = {
 	.base = -1,
 };
 
-static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
+static int rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 {
 	int ret;
 
-	mutex_init(&rt712->gc_lock);
+	ret = devm_mutex_init(&rt712->slave->dev, &rt712->gc_lock);
+	if (ret)
+		return ret;
+
 	rt712->gpio_chip = rt712_sdca_template_chip;
 	rt712->gpio_chip.parent = &rt712->slave->dev;
 	rt712->gpio_chip.fwnode = dev_fwnode(&rt712->slave->dev);
@@ -243,6 +264,8 @@ static void rt712_sdca_gpio_init(struct rt712_sdca_priv *rt712)
 	ret = devm_gpiochip_add_data(&rt712->slave->dev, &rt712->gpio_chip, rt712);
 	if (ret != 0)
 		dev_err(&rt712->slave->dev, "Failed to add GPIOs: %d\n", ret);
+
+	return ret;
 }
 
 static int rt712_sdca_calibration(struct rt712_sdca_priv *rt712)
-- 
2.43.0

