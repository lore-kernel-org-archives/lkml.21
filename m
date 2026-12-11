Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016397;
	b=huKAsvO5ghZOPS4ajgYEF3zVDVlHadqBeHX+yIbz8Xyk/LUgE+vo+gSzScSEWXyZWplm
	 STJQAWCQYIGT7aA9xu+k8SpwzlwZ/685QWKG/m910W06UDVf9zKIt8ncuCaM2sXKS05ku
	 IhOoYAlCaQsdDpGUDsGsJoY4gzMFuVJG1gi7k+r4DLKJm8i+8+mchQdu8HiQ4JSOzBjzy
	 co5dhKfWMU/4CvSvgqQ5qW/wRx2gJZcQx5JtGv+FGFhN9wEEHtgK2sdF0XS621H5uMFgq
	 tmvJBYGKvXzczgYc7WbwUR+DDZSce3UUALNTTj5yD0MZjoHU/NINaTysgRV4dxCJpCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=;
	b=hOl3QoTRu08G7kTiGF5hJ4AQaKS84B/SsU/HW7bPszQXUWnW1NRUOyv4khZnqvUyooAG
	 SWytM6dWlMwrbD6dC45oZPIIZTk4ennYQJFDXY1H4x8fhTjdJbB/w+FgkG89CJUdx+t9C
	 pRyUVBytvMTQrL8B+1s6qxE65tc2KD7zpZ+iOV9oVwsv9tybYLSTUm+X5C4BGNrotXHEa
	 vDNNy82aAP3NZsbmWurUaaisEenmodKfEjVxymKL3oOaa1pDUPcNC5RlI2wLVxOGlJJ2O
	 D5T1QPXp4ttURkHbhsXEAE1ihTG36lxUX1jxga9E8SlXOysGQV7Tr11Q8n/2F8qsifw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Iv73R7N/";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF2D606A687
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF2D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Iv73R7N/
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso854140a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016396; x=1797621196; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=;
        b=Iv73R7N/DuZPYAvfqVQFbOKG5clnQvBeKhquOj0gVJoE+ZthRUPMBBHDCgjOK//mag
         KfK+99JRzHzBpXYMaCaYvKJJeCy3gg/2ZcdM1Kd1suZ1q4guWsuul04mo2KY390FBRoo
         iYhpIby/0zdwlUX6zanAi0P6RCkDRY+Nr0cXf3wDCF4MXKfVr4QQja9wH2eCsZU3JGUU
         SDhptQo0d1NHKydrTk3Cn/Mp85ngMW9ClAzFAEvCAUfCGsW+lAo5vA9kEfUrdRsQKRes
         p7V42j/x2u7OSidaUYQWB9a4ynu6YLu2oZLPU9Xknk13FxNcT3ZW0/mut6gEsf1+Cxkm
         avyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016396; x=1797621196;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xnEHM4vFNtThZVzFtSRKFGwDVg41Ro6q2uJ0bhRF7uY=;
        b=gv8BjvUwVqe4rO4DwuuKapVqJ/lMXu7pVouCnAZoiPTtSvzfoVNRdi1leON2AbPVnH
         FTk4HbTWUOdN+DtI003dPNuQyioOnqW5N8u/P3z2IcQcA7/aPzo16Q5SXVcWUVvdItvi
         bSU6xEnjK5RO7mAamZU1eyFeoSOdGjYGn4P5eMxVPy6oVTDDWBO172aqfLfF/KS6tWAx
         SRfTTUleT3ELbuqCmEALk1/Jlbr+KjvsOyJikgTaqR1tuZN5NVHMYyLMwN5S8Z+y44o2
         NcbxhB1reXFBayu/ZS28EYm+2VYEWGt2Z1W1PKbqoIiVF6rb2e7Mwr0FciF6FCUQxgTS
         Z13Q==
X-Forwarded-Encrypted: i=1; AL+hErGgBrhq8Hi6SbjYSyxWIaQXi5HMTdQCulS7X9AjtjLu0Ghw79qxXbVc2MVNFaVfBgfkeVTH6I9PxytBIAk=@vger.kernel.org
X-Gm-Message-State: APuU4Z99ehRTqZggyrqYmUq4Ajropa4M0s1iS/6CyjC1PTkmxGZf+LCc
	J8hZXjAq+3NvgFmD8tOLdfF7yhZFH50YNz1s3FsK0I+EGikMZB+yu1f76bqvXb1NGu/3/0+dVLO
	zIApZeJjRhoVdGBX6Hxt1GA==
X-Received: from pgia9.prod.google.com ([2002:a63:e409:0:b0:ce1:7176:7623])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:328c:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-41f32488bcbmr4046899637.22.1797016395988;
 Fri, 11 Dec 2026 11:13:15 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:11 +0000
In-Reply-To: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191311.1121886-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191311.1121886-3-ericchancf@google.com>
Subject: [PATCH 2/2] coresight: tmc: Expose LBUFLEVEL in mgmt sysfs
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Expose the TMC Latched Buffer Fill Level register (LBUFLEVEL, 0x02C)
under mgmt/ to report the peak trace buffer fill level in 32-bit words
(useful for diagnosing ETF bottlenecks alongside stop_on_flush).

Because reading LBUFLEVEL alters internal TMC state, the TMC TRM
requires the device to be unlocked on read (reads while locked return 0
on SoC-400). Use a dedicated lbuflevel_show() helper with CS_UNLOCK/
CS_LOCK under drvdata->spinlock instead of coresight_simple_reg32(),
and document the ABI entry.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../testing/sysfs-bus-coresight-devices-tmc   | 13 ++++++++
 .../hwtracing/coresight/coresight-tmc-core.c  | 30 +++++++++++++++++++
 2 files changed, 43 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
index 55e298b9c4a4..27d031fccb67 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
@@ -84,6 +84,19 @@ Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
 Description:	(Read) Indicates the capabilities of the Coresight TMC.
 		The value is read directly from the DEVID register, 0xFC8,
 
+What:		/sys/bus/coresight/devices/<memory_map>.tmc/mgmt/lbuflevel
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Eric Chan <ericchancf@google.com>
+Description:	(Read) Shows the value held by the TMC Latched Buffer Fill Level
+		register, which reports the maximum fill level of the trace
+		buffer (in 32-bit words) since the previous read. Reading this
+		register while active updates the latched value to the current
+		fill level; in the Disabled state the last value is retained
+		until the TMC is re-enabled. Returns 0 for ETR in scatter-gather
+		mode. The value is read directly from HW register LBUFLEVEL,
+		0x02C.
+
 What:		/sys/bus/coresight/devices/<memory_map>.tmc/buffer_size
 Date:		December 2018
 KernelVersion:	4.19
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..96ffe25ddcec 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -452,6 +452,35 @@ static enum tmc_mem_intf_width tmc_get_memwidth(u32 devid)
 	return memwidth;
 }
 
+/*
+ * Reading LBUFLEVEL alters internal TMC state (updating the latched level
+ * to the current fill level), so the TMC TRM requires the device to be
+ * unlocked on read; reads while locked return 0. Use a dedicated show
+ * helper instead of coresight_simple_reg32().
+ */
+static ssize_t lbuflevel_show(struct device *dev,
+			      struct device_attribute *attr, char *buf)
+{
+	struct tmc_drvdata *drvdata = dev_get_drvdata(dev->parent);
+	unsigned long flags;
+	u32 val;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev->parent);
+	if (ret < 0)
+		return ret;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	CS_UNLOCK(drvdata->base);
+	val = readl_relaxed(drvdata->base + TMC_LBUFLEVEL);
+	CS_LOCK(drvdata->base);
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+	pm_runtime_put_sync(dev->parent);
+
+	return sysfs_emit(buf, "0x%x\n", val);
+}
+static DEVICE_ATTR_RO(lbuflevel);
+
 static struct attribute *coresight_tmc_mgmt_attrs[] = {
 	coresight_simple_reg32(rsz, TMC_RSZ),
 	coresight_simple_reg32(sts, TMC_STS),
@@ -467,6 +496,7 @@ static struct attribute *coresight_tmc_mgmt_attrs[] = {
 	coresight_simple_reg64(dba, TMC_DBALO, TMC_DBAHI),
 	coresight_simple_reg32(axictl, TMC_AXICTL),
 	coresight_simple_reg32(authstatus, TMC_AUTHSTATUS),
+	&dev_attr_lbuflevel.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

