Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319215;
	b=gVXslmaFXTwohyzwDGOPmUsDx1Ur+vw8HAXp0cRzWwkSoWHcrn+TaYoXoVaGXBIiuW+3
	 jYdDHuYfuxdcOhN6OIpEdSe6PKn9W2oUPTw3LWE0IRhJriROXhj9+YBg9V+VCqT9cGFkP
	 7FHbKLxSma7s9qoNLWLtnFzmApEX/A9hQU16WzpAdCzBqgeH908AeoniJFxXRnbZAwKZa
	 fI1Rslofb6K5VIMcPzi/v9A9SW1z4fnc3UgDmRrJUcZYmHmllUbNR2sfG0e3iW9fa8y8+
	 3M7jmJZ5ifqLLMqdzFxqCGR3ABmYmeAhO7FSeS251ICgN/MOUBGD7Fgt643MzjRNndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
	b=u+dBJKyv4PJ40EgV93OQAlx9kH5rNereL9xJg84Ax+X48gH3tpey16kqogOESxAyuzb8
	 Xj/z8V6tGQwj4/YZEr7Bhjss7HrzBPdQo8WAPOsqMeLtQ0LqSsEOf7F7ebVx70pnOTg8f
	 H3Ut+PJhekFR75t/V7O/BJmfqHQ58DH61ihxd/N8SfLtABBXoj2btiCU9fFToWowGm/Dk
	 Wc3QIuva0INNOjTrPjR8nXfM3cfm5fO6DP9UbE4Ss7Ml2GPTOsPG8hx2mYINLHuggQVS+
	 RJ3+zwhc5XkxsRSuXHGhcFbrW/GcB2V+NexJCTFeVIuNkyranrfqk5YihzVKVGVH+ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN4Ji4Y;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4FF606A684
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4FF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kUN4Ji4Y
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so239015e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319213; x=1796924013; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=kUN4Ji4Y0karxTz5iqAr9/D+6jhbvAynWWRp0m1olJtD6dlGuuSzeYpt+mvmNcmuyl
         khU89ZB1eckywNgqO7n9vTRGGRdU/LGnTz5WB+dvtRkjcx+om2buhDemCQyRwUBqR4t5
         WzLRtwxgH4EhoHaRXblYrzUY6bfPZOdbtRj/gHx4IEEwzXUOhWhsjT7lxHbDis7a1+hz
         kqc1wwpotbEFZ9l+Wxb12PTLgC/dWdN6SSrflEwzMuHdbpG/8NLijSPr6wcY7akarufb
         ceo1GCPiIyBNEIUBpMJSGidoKxrJZmLzEoWkA6dP3bzM9P2RHu5lJCtJm4CJSv/qwl4B
         reHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319213; x=1796924013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9SkXSIflOawN3cmSCYDpAkbtmgIKCoseJjajaxAK5o=;
        b=s10stY2CQ/sV6usBSMV5e26MVGcdllZwiQrpsaw+znbdEif/21DZaekuJ2WAR/OIvl
         r6wSTdcN4FXQogGvkOoX+aYtmpNAF6jjeMGyE+fKuuSn6aPNb3r1a7aJCMcMGVucJ3u9
         CnyprL8zPT8KsvjLKcdt19eAf1Xt7FGfz6ZmgNFH5jTmZ5YRjHyVo6MRQM1cHXRtHHCH
         1JSBJaE4akEJ/xfMjdphV8K/269V2LZs4jjmMVgljBfkYm8N8T2tXNYJQXIA3stBSo2A
         /FqA4VSsEVduBD/4F8LDERKDGigcPs3gFs/3lCVmtUiOJNUSJ6A9YogjV/+zJb/4wzSO
         mbsQ==
X-Forwarded-Encrypted: i=1; AL+hErEnOaTu2bXobrkdWFGT4oaeinlAdHcgx57CkxlcOZF5wkPt7RJiij+z1eVtYrn6uEpDmG+2D+czLVl8lj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LovlmZA6HxWVVzWdFAE33oLUW2GUQVrLLMk/qJXeeMkl9g0vk
	KsYOToQY3EIYPVmv7wlmCY2DfxcVFeaOI7abB372KT4laLMzKgmc7BJd
X-Gm-Gg: AZFdTZes1iGqCbcmhETVWgR1z1GZ+aJoa1ab1hqMN6T7D+GLpp38bkcqeNrWirwMSnX
	aoKfrigY5udRa4l2J91xuUr0HV9v2C7zOm0ICLBv13lag84FJBLz5n4blEzv7yjj6hIl6NC8j62
	E4XVk8ApJ1YVoFgv5oHGfNR9DTcRxfITYvkOyuwpOonau3jdFi52qahqV8NQBJqrNfN6IJnIooa
	hnu+3slBJURygNNlD6HsgFBqC8lkrd0dSzvDp0YjbnbqvhkY52FxHfFYu/itriItXl+CSnBe+mI
	PUYBSBGFeTke18OM3NsWgo9P0KOMkCrFy6Uui6SGAN4/r278cdpfNL2+e/FKPWelxulvPNuNq8y
	LGFTYlDcoY0dXD4JZoS+/x6wKdm6UKFc7WoMu8kg70t847Cec+U9tBiuSS1P7MXi1uzjQIlZRTv
	78gROakKBJa3TwISxQ0GstW5SuoCs0nhwx+ydJ/eKzoXJM7WWS4S4TDmMa1KHxSwg20oMKLHDGh
	XQBDBDUyOWQAG1Qw1ARDzoc+booxI3m5WutsWGlLE5GYcRkLAm5/7dQD2hjgPtW4sP4D/9QTzqg
	6r/alqljUGxFTv25VxPQuiLKL66zJoE1eSw/ifPQGkmJW+t9mB6sDA==
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bb88820e06mr882698025e9.26.1796319213521;
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:33 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:07 +0200
Subject: [PATCH v6 3/8] iio: adc: at91_adc: switch to
 device_get_match_data()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1094;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=6/D9wcx7kB20KhDkUZTYcYG2A0XHXOEPOcFLF30Hulc=;
 b=HZgHmZbPLMXv788/BUcfkbS4VssDbyI+NievHCrNrhboNUspwB2+HHu4iJcWK5z63/QZh0NkH
 YAgoCrOYu82CiRTCw9nvF3P4jJ09B29O98F+Rg5up1uadBQZGBPVPm+
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

Replace of_device_get_match_data() with device_get_match_data() and
reject a missing match with -ENODATA instead of deferring the failure to
the first st->caps dereference.

Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 9e7fa4adfc40..9439eef7b564 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
@@ -1010,7 +1011,9 @@ static int at91_adc_probe(struct platform_device *pdev)
 
 	st = iio_priv(idev);
 
-	st->caps = of_device_get_match_data(&pdev->dev);
+	st->caps = device_get_match_data(&pdev->dev);
+	if (!st->caps)
+		return -ENODATA;
 
 	st->use_external = of_property_read_bool(node, "atmel,adc-use-external-triggers");
 

-- 
2.56.0

