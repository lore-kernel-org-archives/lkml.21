Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302283;
	b=BRRJCuaWxouN327j8QSX4yb/55efFswSbvMbYulWYP881c0enun4TSOABt67TaSRvhIM
	 Ac0iOuf5pIPPuzD5P1lP+xQnhFLTIdDwbGhgYKZzPXCXS6Z6YWzDJK2yB4KKpXn3Bxwdh
	 EfnSm3v1jGfh6o5lOsceybmlEdlWXN+73XcgWUiwEV5hVjnU3Og30S9e36cGOFT5avtEb
	 s5hZd/kKlJMGH8xFGachY3VuUO1+hBaYl4QK2dNGmJZHFG43jc8FBtX0CK8I2TB+Hube+
	 dVo8vkPIN9bVEvbcLKjHK1yNQOo4BJfqVSEV+6baK6xyucKPBHQ4SKNMNvUsfonzmEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NGK0h65GIxqTRBVTPQD3WbqZHz8bthgOGfYxP0HDRBc=;
	b=4cZkGqnkS3qC6MwSM3dFRxdiyzsvZODn3096tDQ48XXiJapgovYfWWYHrrCYBB3H4sLr
	 2XDyXjWDZ8899x0xI69nxtJpg6djHVdpvRQ08SepeW7egmNoGUF3+dO4+HVTW0x42VhRV
	 sRXwbdkn0s2ZmL51fT0GfIRCigJHbyefEJQlwDrz0hWuyCcvI422c23T6wNBeMGc/XTZw
	 U18+haZskHpcwPWWQLE7Zd4Mr9fy8lXXT6awDcWmaqoKsktrb43bVEEXm0wWY4ItwlxhW
	 bRvLuqvYCoEkoVYQWYk3GtGS2VJj2dIvkppalJBV1aTjWx0mnZUuyP19S+SBezujacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF4ZATAX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A2606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62A2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TF4ZATAX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so117941845e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302281; x=1796907081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGK0h65GIxqTRBVTPQD3WbqZHz8bthgOGfYxP0HDRBc=;
        b=TF4ZATAXQOfeA/w7h7ANHTmuW26jgzsXGGzlGWtlucIdkkHKBTU5qVoefN7v9Ev8gV
         IvuuYdi4JXz6VUvkq0q/2XAegZpYNGcsWzcl1tHo3qz+FqI108rhIbUZo89j7nrRV4zN
         KRGm3EiW64F759lvrnerjmrpYAoypDyADFBh/FcFsVNnTtTKYX/baHVvmSzwOS0fPtDi
         j0cVn3N2seD6TMTyaFOVYAyYfKXmpFwDKAU42CpsRKoU9sLJKa0iYqvgvrTNePAoUCQ0
         AqPmPh0orngypWq0h60PtX6XJ0+Ni4ry7agjKtIYSi+vddDhZ/EX0OSOQwi1q2Fu8knF
         rDkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302281; x=1796907081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGK0h65GIxqTRBVTPQD3WbqZHz8bthgOGfYxP0HDRBc=;
        b=mHh7GRDMg8hL+v8a5vytbb9CAD8WgzFan2Z5i+Sb1D+f7/mjtvERd1SfPqJ7BbTss5
         Nb/N3iAMJosTasXWsxsp26NopvqKlo1MwmDb0aK7Z2Oo8JA/VLdIwK43srBEdOKEyltq
         tu2FTwVe0pecDaZ16ZWrGpE1lf02Gs+VEF61oSOTg9mPIzJRoyVQfBOqExylqm1C9X78
         X42IMbJDB97AyvKnBpu4iWsa0LvO6PCWqncVaGJPalTUE4AuQVL8AcWDXYlBjCJNVLjE
         o81+eMuriqAIBHQVAWqr38qtUP8QC9OUlDL12MBNENScW+bn8SzDRL1ViyYWLIZdJ11t
         FyqA==
X-Forwarded-Encrypted: i=1; AL+hErFi93AZFqgdFNio2vJc9C99m3wsuIB1SuPEjR+U5ktjAdp1BygoHz07rNYL9OU5EU6QKYazKXlhoeM32q4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jjrqjSHHlko04ayCd3fKEVNusknZslqX39EUEiVpzpIpY6f1J
	P+H6dWLSp9Q3ItZuGRiSt5lZ8lwUjchLZmjfx3cJ6wBZkdt2qPdb3SHBmXyDgZls4COmcA+i
X-Gm-Gg: AZFdTZfe8RGSFPS+UgZwXtYh5Yw2Ir8BZYBmbZnPPU12j2tKxzZYRq41RVAWaUax9cq
	ugm35e+TZ4ZjCEEBRgNc9a1wTEBsKKK1Wwd6K74IY/Vl3kk4tOxRiUKMgv3UQabQfInxFlq+i+P
	ulpssEiXGw+dqyQhaojp6Bjs05FliQvJVHgcPyttGgYsHZT61NMkWSNvEugVa0rYzr9LNaP7vyr
	xl8z4LmpoDYKpk1KI1ulWGQwBH7EV+cChIGdsr3bJypp7PVc0NcK+9KKD5pBfuaPCrtX5VfOe4O
	XFO+o8IHNpFg453sLF4dvjJbIL9migVtKR1z7Jm1bi38pKi4zMXIZoniCDd0fS4ZqsR5IkewSAC
	Z+Tnd34VgosonPneVIQZy3LCLJsfO3EUVOMdXMn4LYaMNDs3PaN/fSBx8aNLhg3/h7o6zcgu5zB
	ahkcdqO2fY7xwudAOQtIiGskvq+Hy7FCW3ijKhcU8sQElpummVyileqlwlVNqKPXX+pNa/f7hiu
	pLKdfFNF3Pd8U9gxm/TR7Ss+Q3YWkEaoMMQQs7GJld9OulCpTH85CHA2VZTFzI/3h/celD4TIB1
	wQ9I6Pl0+C5EXMUZz7YWgZlxJIFIa5RkTWRa8heI+H26SfpHtiS2Mf05P4/Cmb6YetGrVIXf
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr850764005e9.33.1796302280851;
        Thu, 03 Dec 2026 04:51:20 -0800 (PST)
Received: from ahmad-HP-ZBook-17-G3 ([185.224.3.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm76430275e9.3.2026.12.03.04.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:20 -0800 (PST)
From: ahmad baghereslami <ahmad.b1995@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ahmad baghereslami <ahmad.b1995@gmail.com>
Subject: [PATCH 1/2] Input: synaptics-rmi4 - support the LEDs of function $30
Date: Thu,  3 Dec 2026 16:20:44 +0330
Message-ID: <1fa0ea288e9a119c8a1add0e46885d92deff2574.1796302238.git.ahmad.b1995@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796302238.git.ahmad.b1995@gmail.com>
References: <cover.1796302238.git.ahmad.b1995@gmail.com>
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

Function $30 can drive LEDs: query 0 says whether it has any, control 0
selects which of its GPIO/LED pins are LEDs (all of them when the
function has no GPIOs), a bit per pin in control 4 turns the LED on that
pin on, and control 6 holds a brightness byte per pin. rmi_f30 already
works out where these registers are, but does nothing with the LEDs.

Register an LED class device for each LED pin, named
"rmi4-XX.fn30::ledN" after the pin. Setting the brightness writes it to
control 6 and sets the pin's bit in control 4, and brightness 0 clears
that bit. The values are kept in ctrl_regs, so rmi_f30_config() puts
them back after a reset; a mutex keeps the two from interleaving. A
pin's LED starts with the brightness in control 6 if its bit in control
4 is already set.

The Synaptics TM2706-002 touchpad of the HP ZBook 17 G3 has an LED in
its top left corner that HP's Windows driver lights while the touchpad
is disabled. It is pin 3 of four, with the control registers at 0x55 on
page 1, and HP's driver uses brightness 0x0b.

Tested on an HP ZBook 17 G3 over SMBus with Ubuntu's 7.0.0 kernel: the
firmware leaves the LED off with brightness 0x05; brightness 1 lights it
dimly and 11, 40 and 255 brightly, 0 turns it off; the LED goes off when
the driver unbinds, and comes back after reloading the driver and after
suspend and resume. The touchpad and the pointing stick keep working.

Assisted-by: LLM
Signed-off-by: ahmad baghereslami <ahmad.b1995@gmail.com>
---
 drivers/input/rmi4/rmi_f30.c | 113 ++++++++++++++++++++++++++++++++++-
 1 file changed, 110 insertions(+), 3 deletions(-)

diff --git a/drivers/input/rmi4/rmi_f30.c b/drivers/input/rmi4/rmi_f30.c
index b2155c8e2..55428e9a9 100644
--- a/drivers/input/rmi4/rmi_f30.c
+++ b/drivers/input/rmi4/rmi_f30.c
@@ -6,6 +6,8 @@
 #include <linux/kernel.h>
 #include <linux/rmi.h>
 #include <linux/input.h>
+#include <linux/leds.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include "rmi_driver.h"
 
@@ -54,6 +56,15 @@ struct rmi_f30_ctrl_data {
 	u8 *regs;
 };
 
+struct f30_data;
+
+struct rmi_f30_led {
+	struct led_classdev cdev;
+	struct rmi_function *fn;
+	struct f30_data *f30;
+	unsigned int pin;
+};
+
 struct f30_data {
 	/* Query Data */
 	bool has_extended_pattern;
@@ -71,6 +82,8 @@ struct f30_data {
 	struct rmi_f30_ctrl_data ctrl[RMI_F30_CTRL_MAX_REG_BLOCKS];
 	u8 ctrl_regs[RMI_F30_CTRL_REGS_MAX_SIZE];
 	u32 ctrl_regs_size;
+	/* Serializes LED updates of ctrl_regs with writing them back. */
+	struct mutex ctrl_mutex;
 
 	u8 data_regs[RMI_F30_CTRL_MAX_BYTES];
 	u16 *gpioled_key_map;
@@ -182,8 +195,11 @@ static int rmi_f30_config(struct rmi_function *fn)
 		drv->clear_irq_bits(fn->rmi_dev, fn->irq_mask);
 	} else {
 		/* Write Control Register values back to device */
-		error = rmi_write_block(fn->rmi_dev, fn->fd.control_base_addr,
-					f30->ctrl_regs, f30->ctrl_regs_size);
+		scoped_guard(mutex, &f30->ctrl_mutex)
+			error = rmi_write_block(fn->rmi_dev,
+						fn->fd.control_base_addr,
+						f30->ctrl_regs,
+						f30->ctrl_regs_size);
 		if (error) {
 			dev_err(&fn->dev,
 				"%s: Could not write control registers at 0x%x: %d\n",
@@ -363,6 +379,92 @@ static int rmi_f30_initialize(struct rmi_function *fn, struct f30_data *f30)
 	return 0;
 }
 
+/*
+ * Control 4 has a bit per pin that turns the LED on that pin on, and
+ * control 6 a byte per pin with the brightness of its LED. The values are
+ * kept in ctrl_regs, which rmi_f30_config() writes back after a reset.
+ */
+static int rmi_f30_led_set(struct led_classdev *cdev,
+			   enum led_brightness value)
+{
+	struct rmi_f30_led *led = container_of(cdev, struct rmi_f30_led, cdev);
+	struct rmi_device *rmi_dev = led->fn->rmi_dev;
+	struct rmi_f30_ctrl_data *on = &led->f30->ctrl[4];
+	struct rmi_f30_ctrl_data *level = &led->f30->ctrl[6];
+	unsigned int reg = led->pin >> 3;
+	u8 mask = BIT(led->pin & 0x07);
+	int error;
+
+	guard(mutex)(&led->f30->ctrl_mutex);
+
+	if (value) {
+		error = rmi_write(rmi_dev, level->address + led->pin, value);
+		if (error)
+			return error;
+
+		level->regs[led->pin] = value;
+		on->regs[reg] |= mask;
+	} else {
+		on->regs[reg] &= ~mask;
+	}
+
+	return rmi_write(rmi_dev, on->address + reg, on->regs[reg]);
+}
+
+static bool rmi_f30_is_led(struct f30_data *f30, unsigned int pin)
+{
+	/* Without GPIOs there is no LED select register: all pins are LEDs. */
+	if (!f30->has_gpio)
+		return true;
+
+	return f30->ctrl[0].regs[pin >> 3] & BIT(pin & 0x07);
+}
+
+static int rmi_f30_register_leds(struct rmi_function *fn, struct f30_data *f30)
+{
+	struct rmi_f30_led *led;
+	unsigned int pin;
+	int error;
+
+	if (!IS_REACHABLE(CONFIG_LEDS_CLASS) || !f30->has_led)
+		return 0;
+
+	for (pin = 0; pin < f30->gpioled_count; pin++) {
+		if (!rmi_f30_is_led(f30, pin))
+			continue;
+
+		led = devm_kzalloc(&fn->dev, sizeof(*led), GFP_KERNEL);
+		if (!led)
+			return -ENOMEM;
+
+		led->fn = fn;
+		led->f30 = f30;
+		led->pin = pin;
+		led->cdev.name = devm_kasprintf(&fn->dev, GFP_KERNEL, "%s::led%u",
+						dev_name(&fn->dev), pin);
+		if (!led->cdev.name)
+			return -ENOMEM;
+
+		led->cdev.max_brightness = U8_MAX;
+		led->cdev.brightness_set_blocking = rmi_f30_led_set;
+		if (f30->ctrl[4].regs[pin >> 3] & BIT(pin & 0x07))
+			led->cdev.brightness = f30->ctrl[6].regs[pin];
+
+		rmi_dbg(RMI_DEBUG_FN, &fn->dev,
+			"%s: LED on pin %u, on %#x, brightness %#x\n", __func__,
+			pin, f30->ctrl[4].regs[pin >> 3], f30->ctrl[6].regs[pin]);
+
+		error = devm_led_classdev_register(&fn->dev, &led->cdev);
+		if (error) {
+			dev_err(&fn->dev, "Failed to register LED %u: %d\n",
+				pin, error);
+			return error;
+		}
+	}
+
+	return 0;
+}
+
 static int rmi_f30_probe(struct rmi_function *fn)
 {
 	struct rmi_device *rmi_dev = fn->rmi_dev;
@@ -386,12 +488,17 @@ static int rmi_f30_probe(struct rmi_function *fn)
 
 	f30->input = drv_data->input;
 
+	error = devm_mutex_init(&fn->dev, &f30->ctrl_mutex);
+	if (error)
+		return error;
+
 	error = rmi_f30_initialize(fn, f30);
 	if (error)
 		return error;
 
 	dev_set_drvdata(&fn->dev, f30);
-	return 0;
+
+	return rmi_f30_register_leds(fn, f30);
 }
 
 struct rmi_function_handler rmi_f30_handler = {
-- 
2.53.0

