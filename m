Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690276;
	b=aTYi+UA4a0ofQRLts7CA0qqq2nTfS/eIVxRv5cW06s77xLzxOJ6U21ma6BIwPX/OwIyT
	 T/LCCpKX54qlP2OJ7vXjH2/W+xmgawb57KPo46OZPlvQPR45VaFSeM8NhfabbmGNO8uq9
	 nP1KFXvdDpqF1rfDzsOBLrAqaxyJZ7AJTxs/0vKHGsMt8hB/stjuDiQdtIvFRlln8i74H
	 lpd+2P+PpINio4Du3pnPAX42dBGGtR9TbpA6+cu6xbh7P9Hf4chk8Gda+bRfgCoF3gYMu
	 Y9MFCdHmuGj3xTaSRlztAkjYexj9RyzvbyvPWRKpxcdbafLAymdahihqr6SeFopuY3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
	b=u7HPP5qfydcKjwiKFmCA9koaVET1SWpqLOtVHRiWVeDoucWIynFSKsQHGYrFMrJ4tu4e
	 hpcWRMQqkzCcvSj2RqHqFWXUK9aduct4D73dV3LU0R8HeMQpWb/XSwkypd1Qpn5luzOeY
	 tyd3lOvsc7vsdAyxJu7OKVW81CBwNj6hiGASAhEPYjjycqvwYoCYLZPs9Cvl9p373nTmq
	 iHtFlpCx6j3urBSjfWs2GUdfeUO0T6ASMCGQPU0Qo8Oeo/7mNYKKc1StkBUQuAhPlGO8M
	 TSYHOVoTQt7OJk4l119p+yXTgKgXW6gjnCH2TzBKepwqDRDA3ZQRsBMzmdK3yN2W0Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia1+KVIr;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65574606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65574606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia1+KVIr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1679909b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 16:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690276; x=1797295076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
        b=Ia1+KVIraLcV7cxfM6SZRj7717v4fboW37Wj1/+J1xI8JqeNFUjcYjZniYqMAjByCT
         0Kzr6M6/ygqiRZlyNEjtvHKSHGSpw6c32w26nibfeM/AM+Cyz7cZ0YxmmyyMxOaxaCoD
         4QWKOx5mbkEs+orpU2s58Qe+vsfJF+qYAfPEHtNWc9y58E6e+Yyw/HyuCcsKSvnNR0Fa
         tGQey2WtfNcysqINCBnlIno6GBmHQI/fH0Nnwy7CKj7TfmNyQSB6tClz4i19YWaLT8T2
         6pnJXUU5PKjAyr9DYA0zXvhjE3x2uiZyAD/OlyGoGj3J9oLqUEh6VnkUwa+PofAb1sFz
         /o3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690276; x=1797295076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2KMGqVqPAhdPJeok/p6KHbGBcxnQfXAEen1hsvj8HmI=;
        b=WtWH91cISsip5dkeoYaziKtlNboHs1IaQeKhu9OmwEV9PRy6jpQrC6sYF1RZ6fcLZB
         jJwRoFzVc3sB7TwDKxBP2SjAapAwPnPetrqqhSsy0lMSWISLR7Z2DRGdGBUNBMKRHZpD
         FsRRm7MYG/3+dGbyshwPc+p+/086e3dmLIfwEX98ZVbaF61VLtiSsOqbbiAR4uNC5AyM
         tD6DmMBZrZrq5zyLvNr8tJI0bQC8oHkSRWVFYYIgO+XBZN84wvj0bYC0LmvBHYABSlCJ
         dP/vckS8KbZsm4Rk/v3pkWLYhItKMOXvILjpruF6uYxvDbY8cHdJEj7z4tFOaRQO58Vg
         bFrg==
X-Forwarded-Encrypted: i=1; AL+hErFj3sOWnifVZoO0V45H0QAkUByEvhTmpJaYW/t247x2r+djOFARiAg+BpCXhqWK+FJCEcCuSfJYKvzfBBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EHgt4ORMc4g9jJjpUMSvnGAdpHboXHX8symsY2dUwx5eNIUum
	l46sfWFH7PTVENv/PdkNWb3IfP1iL56Z0soNLRx0DlWoyrdwVGZDJKw1
X-Gm-Gg: AZFdTZeQyyBSO7mYeH+YG/UHCnLYtsUlDVUFHpxv0Z2DAqHCIY2TJ6n2wvZ66h7aVYc
	NQXaainfj1zp1UPKj2PtHCBlX20oR6qU5NagCRmPmJVtTJrj6dKynx6Y8XZ2YnjBiAFUtp5PQOB
	R6rqNGWgwiSRIEAdMIl+jA3kuWv7tHeSxGXP07iltvt7juMp1GoPM+JaxTZcewKznqj5Qdf7XW3
	07nl39C2xQ+wEZ+AXHwahMWtjoENi2EfmhVZ44ytLMSyMFSXOV8Cch2Vt6OXAev6UkMqNwOl997
	f2e2g/tIjqE4UvR3FDKIyBGDppswAoORMcYhbyFCkCwjb8Xjuyua2AhUw6GNWx8iUWhiX+Y46nf
	R/Lp9fxpuTOhY1Nf81Dj3g1obLgf9gFdRRS8lWA+kjitLuig+zQy/HVYUrHC9QQPrqZVDS0A2Pj
	jKgLRecOlMNux0wb6XPBkqwNNoPvo5KRtpv1w+Aoqks3rOCZTL8xKj0+vem4JfF2So41Cgwy75C
	s3Wj+8RC3oT1icl7oqmRCUZ5DvKybmZ/C0RemSv2g7F4ry41YKw3yA1BWBpPqS3Rt/BCnPaq+WW
	pZxWKGEOslPto87yd4a0xVZqzh8GimMTZjRrWK3QB6EG1V9H+66vA8oe+g6dR2ERqfgesQ==
X-Received: by 2002:a05:6a00:244d:b0:8e1:4716:9383 with SMTP id d2e1a72fcca58-8e1471697aamr5110572b3a.27.1796690275655;
        Mon, 07 Dec 2026 16:37:55 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm2294450b3a.32.2026.12.07.16.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:55 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] power: supply: generic-adc-battery: Initialise work before psy registration
Date: Tue,  8 Dec 2026 08:37:16 +0800
Message-ID: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

gab_ext_power_changed() queues bat_work, but the power supply is
registered before the work is initialised. A supplier change in
between queues an uninitialised work. On detach it is the other way
round: devres releases in reverse order, so the work is cancelled while
the power supply is still registered, and a late supplier change can
queue the work again to run after adc_bat has been freed.

Initialise the work before registering the power supply, and keep it
disabled until adc_bat->psy is set: gab_work() uses it, and a supplier
change during registration must not run the work with a NULL psy. The
queue attempt is dropped; probe queues the work itself at the end.

Fixes: e60fea794e6e ("power: battery: Generic battery driver using IIO")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Found while proposing a devm-helpers change; Hans de Goede pointed out
that setting up the source before the work is a driver bug and asked
for the drivers to be fixed [1].

I found no in-tree device tree using the "adc-battery" compatible, only
the binding. It is one of the drivers listed in the RFC that Hans asked
to have fixed [1].

Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
warnings. Not tested on hardware.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/power/supply/generic-adc-battery.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/power/supply/generic-adc-battery.c b/drivers/power/supply/generic-adc-battery.c
index bf92e2c05..93403a86e 100644
--- a/drivers/power/supply/generic-adc-battery.c
+++ b/drivers/power/supply/generic-adc-battery.c
@@ -231,13 +231,18 @@ static int gab_probe(struct platform_device *pdev)
 	psy_desc->properties = properties;
 	psy_desc->num_properties = index;
 
+	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
+
+	/* Until adc_bat->psy is set, gab_work() must not run; probe queues it below */
+	disable_delayed_work(&adc_bat->bat_work);
+
 	adc_bat->psy = devm_power_supply_register(&pdev->dev, psy_desc, &psy_cfg);
 	if (IS_ERR(adc_bat->psy))
 		return dev_err_probe(&pdev->dev, PTR_ERR(adc_bat->psy), "Failed to register power-supply device\n");
 
-	ret = devm_delayed_work_autocancel(&pdev->dev, &adc_bat->bat_work, gab_work);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to register delayed work\n");
+	enable_delayed_work(&adc_bat->bat_work);
 
 	adc_bat->charge_finished = devm_gpiod_get_optional(&pdev->dev, "charged", GPIOD_IN);
 	if (IS_ERR(adc_bat->charge_finished))

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

