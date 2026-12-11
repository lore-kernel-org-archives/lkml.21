Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004577;
	b=jLK5ghWpEJOZxe/2vZ+oDYUDUHeckyRQN4TLXW4Ty9HRVwX0tMAfA7xbWyOrp8iMfz1X
	 s0am4fevydtf5eBBmCQOpO5BS169spf9ZHI4hRoa2c2+dE3GjGKJ58DJohQ20cMXPNmEC
	 41uUxgxud6tlZ6X6+aTF++bsS9ZJayFl6AkdkuCoyLXkLAQiA9U8b8JdjRtAqz0GnD5qX
	 NeQWs5bfKrD0/Bovl57QO+rhigMGMRTseL8uiv7g7ocjSalmbQcxGAayv7Kdsiif4ktg0
	 uNhe20ExJUl4MiuR0p4HeoDbRwFKg0ay7rrbwQ5g2nih9eZHCs8Fiqvh0YHDDBbbeBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=;
	b=GoW+5nNqjGb3vHs8t3g7weV55q9Z1zRKqHirxTi0tiHitm1yTALjCngWxRV9c2YICjIm
	 x6SuHkqT89WjoorHQf6PUBZxY3fyBptByQH4PSOhL+jLulOPJB6Oi46LLkDZ9oqkEMtya
	 hOD3lSMoEYBvQpXNHuFrNsao2phuJnvbKA3folPcE4bjAE2KAxPpMtCSsq16ugpGkzNon
	 AV4jadSRlAjff2J12Uib16jUQW/V6Wk1EpEQ0jmqFBzqxzd7bEBuRUUhs1SWMEc2orF0q
	 907+D0MyHAlG8RzwVOl7lda0Ni/punArGTDRgt2VMXsgApgSOh8piPjbzIOZN9aOhxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTenTlQd;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C70F606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C70F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qTenTlQd
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1385235a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797004576; x=1797609376; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=;
        b=qTenTlQdmTmEWLxmZXNPQq9EGD5LMnvz2b5afGL6ekJsVrEmfnm37e0C3wn8GzhlWJ
         yQF4/GxvL/9KsJdUKlXHi5lSDd3zWz++SU9psgVl9LpxOohVtJeGuYU2ODV4xdDdC9du
         Ws4kJLsFo+XyaDH26c0jB4MNO2HMYk108NEGK0pq10yAOO7i7CkyJYHhdvm1aL2srM3O
         K+934mo88Kl2ryW2i1p+sKZTn5xwtipmZS2Vtz2wgavBs5q3VqrTG7xDiNbVsbZC0wqn
         JsOTxbuQU7laHx7ciOpY17SV5s5QBh/gFAN9jrQtRZ+qa3f1X91nbM65Z+JvkKuYxCsj
         YWbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004576; x=1797609376;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIezmRyenlFJm7LXlaoXC0r4fG+N26zJRt5P9esiXWs=;
        b=RX5nmUB+RQJENxcngOyWxpYQd9Un+eMpgLx1lWMzw09QuVroz71lRMGBY9fNlbQ+OC
         eoTgf7EUaUQyOp4sUxFRk26jeKzXteEJ/GSAmROAws3y5KYBfRuB2Nlfvi5kuqBA3yts
         lhZ0kTgxT6tGnLxPZfzrNi4Bssf/Lzbyuh+j4bqQene25GXg2dx0VGFT02/vL+GPyrPu
         cPLYCZgsjJOSSKYLRpPzSq80ZGjx1Cgg6oHCnB5PULpYAoeKAKTQK3qi1XezKpgu66fU
         nUx7fc3/deG1iXwZ7wzIGEEzDmPH5nbYRqC5nyGq4be+08kUXgtqZJbYBS5lYdX3f+1b
         K8ig==
X-Forwarded-Encrypted: i=1; AL+hErHFmnDAJn62IaeVMOMIs44d98xBqZuJqGwSRuI2rWUWaIM1pMk+vv7SqNBF5ATEt5zi+9+UgsqxPaGxf6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi17WmErHGosSGFX7//+B66C5H1qqs+DSxBNKe4fM3a62og1iu
	zk/WBV2c0ljHcloaCX9MfJ3mJtuN6T6rz6EKwvziFSI7YTfvjDeYG6N7JpVfs46oXuNwIFnZl19
	qH5fjg/hT8fkvizu19yTo9Q==
X-Received: from plbju12.prod.google.com ([2002:a17:903:428c:b0:2f3:cae0:170])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:da4b:b0:2f0:42b6:eba8 with SMTP id d9443c01a7336-2f47b9f9fbamr30374505ad.27.1797004576132;
 Fri, 11 Dec 2026 07:56:16 -0800 (PST)
Date: Fri, 11 Dec 2026 15:56:14 +0000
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
Message-ID: <20261211155614.730489-1-ericchancf@google.com>
Subject: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@linaro.org>, 
	James Clark <james.clark@linaro.org>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Leo Yan <leo.yan@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When ACPI or MMIO platform driver support was added for TMC, CATU, and
ETM4x, runtime PM support was hooked up for their platform drivers via
respective dev_pm_ops, but setting the .pm pointer in their AMBA drivers
was missed.

As a result, when these devices are probed via the AMBA bus, runtime
power management does not invoke their runtime suspend/resume callbacks,
leaving device clocks (such as atclk and pclk) unmanaged during runtime
PM transitions.

Move the AMBA drivers next to their platform drivers and hook up
dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.

Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Chan <ericchancf@google.com>
---
Changes since v1 [1]:
- Dropped patch 2/2 (DEFINE_RUNTIME_DEV_PM_OPS() conversion) to focus on
  the standalone bug fix first, as DEFINE_RUNTIME_DEV_PM_OPS() also adds
  system sleep callbacks (pm_runtime_force_suspend/resume).
- Rebased and verified against v7.4-rc6.

[1] https://lore.kernel.org/all/20260910145107.3640991-1-ericchancf@google.com/

 drivers/hwtracing/coresight/coresight-catu.c  | 21 +++++++++--------
 .../coresight/coresight-etm4x-core.c          | 21 +++++++++--------
 .../hwtracing/coresight/coresight-tmc-core.c  | 23 ++++++++++---------
 3 files changed, 34 insertions(+), 31 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index ad8dafea7d2f..d9a12d5e48fa 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -612,16 +612,6 @@ static const struct amba_id catu_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, catu_ids);
 
-static struct amba_driver catu_driver = {
-	.drv = {
-		.name			= "coresight-catu",
-		.suppress_bind_attrs	= true,
-	},
-	.probe				= catu_probe,
-	.remove				= catu_remove,
-	.id_table			= catu_ids,
-};
-
 static int catu_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -702,6 +692,17 @@ static struct platform_driver catu_platform_driver = {
 	},
 };
 
+static struct amba_driver catu_driver = {
+	.drv = {
+		.name			= "coresight-catu",
+		.pm			= &catu_dev_pm_ops,
+		.suppress_bind_attrs	= true,
+	},
+	.probe				= catu_probe,
+	.remove				= catu_remove,
+	.id_table			= catu_ids,
+};
+
 static int __init catu_init(void)
 {
 	int ret;
diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c b/drivers/hwtracing/coresight/coresight-etm4x-core.c
index 2247ad55d444..ace5e077a10c 100644
--- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
+++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
@@ -2460,16 +2460,6 @@ static const struct amba_id etm4_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, etm4_ids);
 
-static struct amba_driver etm4x_amba_driver = {
-	.drv = {
-		.name   = "coresight-etm4x",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= etm4_probe_amba,
-	.remove         = etm4_remove_amba,
-	.id_table	= etm4_ids,
-};
-
 #ifdef CONFIG_PM
 static int etm4_runtime_suspend(struct device *dev)
 {
@@ -2528,6 +2518,17 @@ static struct platform_driver etm4_platform_driver = {
 	},
 };
 
+static struct amba_driver etm4x_amba_driver = {
+	.drv = {
+		.name   = "coresight-etm4x",
+		.pm	= &etm4_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= etm4_probe_amba,
+	.remove         = etm4_remove_amba,
+	.id_table	= etm4_ids,
+};
+
 static int __init etm4x_init(void)
 {
 	int ret;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index bc5a133ada3e..ece2e8c9be26 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -953,17 +953,6 @@ static const struct amba_id tmc_ids[] = {
 
 MODULE_DEVICE_TABLE(amba, tmc_ids);
 
-static struct amba_driver tmc_driver = {
-	.drv = {
-		.name   = "coresight-tmc",
-		.suppress_bind_attrs = true,
-	},
-	.probe		= tmc_probe,
-	.shutdown	= tmc_shutdown,
-	.remove		= tmc_remove,
-	.id_table	= tmc_ids,
-};
-
 static int tmc_platform_probe(struct platform_device *pdev)
 {
 	struct resource *res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -1044,6 +1033,18 @@ static struct platform_driver tmc_platform_driver = {
 	},
 };
 
+static struct amba_driver tmc_driver = {
+	.drv = {
+		.name   = "coresight-tmc",
+		.pm	= &tmc_dev_pm_ops,
+		.suppress_bind_attrs = true,
+	},
+	.probe		= tmc_probe,
+	.shutdown	= tmc_shutdown,
+	.remove		= tmc_remove,
+	.id_table	= tmc_ids,
+};
+
 static int __init tmc_init(void)
 {
 	return coresight_init_driver("tmc", &tmc_driver, &tmc_platform_driver);
-- 
2.56.1.987.g2ec0ab4260-goog

