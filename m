Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761720;
	b=gVBgfD/UhHnJoeCfEIIm2Kw7zKS6slAKs7HII3SCXvU1E4uBmfYu8L7Ve5ScyvjYw8iR
	 IfjiIvkDi55Bm8wOPeXZld1J9J5Kk1nj5zTpUgHgFhSYg67UBVXEUzGdVKgvnBxapgq54
	 SsNhqBDEVAflTLSUdvgtonsina1byLSDjqJ9PKrnQQzqfR5Tz2v94D5Lr9jREmySuxA1I
	 GEELJxFHujqmVTKPhUtviBpyKRAUxrfKxprk4R51rOQ/90EDFDbMHikrjzY0+e6wtKbc1
	 6Bq3kSQVu14IO3Q1vAPhV5znXIpVvY8njtUJWU3BkwNKH4Q1imFOxAtrXv09Weo7GHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
	b=C9OBKtuVSGjqYGY8dr4bFOGFrSMgoQuzn+8hlhklxjcE59O7alKpl37Use4tRBOEllcT
	 uj4DDUCQsRfljpPhSI8sRjSVYkmvcRd/AlXS8Pzqczz8RXj66a7KgLaOgQniQ5imkU3D5
	 K49qlQDcNgzuTbuQsr4tbIvQ7sBMfJP8XbZ0EAv3ehQ+DVPdjbzmGlBcHvNL0tWYoNG1q
	 R6ZJzeOEsKa3Sn7Uc+31QZMcSVSdgAHN1iiik4zuPQd2YpSeuK4oGOrS2kJXf3mTbRd8v
	 qs+AeK3T7Lx1guxrWDGXQtbRRr+mL4XEDRr/p7Lqs+SCteNwfdu757b2hxlINTHFqug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUPF7nI;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B5A606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B5A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPUPF7nI
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so28248215ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761720; x=1798366520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=lPUPF7nIaB3Kly8Kq55WEZj0CQ3dZMbY4xZm1GgjFH0bJi9Yw+mHUCwWVGk34GXhPq
         YHu/UExRSf+64zmY1h8a7P1PpdXzLcPrE7idTKAG7P83iEkbDChxI+05JybcTPlB8HXK
         4f7KXTLmGvJZlJm8sgty16d4YFsdMLhjtH3GqZJBDj71PKA1R5eM1VE/y/WmReixRF3Q
         HJ2kiaAxTAK7gHaDxHYA6mtJ+fOlHcggsD6hLfY0CeZj6byvcmJR0FR7fDfHrIJZD1Nw
         uZ317JlPgfdnhMMMlz516hmYuYng4hw3zHW9ybu0GZtN3hUs92LoTTsAoyBB0lCz6MJb
         Tp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761720; x=1798366520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=WfxBlJ5sXE2Q6b8OmTvV7jEyv49lM0VVbH66hLoVDZMPmGlMPjAGPCxqaUu68BiK5z
         EFczzq7WcXkOBxilIytSGbX/mZ/CLR6ZBOC0FKV75JdaI7jf8QZTuXU5qvTQtJm/5LTP
         HhE8v4b0veSPa4CmlLGTthCzEqLzhFI8pHKa3jvZeCzceK6K+r5sc3y2YCmFytJxz+FA
         +r5gMihurGbpd3LDDSFdQLs3UWUc4BFhDD6rLhbNmvzzMgA+1INm7Ytk2kFGZCjhs+Zz
         b+Q7n3N0kG2jcWhw696qEfTh94LVwEY/O4rbSv/4wpUuunuqmI5E5iRQO00JytjysLGo
         SEDw==
X-Forwarded-Encrypted: i=1; AL+hErF+0bHVXf6EX9jiW3mNo3RRqEpuFxwE3301GBZTb0BMA5PVRskDGOV6lMNQsS8QbWVmI2KvjN0nkCkcSt8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqzBrOjDMAcu+1m/T7GYnzoYjhDiYAii2Om4mAA03rXEPCq0q3
	ILlVPkHcIQwxBqrx2UlAdt9T16dt+JiCR40fgwCfhgq+wqQ9g2K0Hhjr
X-Gm-Gg: AZFdTZfFFZUty2ljYPOGRbLHHAtgsBo/49nCIvCDvcYVaD4xdM8MsfLX/2QLLKEN5Qd
	1kCfZMi6NwRWFaUfokuK7a5a4z4JOyNPJouwOrgwkVUDQdSUmCNUq+4u2hSGf/3KnDW2/CQ8ByT
	e+zvs/+xSpCqRseUcE4P/ImPIasrsLifEG+ipgCzJ8UjYyhS2QowLdhQRxHhOg1VLSqZ+Mesfp8
	6TEp98uzYAieYX+UHKkFcCirvr/0MBh9gW9HFVYqF02ubYX+qH8yolfLyYF0lGzHGTNRuIfIwqC
	5rinSQKCfn0JdAAIK0G9aDfUaVbWmwRIouTlxmy63uJiLqiaZK0wmMgMJYocLLjpTE9Vhv4I//8
	9/0Rrk9+x5RWyuAnZqyfO0JX6I6kSjmWiZshT4QJim0HDoTGfj4gDdeCYGZwWamlAjpPy6yQCay
	/GN14D1JC09bEkPIaOF91VyQGUWTonGgV8zCf9bVdUed+vUAO0TQq3DYIf1scF+eei6MfS24N/W
	biW0zMmebudskTWJvUHHDKhmc+gh3zsWcsEXIegMxhCRIxUkDmanR3+kXDekIykHj4/PrCf4l97
	wuz2h4DtlchRxEQc/sy5HfDVdWo1buBk
X-Received: by 2002:a17:903:388e:b0:2f6:503f:9141 with SMTP id d9443c01a7336-2f6503f917fmr16086325ad.41.1797761719595;
        Sun, 20 Dec 2026 02:15:19 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:18 -0800 (PST)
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
Subject: [PATCH v4 7/9] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Sun, 20 Dec 2026 18:14:08 +0800
Message-ID: <20261220101410.70485-8-cyan2254650260@gmail.com>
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

reset_gpio_probe() hardcodes fwnode_reset_n_cells to 2, which triggers
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
__fwnode_reset_control_get() for GPIO controllers whose #gpio-cells is
not 2.

Read fwnode_reset_n_cells from the struct fwnode_reference_args passed
via platform_data, falling back to 2 if absent. Return 0 directly from
reset_gpio_fwnode_xlate(), since each reset-gpio controller exposes a
single reset line and its ops ignore the id argument. This also avoids
narrowing reset_spec->args[0] from u64 to int or indexing args[0] when
nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..34020b0f55 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

