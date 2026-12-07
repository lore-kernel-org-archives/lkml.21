Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643677;
	b=bLZzvd7ZUKwb/q9MqnZdiAewvFhmzJejAM88YXVmTEc4kMm7sIInYHsWWX4AMgnLCZIO
	 G/8S/p3jJdR3Odzr4PSc49Ym7o27p75q3p5fBihVkoJgTGJ/zWRau9WEMFV6t9njV7w29
	 fQlnkDisxss2UvoCzfw7KCAI95PVuMbhvy/ljX4BsSh894GK/w98tBveAbIq3FRgzDsrA
	 5mB//dd7avLaBtyrQW8my7wIQPokjlOsFqvrg+oxe0H2oH7ar0gKmbV4lYcBBsSIguZWy
	 3ufZ3rec7+P5xLytj5/2K7CJeCipe2TybfIZQIlt9mL5fEPWeXDI/rJ+D8RlkXPKe5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
	b=OKUC4qJn+kUeO8rtBuv13TpEMxdqbI8rMzd81h7dV+cnzUlms3LG3QwHCVQv8cHfS1YK
	 YUSWpPhxlraDYXeYNTA1ZXIp1b+zhhL/VXD8b2+KNnqeBRZF7gtqqPr8eymyl7LVpDFFW
	 xP5MXbqFGh5a/7ljzVHI2PpzWt3EIili3EWmC/LaBs7oRIOY8JZMHBe4Ap625BuxwqoB5
	 l+bwZpaQvBxRjSMN2zazxBpXtMwCP9kINeBvJ5Xlhgb7nhF+DG8Tq8nROLgKXM+3+z+nF
	 dfW8/jWvOmZJEqIeIqHVhgwXsmJYqG6PRqkklYLYlJ/mm3diDFLjvwBG525irScR/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzLDpDY0;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7B3606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7B3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jzLDpDY0
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1944135a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643676; x=1797248476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
        b=jzLDpDY0fvK2QLrTx9ePI9wVFEi8+kiQi94YyCasBjCMd0Ea2CfDwB/oaJ2MjOqSE9
         XKaF6+h4+r2i6KrY5vIVDbYVzLN+fjGiy6qG4BYg+K0yWXJNlInuF4CBBmK+yZmD6dGo
         n9hCw1qk+VUVfwbO7ttJBZEnPtReoHlWQFrxsTcwJzNX3K6bR3fpLkDcu7xvtHe5+lqZ
         FQNzdiBFIVxz04HLQS7ee0T02Ems3PAnT49Dpn56aFW8rkxD71D1niOQEDNhns6ZaNK2
         oBC9mcLN3077bVTmbqSl+Qmo/zU8nMMAXH0bCmg6M36ObSyNrxG8RkHJXYRDV72b8qow
         Ajbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643676; x=1797248476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWBSXvy4obU3QVwsToU7crFmpKzFEIlqaQpcbr+Hfeg=;
        b=Aj2P5h/hERyPeD6r1Ahdcfzi0MMkbR4hvGF6ACq4Zi+OThsd/anpOwDhezWZq0b1wF
         4jO7CKyYCM6cnyqwR4cNEMu/uOFVWH2LRv3G0AX/sgNKWYrO7dY1wNIdY8Qjqmm3hxbT
         vdAbG4tAhXlEM5ovtvu+mt7E185bxJ1Ab3Ye+GROG7CWSrOm0+feI6wD4j+RrBWjYY3n
         d2CFmQKNJEoi0C7lrA+PBcMgCcpurCFF4HrHBhE7LXLfRYcLmus2gzeFNXbL13X9iK6P
         vPXO4b44uvLURoaHC5W2fbxMIxcw7BXhkMTf82F/I5oVgNhbCxBVGQYelKA6BJAySRpL
         j/gw==
X-Forwarded-Encrypted: i=1; AL+hErFSpthFVIGUiRQGtyNykbm4ZvkXQ/0cd5gLqOkJVhIDTdDVnRF7PaDcMbaHdPOdE6wE7jxNyYNpVcGqCmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuAdf8m0Fg9wkMAZKFyuB7pFAD88NuGcrwaWgoRcOYeKi/+GKI
	KM5hyYVgDcbi77EHfHIbbyicwDs/pwRJO/+CVbIvQ111xD1JT7zuus1t
X-Gm-Gg: AZFdTZepRpSfJQq8L8Q9YMlzINbtTDiZwBuJmX/9frn2O6lCUURnP7q+XZUbPbi1trX
	D7ecnaHbaTXlXVid8Hqs/4/RjymCmQfth7QReu2jimlH57pWK+3UvSUcwdlvT4tWJ8xo6W+eQwl
	dTXbJ/PeZQQimRJlBpxKng405bvIQoKy69UEk83Lv4f3n4/cPKh/I1Ej6vXzy1HOU0AvrrOEnYr
	EIeatlqieUqQMuiGZbOVXBkshNAJUnuDlQnuFQVCSGD967TSoucBrAipPyo93FYOjOD5LVU/d1o
	jBvf2xzxuMhi2uYZ8vdypqAa8NWoBvJMmrggw5CepFlpbD+h5TG8nC37hPKcfJh5O9L9E1qDFNv
	hAgHki7qL+9zvnUbyYgnpip9LNbCtdqtpA5TuM2W1WiIt6M0RcECrRqUvnUinwtmF3k5C94eFHL
	FGTIcts5s4h3soqhmDcK9aMEg5eGLL7Q5QNfMgJUZULLJ/4qmde9EM4ujQCxX8hBcpxWmKSMPI7
	bHNd5EzAH348RNfRiuq5es9rq1DT1rVji5vtJ8Qf9VkaT03jW0P9aFNe4n+RolAS4pqJqdbCuxP
	QBXD8kFop+/t6hMTODjRZuiplckn6lOvCYFZLuh3de4coCnipv1Meoy46VvuqAZjJdIDJEtvBG5
	X6h/Xdo0V9HAycXJydAOA0udqZCbUUzoZn0Ln2TSubWSi
X-Received: by 2002:a17:90b:240f:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b7e5d32f92mr2795821a91.58.1796643675962;
        Mon, 07 Dec 2026 03:41:15 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm22188193a91.1.2026.12.07.03.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:41:15 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Oder Chiou <oder_chiou@realtek.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	u.kleine-koenig@baylibre.com,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kees Cook <kees+treewide@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 5/9] ASoC: codecs: rt712-sdca-dmic: Use devm_pm_runtime_enable()
Date: Mon,  7 Dec 2026 18:40:35 +0700
Message-ID: <20261207114039.491528-6-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207114039.491528-1-phucduc.bui@gmail.com>
References: <20261207114039.491528-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Replace pm_runtime_enable() with devm_pm_runtime_enable()
and remove the redundant remove callback.

Signed-off-by: bui duc phuc <phucduc.bui@gmail.com>
---
 sound/soc/codecs/rt712-sdca-dmic.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/rt712-sdca-dmic.c b/sound/soc/codecs/rt712-sdca-dmic.c
index a3ebbd65d3fe..2ce5106c75ae 100644
--- a/sound/soc/codecs/rt712-sdca-dmic.c
+++ b/sound/soc/codecs/rt712-sdca-dmic.c
@@ -786,17 +786,16 @@ static int rt712_sdca_dmic_init(struct device *dev, struct regmap *regmap,
 	/* make sure the device does not suspend immediately */
 	pm_runtime_mark_last_busy(dev);
 
-	pm_runtime_enable(dev);
 
 	/* important note: the device is NOT tagged as 'active' and will remain
 	 * 'suspended' until the hardware is enumerated/initialized. This is required
 	 * to make sure the ASoC framework use of pm_runtime_get_sync() does not silently
-	 * fail with -EACCESS because of race conditions between card creation and enumeration
+	 * fail with -EACCES because of race conditions between card creation and enumeration
 	 */
 
 	dev_dbg(dev, "%s\n", __func__);
 
-	return 0;
+	return devm_pm_runtime_enable(dev);
 }
 
 
@@ -959,18 +958,12 @@ static int rt712_sdca_dmic_sdw_probe(struct sdw_slave *slave,
 	return rt712_sdca_dmic_init(&slave->dev, regmap, mbq_regmap, slave);
 }
 
-static void rt712_sdca_dmic_sdw_remove(struct sdw_slave *slave)
-{
-	pm_runtime_disable(&slave->dev);
-}
-
 static struct sdw_driver rt712_sdca_dmic_sdw_driver = {
 	.driver = {
 		.name = "rt712-sdca-dmic",
 		.pm = pm_ptr(&rt712_sdca_dmic_pm),
 	},
 	.probe = rt712_sdca_dmic_sdw_probe,
-	.remove = rt712_sdca_dmic_sdw_remove,
 	.ops = &rt712_sdca_dmic_slave_ops,
 	.id_table = rt712_sdca_dmic_id,
 };
-- 
2.43.0

