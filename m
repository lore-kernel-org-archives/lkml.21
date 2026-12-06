Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577659;
	b=EceqnULgJSiYHfkcIfrjDCeX5bmvW8PiZU1s7dTuCu6meXuDbXciWoso2NliMeWx24la
	 h4LFN1fLEfQsAlY0rgyIc4EQgrrziM3Q+VXZ9qfJpRUfWuDxEgKjTh1S7rUyLPSf8WC4S
	 gVeVkAQuod0tdEMW4owKorQxE/fe/7NYIWPjY7Sm41Z0SIL5DdB+2LANP8muXTyuItEc6
	 qpa3VEtAZvOPRR6ZQtBuBK3NJ5fmN5XuWg++GHFUzE9HW9E31UZY7G3J6ISVS5KGvnQur
	 qhCuEgmR2yGy8CTtBWh/SZM1xJEX5W8MELqdx6Aun5zHliZVukb6uCquSjpRksHiX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
	b=qzB9kYa+z3pyyXAGaFt0h1LG6haSKSObK1Kj2KwJ97NrgaICZ97ZCgeXEzP5tChEorr5
	 SrUkr7GLTFRo/zdio8DOsQ/jFKHc2sEMSt+Fv98PpZGwA5oRFoE1FLSxJUnoSOXG0qV6T
	 +Fi5S3BwkSOrNzb6UfbxAcKRVvydJyUrCmAWh6XVqfaB3vfbeZze/9SgSHsbeMQph3lc+
	 PTdMJe/F7LDRcZ+YHCwi3GGKZIdZnPbnoceytAevEWQ0K+htsYrJC0Tzgm61bXlXN7KKg
	 KTvy6h4rFlVWz3hBtjiD3VQrxZ5JV3MO+UoRu0gQkR18lgju5BLfzKvFLZ3CsXj//kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4t9w83X;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F3B606A689
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F3B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U4t9w83X
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-387504b29bfso8013555eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577658; x=1797182458; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=U4t9w83XovgJsJKKTZwvLk5MvMGbj45CjJ96Y6XAN9KfoIP1SzRGUDh2x2/dSDEX3s
         r5ADcDMc8ihymbHAUPh2Jkra3s2d4oKMZbpv9TxxXZvR/2LSQ4vO5mzq9zsptrofw8Hu
         2c4pYr2iAyPGM2Mme8Cr21xCmM7Nsr9kKMCCiYYMVckODD3FAXD12WSznFswg3u1yxMy
         oBzgjfVBheEppfHbRZZnqcz+XGVc9yVaNUT/uiynkJ6mTaE/jqcY0/RcfUw4lU6yo5B9
         DvHKcYqW0HW55/IAeThKjXB8Vck8X7yUgU3+xY86a7kMZ3uswwVmDa6txreDmMEzoCUm
         ZDiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577658; x=1797182458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDbJnPdDVAfXL6yXGoeJhdnPTFsNMDbg6XymwZs7vMI=;
        b=oLp8kmRrD/dQ4sD3KBGvAeph3rvfPPc2H2oe/uG3sZG0eCMEDsjy5B0B43dNx0Ll8K
         LO259KE6Qzb1I487IL889YMtVKRhq223iCcNSDf7EmIab7wwn4dLUjJ3TPHD7BYVciCs
         nCm6FwkDPhFanTCd3VE7jM5LLvue8jvrS1XUinLw6a9Z1Vc3Da1QvNN4Plrnn+0UOPZd
         tbVZcUoblvm55RYZM2gm1zRQ6hrZgRxqGGsM/jKUlOfjn6NL7OWsFDaW9JQybWL6Xyz9
         R1QR9GmXDw3CvU2JMBHMGnG1+FVcu6Eo9Wo4dKe8F73+pTtX3vaoHAUw0kXQFSOLq4gr
         Dasg==
X-Forwarded-Encrypted: i=1; AL+hErFfV78P+/DyHAyO0QlWzgfCDExr+RaHPLuqAX6IjvZJnpfUr4zGXQBjnESM1as/i30qMC9/1h8n1o04tSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH01AunGRWSra/K3VCM2fX9v3Xz+VinkDrGhCZZah686Jnl9G/k
	dHnXZRQdnlww+fxn02A9KBYIEpASiRvpGxcITNQmyPSx9Hu3b4i0VEzOPNsiZLpjfwt46gaPga6
	BnundYgL7Zw==
X-Received: from dybfc6.prod.google.com ([2002:a05:7300:3e86:b0:387:4aa3:f8f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:8311:b0:36a:1709:458
 with SMTP id 5a478bee46e88-387521653b8mr7971337eec.27.1796577657829; Sun, 06
 Dec 2026 09:20:57 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:50 -0800
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172052.3906812-2-irogers@google.com>
Subject: [PATCH 1/3] pinctrl: apple: Set pinctrl_desc.owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: "=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?=" <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Sven Peter <sven@kernel.org>, 
	Janne Grunau <j@jannau.net>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

pinctrl_init_controller() copies pctldesc->owner into pctldev->owner,
and pin_request() / pin_free() in drivers/pinctrl/pinmux.c call
try_module_get(pctldev->owner) / module_put(pctldev->owner) to keep the
pin controller module pinned while consumers hold pinmux reservations.

Because apple_gpio_pinctrl_probe() omits initializing
pctl->pinctrl_desc.owner, pctldev->owner remains NULL and
try_module_get(NULL) silently succeeds without taking a module
reference. When built as a module (CONFIG_PINCTRL_APPLE_GPIO=m), the
driver can be unloaded while consumers are actively using its pins.

Set pctl->pinctrl_desc.owner = THIS_MODULE.

Fixes: a0f160ffcb83 ("pinctrl: add pinctrl/GPIO driver for Apple SoCs")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing struct
  pinctrl_desc::owner initializers across the tree in preparation for
  follow-up __must_init annotations after v7.5-rc1 lands.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/pinctrl/pinctrl-apple-gpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-apple-gpio.c b/drivers/pinctrl/pinctrl-apple-gpio.c
index f903d29e8344..a2663d8b05bd 100644
--- a/drivers/pinctrl/pinctrl-apple-gpio.c
+++ b/drivers/pinctrl/pinctrl-apple-gpio.c
@@ -496,6 +496,7 @@ static int apple_gpio_pinctrl_probe(struct platform_device *pdev)
 	}
 
 	pctl->pinctrl_desc.name = dev_name(pctl->dev);
+	pctl->pinctrl_desc.owner = THIS_MODULE;
 	pctl->pinctrl_desc.pins = pins;
 	pctl->pinctrl_desc.npins = npins;
 	pctl->pinctrl_desc.pctlops = &apple_gpio_pinctrl_ops;
-- 
2.56.1.915.g69d5ec7298-goog

