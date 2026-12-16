Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446601;
	b=ukwbqtp2+8kEt9zxejGd3rJ5IkNhQNdbtDW6h3UdCFhPZGST2hyFyRxq5grvREscwrTy
	 185YSDIaiACtPNOQ0jgFlcwyiT3CoIrjKN0loV+rQiFyhPEM7ohJlVjdlSkv6N/EhluTL
	 6Zi4845ZjgV88l+kWPwytONQ3GAi5ByOD12v1ERivIN3s0vnmooASuDzc11ABrU3zVelY
	 YM3wssbZ1L21hkxVBFNE3S+tn+MwlYmOGrm55uIMKrd1yl1Qd8ydXLf6N+ZS9Lgv5cFCU
	 5bezDcRVb9WVdxhQYB77ruhwb8FFhfyq2v1UfoQnMDOv9fWTu5IQAcQ6PFTgaxYMesQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=;
	b=oyAG0/wcDMPlLU+M6YMHyavU6eYgZQJxxTzySLJ/bh2iuL9TJy+Y9tAywkQQWdFF5UsX
	 w/CQ4MLSW2H7Ao+Q/O21dpsAl+b1EsUplp7yXHlOqru7VCnQC4wWBRdmWAXj7O/WVijCK
	 wIvV4PxSnCV3cAqhL5G4q7fCPXOrE9rU/40YWBD00Zr0PxDK3Uil12YwXs8MuF5cMoO6p
	 1xX1deq/b2Ea8qRfwkHhwAx3cvzRJff4SqWqI8LK79A6P1FFvWbXYxVTsPJRh5Ed6DHZc
	 X3awDpSdeMqhptdfhjWa9BnMzSLjW0z+Cfyr5sS8M3o5lnxkZGEWMO3QxDRfty8J9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lePFy9QZ;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F05F606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F05F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lePFy9QZ
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9136bc02fso256651a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446600; x=1798051400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=;
        b=lePFy9QZFzx0tC3TN2pca8OTyqo4bWOkqBmnJWXv9YXT9luDuwh+8+wbZkFVtFQc9u
         Hm6lISAcsJJ7yqWJnH5fcJwIDcEAdtnghBj9sCVxN0c1VTdT8eB8oRU64KrB5IWm84BE
         jLu14mrBbpaPPWuICIBA+CDru43PNMjweBEI44UnOoYY73JynZYSAo3PwxC6REUswVW3
         CGl0rsaD1X25LTKQY7Mjj/YXuAYOXcIymAnfhsTZguRxJdRrhDo4uzih/9Cg+7PphypU
         bcYkuxbYwnjSxnWasnBW3t5A7aAIxWq+b3fllUsSwMvPAgRLoAms6EBt3e03KnEd78q+
         eByw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446600; x=1798051400;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1HGrSIXVAuEe2ohmfzBczmbq6lXcn/neNnPKBjPm7g=;
        b=xQv3mpnA/sU65KcPQhJwsJe6L0xdW0bD9vk8+t4jNol7M+DsMqQDLYD5MXCZSNa39N
         u3y831rFkig2fQe72YBC8hUwqUcIs4Isl+Td0uwxsPaB6QU8kf8pRMNpSa+SZPyBgms7
         mZyCZnCdOIZBhXPPqUyLJAH9zq9clNd7pFDdPG1erTEksWodtgx+uNFqIyaSEXXMVkXs
         2IL44oCk/r2tPDMK+e/FV37/zsF0bu9GvZxOaQ/0zvOvOVBD9z1+tPeivHqN1sg0jewB
         eGLWUYPvlcD4Wkx43hKWgvGHAu3VlgPfbQo77Wy1+boYarn0kSeJartB7lj13pts1LVo
         kOHg==
X-Forwarded-Encrypted: i=1; AL+hErHF4OuT7XeJpC60MJdiLTa3sPpe7wlBfT+lQYaqNK7c6kAwjajWgJ6Tw9M5KGosZsVKzyucY4JRrzYTxlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSmpMfW5/8YXtp29aJFMx8Duzq6z9m3bwua638IZR8FALSMH15
	R79Jevr/Ig/0Fd4sF61r7D0KOGXjEmus6thPcduEo/kw4ABRibiuUiVv/SKOW8ZDnQ4Ll1GPbK2
	m1eKf3HoZ7kuUO7Q9bOQ1XQ==
X-Received: from pfbkx28.prod.google.com ([2002:a05:6a00:6f1c:b0:8db:11e4:b73])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3809:b0:3a7:d9bc:d204 with SMTP id 98e67ed59e1d1-3b95e47f000mr629239a91.17.1797446600051;
 Wed, 16 Dec 2026 10:43:20 -0800 (PST)
Date: Wed, 16 Dec 2026 18:43:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216184318.704174-1-ericchancf@google.com>
Subject: [PATCH] coresight: catu: Avoid calling tmc_etr_get_buffer() under raw_spinlock
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Yabin Cui <yabinc@google.com>, 
	coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock
for enabling/disabling") wrapped catu_enable_hw() in
guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock). However, since
commit 6148652807ba ("coresight: Enable and disable helper devices
adjacent to the path"), catu_enable_hw() calls tmc_etr_get_buffer().

In CS_MODE_SYSFS, tmc_etr_get_sysfs_buffer() allocates and frees ETR
buffers with GFP_KERNEL (which may sleep, e.g. via cma_alloc() in flat
mode) and takes the ETR spinlock. Calling it under
catu_drvdata->spinlock triggers "BUG: scheduling while atomic" and nests
the two spinlocks.

Move coresight_find_input_type() and tmc_etr_get_buffer() into
catu_enable() before acquiring catu_drvdata->spinlock and pass etr_buf
to catu_enable_hw(), matching how tmc_enable_etr_sink_sysfs() prepares
its buffer before entering the spinlock critical section. In
CS_MODE_PERF, tmc_etr_get_buffer() only does an atomic pointer lookup on
the pre-allocated perf buffer. This also avoids leaking the claim tag
when tmc_etr_get_buffer() fails, as the error path now returns before
coresight_claim_device_unlocked().

Fixes: a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock for enabling/disabling")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-catu.c | 31 ++++++++++----------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
index d1f9c89dfeee..15934913a64d 100644
--- a/drivers/hwtracing/coresight/coresight-catu.c
+++ b/drivers/hwtracing/coresight/coresight-catu.c
@@ -394,18 +394,12 @@ static int catu_wait_for_ready(struct catu_drvdata *drvdata)
 	return coresight_timeout(csa, CATU_STATUS, CATU_STATUS_READY, 1);
 }
 
-static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
-			  struct coresight_path *path)
+static int catu_enable_hw(struct catu_drvdata *drvdata, struct etr_buf *etr_buf)
 {
 	int rc;
 	u32 control, mode;
-	struct etr_buf *etr_buf = NULL;
 	struct device *dev = &drvdata->csdev->dev;
 	struct coresight_device *csdev = drvdata->csdev;
-	struct coresight_device *etrdev;
-	union coresight_dev_subtype etr_subtype = {
-		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
-	};
 
 	if (catu_wait_for_ready(drvdata))
 		dev_warn(dev, "Timeout while waiting for READY\n");
@@ -420,13 +414,6 @@ static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
 	if (rc)
 		return rc;
 
-	etrdev = coresight_find_input_type(
-		csdev->pdata, CORESIGHT_DEV_TYPE_SINK, etr_subtype);
-	if (etrdev) {
-		etr_buf = tmc_etr_get_buffer(etrdev, cs_mode, path);
-		if (IS_ERR(etr_buf))
-			return PTR_ERR(etr_buf);
-	}
 	control |= BIT(CATU_CONTROL_ENABLE);
 
 	if (etr_buf && etr_buf->mode == ETR_MODE_CATU) {
@@ -456,12 +443,26 @@ static int catu_enable(struct coresight_device *csdev, enum cs_mode mode,
 		       struct coresight_path *path)
 {
 	int rc = 0;
+	struct etr_buf *etr_buf = NULL;
+	struct coresight_device *etrdev;
 	struct catu_drvdata *catu_drvdata = csdev_to_catu_drvdata(csdev);
+	union coresight_dev_subtype etr_subtype = {
+		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
+	};
+
+	etrdev = coresight_find_input_type(csdev->pdata,
+					   CORESIGHT_DEV_TYPE_SINK,
+					   etr_subtype);
+	if (etrdev) {
+		etr_buf = tmc_etr_get_buffer(etrdev, mode, path);
+		if (IS_ERR(etr_buf))
+			return PTR_ERR(etr_buf);
+	}
 
 	guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock);
 	if (csdev->refcnt == 0) {
 		CS_UNLOCK(catu_drvdata->base);
-		rc = catu_enable_hw(catu_drvdata, mode, path);
+		rc = catu_enable_hw(catu_drvdata, etr_buf);
 		CS_LOCK(catu_drvdata->base);
 	}
 	if (!rc)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

