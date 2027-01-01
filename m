Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817069;
	b=VxI1YcU5Qo+YX5GmmgxfPFC+rdn6rmPeIEqYMUGkS25C5J8zSLBDmCzV0St/NpZTqudq
	 bqbpk/2lXh6pIDdYZqZpiQ4vtK/4g2toZN9ud9HWGVL8uroUj4w70cJLqikbS3zmuaBe2
	 vuvE3e55ZxEL9KBz8thTBSbs6/YmR/3L+4ywP57IThdRGP9Fig+Lv7/FrDBgDY0qelZoY
	 xNV7HGpxcxew4quKMFB1dSNOQb/JG244g8SMO3vY1+uN2CYCGw/igphNn/avMNK9y+HDj
	 tCeWHmnTe2so3u5eus5PA4VoMHRHvBAFaFHbKNVk4tBNAWqnYDuB+ykYzG3Q74iuHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
	b=ote6CqESoDk96EQAQfop2rLvBEb1bfSh/SoUNfk+7Y50+KvlPxGs5cjKc9sPxp29Kxqp
	 YmXL+WxTS3cATvO1rbLaMXQQiuTiQ+rqRdhXGwsyVnoLGcX6W6Po1vc0zAiDqdtQbofr2
	 oCDmTiB23IaTxqnKgmy7AhOzndVGh/1CAL59d4av04RRDPQyPvVw+Dj3rxh6VNVDbKxGa
	 o8bwercI5wkQck+1o5BoH2BNRC5cBY7GTMdEWSMtDNvIEqj5ixqba1dcdze10P6YhFtsR
	 UVla5cg30YOYdIPbz6QlrNuvimPT3/xjtD0wBbCeFwtwbCGxcq15RexLkvTx8rhf6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJSDltnh;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF8606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47FF8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJSDltnh
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f717c964faso70600755ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:24:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817069; x=1799421869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
        b=MJSDltnhiVe8rWjC//r/utdmZ5GsUoCIOR6XZKoQCPYzJnXahs42QEKCNkpobPwOmf
         UQjt48FUf6YGOB7GAqQf4MoJP6l2oa4J72F371tkP6Cpc/Nd1+GdhckpxxVSAIrEHoaC
         doPjoLM04cZP3+cj8bkubmPQlXI2FO88XWzN+1Guekv9MgLKv51hr2C35hb0lwnMxnMp
         n9CyuwJkGnJVFFCOCBCz5NYZrZy3gwlLG6hZH7Ok+/MXHzREvnWU5Pbh0G+H2AHgoHjk
         dMJLIKXu73joLcbOxPVo6Jw1/1Izj9VyOTbQsEKHTmrqzNXE0L7hokF8KJT7qt2CtmNy
         B9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817069; x=1799421869;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vrelIRkP4gZoJHNAbw5xI/V/Z74oIFVZb2CZ0MGXUnM=;
        b=IO0ULTvTQmk6HdekoLiN+uTTATooZqOX9GA7ZGF8kCoX6oPV//N3UBrYBZk6IW+ssS
         ZExXwL+3XGUN5qP8BxK7ZI2p2vnd0735ATKadhSw/zCZXOuBIWcNiFA+ZUr/ze7Oyh94
         S0DZVIWIqPpC89R2kIyK2gQ1XmrkFWQVIYluPxCPCOYslcZDQLcqPuGrCwoDVr85Pz/N
         Edi57forMqB9GZ//daRm7V7/upkGNE7Im4dR4+G3gRcX1uqL6WF1mq0dOmy+NXN9q5o8
         0e0HAP8lZeOkqKH7U/Ck4OGAs3jPS9SUrVyXszrWfoN4lNhwA4CIbCFKcwFqgjbkqrqH
         fsFw==
X-Forwarded-Encrypted: i=1; AL+hErHTdWFUAWAIr/PH/4bbl6jPPHFznJP/HN3ElNLSgUWgBa+CwMUYkRbOnAAVJ0PcBjE9Ohzl3gecinhVs+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs6LzoXFWorakRh+gI9UuGG6jS5j+vOxo1QDL0kX9niuuPPbc1
	DohX8o29yWi7tjehuQtdQKYUhVjanqRkSX2elNyj99i4rnNOokUVMfA=
X-Gm-Gg: AZFdTZfgixm7QcZ7KI1aolcFZb9hRH8OX/78BDahTT4NEIeCmqU5cv3NR98F2xWLOcJ
	DPNSuNZARrLzZ/Dov0Sb9fFtONWaAohklHCZ4dN4EnI9Iy1aHCZXFU/terBBG80+fvoD8cSPz3h
	Yp6pCE45oFE9Yq6ZcHSISrJumrHJNjNnBfne5e0GAag+iXxSO4DW1Pl2hbhbRwq3Thmm500lXBb
	25/xviscPcPZHtzCUjdBrgkN1wbGrtL8eA2rFh6Z1INskuA59fn1hMymOSZ7mzfiXuJhgIivWc/
	JubdD/SPb0BCx5lPmoPwo1R9/97fmHsLMVIEJqPe3HB8Hf5Kzc9Of0nWi5f9l67VVaWfAnCJp+u
	1K/SOin54q+9wqhiMEY7NPUIMUqqk5xlx4uKOkNNf0AzDTxu0rwb7fTjRVsFQkSYbIhu9PbfloM
	ogdqso/P8v2u+Y+TWeF7GoJ+vZg1RJZT91U9rR4zuGUrsYFck6myPlj6CPNbUckGJgEfp2vMsNZ
	GGaGH/YhTcq3z7slBai9nDpVBiuFkPdN3KxWTXs1bdE19T04GxG4pDE6mGwRFOB8lptXs3nZEc7
	pjgPV2fJbFAbZ4NqoLdqooMjpFeO7aURcj+mnYPsrBVjQmRwYZQGUCm6TV//RQ==
X-Received: by 2002:a17:902:e747:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f77210ddeamr311530545ad.4.1798817068606;
        Fri, 01 Jan 2027 07:24:28 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ee188cafsm138273355ad.23.2027.01.01.07.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:24:28 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: robh@kernel.org,
	tomeu@tomeuvizoso.net
Cc: ogabbay@kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] accel: ethosu: Use a soft reset on job timeout
Date: Fri,  1 Jan 2027 22:24:14 +0700
Message-ID: <20270101152414.685388-3-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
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

The timeout handler power cycles the NPU while it may still be running.
On i.MX93, this can hang the whole SoC. Without CONFIG_PM_SLEEP,
pm_runtime_force_resume() is a stub, so the NPU also stays off and later
submits can fail with -EACCES.

Use ethosu_reset() instead. According to the Ethos-U65 TRM, a soft reset
waits for all AXI transactions to complete. Only power cycle the NPU if
the soft reset fails.

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
---
 drivers/accel/ethosu/ethosu_drv.c |  2 +-
 drivers/accel/ethosu/ethosu_drv.h |  3 +++
 drivers/accel/ethosu/ethosu_job.c | 10 +++++++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_drv.c b/drivers/accel/ethosu/ethosu_drv.c
index 6ae941ebb956..3e6c787368ad 100644
--- a/drivers/accel/ethosu/ethosu_drv.c
+++ b/drivers/accel/ethosu/ethosu_drv.c
@@ -216,7 +216,7 @@ static const struct drm_driver ethosu_drm_driver = {
 #define U85_MEM_ATTR0_CFG	0x00000000
 #define U85_MEM_ATTR2_CFG	0x000000b7
 
-static int ethosu_reset(struct ethosu_device *ethosudev)
+int ethosu_reset(struct ethosu_device *ethosudev)
 {
 	int ret;
 	u32 reg;
diff --git a/drivers/accel/ethosu/ethosu_drv.h b/drivers/accel/ethosu/ethosu_drv.h
index 2193bc51d425..6d2e2afddfd2 100644
--- a/drivers/accel/ethosu/ethosu_drv.h
+++ b/drivers/accel/ethosu/ethosu_drv.h
@@ -49,6 +49,9 @@ struct ethosu_perfmon {
 	u64 values[] __counted_by(ncounters);
 };
 
+/* ethosu_drv.c */
+int ethosu_reset(struct ethosu_device *ethosudev);
+
 /* ethosu_perfmon.c */
 void ethosu_perfmon_get(struct ethosu_perfmon *perfmon);
 void ethosu_perfmon_put(struct ethosu_perfmon *perfmon);
diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index 003a1329e5d0..b5b22f522c2c 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -314,9 +314,13 @@ static enum drm_gpu_sched_stat ethosu_job_timedout(struct drm_sched_job *bad)
 
 	WRITE_ONCE(dev->in_flight_job, NULL);
 
-	/* Proceed with reset now. */
-	pm_runtime_force_suspend(dev->base.dev);
-	pm_runtime_force_resume(dev->base.dev);
+	/* Stop the NPU before the buffers of the job can be freed. */
+	if (ethosu_reset(dev)) {
+		/* Power cycle the NPU as a last resort. */
+		dev_err(dev->base.dev, "NPU reset failed\n");
+		pm_runtime_force_suspend(dev->base.dev);
+		pm_runtime_force_resume(dev->base.dev);
+	}
 
 	/* A late IRQ must not complete the next job. */
 	synchronize_irq(dev->irq);
-- 
2.34.1

