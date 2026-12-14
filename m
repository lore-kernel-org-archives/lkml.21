Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267983;
	b=aSU6m54RJzjup+F+L2YWgrQ6XvUXNaeujEvFzs2FQmJE2rZq1uilQurhuK6A+pZnZv6x
	 hSWmcJf94vbQndfYx7xTmlaCnenZRQEdVOJlDO08C2pSzoJkJBPLNt291pqA0SAV2KdW7
	 xtVeomhGBZx6ZN+EI7g+CO6NgD1IRW9A7hDvVKRNbPqPwk07pEwHi6axMnbh4lQJXSvPB
	 kIodnb9ITt9SEK3XCEEMofzVWBcMUm1zb6Jvj5bQW4PRCbURGhCHVKqI/bQ4m024o7c3K
	 iW4TULgvYQYjfa8xL0xmr0+kPiZwAljQa4chCOwmHJokUu/ynuglDIqJAzkh4Md37dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0KF7rIk2MWEwfWOVZIZRwbNdBIGcb9QOfpXO4OMmVY=;
	b=CtJVKHs9pmqjlHCU9JcRzuKUyTIKHfJomSxWsh5A+Te0GT8tmy2ATo3ISfvlxZapcsO8
	 QmeU8+FoAG13KH04b9bCpFmLlEJo1ntiB4Jry+P/EAfp8z+nY7adI2rbOo1I6ZNEdoBfQ
	 I3foW51al7ektHwKIqCGYEtGWd02eio4gw+yqhQkvGI5pw6yinyPAhqN/MHaQiEXHrWco
	 B2z7HfI88aSxJMc13ecb5f1Vng+FbB93Z7RvSsdQcGJclZxN8ip7LWr/4urReywYa547w
	 kBVG1ysMJRixEBNwiIrATvcbfwzCYQYKB1ayL/RCTJL4iGpiALrcq5bSsgilxpNWI7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH4sQYTQ;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6460F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6460F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wH4sQYTQ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c413d329e7so2597042a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267981; x=1797872781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0KF7rIk2MWEwfWOVZIZRwbNdBIGcb9QOfpXO4OMmVY=;
        b=wH4sQYTQWrWyeQrIhQxYZCVN5WaA9v1H6edTpMCNbMvt5fdkHf23JQCiBF5mSmqL5m
         1AOaf3Tx0VBhxladlU+ueJ1094aL3BHfWAAwyV8BqCY55AjdPsUt33vVALsx2zdi66kV
         YtoQ09nVn/c0aDZzgFjaiD02fFWGm1kqGKofTic5o6T0E+Kkil7oJ3RcqiSzQ/Oh55FS
         Abs4xyQW5n42i0nzt5bLyrLWqL18utM9mak5I3Rut8vfdpAUBCS2QxJJGc0TQQsSdOl5
         KSkzTtQs4smghx11/3okDYl03SMVkZOj+XneV5tRcHMx9SyL4mFNiy49ozl+O07B2hGI
         DbKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267981; x=1797872781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V0KF7rIk2MWEwfWOVZIZRwbNdBIGcb9QOfpXO4OMmVY=;
        b=KvdrRrsyI1TFaO10uKwtwOVEs5R/KoF4pBF6/wXjC4bAkuEcj6jMbqRevvUzhP1RqH
         IwWrJOdOUcd7jeSWETQ/pLh2/BQSXUr9Ldzk5ZmdHw7wzR1Suwga832X23bzM5Yb+baW
         68uWY0WdxYDYq7bAUBxwtiQ2xlcB8gBQ+cN1CKWqfVxZcfxUVmxZtelf+9NK6U4etRT6
         Ah7PK5zUD39nxukcye46KSBNQ9+WNl4NuAy6zz32JsLGJL+RV/H+neOlyF12iTypJ79o
         wzkYPjjTDF2X337wUFELa5sVh6aX6gaHg6Je/te0hxBUaYJLNc73VB5qcvBeQwLXTaBC
         UEEQ==
X-Forwarded-Encrypted: i=1; AL+hErFoqhdwWm4QoAIzw8JLlcSusdcN/1TjU2Rio/JlSftAuoszaHg3kyVH/UR7ZSCnwYf5QQ7FVI3osuf9Lag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx+zVTgCSV+CaCeKKv0kDuk7FSUJPLuNzeUDO/0XfV2romJpfb
	0VpnQ51jq4ONgh8+Uu4qW4zeXkIG9V+8mZ2K/OiJlvIshIB1y3oKCNw=
X-Gm-Gg: AZFdTZcz22U+oliWH1PZlaJ2MHYHjRY8y+z9MfbvoalYlrEn5gONBfk3/eF6YgSUS3h
	19gc/4fOagp4Gj4oJDLciFLMFSpJbgRrllsFmaJ/P6lhapJGJuzRqRnbxtG0vW8cBM3phaDl+gU
	Ji7zerHkqU0XUUfS3p1EnmEe7TPUXmpb+4LHhLFj3/NzkRcRp8+i3ofpeKN/UpxlIua2Fcv9MK2
	rw7i7+J/MvW7XHUg4ybwyYCNYsb1J3UoYBQHEGF3bc/7ME9A2iluzOW/KLSlvUpUOkSgVbaqGmb
	rWWxhEQ4Sk/xoyVr5hOVkV21TBW2vuifpt3YNaWvXVHW+1uVWFTRfo1uHqOqt0D9EsYh/evSX9K
	OcSYBJ6eKQihaKNgVJAxf2PYetu8l6QOw50WVSuelIYpeH2E+cwk3WXgxxIdrhQO49w4ZM0JoiS
	mH4vq+bWBMuks9vYzVMRwrWge/xfiJwEahwRg3Yd3R6VAijnTYVa2S+sQ4g8YGI0EqUlYys8YcQ
	+rUrVbRI3955x1ONWkU+GsWNlZ338DIqXapY3NrY1DKxFcJ2Oe8BhcI/ohQSFAfDSagrsUccHre
	vjLeBHT0mK22lMUktuBP36V+FYg1+6NlfkP6wTBiZ8SKZCxhlQ59y5Ye23ejI597+LFBuhBY
X-Received: by 2002:a05:6402:51d4:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6c3c6f42436mr4183632a12.45.1797267980622;
        Mon, 14 Dec 2026 09:06:20 -0800 (PST)
Received: from gm-5411 ([193.207.92.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm11242040f8f.28.2026.12.14.09.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:06:20 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Michael Walle <mwalle@kernel.org>,
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Francesco Dolcini <francesco@dolcini.it>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v2 5/5] gpio: fxl6408: Add interrupt controller support
Date: Mon, 14 Dec 2026 18:06:03 +0100
Message-ID: <20261214170603.121255-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com>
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

The FXL6408 and PI4IOE5V6408 GPIO expanders feature an open-drain
active-low interrupt output, per-pin interrupt mask (0x11), expected
input default state (0x09), and clear-on-read interrupt status (0x13).
Because interrupts are triggered when an input transitions away from the
programmed default state in 0x09 (and must return to that default state
before re-triggering), only rising or falling single-edge triggers are
supported in hardware.

Implement an immutable irq_chip and linear IRQ domain hooked up to
gpio-regmap:
- Keep lines masked while updating INPUT_DEFAULT_STATE (0x09) and clear
  any initial input != default_state mismatch in INT_STS (0x13) before
  unmasking, saving any bits already latched on other active lines into
  irq_pending so concurrent events are never dropped.
- Mark DEVICE_ID (0x01) and INT_STS (0x13) as precious so debugfs dumps
  do not inadvertently clear RST_INT or pending GPIO interrupts.
- Add a suspend callback that disables the parent IRQ, programs the
  wakeup mask, and puts regcache into cache-only mode, preventing an
  early level-low RST_INT storm in dpm_resume_noirq() if power was lost;
  on resume, clear RST_INT, keep interrupts masked across regcache_sync(),
  and clear POR/transient latches (or preserve wakeup events when power
  was retained) before restoring INT_MASK and re-enabling the parent IRQ.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpio/Kconfig        |   1 +
 drivers/gpio/gpio-fxl6408.c | 481 +++++++++++++++++++++++++++++++++++-
 2 files changed, 469 insertions(+), 13 deletions(-)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 0e197fd2bd6d2..74b4aec4d6b81 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -1204,6 +1204,7 @@ config GPIO_ADNP
 
 config GPIO_FXL6408
 	tristate "FXL6408 I2C GPIO expander"
+	select GPIOLIB_IRQCHIP
 	select GPIO_REGMAP
 	select REGMAP_I2C
 	help
diff --git a/drivers/gpio/gpio-fxl6408.c b/drivers/gpio/gpio-fxl6408.c
index 05fb0a0d1eade..79583c5a40343 100644
--- a/drivers/gpio/gpio-fxl6408.c
+++ b/drivers/gpio/gpio-fxl6408.c
@@ -8,20 +8,33 @@
  */
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/device/devres.h>
 #include <linux/err.h>
+#include <linux/find.h>
 #include <linux/gpio/consumer.h>
 #include <linux/gpio/regmap.h>
 #include <linux/i2c.h>
+#include <linux/interrupt.h>
+#include <linux/irq.h>
+#include <linux/irqdomain.h>
 #include <linux/kernel.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/pinctrl/pinconf-generic.h>
+#include <linux/pm.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/seq_file.h>
+#include <linux/types.h>
 
 #define FXL6408_REG_DEVICE_ID		0x01
 #define FXL6408_MF_FAIRCHILD		0b101
 #define FXL6408_MF_SHIFT		5
+#define FXL6408_RST_INT			BIT(1)
 
 /* Bits set here indicate that the GPIO is an output. */
 #define FXL6408_REG_IO_DIR		0x03
@@ -35,6 +48,12 @@
 /* Bits here make the output High-Z, instead of the OUTPUT value. */
 #define FXL6408_REG_OUTPUT_HIGH_Z	0x07
 
+/*
+ * Bits here define the expected input state of the GPIO.
+ * INT_STS bits are set when the input transitions away from this value.
+ */
+#define FXL6408_REG_INPUT_DEFAULT_STATE	0x09
+
 /* Bits here enable either pull-up or pull-down according to FXL6408_REG_PULL_UP. */
 #define FXL6408_REG_PULL_ENABLE		0x0b
 
@@ -44,6 +63,9 @@
 /* Returns the current status (1 = HIGH) of the input pins. */
 #define FXL6408_REG_INPUT_STATUS	0x0f
 
+/* Bits set here mask (disable) interrupts from the corresponding input pins. */
+#define FXL6408_REG_INT_MASK		0x11
+
 /*
  * Return the current interrupt status
  * This bit is HIGH if input GPIO != default state (register 09h).
@@ -54,14 +76,34 @@
 
 #define FXL6408_NGPIO			8
 
+struct fxl6408_chip {
+	struct device *dev;
+	struct regmap *regmap;
+	struct gpio_regmap *gpio;
+	struct irq_domain *irq_domain;
+	/* Serializes IRQ configuration updates and clear-on-read INT_STS access */
+	struct mutex irq_lock;
+	int irq;
+	int wake_count;
+	u8 irq_mask;
+	u8 irq_mask_cur;
+	u8 irq_default_state;
+	u8 irq_default_state_cur;
+	u8 irq_wake;
+	u8 irq_pending;
+};
+
 static const struct regmap_range rd_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_INPUT_DEFAULT_STATE, FXL6408_REG_INPUT_DEFAULT_STATE },
 	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
 	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
+	{ FXL6408_REG_INT_MASK, FXL6408_REG_INT_MASK },
+	{ FXL6408_REG_INT_STS, FXL6408_REG_INT_STS },
 };
 
 static const struct regmap_range wr_range[] = {
@@ -69,13 +111,21 @@ static const struct regmap_range wr_range[] = {
 	{ FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
 	{ FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
 	{ FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
+	{ FXL6408_REG_INPUT_DEFAULT_STATE, FXL6408_REG_INPUT_DEFAULT_STATE },
 	{ FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
 	{ FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
+	{ FXL6408_REG_INT_MASK, FXL6408_REG_INT_MASK },
 };
 
 static const struct regmap_range volatile_range[] = {
 	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
 	{ FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
+	{ FXL6408_REG_INT_STS, FXL6408_REG_INT_STS },
+};
+
+static const struct regmap_range precious_range[] = {
+	{ FXL6408_REG_DEVICE_ID, FXL6408_REG_DEVICE_ID },
+	{ FXL6408_REG_INT_STS, FXL6408_REG_INT_STS },
 };
 
 static const struct regmap_access_table rd_table = {
@@ -93,6 +143,11 @@ static const struct regmap_access_table volatile_table = {
 	.n_yes_ranges = ARRAY_SIZE(volatile_range),
 };
 
+static const struct regmap_access_table precious_table = {
+	.yes_ranges = precious_range,
+	.n_yes_ranges = ARRAY_SIZE(precious_range),
+};
+
 static const struct regmap_config regmap = {
 	.reg_bits = 8,
 	.val_bits = 8,
@@ -103,10 +158,294 @@ static const struct regmap_config regmap = {
 	.wr_table = &wr_table,
 	.rd_table = &rd_table,
 	.volatile_table = &volatile_table,
+	.precious_table = &precious_table,
 
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static struct lock_class_key fxl6408_irq_lock_class;
+static struct lock_class_key fxl6408_irq_request_class;
+
+static void fxl6408_irq_bus_lock(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+
+	mutex_lock(&chip->irq_lock);
+}
+
+static void fxl6408_irq_bus_sync_unlock(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+	u8 newly_unmasked = chip->irq_mask_cur & ~chip->irq_mask;
+	u8 type_changed = chip->irq_default_state_cur ^ chip->irq_default_state;
+	u8 rearm = (newly_unmasked | type_changed) & ~chip->irq_mask;
+	int wake_count = chip->wake_count;
+	bool wake_thread;
+	unsigned int status;
+	int ret;
+
+	chip->wake_count = 0;
+
+	/*
+	 * Keep any line changing trigger polarity or being newly unmasked
+	 * masked while updating INPUT_DEFAULT_STATE, then read INT_STS to
+	 * clear any initial input != default_state mismatch on those lines
+	 * before unmasking them. Any status bits latched on already-active
+	 * unchanged lines are saved in irq_pending so they are not lost.
+	 */
+	if (type_changed) {
+		u8 temp_mask = chip->irq_mask_cur | type_changed;
+
+		if (temp_mask != chip->irq_mask_cur) {
+			ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
+					   temp_mask);
+			if (ret)
+				dev_err(chip->dev,
+					"failed to mask IRQs for reconfigure: %d\n",
+					ret);
+			else
+				chip->irq_mask_cur = temp_mask;
+		}
+
+		ret = regmap_write(chip->regmap,
+				   FXL6408_REG_INPUT_DEFAULT_STATE,
+				   chip->irq_default_state);
+		if (ret)
+			dev_err(chip->dev,
+				"failed to write INPUT_DEFAULT_STATE: %d\n",
+				ret);
+		else
+			chip->irq_default_state_cur = chip->irq_default_state;
+	}
+
+	if (rearm) {
+		u8 preserve_mask = ~chip->irq_mask_cur & ~rearm;
+
+		ret = regmap_read(chip->regmap, FXL6408_REG_INT_STS, &status);
+		if (ret)
+			dev_err(chip->dev, "failed to clear INT_STS: %d\n", ret);
+		else
+			chip->irq_pending |= status & preserve_mask;
+	}
+
+	chip->irq_pending &= ~chip->irq_mask;
+	wake_thread = !!chip->irq_pending;
+
+	if (chip->irq_mask != chip->irq_mask_cur) {
+		ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
+				   chip->irq_mask);
+		if (ret)
+			dev_err(chip->dev, "failed to write INT_MASK: %d\n", ret);
+		else
+			chip->irq_mask_cur = chip->irq_mask;
+	}
+
+	mutex_unlock(&chip->irq_lock);
+
+	for (; wake_count < 0; wake_count++)
+		disable_irq_wake(chip->irq);
+	for (; wake_count > 0; wake_count--)
+		enable_irq_wake(chip->irq);
+
+	if (wake_thread)
+		irq_wake_thread(chip->irq, chip);
+}
+
+static void fxl6408_irq_mask(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+	irq_hw_number_t hwirq = irqd_to_hwirq(d);
+
+	chip->irq_mask |= BIT(hwirq);
+	gpio_regmap_disable_irq(chip->gpio, hwirq);
+}
+
+static void fxl6408_irq_unmask(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+	irq_hw_number_t hwirq = irqd_to_hwirq(d);
+
+	gpio_regmap_enable_irq(chip->gpio, hwirq);
+	chip->irq_mask &= ~BIT(hwirq);
+}
+
+static int fxl6408_irq_set_type(struct irq_data *d, unsigned int type)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+	u8 mask = BIT(irqd_to_hwirq(d));
+
+	switch (type) {
+	case IRQ_TYPE_EDGE_FALLING:
+		chip->irq_default_state |= mask;
+		break;
+	case IRQ_TYPE_EDGE_RISING:
+		chip->irq_default_state &= ~mask;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int fxl6408_irq_set_wake(struct irq_data *d, unsigned int on)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+	u8 mask = BIT(irqd_to_hwirq(d));
+
+	if (on) {
+		if (!(chip->irq_wake & mask)) {
+			chip->irq_wake |= mask;
+			chip->wake_count++;
+		}
+	} else {
+		if (chip->irq_wake & mask) {
+			chip->irq_wake &= ~mask;
+			chip->wake_count--;
+		}
+	}
+
+	return 0;
+}
+
+static int fxl6408_irq_reqres(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+
+	return gpio_regmap_reqres_irq(chip->gpio, irqd_to_hwirq(d));
+}
+
+static void fxl6408_irq_relres(struct irq_data *d)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+
+	gpio_regmap_relres_irq(chip->gpio, irqd_to_hwirq(d));
+}
+
+static void fxl6408_irq_print_chip(struct irq_data *d, struct seq_file *p)
+{
+	struct fxl6408_chip *chip = irq_data_get_irq_chip_data(d);
+
+	seq_puts(p, dev_name(chip->dev));
+}
+
+static const struct irq_chip fxl6408_irq_chip = {
+	.irq_bus_lock		= fxl6408_irq_bus_lock,
+	.irq_bus_sync_unlock	= fxl6408_irq_bus_sync_unlock,
+	.irq_mask		= fxl6408_irq_mask,
+	.irq_unmask		= fxl6408_irq_unmask,
+	.irq_set_type		= fxl6408_irq_set_type,
+	.irq_set_wake		= fxl6408_irq_set_wake,
+	.irq_request_resources	= fxl6408_irq_reqres,
+	.irq_release_resources	= fxl6408_irq_relres,
+	.irq_print_chip		= fxl6408_irq_print_chip,
+	.flags			= IRQCHIP_IMMUTABLE,
+};
+
+static irqreturn_t fxl6408_irq_thread(int irq, void *data)
+{
+	struct fxl6408_chip *chip = data;
+	bool handled = false;
+	unsigned long pending;
+	unsigned int status;
+	unsigned int bit;
+	int ret;
+
+	for (;;) {
+		scoped_guard(mutex, &chip->irq_lock) {
+			ret = regmap_read(chip->regmap, FXL6408_REG_INT_STS,
+					  &status);
+			if (ret)
+				status = 0;
+
+			pending = (status | chip->irq_pending) &
+				  ~chip->irq_mask_cur;
+			chip->irq_pending = 0;
+		}
+
+		if (!pending)
+			break;
+
+		handled = true;
+		for_each_set_bit(bit, &pending, FXL6408_NGPIO)
+			handle_nested_irq(irq_find_mapping(chip->irq_domain,
+							   bit));
+	}
+
+	return IRQ_RETVAL(handled);
+}
+
+static int fxl6408_irq_map(struct irq_domain *domain, unsigned int virq,
+			   irq_hw_number_t hwirq)
+{
+	struct fxl6408_chip *chip = domain->host_data;
+
+	irq_set_chip_data(virq, chip);
+	irq_set_lockdep_class(virq, &fxl6408_irq_lock_class,
+			      &fxl6408_irq_request_class);
+	irq_set_chip_and_handler(virq, &fxl6408_irq_chip, handle_simple_irq);
+	irq_set_nested_thread(virq, true);
+	irq_set_parent(virq, chip->irq);
+	irq_set_noprobe(virq);
+
+	return 0;
+}
+
+static const struct irq_domain_ops fxl6408_irq_domain_ops = {
+	.map	= fxl6408_irq_map,
+	.xlate	= irq_domain_xlate_twocell,
+};
+
+static void fxl6408_irq_domain_exit(struct irq_domain *domain)
+{
+	for (unsigned int i = 0; i < FXL6408_NGPIO; i++)
+		irq_dispose_mapping(irq_find_mapping(domain, i));
+}
+
+static int fxl6408_setup_irq(struct fxl6408_chip *chip, int irq)
+{
+	struct irq_domain_info d_info = {
+		.fwnode		= dev_fwnode(chip->dev),
+		.size		= FXL6408_NGPIO,
+		.hwirq_max	= FXL6408_NGPIO,
+		.ops		= &fxl6408_irq_domain_ops,
+		.host_data	= chip,
+		.exit		= fxl6408_irq_domain_exit,
+	};
+	unsigned int status;
+	int ret;
+
+	ret = devm_mutex_init(chip->dev, &chip->irq_lock);
+	if (ret)
+		return ret;
+
+	chip->irq = irq;
+	chip->irq_mask = GENMASK(FXL6408_NGPIO - 1, 0);
+	chip->irq_mask_cur = chip->irq_mask;
+
+	ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK, chip->irq_mask);
+	if (ret)
+		return dev_err_probe(chip->dev, ret,
+				     "failed to initialize INT_MASK\n");
+
+	ret = regmap_write(chip->regmap, FXL6408_REG_INPUT_DEFAULT_STATE, 0);
+	if (ret)
+		return dev_err_probe(chip->dev, ret,
+				     "failed to initialize INPUT_DEFAULT_STATE\n");
+
+	ret = regmap_read(chip->regmap, FXL6408_REG_INT_STS, &status);
+	if (ret)
+		return dev_err_probe(chip->dev, ret,
+				     "failed to clear initial INT_STS\n");
+
+	chip->irq_domain = devm_irq_domain_instantiate(chip->dev, &d_info);
+	if (IS_ERR(chip->irq_domain))
+		return dev_err_probe(chip->dev, PTR_ERR(chip->irq_domain),
+				     "failed to create IRQ domain\n");
+
+	return 0;
+}
+
 static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
 				   struct gpio_chip *chip,
 				   unsigned int offset, unsigned long config)
@@ -160,6 +499,7 @@ static const char * const fxl6408_supplies[] = {
 static int fxl6408_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
+	struct fxl6408_chip *chip;
 	struct gpio_desc *reset_gpio;
 	unsigned int val;
 	int ret;
@@ -173,6 +513,12 @@ static int fxl6408_probe(struct i2c_client *client)
 		.set_config = fxl6408_gpio_set_config,
 	};
 
+	chip = devm_kzalloc_obj(dev, *chip);
+	if (!chip)
+		return -ENOMEM;
+
+	chip->dev = dev;
+
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(fxl6408_supplies),
 					     fxl6408_supplies);
 	if (ret)
@@ -188,41 +534,150 @@ static int fxl6408_probe(struct i2c_client *client)
 		fsleep(1);
 	}
 
-	gpio_config.regmap = devm_regmap_init_i2c(client, &regmap);
-	if (IS_ERR(gpio_config.regmap))
-		return dev_err_probe(dev, PTR_ERR(gpio_config.regmap),
+	chip->regmap = devm_regmap_init_i2c(client, &regmap);
+	if (IS_ERR(chip->regmap))
+		return dev_err_probe(dev, PTR_ERR(chip->regmap),
 				     "failed to allocate register map\n");
 
-	gpio_config.drvdata = gpio_config.regmap;
+	gpio_config.regmap = chip->regmap;
+	gpio_config.drvdata = chip->regmap;
 
-	ret = fxl6408_identify(dev, gpio_config.regmap);
+	ret = fxl6408_identify(dev, chip->regmap);
 	if (ret)
 		return ret;
 
-	i2c_set_clientdata(client, gpio_config.regmap);
+	i2c_set_clientdata(client, chip);
 
 	/* Populate OUTPUT in regcache in case bootloader configured outputs. */
-	ret = regmap_read(gpio_config.regmap, FXL6408_REG_OUTPUT, &val);
+	ret = regmap_read(chip->regmap, FXL6408_REG_OUTPUT, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read output register\n");
 
 	/* Disable High-Z of outputs, so that our OUTPUT updates actually take effect. */
-	ret = regmap_write(gpio_config.regmap, FXL6408_REG_OUTPUT_HIGH_Z, 0);
+	ret = regmap_write(chip->regmap, FXL6408_REG_OUTPUT_HIGH_Z, 0);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to write 'output high Z' register\n");
 
-	return PTR_ERR_OR_ZERO(devm_gpio_regmap_register(dev, &gpio_config));
+	if (client->irq > 0) {
+		ret = fxl6408_setup_irq(chip, client->irq);
+		if (ret)
+			return ret;
+
+		gpio_config.irq_domain = chip->irq_domain;
+	}
+
+	chip->gpio = devm_gpio_regmap_register(dev, &gpio_config);
+	if (IS_ERR(chip->gpio))
+		return PTR_ERR(chip->gpio);
+
+	if (chip->irq > 0) {
+		ret = devm_request_threaded_irq(dev, chip->irq, NULL,
+						fxl6408_irq_thread,
+						IRQF_ONESHOT | IRQF_SHARED,
+						dev_name(dev), chip);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to request IRQ\n");
+	}
+
+	return 0;
+}
+
+static int fxl6408_suspend(struct device *dev)
+{
+	struct fxl6408_chip *chip = dev_get_drvdata(dev);
+	int ret;
+
+	if (chip->irq > 0) {
+		disable_irq(chip->irq);
+
+		scoped_guard(mutex, &chip->irq_lock) {
+			u8 wake_mask = chip->irq_mask_cur | ~chip->irq_wake;
+
+			ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
+					   wake_mask);
+			if (ret) {
+				enable_irq(chip->irq);
+				return ret;
+			}
+
+			if (chip->irq_wake)
+				device_set_wakeup_path(dev);
+		}
+	}
+
+	regcache_cache_only(chip->regmap, true);
+
+	return 0;
 }
 
 static int fxl6408_resume(struct device *dev)
 {
-	struct regmap *regmap = dev_get_drvdata(dev);
+	struct fxl6408_chip *chip = dev_get_drvdata(dev);
+	bool wake_thread = false;
+	unsigned int val, status;
+	int ret;
+
+	regcache_cache_only(chip->regmap, false);
+
+	/* Clear RST_INT and check whether the device reset during suspend. */
+	ret = regmap_read(chip->regmap, FXL6408_REG_DEVICE_ID, &val);
+	if (ret)
+		goto err_cache_only;
+
+	/*
+	 * If the chip reset during suspend, mask all interrupts first in case
+	 * INT_MASK reset to 0x00 (POR default) before restoring state.
+	 */
+	if ((val & FXL6408_RST_INT) && chip->irq > 0) {
+		ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
+				   GENMASK(FXL6408_NGPIO - 1, 0));
+		if (ret)
+			goto err_cache_only;
+	}
+
+	regcache_mark_dirty(chip->regmap);
+	ret = regcache_sync(chip->regmap);
+	if (ret)
+		goto err_cache_only;
+
+	if (chip->irq > 0) {
+		scoped_guard(mutex, &chip->irq_lock) {
+			u8 wake_mask = chip->irq_mask_cur | ~chip->irq_wake;
+
+			ret = regmap_read(chip->regmap, FXL6408_REG_INT_STS,
+					  &status);
+			if (ret)
+				goto err_cache_only;
+
+			if (val & FXL6408_RST_INT)
+				chip->irq_pending = 0;
+			else
+				chip->irq_pending |= status & ~wake_mask;
+
+			ret = regmap_write(chip->regmap, FXL6408_REG_INT_MASK,
+					   chip->irq_mask_cur);
+			if (ret)
+				goto err_cache_only;
+
+			wake_thread = !!chip->irq_pending;
+		}
+
+		enable_irq(chip->irq);
+
+		if (wake_thread)
+			irq_wake_thread(chip->irq, chip);
+	}
+
+	return 0;
 
-	regcache_mark_dirty(regmap);
-	return regcache_sync(regmap);
+err_cache_only:
+	regcache_cache_only(chip->regmap, true);
+	if (chip->irq > 0)
+		enable_irq(chip->irq);
+	return ret;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(fxl6408_pm_ops, NULL, fxl6408_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(fxl6408_pm_ops, fxl6408_suspend, fxl6408_resume);
 
 static const struct of_device_id fxl6408_dt_ids[] = {
 	{ .compatible = "fcs,fxl6408" },
-- 
2.50.1

