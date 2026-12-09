Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826953;
	b=0y+Yo+9HoMUDIoM3Umf1+YpU92kib6Crk14zGJjCJP2Bppbp89JLyFy/spZtGf367J/L
	 UblUjPKn7AjYv9g5MMYJ6Y7fjsqM2nHXq1CkcnoKO6bBNfAPhoKu6fgwlaTumBweG+mPj
	 LNK8q1EBUmn6rk57rF0hHmPBZyQYRv+rcCEs3lCeWuZdTUI2tZhi9pwnMtSNN+PRsxstl
	 GCWvcRH7+WXHJu03gqQD35+tUQrBo9C0gO1fTVZlSHSRd8Vvchq6O8xztMyFKcy/+uwLu
	 LHKO6xPwAAFs0fHdgX9+Fw4jAWip+kRhBmQg+A6W6j0NLJJONAn+wNTuJ1JNS2277Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
	b=1gDPqyCyeOFaHhTdxE/z7OgUqk3sVFH6HtpUxjA9cLaYr6KOAvW9pFXr1izpthdbamuZ
	 r6CBJP9DctCs2kt+td6Uyq3hb27WC+V35Nbf/A8apn5lVnXBI21n3motdtDSOD3f4h4L6
	 Ix+pzEhoGstBdnhuYLsHFZYR/YafPpGFNFlzCQsEq/tpA/tt01Rdm7o9YV0bp4ijbv/QM
	 oexLoYHoVWeMXmDL7rlxUK1GUddGHuCav8hL/JNFhEvsOvQDkv2Jcd0dStrPARjA0F7iV
	 PfID0VS/a8leIVh73uRrJkQJZ1Cgm83f8Q1OvW/dsLy3sWNBcaXU2c+I3ot9xlkFyfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rXGxA4R;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFD3606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFD3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rXGxA4R
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1652010a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826951; x=1797431751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
        b=0rXGxA4RA0e8napj13jX6p0aig3qy1kbRfYrCRQO4PCa0cF7QfLdlQqc9NrfCbMMKA
         bD23A1kJ7q/H3s5af7+zN5KLkZEM+KP7DbRQsZSaBbhVgYyUfyCcWd+BUOh+C1P4h+x0
         oYzaj7Im2yGPH1qoNvS6vltlM3nyJFPCfSXjmpGm14vg/GLMLAe5ie45So6k70KtKbZ6
         HejbJy6h/xt7WJmXMdVy+He/plDOaWP9mLIOCPt8/P0CYlIZ5CwbXHEmtBZE/VzmT+Dc
         18C55sRk5YbllYCjW2b4vI744yYVhs2lbPBxDZQO3MSiSM7ZusDP8Vsod3mixmW0mvO3
         rG1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826951; x=1797431751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DnUyVaPekaIUxzIb0O0C06fnMnniCGDagunkPmK96Sg=;
        b=AMeRE9lqgRjvyi2/MyWUhbksBQAsG3D8yA2MAfjz2oxgJix3R97b/jHlqca5UxQTbs
         sNR5wPzu7Ho7QkFHYyNqV6JHZBb+FHFaBd2B6dfqqSayRlVmJ+NvKclWDL5exbK5sYTq
         FTwvwI39ZLeS5SDF7JhWK1wl8RvBD3delgDJ+T/08d0Dw1PciHL1ml8GktmgoG6jGTHW
         Dmml4hHQv+53WUdCzw3DtXNXsVJXeTV5kMR4K3/YEc7fj2Au9dl2zkpJB9vzboBrmbm8
         nZ5qFxivBsrHAMN6Xz34aVzTovOl+hl0IpsyJIjiPSYg5ED7sK6+rm3GEvXpTYYpU+R+
         bqzA==
X-Forwarded-Encrypted: i=1; AL+hErGthygT3F4QM4RWKKLkGrQMc6puLe1aBDdEA5gmTOpcOSrtRYPJO9ZGvt2nV+a+CGV2hDGVRaxbW8czNDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQLLDWuFPpgu9DYTTFx6Vcqb9xVq4W0830wRmNdK55rPwf6h5/
	39ZAJfBC2u1YE4c9SAoQ4mxCimAxB0xhLnuFi+5SvwbQG99AsAcNd2TN
X-Gm-Gg: AZFdTZfctmiddxH/HIQIB932bF1NllE0Ambd/+lifVzAsefnvJEI93e/TFUvFDdniB5
	QSA4y38y1VwfpWzaENzP7bhnF9hC8MGeDxFIVYNhDoTFC2edplFudNVVKZ1+TiG2lwjNyVmh0mz
	Ghs2lehQeHYUz8QL6UgM6jvCVBf4BAKR/SwgrRpbq41NlsUTSmA74yhn/xnkEIxJObOGCYJSkeQ
	qN0F9/UN5ZFBkbR6lrkSFDzplfrvxyoRe0FIt/Pc6jnYZVYOQfObMoApfejQqCFTSzJv3DqMIg6
	EP4asuwVrk6Kgwptg0YjPM27/HmrC10R28bxOfcmjem2VHgTjjcbhdItaI8CL24vzK4nJVdFUG7
	AhuCTxLfoAFBaYEHkT0nTTF0bvs1UTio5tuftmPBw9Im0nk/343x8IcGUXub957Wh4HDA5U/Hbi
	mMHtovYDziCA4+DC3FQlkw3BdXgjDp0tme5Ufpxk2j8xh04DQtFUKFeEm4IBhKoY9ztS3bMEj1T
	TkVog1HkHWYZyXVQmGe+B+PZ24i0UP/yrMb7cSnvmtasKC2Wga1opvid+0A4wCx4EjVGZ3dzhlo
	Nr7hsx02YqJka/gr3CUDEi9U15wRaIrO8r3VdarttVt1s6oUGSqJLXpc2Ah95fxD
X-Received: by 2002:a05:6402:4504:b0:6b7:28f:a3ac with SMTP id 4fb4d7f45d1cf-6be65de4746mr1673839a12.7.1796826951354;
        Wed, 09 Dec 2026 06:35:51 -0800 (PST)
Received: from lin-mg.qblox.lan ([185.177.137.147])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c10698sm84937866b.50.2026.12.09.06.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:50 -0800 (PST)
From: Maria Garcia <mariagarcia7293@gmail.com>
To: linux-gpio@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Guy Morand <guy.morand@bytesatwork.ch>,
	=?UTF-8?q?Theo=20L=C3=A9brun?= <theo.lebrun@bootlin.com>,
	Maria Garcia <mariagarcia7293@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] gpio: pca953x: Fix TCA6418 bulk transfers and input caching
Date: Wed,  9 Dec 2026 15:33:20 +0100
Message-ID: <20261209143321.95348-2-mariagarcia7293@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209143321.95348-1-mariagarcia7293@gmail.com>
References: <20261123113234.197852-1-mariagarcia7293@gmail.com>
 <20261209143321.95348-1-mariagarcia7293@gmail.com>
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

The TCA6418E does not support PCA-style 0x80 auto-increment on the
command byte, uses MSB-first bit ordering in Bank 0, and requires
input registers to be marked volatile so regmap does not return
stale cached values.

Disable REG_ADDR_AI for TCA6418_TYPE, apply bitrev8() to Bank 0
in bulk read/write helpers, and mark TCA6418_INPUT volatile.

Also, add IRQ-related registers to the tca6418_check_register
function for the sake of completion: GPIO_INT_EN, GPIO_INT_LVL,
GPIO_INT_STAT, INT_STAT

Fixes: 6c99a046edfa ("gpio: pca953x: Add support for TI TCA6418")
Reported-by: Guy Morand <guy.morand@bytesatwork.ch>
Closes: https://lore.kernel.org/linux-gpio/CAFOBSkSHt5nwdqsf=V0esBh23oTkOzy--9-vBQFPBoroGK3-HA@mail.gmail.com/
Tested-by: Guy Morand <guy.morand@bytesatwork.ch>
Signed-off-by: Maria Garcia <mariagarcia7293@gmail.com>
---
 drivers/gpio/Kconfig        |  1 +
 drivers/gpio/gpio-pca953x.c | 41 +++++++++++++++++++++++++++++++------
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 55e4280029d8..de004be9c2ba 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -1263,6 +1263,7 @@ config GPIO_MAX732X_IRQ
 
 config GPIO_PCA953X
 	tristate "PCA95[357]x, PCA9698, TCA64xx, and MAX7310 I/O ports"
+	select BITREVERSE
 	select REGMAP_I2C
 	help
 	  Say yes here to provide access to several register-oriented
diff --git a/drivers/gpio/gpio-pca953x.c b/drivers/gpio/gpio-pca953x.c
index b662bcf7b9be..45cc5a05297f 100644
--- a/drivers/gpio/gpio-pca953x.c
+++ b/drivers/gpio/gpio-pca953x.c
@@ -10,6 +10,7 @@
 
 #include <linux/atomic.h>
 #include <linux/bitmap.h>
+#include <linux/bitrev.h>
 #include <linux/cleanup.h>
 #include <linux/device.h>
 #include <linux/errno.h>
@@ -37,9 +38,14 @@
 #define PCA953X_INVERT		0x02
 #define PCA953X_DIRECTION	0x03
 
+#define TCA6418_INT_STAT	0x02
+#define TCA6418_INT_STAT_GPI	BIT(1)
+#define TCA6418_GPIO_INT_STAT	0x11
 #define TCA6418_INPUT		0x14
 #define TCA6418_OUTPUT		0x17
+#define TCA6418_GPIO_INT_EN	0x1a
 #define TCA6418_DIRECTION	0x23
+#define TCA6418_GPIO_INT_LVL	0x26
 
 #define REG_ADDR_MASK		GENMASK(5, 0)
 #define REG_ADDR_EXT		BIT(6)
@@ -384,22 +390,37 @@ static bool pcal6534_check_register(struct pca953x_chip *chip, unsigned int reg,
 	return true;
 }
 
-/* TCA6418 breaks the PCA953x register order rule */
+/*
+ * TCA6418 breaks the PCA953x register order rule
+ * Access masks: BIT(0) readable, BIT(1) writeable, BIT(2) volatile
+ */
 static bool tca6418_check_register(struct pca953x_chip *chip, unsigned int reg,
 				   u32 access_type_mask)
 {
-	/*  Valid Input Registers - BIT(0) for readable access */
+	if (reg == TCA6418_INT_STAT)
+		return access_type_mask & (BIT(0) | BIT(1) | BIT(2));
+
+	if (reg >= TCA6418_GPIO_INT_STAT &&
+	    reg < (TCA6418_GPIO_INT_STAT + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(2));
+
 	if (reg >= TCA6418_INPUT && reg < (TCA6418_INPUT + NBANK(chip)))
-		return (access_type_mask & BIT(0));
+		return (access_type_mask & (BIT(0) | BIT(2)));
 
-	/*  Valid Output Registers - BIT(1) for writeable access */
 	if (reg >= TCA6418_OUTPUT && reg < (TCA6418_OUTPUT + NBANK(chip)))
 		return (access_type_mask & (BIT(0) | BIT(1)));
 
-	/*  Valid Direction Registers - BIT(2) for volatile access */
+	if (reg >= TCA6418_GPIO_INT_EN &&
+	    reg < (TCA6418_GPIO_INT_EN + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(1));
+
 	if (reg >= TCA6418_DIRECTION && reg < (TCA6418_DIRECTION + NBANK(chip)))
 		return (access_type_mask & (BIT(0) | BIT(1)));
 
+	if (reg >= TCA6418_GPIO_INT_LVL &&
+	    reg < (TCA6418_GPIO_INT_LVL + NBANK(chip)))
+		return access_type_mask & (BIT(0) | BIT(1));
+
 	return false;
 }
 
@@ -577,6 +598,9 @@ static int pca953x_write_regs(struct pca953x_chip *chip, int reg, unsigned long
 	for (i = 0; i < NBANK(chip); i++)
 		value[i] = bitmap_get_value8(val, i * BANK_SZ);
 
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE)
+		value[0] = bitrev8(value[0]);
+
 	ret = regmap_bulk_write(chip->regmap, regaddr, value, NBANK(chip));
 	if (ret < 0) {
 		dev_err(&chip->client->dev, "failed writing register: %d\n", ret);
@@ -598,6 +622,9 @@ static int pca953x_read_regs(struct pca953x_chip *chip, int reg, unsigned long *
 		return ret;
 	}
 
+	if (PCA_CHIP_TYPE(chip->driver_data) == TCA6418_TYPE)
+		value[0] = bitrev8(value[0]);
+
 	for (i = 0; i < NBANK(chip); i++)
 		bitmap_set_value8(val, value[i], i * BANK_SZ);
 
@@ -1251,7 +1278,9 @@ static int pca953x_probe(struct i2c_client *client)
 
 	pca953x_setup_gpio(chip, chip->driver_data & PCA_GPIO_MASK);
 
-	if (NBANK(chip) > 2 || PCA_CHIP_TYPE(chip->driver_data) == PCA957X_TYPE) {
+	if (PCA_CHIP_TYPE(chip->driver_data) != TCA6418_TYPE &&
+	    (NBANK(chip) > 2 ||
+	     PCA_CHIP_TYPE(chip->driver_data) == PCA957X_TYPE)) {
 		dev_info(dev, "using auto increment\n");
 		regmap_config = &pca953x_ai_i2c_regmap;
 	} else {
-- 
2.52.0

