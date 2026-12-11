Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016403;
	b=XaAbgvDvYDQZL/ngvzVu6crYpFkuH+cIsge/Yk13iujaUG3heChi/+OaEza5t93OY8q3
	 cqa3mu5W9ld9Gl4HkpNlo3GrJ2wHfE8bEtS/UiFV7mMDWvMTgqXvTLzGgUMdW2MvtkYa2
	 zR+JWlpdXV7Z6MGSuLbRgDmoBYa9rw51sT1Eu1n1jNgVvHViC2sHZB0at3oCsJHS+/Qyp
	 MZxtjAwpJfoQX8rL93mfuzXPKFgTIamGHRs9H426vzyvNH8gGE938T4R/k81Iph3c17ot
	 gMmdsidIYFUJK+KPdJwuFtrReKwpQdeOoVZuAr5lJgbE2joxE4RjuRectxkzUbWzIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=;
	b=uV04Xx+lQj5WLMoCgY/eXxnn9Oo+Q8Z1efTxCS3otCq+rbRPCeLe+cdrdmYYGJJlrjxc
	 LuKBDsoLzFlWgeYo7IyGTHf6mUtcYBwtSBHtLcVfrxu7glTL1ysPDOrPDk0OuxiYNMdqw
	 DijSq8ifE1APxXpmSRQlTnMTSVlgEFMAfSIozzhCa2r6oEfDpIsIqSnIHmzaedqNUtDRv
	 ZF40VhNCUP5fMPzLbh1m5yq8SRtoUUZD1JXZALS3bnLJ5y7V2/rSXEu0uN0WNI707w8wT
	 x0SPJOmHfsHWfu7jITBasq8I2Bw3e1O5LlUw4Vav0H4YN0NBcs4bUPhFRWKiVmTdj8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lClJG4I/";
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF3F606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF3F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lClJG4I/
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce16011b004so850263a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016402; x=1797621202; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=;
        b=lClJG4I/3mUGxEJw/zrLzsRIbKnjv+9hHiOe0cZlii7NOn5N6MYU1RmsQMxvhAQGpS
         BvEP8lM2uVBf4v8oH94uhCR69e2oGlx68BsidOlBAZMYyEgbAX71UWRYy0bJYQPgm37t
         EOjwqyWNg3B7LaGsYTRY0Srf2rLDXgnBGHpdta9E4Gy0mGwyvJsJCNsh9T895V+2/5OZ
         SdOSKEoBsVEJ95OtW3yWWBTMRoQ1ZcenpUMMyeHxg/T/jJ5kUv6OWHRtgSys2Mi5f49h
         cq6PAGUKslVWoTmNPdLr0TL6NCLK9Qpb2TkMMuSIuF4w5JPyT8ASmgbb0ssAlo+k4xY8
         FphA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016402; x=1797621202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=;
        b=fvkM1mNwwssLxrHrVfM0Nbb6N+qFIpNt1XQPtPNWyBiNDEoDu0vg9hMJqkhvjN5b7f
         QjLWW7X6lWPm4KusUxkMxgGbCFq3gDvv7Dn1eM+krnq/BuKJHM+QqH8PgVZRhiZ8HsgE
         ksQ5QS3nw7lnEFj7y9QjjN4xO4HHvGuDN6gaODNOWhaGwHvp4mA71655Ykoq3gs1zbjd
         KfI6vdcLkw9k4VG9LxOFCFqmsMJyR9LEMhfWxGsri+2TMTLTuH72m7sMcpSfyb4GABEx
         AqMjNJyclvyfsXNR5I8dAD1WZwFuAsj/Svoc5UFL5Icbo8CkVRZpzncQhIzzlNXM2Kg7
         KScw==
X-Forwarded-Encrypted: i=1; AL+hErEZoWORfmqFrbVr8CgG5/0edI6c6dqYUb7p+gEJNAQxS6w+axlLk+EZUboVoyf90Da1+Ah5potz8BCjUCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lT+YTafupLEIJAPSv8u5XzYQ8wlkxrqnSH/IsV3/KZL33lLfn
	hXr7mWDFvA4M4pC2vJnojaNhoAZsrS3A0g9dOwm2vncxAxN6y8SY07ozoIjHi8ZRW5oYAFjnmmB
	nvNsKokkmKFHpib8GZt8aIw==
X-Received: from pgoc8-n2.prod.google.com ([2002:a05:6a02:8c08:20b0:ce1:6784:106e])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1609:b0:3e2:4845:799a with SMTP id adf61e73a8af0-41fa93fc3edmr1867554637.37.1797016401618;
 Fri, 11 Dec 2026 11:13:21 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:16 +0000
In-Reply-To: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-3-ericchancf@google.com>
Subject: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Add support for the Embedded Trace Streamer (ETS) configuration of the
CoreSight Trace Memory Controller (TMC), identified by DEVID[7:6] = 0b11.

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (for example, a USB trace bridge). Currently
__tmc_probe() rejects ETS devices with -EINVAL.

Register ETS as a CORESIGHT_DEV_SUBTYPE_SINK_PORT sink supporting sysfs
mode:
- Expose trigger_cntr and stop_on_flush via coresight_ets_groups,
  omitting buffer_size.
- Skip misc character device registration and RSZ reads because ETS has
  no readable memory buffer.
- Remove the stale ret = -ENOMEM initialization in __tmc_probe() so the
  no-miscdev path returns 0 on success.
- Add ETS enable/disable hardware operations in coresight-tmc-ets.c and
  stop active ETS streams in tmc_shutdown().

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
 5 files changed, 199 insertions(+), 8 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
index 55e298b9c4a4..9b836877ebf6 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
@@ -90,7 +90,8 @@ KernelVersion:	4.19
 Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
 Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
 		mode. Writable only for TMC-ETR configurations. The value
-		should be aligned to the kernel pagesize.
+		should be aligned to the kernel pagesize. Not available
+		for TMC-ETS configurations.
 
 What:		/sys/bus/coresight/devices/<memory_map>.tmc/buf_modes_available
 Date:		August 2023
diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
index ab16d06783a5..753f55e0bfc2 100644
--- a/drivers/hwtracing/coresight/Makefile
+++ b/drivers/hwtracing/coresight/Makefile
@@ -31,7 +31,7 @@ coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
 		coresight-syscfg-configfs.o coresight-trace-id.o
 obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) += coresight-tmc.o
 coresight-tmc-y := coresight-tmc-core.o coresight-tmc-etf.o \
-		      coresight-tmc-etr.o
+		      coresight-tmc-etr.o coresight-tmc-ets.o
 obj-$(CONFIG_CORESIGHT_SINK_TPIU) += coresight-tpiu.o
 obj-$(CONFIG_CORESIGHT_SINK_ETBV10) += coresight-etb10.o
 obj-$(CONFIG_CORESIGHT_LINKS_AND_SINKS) += coresight-funnel.o \
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..f46705c07f9c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -293,9 +293,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
 		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
 	case TMC_CONFIG_TYPE_ETR:
 		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
+	default:
+		return -EINVAL;
 	}
-
-	return -EINVAL;
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -565,10 +565,20 @@ static struct attribute *coresight_tmc_attrs[] = {
 	NULL,
 };
 
+static struct attribute *coresight_tmc_ets_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	&dev_attr_stop_on_flush.attr,
+	NULL,
+};
+
 static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+static const struct attribute_group coresight_tmc_ets_group = {
+	.attrs = coresight_tmc_ets_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -587,6 +597,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
 	NULL,
 };
 
+static const struct attribute_group *coresight_ets_groups[] = {
+	&coresight_tmc_ets_group,
+	&coresight_tmc_mgmt_group,
+	NULL,
+};
+
 static bool tmc_etr_can_use_sg(struct device *dev)
 {
 	int ret;
@@ -784,8 +800,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
-	ret = -ENOMEM;
-
 	/* Validity for the resource is already checked by the AMBA core */
 	base = devm_ioremap_resource(dev, res);
 	if (IS_ERR(base)) {
@@ -808,7 +822,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
 		drvdata->size = tmc_etr_get_default_buffer_size(dev);
 		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
+	} else if (drvdata->config_type == TMC_CONFIG_TYPE_ETB ||
+		   drvdata->config_type == TMC_CONFIG_TYPE_ETF) {
 		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
 	}
 
@@ -844,6 +859,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
 		break;
+	case TMC_CONFIG_TYPE_ETS:
+		desc.groups = coresight_ets_groups;
+		desc.type = CORESIGHT_DEV_TYPE_SINK;
+		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_PORT;
+		desc.ops = &tmc_ets_cs_ops;
+		dev_list = "tmc_ets";
+		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
 		ret = -EINVAL;
@@ -871,6 +893,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		goto out;
 	}
 
+	/* ETS has no readable memory buffer, so skip miscdev registration */
+	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		goto out;
+
 	drvdata->miscdev.name = desc.name;
 	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
 	drvdata->miscdev.fops = &tmc_fops;
@@ -910,6 +936,8 @@ static void tmc_shutdown(struct amba_device *adev)
 
 	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
 		tmc_etr_disable_hw(drvdata);
+	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		tmc_ets_disable_hw(drvdata);
 
 	/*
 	 * We do not care about coresight unregister here unlike remove
@@ -929,7 +957,8 @@ static void __tmc_remove(struct device *dev)
 	 * etb fops in this case, device is there until last file
 	 * handler to this device is closed.
 	 */
-	misc_deregister(&drvdata->miscdev);
+	if (drvdata->miscdev.fops)
+		misc_deregister(&drvdata->miscdev);
 	if (drvdata->crashdev.fops)
 		misc_deregister(&drvdata->crashdev);
 	coresight_unregister(drvdata->csdev);
diff --git a/drivers/hwtracing/coresight/coresight-tmc-ets.c b/drivers/hwtracing/coresight/coresight-tmc-ets.c
new file mode 100644
index 000000000000..8467fdb8f8cb
--- /dev/null
+++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Google LLC
+ * Author: Eric Chan <ericchancf@google.com>
+ */
+
+#include <linux/coresight.h>
+#include <linux/device.h>
+#include <linux/io.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include "coresight-priv.h"
+#include "coresight-tmc.h"
+
+static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
+{
+	int rc = 0;
+	u32 ffcr;
+
+	CS_UNLOCK(drvdata->base);
+
+	/* Wait for TMCSReady bit to be set */
+	rc = tmc_wait_for_tmcready(drvdata);
+	if (rc) {
+		dev_err(&drvdata->csdev->dev,
+			"Failed to enable: TMC not ready\n");
+		CS_LOCK(drvdata->base);
+		return rc;
+	}
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
+		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
+	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
+	tmc_enable_hw(drvdata);
+
+	CS_LOCK(drvdata->base);
+	return rc;
+}
+
+static int tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
+{
+	int rc = coresight_claim_device(drvdata->csdev);
+
+	if (rc)
+		return rc;
+
+	rc = __tmc_ets_enable_hw(drvdata);
+	if (rc)
+		coresight_disclaim_device(drvdata->csdev);
+
+	return rc;
+}
+
+static void __tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
+{
+	CS_UNLOCK(drvdata->base);
+
+	tmc_flush_and_stop(drvdata);
+
+	tmc_disable_hw(drvdata);
+
+	CS_LOCK(drvdata->base);
+}
+
+void tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
+{
+	__tmc_ets_disable_hw(drvdata);
+	coresight_disclaim_device(drvdata->csdev);
+}
+
+static int tmc_enable_ets_sink_sysfs(struct coresight_device *csdev)
+{
+	int ret = 0;
+	unsigned long flags;
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+
+	/*
+	 * In sysFS mode we can have multiple writers per sink. Since this
+	 * sink is already enabled, the HW need not be touched.
+	 */
+	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
+		csdev->refcnt++;
+		goto out;
+	}
+
+	ret = tmc_ets_enable_hw(drvdata);
+	if (!ret) {
+		coresight_set_mode(csdev, CS_MODE_SYSFS);
+		csdev->refcnt++;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return ret;
+}
+
+static int tmc_enable_ets_sink(struct coresight_device *csdev,
+			       enum cs_mode mode,
+			       struct coresight_path *path)
+{
+	int ret;
+
+	switch (mode) {
+	case CS_MODE_SYSFS:
+		ret = tmc_enable_ets_sink_sysfs(csdev);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	if (ret)
+		return ret;
+
+	dev_dbg(&csdev->dev, "TMC-ETS enabled\n");
+	return 0;
+}
+
+static int tmc_disable_ets_sink(struct coresight_device *csdev)
+{
+	unsigned long flags;
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+
+	csdev->refcnt--;
+	if (csdev->refcnt) {
+		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+		return -EBUSY;
+	}
+
+	/* Complain if we (somehow) got out of sync */
+	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
+	tmc_ets_disable_hw(drvdata);
+	coresight_set_mode(csdev, CS_MODE_DISABLED);
+
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	dev_dbg(&csdev->dev, "TMC-ETS disabled\n");
+	return 0;
+}
+
+static const struct coresight_ops_sink tmc_ets_sink_ops = {
+	.enable		= tmc_enable_ets_sink,
+	.disable	= tmc_disable_ets_sink,
+};
+
+const struct coresight_ops tmc_ets_cs_ops = {
+	.sink_ops	= &tmc_ets_sink_ops,
+};
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..795efaff5251 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -105,6 +105,7 @@ enum tmc_config_type {
 	TMC_CONFIG_TYPE_ETB,
 	TMC_CONFIG_TYPE_ETR,
 	TMC_CONFIG_TYPE_ETF,
+	TMC_CONFIG_TYPE_ETS,
 };
 
 enum tmc_mode {
@@ -342,6 +343,9 @@ extern const struct coresight_ops tmc_etr_cs_ops;
 ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
 				loff_t pos, size_t len, char **bufpp);
 
+/* ETS functions */
+void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
+extern const struct coresight_ops tmc_ets_cs_ops;
 
 #define TMC_REG_PAIR(name, lo_off, hi_off)				\
 static inline u64							\
-- 
2.56.1.987.g2ec0ab4260-goog

