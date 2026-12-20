Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761688;
	b=wvxTKhlq/8ebYKwf/OQziVJTmDGeqVrYv5mwb4QUz3MQyL4NGjLeDdK2330OOGh7sSsf
	 Thjh36Xz5Xopk/ecdgyj+nNFKF026nRTqnXbJMdwfjqoTVj1CH0azfWGJ3ODzDQxMvPt/
	 2jGhOPVcrIoAZQIiPxBVJ/eJAQ3AcXjYZCZbcg7Xh1pFZ/GcAfTcg6Gk3tz/8PFLCjzD4
	 WwowAQ2vbQRcSafPK30mCb3PM8WODz1vYaTr39qlL2ZdjKO7Dy6w32gg8pK5BUEGRO6zy
	 SgVSI0SoziaxmfF7kuCQk6mmqFYd9mVClMfu+3aa+x05JoDxZfHUs/EPuy1gO3pv1og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
	b=zlGL/DMcU88CEJhQrMMeEurRgTaO2BLJFd/1KqsAt9NJO8N1KkEmo9UsLJO1+8GCzHgG
	 H6yrEPlNyCJ/YRhnlzxoTlv4UxBGouciaas9pRXQ+nNfx2BZV2myhOqp3w6Byz9wc8r4P
	 fNMGdroBSlf0cfdBfgXiQpK3FvHCMz2Amp7wu7dLtNytyTCYKxTtWigFz+r72MzNOlKHZ
	 DrKKaXdGlPjOSutM4rAjug39/7m8NRTxS7LVNsd56PAkbyPxGmpVSbiL7uQ4k2jwC4NBc
	 5vJCKyeBkG4fYS4JY2bqQu5q96gHN/nm0ygf96kNdMhkuexk0viZu/cB/oKwzTVU+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GOT1/2jR";
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9078606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9078606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOT1/2jR
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so10983985ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761687; x=1798366487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
        b=GOT1/2jRq8Ld3o1Kb+bPHI+xsDLWmlX3wYqZKpKv3BN5baDaE/ivO7a3HXNqbyMYKG
         Fxu4AE07VreDd++AmK5tR03ehmc0D0ayNzIWf/p8JokXLbtWzipu4LHVneT0GIpAlyMd
         R0vneLpjF6LbIIolfcV9kszmPv8zRg68+UZX76Vnucq/JseFQpFIZsLENft5JvPt31gU
         Z/XYSnnt3Tf0ZWmLkPc65ME+/cJSMsGW/l4ggFy/JfQW2k8LilZGoASrTji6gPeF+86w
         /hHUpDGcA3hGEka7qEGjuMQ1xDRJt76KWuwED+vY/RKTyKfu1mUC8EbfL8dOtui+SEzR
         Vg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761687; x=1798366487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CoPE3XMNCvt5vEnsR0yN3XhuuG7L8QPELKe9JPbG9d8=;
        b=Q/cW7Kl3rfJa+pysA5kF85RWtliBN0a7uFkMMk5jTQG5yasbBdCPFWtQb3A85lWTWz
         TgX+6JB6WtPMcR2BiI/PWIIxcEbn7qLWw8hw0X9+fXa8lI7WFt9g24QB1+M11D4M6ZVT
         UzX7lcV6OR9nxr+ZXOa0wL+jSJ07kANU8iKp3ZToY+70uNy02/GbwENq3DJN7d8Wlu34
         ChNLJ+ElMC19VYdXzKK+qMd1laJcosOQWcN1Vd32ZX1O2tIbhRcyvNlVO5VFA1IziUYf
         076PPUCUqsQzj2E93ZiumkNO3jD5exrzR7J2neG1RzzBuyXM+ehlYuNBeXCkwevRKg8q
         Me7g==
X-Forwarded-Encrypted: i=1; AL+hErGwVo9TXP8WQG2EoDNpkeNb19zhv46g3s+qsLXMyCfhdgLsXOjNSE+B41VDR4TcQu1dHNSEzYTbbIE6isY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd6jZ9irgoHtKImhzYzFMi41tjNUGGxOFXcxEQQV2o21aO1nyz
	hNE4Bi3NHbmBbaY7wPiH1N2VmQL01ywgvUTTXEU7kschuAg0G6xfuQFw
X-Gm-Gg: AZFdTZdnCaIsT3uwDdTjIk5AMrHsw9u4+nKP89pUKPdSV4DkR2EUA0cNzbo7RlQ/yYR
	41qfBmQRGSog6SkLWnxKuOFCZldzgp9joMcpuNNGyNhzOvnbU8g3XWvP3JfZanDz019h1EXOvXd
	CoD66Pc8GB7Ok2hW2H6oJkrspvr7H1mksgj8bq1SUCCqR3Ochd3Kl41ToK9/nHOTZSBe/fsXe89
	6R42dTnV2QaV+WZcp/F73OOvIvL2c1/fBMI2S2uSdf5qUmLMhMnoNBhK8C04i0AHLGXOhrlCSXk
	eToc0ykkA26eN2mCtyTkGQDyyb8ChZgVRGjlhMAQWfH/tdpYCKgIN+MLVCU/HtQvb8Tkq2KUQOB
	L1TKWiBXidmKSRrlRLFB7UIFHmqi2TsjNBx/56ytp2jIC1sOep6OULPaB+LudQrSPKZhsn1+TQx
	lesvrFyFAuYyg9DYwCc3qyNm6bRjEI1YUWIcP3O6/0oqR6Rs6WG7yekFoWuJ9dzQ4bZ8eOCwn1D
	4TAXNh/nv9UNXoJTinvi+tKe6eCuXlqq2ee5tbgi+yJ+Y7cQ5RavF10CGpH3qGDPagJVqTWmV80
	mxAXtK4Pz81l/RmNBZuNYP0EP5MHv8QC
X-Received: by 2002:a17:902:f60d:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f58ca7d4famr32260165ad.0.1797761686934;
        Sun, 20 Dec 2026 02:14:46 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:46 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/9] gpio: use explicit bank ID in multi-bank controllers
Date: Sun, 20 Dec 2026 18:14:04 +0800
Message-ID: <20261220101410.70485-4-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

Set the explicit bank ID via gpiochip_set_bank_id() in multi-bank GPIO
controllers that register multiple gpio_chips under a single firmware
node: gpio-spacemit-k1, gpio-lpc32xx, gpio-mt7621, and gpio-brcmstb.

Use has_bank_id and bank_id directly in of_gpio_threecell_xlate(),
of_gpiochip_add_pin_range(), of_gpiochip_add(), and
gpiochip_irq_select() (also ensuring gpiochip_irq_select() verifies
d->fwnode and d->bus_token before matching the bank index). Remove the
now-unused of_node_instance_match callback and
of_gpiochip_instance_match().

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpio-brcmstb.c     |  1 +
 drivers/gpio/gpio-lpc32xx.c     |  1 +
 drivers/gpio/gpio-mt7621.c      |  1 +
 drivers/gpio/gpio-spacemit-k1.c | 13 +------------
 drivers/gpio/gpiolib-of.c       | 20 ++++----------------
 drivers/gpio/gpiolib-of.h       |  6 ------
 drivers/gpio/gpiolib.c          |  8 +++++---
 include/linux/gpio/driver.h     | 10 ----------
 8 files changed, 13 insertions(+), 47 deletions(-)

diff --git a/drivers/gpio/gpio-brcmstb.c b/drivers/gpio/gpio-brcmstb.c
index ed4f97e6d3..042201d6fe 100644
--- a/drivers/gpio/gpio-brcmstb.c
+++ b/drivers/gpio/gpio-brcmstb.c
@@ -736,6 +736,7 @@ static int brcmstb_gpio_probe(struct platform_device *pdev)
 		}
 		gc->of_gpio_n_cells = 2;
 		gc->of_xlate = brcmstb_gpio_of_xlate;
+		gpiochip_set_bank_id(gc, bank->id);
 		/* not all ngpio lines are valid, will use bank width later */
 		gc->ngpio = MAX_GPIO_PER_BANK;
 		gc->offset = bank->id * MAX_GPIO_PER_BANK;
diff --git a/drivers/gpio/gpio-lpc32xx.c b/drivers/gpio/gpio-lpc32xx.c
index dfa18058ab..8c92c727b7 100644
--- a/drivers/gpio/gpio-lpc32xx.c
+++ b/drivers/gpio/gpio-lpc32xx.c
@@ -519,6 +519,7 @@ static int lpc32xx_gpio_probe(struct platform_device *pdev)
 
 	for (i = 0; i < ARRAY_SIZE(lpc32xx_gpiochip); i++) {
 		lpc32xx_gpiochip[i].chip.parent = &pdev->dev;
+		gpiochip_set_bank_id(&lpc32xx_gpiochip[i].chip, i);
 		if (pdev->dev.of_node) {
 			lpc32xx_gpiochip[i].chip.of_xlate = lpc32xx_of_xlate;
 			lpc32xx_gpiochip[i].chip.of_gpio_n_cells = 3;
diff --git a/drivers/gpio/gpio-mt7621.c b/drivers/gpio/gpio-mt7621.c
index 93baaded50..4674dec9b1 100644
--- a/drivers/gpio/gpio-mt7621.c
+++ b/drivers/gpio/gpio-mt7621.c
@@ -417,6 +417,7 @@ mt7621_gpio_bank_probe(struct device *dev, int bank)
 
 	rg->chip.gc.of_gpio_n_cells = 2;
 	rg->chip.gc.of_xlate = mt7621_gpio_xlate;
+	gpiochip_set_bank_id(&rg->chip.gc, bank);
 	rg->chip.gc.ngpio = MTK_BANK_WIDTH;
 	rg->chip.gc.label = devm_kasprintf(dev, GFP_KERNEL, "%s-bank%d",
 					dev_name(dev), bank);
diff --git a/drivers/gpio/gpio-spacemit-k1.c b/drivers/gpio/gpio-spacemit-k1.c
index 98f0177ff5..b68da2b8ca 100644
--- a/drivers/gpio/gpio-spacemit-k1.c
+++ b/drivers/gpio/gpio-spacemit-k1.c
@@ -179,17 +179,6 @@ static struct irq_chip spacemit_gpio_chip = {
 	GPIOCHIP_IRQ_RESOURCE_HELPERS,
 };
 
-static bool spacemit_of_node_instance_match(struct gpio_chip *gc, unsigned int i)
-{
-	struct spacemit_gpio_bank *gb = gpiochip_get_data(gc);
-	struct spacemit_gpio *sg = gb->sg;
-
-	if (i >= SPACEMIT_NR_BANKS)
-		return false;
-
-	return (gc == &sg->sgb[i].chip.gc);
-}
-
 static int spacemit_gpio_add_bank(struct spacemit_gpio *sg,
 				  void __iomem *regs,
 				  int index, int irq)
@@ -232,7 +221,7 @@ static int spacemit_gpio_add_bank(struct spacemit_gpio *sg,
 	gc->ngpio		= SPACEMIT_NR_GPIOS_PER_BANK;
 	gc->base		= -1;
 	gc->of_gpio_n_cells	= 3;
-	gc->of_node_instance_match = spacemit_of_node_instance_match;
+	gpiochip_set_bank_id(gc, index);
 
 	girq			= &gc->irq;
 	girq->threaded		= true;
diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index 8bc4562608..979397d2a4 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -920,11 +920,7 @@ static int of_gpio_threecell_xlate(struct gpio_chip *gc,
 	if (WARN_ON(gpiospec->args_count != 3))
 		return -EINVAL;
 
-	/*
-	 * Check chip instance number, the driver responds with true if
-	 * this is the chip we are looking for.
-	 */
-	if (!gc->of_node_instance_match(gc, gpiospec->args[0]))
+	if (!gc->has_bank_id || gc->bank_id != gpiospec->args[0])
 		return -EINVAL;
 
 	if (gpiospec->args[1] >= gc->ngpio)
@@ -990,9 +986,9 @@ static int of_gpiochip_add_pin_range(struct gpio_chip *chip)
 		 * With multiple GPIO chips per node, check that this chip is the
 		 * right instance.
 		 */
-		if (chip->of_node_instance_match &&
+		if (chip->has_bank_id &&
 		    chip->of_gpio_n_cells == 3 &&
-		    !chip->of_node_instance_match(chip, pinspec.args[0]))
+		    chip->bank_id != pinspec.args[0])
 			continue;
 
 		/* Ignore ranges outside of this GPIO chip */
@@ -1077,7 +1073,7 @@ int of_gpiochip_add(struct gpio_chip *chip)
 
 	if (!chip->of_xlate) {
 		if (chip->of_gpio_n_cells == 3) {
-			if (!chip->of_node_instance_match)
+			if (!chip->has_bank_id)
 				return -EINVAL;
 			chip->of_xlate = of_gpio_threecell_xlate;
 		} else {
@@ -1109,11 +1105,3 @@ void of_gpiochip_remove(struct gpio_chip *chip)
 
 	of_node_put(np);
 }
-
-bool of_gpiochip_instance_match(struct gpio_chip *gc, unsigned int index)
-{
-	if (gc->of_node_instance_match)
-		return gc->of_node_instance_match(gc, index);
-
-	return false;
-}
diff --git a/drivers/gpio/gpiolib-of.h b/drivers/gpio/gpiolib-of.h
index 9ca540d93f..461b91a53a 100644
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -23,7 +23,6 @@ struct gpio_desc *of_find_gpio(struct device_node *np,
 			       unsigned long *lookupflags);
 int of_gpiochip_add(struct gpio_chip *gc);
 void of_gpiochip_remove(struct gpio_chip *gc);
-bool of_gpiochip_instance_match(struct gpio_chip *gc, unsigned int index);
 int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
 int of_gpiochip_get_lflags(struct gpio_chip *chip,
 			   struct fwnode_reference_args *gpiospec,
@@ -38,11 +37,6 @@ static inline struct gpio_desc *of_find_gpio(struct device_node *np,
 }
 static inline int of_gpiochip_add(struct gpio_chip *gc) { return 0; }
 static inline void of_gpiochip_remove(struct gpio_chip *gc) { }
-static inline bool of_gpiochip_instance_match(struct gpio_chip *gc,
-					      unsigned int index)
-{
-	return false;
-}
 static inline int of_gpio_count(const struct fwnode_handle *fwnode,
 				const char *con_id)
 {
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8610bbae2c..f679e406d7 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -2102,11 +2102,13 @@ static int gpiochip_irq_select(struct irq_domain *d, struct irq_fwspec *fwspec,
 	struct gpio_chip *gc = d->host_data;
 	unsigned int index = fwspec->param[0];
 
+	if (!fwnode || d->fwnode != fwnode || d->bus_token != bus_token)
+		return 0;
+
 	if (fwspec->param_count == 3 && is_of_node(fwnode))
-		return of_gpiochip_instance_match(gc, index);
+		return gc->has_bank_id && gc->bank_id == index;
 
-	/* Fallback for twocells */
-	return (fwnode && (d->fwnode == fwnode) && (d->bus_token == bus_token));
+	return 1;
 }
 
 static const struct irq_domain_ops gpiochip_domain_ops = {
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 83b394144a..deeed209a4 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -511,16 +511,6 @@ struct gpio_chip {
 	 */
 	unsigned int of_gpio_n_cells;
 
-	/**
-	 * @of_node_instance_match:
-	 *
-	 * Determine if a chip is the right instance. Must be implemented by
-	 * any driver using more than one gpio_chip per device tree node.
-	 * Returns true if gc is the instance indicated by i (which is the
-	 * first cell in the phandles for GPIO lines and gpio-ranges).
-	 */
-	bool (*of_node_instance_match)(struct gpio_chip *gc, unsigned int i);
-
 	/**
 	 * @of_xlate:
 	 *
-- 
2.56.1

