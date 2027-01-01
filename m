Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770104;
	b=f2LMluk98/MDy1dJ6NW9Qn9h6UktENZPjrJTT9WhntYSHx2+1VO4vHfWxbZ2krImvkz7
	 BGvUJHZzhYzsXMxvnyiPy/2KT023jZxYy2qIIJPmk5NPYTFsQoYozCrIS62mXYmd8EgaI
	 9eiBDFh/GpTSGNdMGPGDrkRU1t0HKNF5c/unnsl5+D+Hj384byeQWe59f445Aqy+sNcx+
	 POFu0IaIoLcBxndARWb/YHLfzOK9dHq1DGuDQPF1e6dgK7Seoyp93LG9hIcZOikpvCDXF
	 JWEzAnaOODmqsXkDxTQiRCJF6JqseKbkHU5KjJETSOgw68v7HY8piYbdMNFzzmJpfxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
	b=OqRWyjbzX2TEnszjj+6n4TaHbTR111/GSZQiGufeCYBp2HXDapikVwdeY5/4S19fU+mH
	 0B6xZOyrHSEu/8F/Ak3vaXTyFweC1SrnJQ8QVag6to25/WRcy8SZJEnvSsH+hfLoT2MR1
	 0euyNFp2MMImmXj4qoNzDu4+JB1MSwvEwThsnvGILOopha6LxrUtc9zV7Lb9kvA/Hn0jF
	 h6fJOYYOUdp8TBHNjdnZoCCLyIk3EJR9YiqfuWuYWPvZf6c9H6Buf8uMTlTocTVbLHwHi
	 OQwLce0EovYcKJPN3RKUAD/oQ6HlNYOcmazg1o9NlD8sOGmId35K8QQ8l1aStFl+qqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LIy5A/Yf";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA68E606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 02:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA68E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LIy5A/Yf
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f59b2ae0f8so10608855ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798770102; x=1799374902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=LIy5A/Yf/WI/tfLL+uuM3a4ix9VBJ8BVFxHkHu/HCEUN70uvVfNGVN82vCBuu0W5s4
         67jp2GYC9/wzu6fOb35h7k2wGHRKMhoLYGg2mlO7jAaMwR4abVKRpKuN3bZstAe8gBtW
         epc+n3hdrBwuzRWVOIxcSShlD9xrjOjVKKd1N9vV6qUow4kwESKTKQYy6U0Vbe1UikLJ
         l5vz5oLNjlqnoCSqGOO9vr4lH8l0Rdm10WApDy0fz3r4HbLYEG3J0rVbHgEFTnenGj/D
         maTU/ly/6H75+Rh4kpSrVCzCuLyxkqVbnvUVKUmWOCIQnERGa/kSOaxSYwIv5c05dKAh
         85Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798770102; x=1799374902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMs9+slXANtS+fbuOxElRb1+decgvadi5oleIvYqBWo=;
        b=gLFe+WaYVuGR303Q+bzNyIKDI15d9tCdtg7jCaOZOm+Oozk0MUjN+R1+YxBcIPSFab
         5a2BlL7wBvEJD4XrUq45RHh1OFlAAX3OI4y1nV5MRtQWygSDlyTfLHZExKm3XCoXNoni
         2C/lJcqTe8HKYXmsJ5TUq62qCJHhLAA9CONUQ0vW2erppK0FiwS+J2o3mHVzsWhBdWjD
         wegFRewuY58StrfgFucO6NkGoXaMce3+EtUoFM9sFcY+AAeY/U7Zwue/ioPvBRvxHSjz
         xNS6XZi39j/EKDNHb7gC0i0Oyh3i9v5VEUcepDAHXchLB68OlvbRO1Hwy04Gcp7VkXzf
         5QXg==
X-Forwarded-Encrypted: i=1; AL+hErFL31YfEm+kU9BHy9qvgVlBaFXjUu51SwV0sVPwZllTrAyFDcMTku8tZ9CSz9nKJcnRYsaPftStYfZThcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs8iRBWRn3iHN1CWO2eeuTqMDR2m+hk1olPjHfbFJ1A9NCxF6b
	PR10JQRRK8iPf59XEOi7mixjtk/abg5TNUmB2pMzqmUfQD5NsqtlZnle
X-Gm-Gg: AZFdTZc02GoAO4H2HkuCbGVG8mY4W5/Xwl/6OoZiYELv+rnxOz/hYbbX9OYZWvqXUb7
	UJmCa/3vPw6ybopAWmmA6erY92JtHNvk4Qbk0hHE+UJu7Ffw4h6HOt1BP8AyI8jYTNeA2qLkBUz
	Y9Gpgn93AP9VhE/BHDFLeh/7h/ccKu40/XASXocL5Do9wCf0xSJktCa8HEWeTjGLZ5JjukNc0Kf
	NhMNxszpz42hXZfYAYVRAHrOL5L6u+UL3DSFgIw0uSdieUoGroZuBE8yIwldBLOS2LqkKqeRpos
	85TedckX1H9+1UGgNMy12xRbj/ix+bLNGxnUftqYbFML+Sf6ObXD/Uql329QkOPAcNYhxzoIpBq
	UeSWWIjBC/tvadX4/m4qZ+jnIw8v/4b7yBdQg5733sQepmaO8jDzXHjMbTEx9aDyEZ+gRBaVKWn
	CnzYnTQk7FVBRuEz126TIcHE++FfWxHNkZoy0H9TozMnRhvQrjHQqTWiZyV5HC9DzxAS7ZHCmoQ
	cEpdskR5zPG/tOGuHaY5ZZP1nSQ8gZrHMRDQDNNkU9JVBriWApiqLjtoP6kkoSgClYziaiyOigB
	1zEi7/NkmRDE5Ta7EvwhT6GFKz5y+NIl3rkcebqi7f/fblpJqlqDFNyYOjHbv+ghPlgmS+A=
X-Received: by 2002:a17:903:32cc:b0:2f7:2bb0:95e7 with SMTP id d9443c01a7336-2f771b01ebamr421520725ad.0.1798770102113;
        Thu, 31 Dec 2026 18:21:42 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f792a6050dsm188408705ad.5.2026.12.31.18.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 18:21:41 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: stable@vger.kernel.org,
	Piotr Kubik <piotr@kubik.pl>,
	linux-leds@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-kernel@vger.kernel.org,
	Junzhe Yu <junzheyu1@gmail.com>
Subject: [PATCH] Revert "leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE"
Date: Fri,  1 Jan 2027 02:21:38 +0000
Message-ID: <20270101022138.1392-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229110708.623785608-1-junzheyu1@gmail.com>
References: <20261229110708.623785608-1-junzheyu1@gmail.com> <b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl>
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

This reverts commit 26e15f2558f66b6747ef981df8054d0d92d01b60.

GPIOD_FLAGS_BIT_NONEXCLUSIVE is the deprecated "shared GPIO" path of
gpiolib: when the line is already owned by another driver,
gpiod_find_and_request() returns the descriptor as a borrowed pointer,
without taking a gpio_device reference or a module reference of its own.
gpio_trig_deactivate() and the request_threaded_irq() error path of
gpio_trig_activate() still call gpiod_put() on that descriptor, which
frees the line under its owner and drops references the trigger never
took.

With a line owned by another driver (gpio-sim plus a consumer holding
the line through the chardev) and two LEDs wired to it, every
"gpio" / "none" trigger round clobbers the owner's label, marks the
line free, and drains the gpio_device refcount; the eighth round dies
with:

  BUG: KASAN: slab-use-after-free in gpio_device_find
  Read of size 1 by task repro
  Freed by:
  device_release
  kobject_put
  gpio_trig_deactivate
  __led_trigger_set

Piotr has confirmed this and reproduced the use-after-free of the
gpio_device independently. The SFP sharing described in the reverted
commit message does not work in mainline anyway: sfp_probe() requests
its GPIO interrupts without IRQF_SHARED, so when sfp owns the line the
trigger's request_threaded_irq() fails with -EBUSY and the error path
frees the line sfp still uses, and when the trigger comes first sfp
fails to probe. The gpio-shared-proxy mechanism is not a drop-in
replacement either: it creates no proxy for "trigger-sources", and the
proxy hands out the real line's interrupt, so the sharing Piotr wants
needs more work on top of a revert.

With this revert the trigger fails with -EBUSY on an owned line, as it
did before the commit, and the owner's line is untouched.

Link: https://lore.kernel.org/linux-leds/20261229110708.623785608-1-junzheyu1@gmail.com/
Link: https://lore.kernel.org/linux-leds/b3b03e82-8081-4925-b645-7cf67bb26d4b@kubik.pl/
Fixes: 26e15f2558f6 ("leds: trigger: gpio: Use GPIOD_FLAGS_BIT_NONEXCLUSIVE")
Cc: stable@vger.kernel.org # 6.12.y, 6.18.y
Acked-by: Piotr Kubik <piotr@kubik.pl>
Signed-off-by: Junzhe Yu <junzheyu1@gmail.com>
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
---
 drivers/leds/trigger/ledtrig-gpio.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-gpio.c b/drivers/leds/trigger/ledtrig-gpio.c
index 3b3e686..fc911df 100644
--- a/drivers/leds/trigger/ledtrig-gpio.c
+++ b/drivers/leds/trigger/ledtrig-gpio.c
@@ -86,8 +86,7 @@ static int gpio_trig_activate(struct led_classdev *led)
 	 * The generic property "trigger-sources" is followed,
 	 * and we hope that this is a GPIO.
 	 */
-	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources",
-					      GPIOD_IN | GPIOD_FLAGS_BIT_NONEXCLUSIVE);
+	gpio_data->gpiod = gpiod_get_optional(dev, "trigger-sources", GPIOD_IN);
 	if (IS_ERR(gpio_data->gpiod)) {
 		ret = PTR_ERR(gpio_data->gpiod);
 		kfree(gpio_data);
-- 
2.53.0

