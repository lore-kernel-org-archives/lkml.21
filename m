Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271957;
	b=xViQ+7NFAcHtzgh4dKzgM0EM5a/3flTa2pRcN08fjuXkBMfoIPC0b9LbMQWZUJZNFNdF
	 8xuTZkZOGISnSKRO6a/zfphwd++/vN9QHordQkfc064KhCVGLLZ4+Xr3lmY8owCw0LexN
	 fGopUvQzzCg8O/EILr4zhx93E1OCn37fu25T60xVSTKixktdkIhKeLgQIU1+s2h01qH+n
	 PuFodOB1VacFB+uZSv4A7HGZQ8anHHqim0V+JnS3Mn75785QZERRyYAn3s8ANxeFjyzIb
	 87x9ynmFDPo459Aclcmoz2Z+xB8DZk7SuOLyqfjvgGQ/tuqszaOyzfLwiLD0VwOpUnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
	b=r+qDmBUqq+MQ0kOva64hK+vndPxlc50e2uX6KtN5G/ogRyO0BM+38bowdjmiPaVFXK38
	 Atnj2mb2x2p+OIvW7vZHTRtSLg1OZLcbxem2iwe9lCqD+wZuZCZaf6Mebw+7jACdxAruf
	 ugRi0Xej5/owJ8/0AuvAQdJDzLoTsImEDCNF1l0kTuVBw7wnLh2BlE9EeQ53Jh0Gs13Kh
	 XIdoXm86Nx6CKX5OZ9mFbqyAtOywDGqOqvLgZ16yJE1IzS8QDX9ru5WrUobheJbqqAfln
	 TPVtR8t/gpZ0ExnJkJOelmtQoAjVdTGoFIb/7EAoJZRX/hB18CkW60/iChAldFwlMqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4q+RZ2M;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB14606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB14606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4q+RZ2M
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1777610c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271956; x=1797876756; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
        b=h4q+RZ2M+Af60jyFhiwE02PJOsloYrQnZPRcIB5WiDLRlALbCmzdMEyVMPS+rBNKXM
         pc+RBuw4Gsm8WYu/dMbVLDJ7UQZ9Tkn7GbonHUXeDW4lb8gytt75u/iFRb7En4RPhQyu
         DHermHFu04tGDctD8hY66n7IC3f1k7Tm1IdAFPAMJo6R9MDdUMA0oR4LBBNLIPpuAafe
         B7VeQnCZIU68KJzl9vMYnLcCdOetoysrSB/u1dePV8sW+8cggj/vH6DisVLIxUqs/+xl
         YEkbufVxAz4NuRR0DxUv2JYJGGMsWQXpGFKN9ffewuRIXXcpPObRbVTtz53DNqllGz6s
         dnGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271956; x=1797876756;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAoCr99p1eJ9FyCgN37QaqQeCe9x201nPoIrIeJToPc=;
        b=Zfmop6s48l2yAWckq8Lv7RuKTpTiSLtPvPThMsFUr5aa2v+UvdnNB50mHBRdh5K3cG
         y/kU4FNo7dIaUKp8BPFE7u3hpkGzZbxrjRpVZPE3J1s1YssUOa4SiNBZ1suPMmqRqGa4
         Nz2b/wUmCFRn/4tjTzS8zI5pg9Q5hkMxkDjE/7s1okNbatSDcwQkhxZMk7L290zw/88u
         Y5d2DipbZBx2tYAXItVMof6Nk+R+J9Syevkr4YkzdEQAh6QhXxJ50TYtgEJJP98X8n0X
         tkuM4QiSEi/s052TMgA/jhtWKghyaoro0vrR6SLMGn3jDeMtMDFGmp8c+3n4cipc972q
         lXHQ==
X-Forwarded-Encrypted: i=1; AL+hErHj7EHkTmtAaE+WqHOQG18GLP6onNQxhci1LF0tzraaEIoigRSnol58ioYC2Nb+Isuz5j1yC6GU805/HZ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dZ8DEhNhOHj371P6ephJlg3xM3jOr/kfqEkLRFGqnkh7SuNIy
	TC02wArbdzTdFI8Ku+hO+fwIHkNWQ5itgxBw/Lzxoe3LCxh1lXsDhn4VT64HVRATaSluJbQ95yj
	wv8u078+WJA==
X-Received: from dlgw15-n1.prod.google.com ([2002:a05:701a:cc8f:10b0:1b6:27c4:9f76])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:699a:10b0:1b5:4b48:b9ee
 with SMTP id a92af1059eb24-1b6252bc7afmr4902233c88.26.1797271955827; Mon, 14
 Dec 2026 10:12:35 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:31 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181231.526268-1-irogers@google.com>
Subject: [PATCH] leds: max77705: Fix wrong container_of() member on multicolor
 LED paths
From: Ian Rogers <irogers@google.com>
To: Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, Dzmitry Sankouski <dsankouski@gmail.org>, 
	linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In `struct max77705_led`, `cdev` and `mcdev` are separate fields rather
than a union, with `mcdev` placed after `cdev`. Two multicolor LED code
paths mix them up and compute out-of-bounds `struct max77705_led`
pointers:

1. In max77705_add_led(), the RGB branch calls
   `max77705_led_brightness_set_multi(&led->cdev, LED_OFF)` instead of
   passing `cdev` (`&led->mcdev.led_cdev`). Inside
   max77705_led_brightness_set_multi(), `container_of(mcdev, struct
   max77705_led, mcdev)` subtracts `offsetof(struct max77705_led,
   mcdev)` from `&led->cdev`, underflowing before the allocated slab
   object and reading garbage for `mcdev->num_colors` and `led->regmap`.

2. max77705_rgb_blink() is assigned as the `.blink_set` callback for
   both single (`led->cdev`) and multicolor (`led->mcdev.led_cdev`)
   LEDs, yet unconditionally uses `container_of(cdev, struct
   max77705_led, cdev)`. When invoked for a multicolor LED, `led` is
   shifted forward by `offsetof(struct max77705_led, mcdev)` and
   `led->regmap` reads past the end of `struct max77705_led`.

Pass `cdev` to max77705_led_brightness_set_multi(), remove the unused
shallow copy `led->cdev = *cdev`, and split the blink callback into
max77705_led_blink_set_single() and max77705_led_blink_set_multi()
matching max77705_led_brightness_set_{single,multi}().

Fixes: aebb5fc9a0d8 ("leds: max77705: Add LEDs support")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build
(which flagged the underflow in max77705_add_led(), and inspection of
`struct max77705_led` uncovered the matching bug in
max77705_rgb_blink()); Gemini helped audit the warning and draft the
patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
exercising max77705_add_led() on an RGB OF node and the multicolor
blink_set callback with a RAM-backed regmap: before the patch, KASAN
reported a slab-out-of-bounds Read of size 8 (384 bytes past the
832-byte max77705_led object) followed by a null-ptr-deref in
regmap_write(); after the patch, both paths succeed with zero
KASAN/UBSAN errors.

 drivers/leds/leds-max77705.c | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/leds/leds-max77705.c b/drivers/leds/leds-max77705.c
index c5c0ce749277..a46a47dbf8e0 100644
--- a/drivers/leds/leds-max77705.c
+++ b/drivers/leds/leds-max77705.c
@@ -35,11 +35,10 @@ static const struct regmap_config max77705_leds_regmap_config = {
 	.max_register = MAX77705_LED_REG_END,
 };
 
-static int max77705_rgb_blink(struct led_classdev *cdev,
-				unsigned long *delay_on,
-				unsigned long *delay_off)
+static int max77705_led_blink_set(struct regmap *regmap,
+				  unsigned long *delay_on,
+				  unsigned long *delay_off)
 {
-	struct max77705_led *led = container_of(cdev, struct max77705_led, cdev);
 	int value, on_value, off_value;
 
 	if (*delay_on < MAX77705_RGB_DELAY_100_STEP)
@@ -73,7 +72,26 @@ static int max77705_rgb_blink(struct led_classdev *cdev,
 		off_value = 15;
 
 	value = on_value | off_value;
-	return regmap_write(led->regmap, MAX77705_RGBLED_REG_LEDBLNK, value);
+	return regmap_write(regmap, MAX77705_RGBLED_REG_LEDBLNK, value);
+}
+
+static int max77705_led_blink_set_single(struct led_classdev *cdev,
+					 unsigned long *delay_on,
+					 unsigned long *delay_off)
+{
+	struct max77705_led *led = container_of(cdev, struct max77705_led, cdev);
+
+	return max77705_led_blink_set(led->regmap, delay_on, delay_off);
+}
+
+static int max77705_led_blink_set_multi(struct led_classdev *cdev,
+					unsigned long *delay_on,
+					unsigned long *delay_off)
+{
+	struct led_classdev_mc *mcdev = lcdev_to_mccdev(cdev);
+	struct max77705_led *led = container_of(mcdev, struct max77705_led, mcdev);
+
+	return max77705_led_blink_set(led->regmap, delay_on, delay_off);
 }
 
 static int max77705_led_brightness_set(struct regmap *regmap, struct mc_subled *subled,
@@ -188,7 +206,7 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 		cdev = &led->mcdev.led_cdev;
 		cdev->max_brightness = MAX77705_LED_MAX_BRIGHTNESS;
 		cdev->brightness_set_blocking = max77705_led_brightness_set_multi;
-		cdev->blink_set = max77705_rgb_blink;
+		cdev->blink_set = max77705_led_blink_set_multi;
 
 		fwnode_for_each_child_node_scoped(np, child) {
 			ret = max77705_parse_subled(dev, child, &info[i]);
@@ -201,13 +219,12 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 
 		led->mcdev.subled_info = info;
 		led->mcdev.num_colors = num_channels;
-		led->cdev = *cdev;
 
 		ret = devm_led_classdev_multicolor_register_ext(dev, &led->mcdev, &init_data);
 		if (ret)
 			return ret;
 
-		ret = max77705_led_brightness_set_multi(&led->cdev, LED_OFF);
+		ret = max77705_led_brightness_set_multi(cdev, LED_OFF);
 		if (ret)
 			return ret;
 	} else {
@@ -219,7 +236,7 @@ static int max77705_add_led(struct device *dev, struct regmap *regmap, struct fw
 
 		led->subled_info = info;
 		led->cdev.brightness_set_blocking = max77705_led_brightness_set_single;
-		led->cdev.blink_set = max77705_rgb_blink;
+		led->cdev.blink_set = max77705_led_blink_set_single;
 		led->cdev.max_brightness = MAX77705_LED_MAX_BRIGHTNESS;
 
 		ret = devm_led_classdev_register_ext(dev, &led->cdev, &init_data);
-- 
2.56.1.987.g2ec0ab4260-goog

