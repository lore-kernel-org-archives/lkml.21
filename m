Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911115;
	b=i9ExQHv5/V6rBCCwveCtxOMsXfgAy/X4G0DtqxkaA+S80rw9Mf8nEcWMugVYXv9QndyZ
	 BSdtEPfCInVwcg5xSLnWPklF3kTSboJoZihbHuZAzLF/MrN4ZyRqnxzTm4iN+p3BSkGz5
	 R6DPIc+dIqp6ld2Sm+eTf+DiJeBATDCzGUbc5rAx4Gg0H+c8VBqet8a4Ux1JgBCsRup/w
	 qCt5MHkkcBeBFCRQEsaMLJzblS6QWVghha1M0vXEri1NbR5gelZ8qu4fYfzBIHcm2K7D2
	 5JBg6hsNl5GTMwywGJAId8iO7MU0IC8ja9aJp61eK+xSIroNGWsk9TvQVPkQAR+Tj8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zRJZpl8i2RkAx93LpJOycrAxrJWcSsL0Cn/G7ATRlkk=;
	b=0HJfW/GLJ/1g7Xl0L2PEZivwzbzJ8NiXhjR6BNj7yDoNM4FGbiET8JlAbhpJV5kBVJhr
	 iQWlmYHAXczU3WtSYehfo8MfEjhhOQhv1hXozDFoNkQkt3zlFXCjTyIos4viZNQiTCGKg
	 uHtmvTtti0NW5oDGONgTYAaZTcGAgk+CZlLaKtJJVoSrVUur0CnHLAS5TWtjWk58ywQnD
	 gtPdXFh0HfcCh0+MbPSLoMtSHB/SgSLRR4qWVTUsqE8rDQkDEL/b4SnxH64QstxM2Q3wy
	 nvIu3SiTnxtaMCRijwTK7hb2XUv+WCTFY66ujM+afIYv0y41PcCiil4G+qmq75u3t/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruyJJoAI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81098606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81098606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruyJJoAI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso15284065e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911112; x=1797515912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRJZpl8i2RkAx93LpJOycrAxrJWcSsL0Cn/G7ATRlkk=;
        b=ruyJJoAI7IdmYLBZUvs32mE9qSZZo4St4zGNxT8CVaS8bbxJc4tURi2aTYucXbfHDw
         qQvA3Jbpr19xiEnt1bMCatS+TIE3Yu6mEYxPO4/uLSgcl5RhYirdXl4sTtPnZxuf3qJI
         b1SxyMOZ38PUIgSGfQIzOmuFHA8coILJ38n0GRPgeIRiHUNleAk4+uQYd2XpEFLlCKqL
         SOUfmfUpZETwfzm1Pt1Rf4kx6A/NZgsDAWbTG8r/CxyFiB1L1k5b0f/I3JLdDCM7jA9+
         QSk4xKQSajsb4dSwEJCP0wDK6Mp7WUW013Mns+W21gKrY7cOHgq1BzHp7VTbyB2NbcSF
         MW5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911112; x=1797515912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRJZpl8i2RkAx93LpJOycrAxrJWcSsL0Cn/G7ATRlkk=;
        b=hGHRN0Mut+el6KD3f3vbnYRntPI0OossvLFjAUicLoQvp6fITwfyTKLI7QeXd7Rd2d
         /KGvDjaQWhC8R0oqsMhGFy5xFrBQ+QJBmzGlipAWDpU0Jhl/g1xvjaMP3SytvGHa/URv
         NaOFn2wudUN2DQzrhxNIIe7Q2cmtzcHhgLOQXcmwTbvpH5UT4dttCm6lAAHyT89NWU6R
         GWv3wbnS64kROxa5ny+MVRXhD6IU1SQXbjYwkV5uFOhM5XBfAgqGKFtkxwswM1dSV3Xg
         JIEfVPk+ZTs0qNqFsmnJ2plp+1Nwbqw7YC44r6kuu3uJOgJsVB4xZRSxzaruQhVaPgPn
         ozHA==
X-Forwarded-Encrypted: i=1; AL+hErHN7eOCJO2xgx+tlNH3SEks5iXBbzp3F5I9UOniDm46pFiz1nwRg9rjubw7dfCXMihWLUkbG+5pU+hNivI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5nEMXjnLCqru/GQcqNzSduzDl0KNwOYj2ReugUNyjXWKLN60U
	PIvEIeyMm/hbW1g7YeKVXUQslgUFaka35EKtjn8HKwJ5C6i2B/xSyWkL
X-Gm-Gg: AZFdTZc/dmd68fBroKCCgG6UCTDkDeLqcpf+F5FajnJegztK6j8Mj0zZg3kwmPJFs4A
	t4KxVGGxMwY/XcsZF+QO7ojwxX23IMQ1hH3VzLFmtSh/Gj2hgSQJidRLoowIjWj31UTgD/JKAl5
	YYTP0tv8ewayS+FJN8ybPTSQ9FevcUoSHlSYFSVXRp8Q6KmSjDQoVPkwJ1uEHJXDr1PaGwtULjt
	vM2XJbBeuYsyrIo6t7R6ksRngbV1pApkmorB48qg3JwYqxDhIXWKezq5NTTpASvHMxlpz9CJI4F
	COdN/PhRcY7YYKOXkPMbD3MdMM2b4xf4qJLLc0nabfAHl3DI2JhTngYX1c9wMPsi9KgEkAIAbCM
	BIAcLtWT7sAKxypsW9B/NMiDsez1O8br+M8Oul2taTCnkCYig61pHDmOIs2BNv9BDCqG5B+N8Fn
	zhBT0Z5RGzkZG9MMARDAQY43enSP9Fph/CXMZaM2jp6b4YDXrofrxOR7TYew20EBidrOn94oWTP
	ybmdXuEeuQmoMoGeXN9pvncqCzdwr5/OocleWOO+GT1LlRWWLYBOepNG7SXTy7p9VAuPQnxT4uP
	2UYewKm3MQq0nJg+kMVOwf5DPDm7I9+Cabu1LbZ/jZGUnCOiz+tqlk0+Ew==
X-Received: by 2002:a05:600c:620c:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bc0ed5350bmr105680315e9.29.1796911111899;
        Thu, 10 Dec 2026 05:58:31 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:31 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 2/2] ASoC: wm8962: add GPIO interrupt controller support
Date: Thu, 10 Dec 2026 15:56:27 +0200
Message-ID: <20261210135627.1031-3-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

The WM8962 codec provides two GPIO pins: GPIO5/GPIO6 which can act as
interrupt sources. Therefore, in the context of Linux, GPIO consumer
devices (e.g. in this case, the sound card), could make use of these two
pins to handle certain events (e.g. HP detection).

Add support for this by modelling the WM8962 codec as a GPIO interrupt
controller.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
v1 -> v2:

* introduced CONFIG_SND_SOC_WM8962_IRQ - this needs to depend on GPIOLIB
to satisfy GPIOLIB_IRQCHIP's dependency. Otherwise, if CONFIG_GPIOLIB=n
and CONFIG_SND_SOC_WM8962_IRQ=y we'll get some Kconfig-related errors
during compilation.

* implemented mask()/unmask()/bus_lock()/bus_sync_unlock() callbacks,
which offer more control over the IRQ feature compared to the previous
approach.

* new IRQ feature should now only be compiled only if
CONFIG_SND_SOC_WM8962_IRQ is enabled. Since the codec Kconfig has no
dependency on GPIOLIB_IRQCHIP, we need to make sure that the code will
still compile if GPIOLIB_IRQCHIP=n.

* fixed wm8962_init_valid_mask()-related issue found by sashiko. Instead
of filling struct gpio_irq_chip's init_valid_mask(), the previous code
was filling struct gpio_chip's init_valid_mask(). Also renamed the
function to make it more obvious that this only applies to IRQs.
---
 sound/soc/codecs/Kconfig  |   7 ++
 sound/soc/codecs/wm8962.c | 163 ++++++++++++++++++++++++++++++++++----
 2 files changed, 154 insertions(+), 16 deletions(-)

diff --git a/sound/soc/codecs/Kconfig b/sound/soc/codecs/Kconfig
index 169427d43898..e85c2897d007 100644
--- a/sound/soc/codecs/Kconfig
+++ b/sound/soc/codecs/Kconfig
@@ -2779,6 +2779,13 @@ config SND_SOC_WM8962
 	tristate "Wolfson Microelectronics WM8962 CODEC"
 	depends on I2C && INPUT
 
+config SND_SOC_WM8962_IRQ
+	bool "GPIO interrupt support for WM8962"
+	depends on SND_SOC_WM8962 && GPIOLIB
+	select GPIOLIB_IRQCHIP
+	help
+	  Say yes to enable GPIO interrupt support for the WM8962 codec.
+
 config SND_SOC_WM8971
 	tristate
 	depends on I2C
diff --git a/sound/soc/codecs/wm8962.c b/sound/soc/codecs/wm8962.c
index 8023ac36c83b..5ea5b8d28577 100644
--- a/sound/soc/codecs/wm8962.c
+++ b/sound/soc/codecs/wm8962.c
@@ -84,6 +84,9 @@ struct wm8962_priv {
 	struct gpio_chip gpio_chip;
 #endif
 
+	struct mutex irq_lock;
+	DECLARE_BITMAP(irq_mask, WM8962_MAX_GPIO);
+
 	int irq;
 	bool master_flag;
 	int tdm_width;
@@ -3141,12 +3144,32 @@ static void wm8962_mic_work(struct work_struct *work)
 			    WM8962_MICD_IRQ_POL, irq_pol);
 }
 
+static int wm8962_irq_status_masked(struct wm8962_priv *wm8962,
+				    unsigned int status_reg,
+				    unsigned int mask_reg,
+				    unsigned int *status)
+{
+	int ret;
+	unsigned int mask;
+
+	ret = regmap_read(wm8962->regmap, mask_reg, &mask);
+	if (ret != 0)
+		return ret;
+
+	ret = regmap_read(wm8962->regmap, status_reg, status);
+	if (ret != 0)
+		return ret;
+
+	*status &= ~mask;
+
+	return 0;
+}
+
 static irqreturn_t wm8962_irq(int irq, void *data)
 {
 	struct device *dev = data;
 	struct wm8962_priv *wm8962 = dev_get_drvdata(dev);
-	unsigned int mask;
-	unsigned int active;
+	unsigned int active_1, active_2;
 	int reg, ret;
 
 	ret = pm_runtime_resume_and_get(dev);
@@ -3155,43 +3178,51 @@ static irqreturn_t wm8962_irq(int irq, void *data)
 		return IRQ_NONE;
 	}
 
-	ret = regmap_read(wm8962->regmap, WM8962_INTERRUPT_STATUS_2_MASK,
-			  &mask);
+	ret = wm8962_irq_status_masked(wm8962,
+				       WM8962_INTERRUPT_STATUS_1,
+				       WM8962_INTERRUPT_STATUS_1_MASK,
+				       &active_1);
 	if (ret != 0) {
 		pm_runtime_put(dev);
-		dev_err(dev, "Failed to read interrupt mask: %d\n",
+		dev_err(dev, "Failed to read interrupt 1: %d\n",
 			ret);
 		return IRQ_NONE;
 	}
 
-	ret = regmap_read(wm8962->regmap, WM8962_INTERRUPT_STATUS_2, &active);
+	ret = wm8962_irq_status_masked(wm8962,
+				       WM8962_INTERRUPT_STATUS_2,
+				       WM8962_INTERRUPT_STATUS_2_MASK,
+				       &active_2);
 	if (ret != 0) {
 		pm_runtime_put(dev);
-		dev_err(dev, "Failed to read interrupt: %d\n", ret);
+		dev_err(dev, "Failed to read interrupt 2: %d\n",
+			ret);
 		return IRQ_NONE;
 	}
 
-	active &= ~mask;
-
-	if (!active) {
+	if (!active_1 && !active_2) {
 		pm_runtime_put(dev);
 		return IRQ_NONE;
 	}
 
 	/* Acknowledge the interrupts */
-	ret = regmap_write(wm8962->regmap, WM8962_INTERRUPT_STATUS_2, active);
+	ret = regmap_write(wm8962->regmap, WM8962_INTERRUPT_STATUS_1, active_1);
 	if (ret != 0)
-		dev_warn(dev, "Failed to ack interrupt: %d\n", ret);
+		dev_warn(dev, "Failed to ack interrupt 1: %d\n", ret);
 
-	if (active & WM8962_FLL_LOCK_EINT) {
+	ret = regmap_write(wm8962->regmap, WM8962_INTERRUPT_STATUS_2, active_2);
+	if (ret != 0)
+		dev_warn(dev, "Failed to ack interrupt 2: %d\n", ret);
+
+	if (active_2 & WM8962_FLL_LOCK_EINT) {
 		dev_dbg(dev, "FLL locked\n");
 		complete(&wm8962->fll_lock);
 	}
 
-	if (active & WM8962_FIFOS_ERR_EINT)
+	if (active_2 & WM8962_FIFOS_ERR_EINT)
 		dev_err(dev, "FIFO error\n");
 
-	if (active & WM8962_TEMP_SHUT_EINT) {
+	if (active_2 & WM8962_TEMP_SHUT_EINT) {
 		dev_crit(dev, "Thermal shutdown\n");
 
 		ret = regmap_read(wm8962->regmap,
@@ -3212,7 +3243,7 @@ static irqreturn_t wm8962_irq(int irq, void *data)
 			dev_crit(dev, "Speaker thermal warning\n");
 	}
 
-	if (active & (WM8962_MICSCD_EINT | WM8962_MICD_EINT)) {
+	if (active_2 & (WM8962_MICSCD_EINT | WM8962_MICD_EINT)) {
 		dev_dbg(dev, "Microphone event detected\n");
 
 #ifndef CONFIG_SND_SOC_WM8962_MODULE
@@ -3226,6 +3257,27 @@ static irqreturn_t wm8962_irq(int irq, void *data)
 				   msecs_to_jiffies(250));
 	}
 
+#ifdef CONFIG_SND_SOC_WM8962_IRQ
+	int nirq;
+	struct gpio_chip *gc = &wm8962->gpio_chip;
+
+	if (active_1 & WM8962_GP5_EINT) {
+		nirq = irq_find_mapping(gc->irq.domain, 4);
+		if (likely(nirq > 0))
+			handle_nested_irq(nirq);
+		else
+			dev_warn(dev, "Unmapped GP5 interrupt\n");
+	}
+
+	if (active_1 & WM8962_GP6_EINT) {
+		nirq = irq_find_mapping(gc->irq.domain, 5);
+		if (likely(nirq > 0))
+			handle_nested_irq(nirq);
+		else
+			dev_warn(dev, "Unmapped GP6 interrupt\n");
+	}
+#endif /* CONFIG_SND_SOC_WM8962_IRQ */
+
 	pm_runtime_put(dev);
 
 	return IRQ_HANDLED;
@@ -3584,6 +3636,73 @@ static const struct gpio_chip wm8962_template_chip = {
 	.can_sleep		= 1,
 };
 
+#ifdef CONFIG_SND_SOC_WM8962_IRQ
+
+static void wm8962_irq_mask(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct wm8962_priv *wm8962 = gpiochip_get_data(gc);
+	irq_hw_number_t hwirq = irqd_to_hwirq(d);
+
+	set_bit(hwirq, wm8962->irq_mask);
+	gpiochip_disable_irq(gc, hwirq);
+}
+
+static void wm8962_irq_unmask(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct wm8962_priv *wm8962 = gpiochip_get_data(gc);
+	irq_hw_number_t hwirq = irqd_to_hwirq(d);
+
+	gpiochip_enable_irq(gc, hwirq);
+	clear_bit(hwirq, wm8962->irq_mask);
+}
+
+static void wm8962_irq_bus_lock(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct wm8962_priv *wm8962 = gpiochip_get_data(gc);
+
+	mutex_lock(&wm8962->irq_lock);
+}
+
+static void wm8962_irq_bus_sync_unlock(struct irq_data *d)
+{
+	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
+	struct wm8962_priv *wm8962 = gpiochip_get_data(gc);
+	u32 val;
+
+	bitmap_to_arr32(&val, wm8962->irq_mask, WM8962_MAX_GPIO);
+
+	regmap_update_bits(wm8962->regmap,
+			   WM8962_INTERRUPT_STATUS_1_MASK,
+			   WM8962_IM_GP5_EINT | WM8962_IM_GP6_EINT,
+			   val);
+
+	mutex_unlock(&wm8962->irq_lock);
+}
+
+static void wm8962_irq_init_valid_mask(struct gpio_chip *chip,
+				       unsigned long *valid_mask,
+				       unsigned int ngpios)
+{
+	bitmap_zero(valid_mask, ngpios);
+
+	/* only GPIO5/GPIO6 can be used as interrupt sources! */
+	bitmap_set(valid_mask, 4, 2);
+}
+
+static const struct irq_chip wm8962_irq_chip = {
+	.irq_mask		= wm8962_irq_mask,
+	.irq_unmask		= wm8962_irq_unmask,
+	.irq_bus_lock		= wm8962_irq_bus_lock,
+	.irq_bus_sync_unlock	= wm8962_irq_bus_sync_unlock,
+	.flags			= IRQCHIP_IMMUTABLE,
+	GPIOCHIP_IRQ_RESOURCE_HELPERS,
+};
+
+#endif /* CONFIG_SND_SOC_WM8962_IRQ */
+
 static void wm8962_init_gpio(struct snd_soc_component *component)
 {
 	struct wm8962_priv *wm8962 = snd_soc_component_get_drvdata(component);
@@ -3599,6 +3718,15 @@ static void wm8962_init_gpio(struct snd_soc_component *component)
 	else
 		wm8962->gpio_chip.base = -1;
 
+#ifdef CONFIG_SND_SOC_WM8962_IRQ
+	struct gpio_irq_chip *girq = &wm8962->gpio_chip.irq;
+
+	girq->threaded = true;
+	girq->init_valid_mask = wm8962_irq_init_valid_mask;
+
+	gpio_irq_chip_set_chip(girq, &wm8962_irq_chip);
+#endif /* CONFIG_SND_SOC_WM8962_IRQ */
+
 	ret = gpiochip_add_data(&wm8962->gpio_chip, wm8962);
 	if (ret != 0)
 		dev_err(component->dev, "Failed to add GPIOs: %d\n", ret);
@@ -3750,6 +3878,9 @@ static int wm8962_i2c_probe(struct i2c_client *i2c)
 		return -ENOMEM;
 
 	mutex_init(&wm8962->dsp2_ena_lock);
+	mutex_init(&wm8962->irq_lock);
+
+	bitmap_fill(wm8962->irq_mask, WM8962_MAX_GPIO);
 
 	i2c_set_clientdata(i2c, wm8962);
 
-- 
2.53.0

