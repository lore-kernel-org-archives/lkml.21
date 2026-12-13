Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123623;
	b=MODHvkFXEKOtNyPwbRfJCBSd+0MJA3csqy/bpWONXhgPCHxxNTIPe4w8OAo9Bl1Zpbqi
	 So8HK4d+RrZsysnIaZStVdcVaaLFi1U2W+VvBVd4E+ZDGQxjAnwGC3iaTEw9HBxBYwewM
	 xyVAApoOfrvkzjpna21BLEua4/7lcSLXrZLeBLcppzpqX0IfqE+GKj23aWPPcnCc5wDB9
	 F9QmAA5v52o5NYmGlq1nvUUz//oMiI3ppjwjclguVUlvX3lzflub3b9ooOOeS9QiSevQq
	 ADiAuI6VAn0gXI/wOUspE2ylsH+9Uyz/ruuOi5mWSQAWwk+DSgZGngdZqP3Lt+Wp47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=;
	b=sZZX8qOYxYgvEq7s8SnBdtrifo7AvqWbTBYS6yLkkatgTKiG40HQ5rEwKM+628AW8KKw
	 v49xLCdKPlwkiE6/v7FPyIzaNeBDElNAxXop31YZAjhfYvJlKg7hTViU0TrZA23Pk7l6S
	 IJQ6UGnYolLa5Rn/vvkWgCvH1xPb1HnE0tVHmmsKi6HkIewL9eUhhco6lt8DG7EKTgKMU
	 gFOsDn5AGObdmxsp6NNAzTkMURe7+VP9qyV+ECsUiajw5yCAhcFdikypY3EEYlgVSFLRj
	 +bwecjFYM3XYakaReavIER03vStLOLTNa2fDUU004JEWDV34rQegKu6uBOFYsY038qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAgWAfyU;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EDB606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EDB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAgWAfyU
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-847ac7ccd85so1852450a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123622; x=1797728422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=;
        b=QAgWAfyUdq8ARAYSmdRhP5Oan7VuXrBuI5dP8T+WFnZ19Bch6AU8PcqJP9D+GWa15T
         kRSQEWcpsowFtHpB/6GtfislzxZP5O99qbMvQg2XxRtwyRj93Ho7fWbyG0wBE+nauxwo
         ph76TzD50fzYDCt3JVo36UjeoR4rmqJchlx/m5VHDVa2+EsLessFL3euk3bcE5H5YrWz
         qdpnNzWBWbv3opAdxqEpeZ5YhRAyyXRJFOHso6LJhmPbJPD+u/DxD0Fv/RZx9j2PQOJ2
         j+BQ9ZJe9PzNmCEALsVaknjRYli8Yo/wbAtkn+adlJjossb+kwnHfB0d7jI3Ny/Nk7Ke
         fZ5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123622; x=1797728422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neLGBxxXoyoy7ZILOQRuz31gf0mYXfvfjKxQMw9NKUM=;
        b=rvlxlziG81vEU3I55GDL4WDsSns40DwV1isjqdhkk2jbzFhTdi/sC37/IPr8scDaJr
         ilYzatEjGpTGriSs3lalN9dfC3CDn4BPp1Hbs8l3139gFlCy0itRDK2VxXL/nbgJzXyX
         Qhl2Ko8Mn5xOT/TxtK0LhE6JETC6prRCi4hLlGtMF0/G/G4RJLHk8DaRO+dzfZV7tgqL
         p2ojkJyVmJMsRxMKQuNYlw6B95zK8yJNPl/VLm3RU1vKJZ/ENPtlM/qYGJG+SABct1u6
         QlBJSwqHhciEeq4N+kP3s1cYUHINqHWP6f49tqlItiWSU4c1X6a4U9Hv29d3Ry0QLwaV
         LATA==
X-Forwarded-Encrypted: i=1; AL+hErGEN1pxlSMhM82aS7YsBAMufW2tBIVvo9qdmqDuok0XWww4mMZd63g+LfoNVgghKs6pASNBP7ZvBtVlbZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IZipRA2QHRRSr4dDMMSdmRsC+lredP17j3AQc8AWwJAzHwsGV
	KjmiTmckD/vziXmGyECvVTugEdobdEbNP4H1JOnY/ZY0zjeuNzqxfWn8
X-Gm-Gg: AZFdTZdxN/W4SG/DIOm3Knsmc6FKKX3pkwi9x3WhnTLm/K6u/uyqQ2JwYd7uThTfJ7v
	NMhu5CG8ZfOgz7T6qBMWn8VjHQHBHbiuyR3taqZtfIjnio5HUJNWVnQ1W/kuVL4H9u3OxQBXdfx
	LzgBcSGHWYeOoUJa0cx7gtJnfx11tH1qaznOhlPkvpOaDhsgp4DWX0I2B1ZutUMhHRpPgck09em
	LsWh47lunqmzEVHGEGqjX8maRztPCuT612b+zp9YmDIV+0M9i7tKXaqihdbZYWgoSi0aSThLXiO
	GLeHbwRfF9B1nXdoAe3o36Y9teJtoDzqISGPdVIbcu59n33yLs9/WHcLwi89a1wyAxobYOHbmwK
	U2VIe9pAKfkIklRhnYSHnv6l6ieHCYdsQOmMvMtS9U9hwVHfGxqSrjeLzBSRLsq+Ely8MlWkowW
	B6yioIdfuXVNV902GFE/oGpjL/IWro1YAyLymHtvJZm5TDxHVlJp6CBOfUb39d5GIoBGZeugy8S
	QvW2WQbKJN7SD1Bp0GBk5sEJThs+cAjCYIcj7eRN5RtVIWWscxy0Ihyr9J8XWtNwYmK767Vb4uS
	aF1bx1Ke68MNYH28kEJR13MUQ3ALe5PNV4t58HHbVAIJeARMpsGkcErmxzHWwxkVCMY9US1L6GU
	xLd7qqvpziZAswKNv2J/l8HdRK0+ekUjU0rG0KRbXCb7btVqO6pBq6HpFgHtGMg9Ii1M=
X-Received: by 2002:a05:6830:2685:b0:862:e9e6:6297 with SMTP id 46e09a7af769-8646f72f92dmr3610855a34.18.1797123621958;
        Sat, 12 Dec 2026 17:00:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:21 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] clocksource/drivers/cadence-ttc: Keep clocksource resources on clockevent failure
Date: Sun, 13 Dec 2026 00:59:26 +0000
Message-ID: <20261213010008.1256808-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213010008.1256808-4-oss.patchbox@gmail.com>
References: <20261213010008.1256808-4-oss.patchbox@gmail.com>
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

When ttc_setup_clockevent() fails, ttc_timer_probe() puts clk_cs and
fails the probe, so devres also unmaps the registers. The clocksource
and sched_clock registered just before keep using both: the clocksource
rate change notifier still points to clk_cs, and reading the TTC
clocksource faults on the unmapped registers.

sched_clock cannot be unregistered, so keep the device bound instead:
put only clk_ce, log the error and return 0.

Fixes: 8b5bf64c89c7 ("clocksource/drivers/cadence-ttc: Fix memory leak in ttc_timer_probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-cadence-ttc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-cadence-ttc.c b/drivers/clocksource/timer-cadence-ttc.c
index 7353b8372619..094095c8538d 100644
--- a/drivers/clocksource/timer-cadence-ttc.c
+++ b/drivers/clocksource/timer-cadence-ttc.c
@@ -537,8 +537,12 @@ static int __init ttc_timer_probe(struct platform_device *pdev)
 		goto put_clk_ce;
 
 	ret = ttc_setup_clockevent(clk_ce, timer_baseaddr + 4, irq);
-	if (ret)
-		goto put_clk_ce;
+	if (ret) {
+		/* The clocksource keeps using clk_cs and the registers */
+		pr_err("ERROR: clockevent setup failed: %d\n", ret);
+		clk_put(clk_ce);
+		return 0;
+	}
 
 	pr_info("%pOFn #0 at %p, irq=%d\n", timer, timer_baseaddr, irq);
 
-- 
2.56.1

