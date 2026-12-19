Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675184;
	b=irWXnriRPPSmXK2C8TsWe8lkiUaDirXryHdqgvFM59rOuyOfc3SqAgz/A5OalBXj8bzE
	 zjnTFCQopUjl5Z/BBoygXdvb6ev8VZN9z5Ygwu1WOaCx5Fr4YqQojBIp1xWrag555kV+F
	 c7fjXCkjooC5uNjc+BjrA8lGzPApybssi2MjXOuR+E61g7f3B1xrtBV56hYnWx5yZAUvU
	 YEo+Uw9wez56XFJmUnw5oaoxky+N04Uxsn11NREyZv4NCJ0pzGN3D5qc82g/A42e2y8w6
	 5lsPKjYd0qxqArv6yRW0LPGgEB1hyMxTysfHi7BNeclu8MGgN3hWeuPLakIQoklGHow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
	b=11E5kNJCKbD6RTg9ndFTOonFDG/fLNldx9WPF3y/0T8+uGyn9O+EK2KRzFaUlA8lO6Eh
	 WZMK/0Z0IBzWd5sTALFhdQye5yb+MS/lqwNOgAMHVsMj/PuQjI8GEVhhTy1EaaSybtqh+
	 YVU3ZF/+KCnDxLs/LULLjdFvqvBaLtc4eJ8CljOgeldsSXNOzIHdQjeujOVXgxG9v6MvW
	 pAG1SzU4pOah+1c5zLIbQWEN1ruA3mWcdWF4FPVlBF08KTioGHHzWBqgKB84pFpl0z1g3
	 0YJMEGWeXWMxf0lGyeMtnDKLUXTVV+liO2awezCP6YMFxHCkW4qmQKxca1nf7LZHy+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4F8606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4F8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6xv9aYn
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1766237f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675182; x=1798279982; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=h6xv9aYnbZTBhht/w3BwaANHYGIVQT74lQODHazyaWrkRz2fLnGtb5PqrOGjgPJPJC
         hcvzGseS9jvvqg/789ex+7LF56czIlEXIlKoKHfjWP2k0GAb0I0f0j+u/hV4hGodidTA
         YEOgepdhMm4Jb9ErDt0irAkiB3jkYl0x4eTdGJ/WT8NWeHBXVgLZnX/owZz6CdJKUx6h
         qJedPDvbse9NILOfjcP28svrqaaQZrOJc1y2mvNq4wOiRWX7f/SM27tF11tsi0kgdWaj
         JuE3p+vHC4Ju4jZPASiND0Zg6IefgzPQd6SJpXvYOCFBKJuk7eeoQClQipk15NxMODwX
         +vrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675182; x=1798279982;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7NpCANxYXT6Dj0Vvdp8xwMFz72+cdC3q9G5MzbQ+Xns=;
        b=jY0W9MEcls7GMV2Lyo1XAQ5T/tgS2p6kASa/L+aymSDlAckTvwHm6gYPYTJ4PHa3lB
         fk8Vr3HyFDGqVF14VRS2VlrCOp0wpu7rO1/19VQmdaNzhI4tnmXCYe+T4g9IQk/XK4Bt
         IQH5iHGshLpE0WqikyAmx4LWieTYEkA90X8TirJAwgJXz4EcbHOsoGj5tIypujaHuUlN
         3FmgCzlrQk1LACIum2tlb0HIPvRLZrxRJD0/vB0awfIlyoPSklAnoIYNnn0QZKbno7pv
         1CWoKBQX3oxgxcbiQk7AeIpG83ZftMkQl2xWTlZrtoLTwtXw/hRjdGKyxPkMk290ZgMP
         g1oQ==
X-Forwarded-Encrypted: i=1; AL+hErE6h0yh7o+68yJ8wyeMpIGyEJtNRt1+0pP4q2w+g5aSdX3o4noJEjkImx/lBg8ok3CNoJ6Bzs4Ccv9Ax84=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRVccN8UM+IYn+9b1dr1sfqxGcCk4gK8bDoq2rbqLjyRyshjaT
	f14nJMPlPPfAUMAms9V32GkjORyJXu6x2HNS1LrsPrSgs4KgimASfOA6
X-Gm-Gg: AZFdTZeboWnvbpDwzQz2aIpNpXzkdxElLDI8kFBr6G+CM85tAEdmDjKD8UYGS2NIeJe
	Ez5lx4kJzch8DCHkT+wrz3Wq+Eu1sRb3lKgQvuzSa3xPYjpAL0cAU3YkEWYyRJplbOiIkZOVQmf
	G0T8crmz8MUSkLzGWeC5+1nBvsqYgk8HLwD14VqAo6FuXTn53V4CNSVMs14SJV6SQItWb3g8192
	eWygaOlpEOt3KGga1ZmQb1RAVKB98Eib+hNlHNLZl9Okg9kherbejTtRCKyq/pNiw1O8uh864lH
	n+FrYb316tK7Tt6FkW+LT4r1HXDbdOf9r01OxeP4pCkIAEYZ2moIFOe1m2691fsVNuTye1oQUUd
	ZTKW0HZ8ENx9WVJO0RsLh7pvcCeB6d/XYuPMgy5Li3B5DCYc0hCppMJPfi7GBTAa1fqBdBumt1D
	LM3cXy8Te23+r7hWFy4LS4cWNYbEVSszENLTzf1cdRfYJ4vOzz9GkiAl4bpWhpxDQ+OoeyoRo7v
	FUB3KoqfCJjsp4zQVB1Y2FQJnReVn0PKSa4UzYOBJcBRzaNgorL0YyHJDSxVVzZJCKcXenNlCDl
	DHYBW2mLJIYbm3PZO4Mmd6d3AtIKD58vOhAzqkC5N+xwckaXba7glIF/tmvZuXU5zfaor0tKCSM
	C6ONM
X-Received: by 2002:a05:6000:3106:b0:4eb:79c2:7d75 with SMTP id ffacd0b85a97d-4eee17f58f9mr2140315f8f.29.1797675182504;
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm2842586f8f.43.2026.12.19.02.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:02 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sat, 19 Dec 2026 11:12:42 +0100
Subject: [PATCH] Input: rb532_button: don't configure GPIO direction during
 probe
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-rb532-button-use-gpio-as-is-v1-1-3fa0c11daa84@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MwQrDIAwA0F8pOTcwY1dwvzJ6qJq5XLSYtgyk/
 z7p8V1eA+UqrPAaGlQ+RaXkDjMOEL5rTowSu4EeNBsyDqt/WkJ/7HvJeChj2qTgqiiKIXoi6yY
 32wh92Cp/5Hfv7+W6/rsZSKttAAAA
X-Change-ID: 20261219-rb532-button-use-gpio-as-is-cdb22394963d
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Linus Walleij <linusw@kernel.org>
Cc: Imre Kaloz <kaloz@kernel.org>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Since commit 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO
descriptors"), console input does not work on the RB532 board. The
GPIO line used by the button is shared with the UART RX signal,
however the devm_gpiod_get() call added by the commit uses the
GPIOD_IN flag which in turn reconfigures the function of the pin
from UART0_SIN to GPIO and this disconnects the RX signal from the
UART.

Use the GPIOD_ASIS flag instead of GPIOD_IN to avoid changing the
direction of the GPIO line during probe. This restores the previous
behaviour such as input is working on the serial console, and the
button still can generate input events.

Fixes: 42671e9c1e40 ("MIPS/input: Move RB532 button to GPIO descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
Verified on RB532 and RB532A r5 boards:

  # evtest /dev/input/event0
  Input driver version is 1.0.1
  Input device ID: bus 0x19 vendor 0x0 product 0x0 version 0x0
  Input device name: "rb532 button"
  Supported events:
    Event type 0 (EV_SYN)
    Event type 1 (EV_KEY)
      Event code 256 (BTN_0)
  Properties:
  Testing ... (interrupt to exit)
  Event: time 6625.620273, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6625.620273, -------------- SYN_REPORT ------------
  Event: time 6625.730257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6625.730257, -------------- SYN_REPORT ------------
  Event: time 6626.390251, type 1 (EV_KEY), code 256 (BTN_0), value 1˙
  Event: time 6626.390251, -------------- SYN_REPORT ------------
  Event: time 6626.500257, type 1 (EV_KEY), code 256 (BTN_0), value 0
  Event: time 6626.500257, -------------- SYN_REPORT ------------
  ^C
  #
---
 drivers/input/misc/rb532_button.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/rb532_button.c b/drivers/input/misc/rb532_button.c
index 63aa1190b806..b6164e5ef07e 100644
--- a/drivers/input/misc/rb532_button.c
+++ b/drivers/input/misc/rb532_button.c
@@ -72,7 +72,7 @@ static int rb532_button_probe(struct platform_device *pdev)
 	if (!button)
 		return -ENOMEM;
 
-	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_IN);
+	button->gpio = devm_gpiod_get(&pdev->dev, "button", GPIOD_ASIS);
 	if (IS_ERR(button->gpio))
 		return dev_err_probe(&pdev->dev, PTR_ERR(button->gpio),
 				     "error getting button GPIO\n");

---
base-commit: 4d9765c05ced135d791044b37822c17e99acfc69
change-id: 20261219-rb532-button-use-gpio-as-is-cdb22394963d

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

