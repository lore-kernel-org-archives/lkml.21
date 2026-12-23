Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033033;
	b=BrU32d1UrZ8XPPYuIad7q8geI9L8GdduoQxawIgHrAKzpKKCYDqldFmfoZ0Uk3aH65DW
	 2rlDYEbetLpHnAD91rqApsIeuLVE0504DC67quoGNJppkAxRKbJ6PlmGz50r4p3X57EJD
	 h/J7JJ8QADGAPNaO985ts1qdqWUSHu7DEimnTA34fPlZ+vs+5/caztLhpyUf+YtzwvI3Q
	 ER3b99wVRpLVb1H1Q1LUwBexrlssGvpW6IdOE0xciTiyR9CwfdqdKNCk01DHrd1GXc5MV
	 pr1D2I7/zEJQtNmL/YUKU+EQe4hs2LTPxI426/2m9976DxPSVvmLpBBoDJNoU2KDvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qZ47WqS94wpuZBbVLVBiFmTdp2Spr/NkJFqV4lKSjHM=;
	b=bzcnbx56H5+wnvDLKOHzazSEg5zxaWFnGFjORgknV8YoibYFnze9gcojkmqX7Nl185mG
	 07+WUb86IJURWbb8QdOMNtwN0FJq3z2X9aQ9zJ/gCy+7KfFAopTR5t5op9d36P9lW1FFI
	 H+3kTSrzVBTk4K3YMTJsDkuHCRcaOCDM4nGrEDkAwQxy6ewuKeEsdu4xVKIYcywCKdpKB
	 UcMtWm3FHSi4vpAa51/8khJqOkSws9AdP/2yStpRTX40tqCETSuo/Nofb0Dso7vIcOilO
	 O8+dzfUgQya+k53HhMVynXOAsrD5zNL0ur1kSvdnkj00uxzwBAPygU6X2DNMvxPlBIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hplWJHUo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32E2F606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32E2F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hplWJHUo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0AC18152B;
	Wed, 23 Dec 2026 05:37:10 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D3BF73F85F;
	Wed, 23 Dec 2026 05:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033032; bh=C+BWppngxRGc3NkLGhLM9EdsODLY9v+DDDX6cT0KcO8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hplWJHUozoJraHKlLSFxLBmMFJu2rEGgAm1LSt99VRhggLYcCzCqtWB6v3rl4P/Zo
	 RTCYvI3tu/65Qfk2fxeZScSCbhKENidwgWpZoWEZxLLQivIMgC/8La0Gyy6gwbKytU
	 JUGDHGS2UiqDAwGTmPN3d4c7Jn0QFrzqymf7mGaA=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:48 +0000
Subject: [PATCH v4 04/20] coresight: trbe: Clear buffer status on CPU
 resume
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-4-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=4538;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=C+BWppngxRGc3NkLGhLM9EdsODLY9v+DDDX6cT0KcO8=;
 b=bDi9SttjgQrD5etXnhABP7p80PGOHVgzb4jyutpuYaQS/wApr4rOekauknPGYiIwtPHG4/gt/
 BhF0ixM/CzzDaQxTc3unGrAnLM9Sg2ZA9Q1zh7zt6PhisXS5cRqT/dy
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Returning from CPU powerdown involves a Cold reset, which leaves
TRBSR_EL1.IRQ architecturally UNKNOWN.

Without an active trace path, CoreSight skips restoring the TRBE
registers. If TRBSR_EL1.IRQ is set, the CPU can take a spurious
interrupt when local interrupts are unmasked.

Add a pm_reset() callback for the per-CPU sink and use it to clear
TRBSR_EL1 on CPU_PM_EXIT, even when no trace path is active. Run it
before restoring the path so that arm_trbe_restore() reinstates any
pending interrupt saved before powerdown.

Serialize the callback with updates to the per-CPU sink pointer and
clear the pointer before unregistering the sink.

Fixes: da06d6eb523b ("coresight: trbe: Save and restore state across CPU low power state")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-core.c | 15 +++++++++++++++
 drivers/hwtracing/coresight/coresight-trbe.c | 13 ++++++++++++-
 include/linux/coresight.h                    |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783fb0b499f4d9ad0c635725ed20f4d..5629e9731f26b762a2d3f77380a2f570d2febe7a 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -95,6 +95,7 @@ EXPORT_SYMBOL_GPL(coresight_remove_cti_ops);
 
 void coresight_set_percpu_sink(int cpu, struct coresight_device *csdev)
 {
+	guard(raw_spinlock_irqsave)(&coresight_dev_lock);
 	per_cpu(csdev_sink, cpu) = csdev;
 }
 EXPORT_SYMBOL_GPL(coresight_set_percpu_sink);
@@ -2004,6 +2005,17 @@ static void coresight_pm_restore(struct coresight_path *path)
 	this_cpu_write(percpu_pm_failed, true);
 }
 
+static void coresight_pm_reset(void)
+{
+	struct coresight_device *csdev;
+
+	guard(raw_spinlock)(&coresight_dev_lock);
+
+	csdev = this_cpu_read(csdev_sink);
+	if (csdev && coresight_ops(csdev)->pm_reset)
+		coresight_ops(csdev)->pm_reset(csdev);
+}
+
 static int coresight_cpu_pm_notify(struct notifier_block *nb, unsigned long cmd,
 				   void *v)
 {
@@ -2011,6 +2023,9 @@ static int coresight_cpu_pm_notify(struct notifier_block *nb, unsigned long cmd,
 		coresight_cpu_get_active_path(CS_MODE_SYSFS | CS_MODE_PERF);
 	int ret;
 
+	if (cmd == CPU_PM_EXIT)
+		coresight_pm_reset();
+
 	ret = coresight_pm_is_needed(path);
 	if (ret <= 0)
 		return ret ? NOTIFY_BAD : NOTIFY_DONE;
diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 088ee15bfa4cc5dd938bba908ac28c69badc5ded..969860c06faa180750839a473b1af321f23620a1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1217,6 +1217,16 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static void arm_trbe_pm_reset(__maybe_unused struct coresight_device *csdev)
+{
+	/*
+	 * TRBSR_EL1 status fields are architecturally UNKNOWN after
+	 * a Cold reset.
+	 */
+	write_sysreg_s(0, SYS_TRBSR_EL1);
+	isb();
+}
+
 static int arm_trbe_save(struct coresight_device *csdev)
 {
 	struct trbe_cpudata *cpudata = dev_get_drvdata(&csdev->dev);
@@ -1266,6 +1276,7 @@ static const struct coresight_ops_sink arm_trbe_sink_ops = {
 };
 
 static const struct coresight_ops arm_trbe_cs_ops = {
+	.pm_reset		= arm_trbe_pm_reset,
 	.pm_save_disable	= arm_trbe_save,
 	.pm_restore_enable	= arm_trbe_restore,
 	.sink_ops		= &arm_trbe_sink_ops,
@@ -1449,8 +1460,8 @@ static void arm_trbe_remove_coresight_cpu(struct trbe_drvdata *drvdata, int cpu)
 	struct coresight_device *trbe_csdev = coresight_get_percpu_sink(cpu);
 
 	if (trbe_csdev) {
-		coresight_unregister(trbe_csdev);
 		coresight_set_percpu_sink(cpu, NULL);
+		coresight_unregister(trbe_csdev);
 	}
 }
 
diff --git a/include/linux/coresight.h b/include/linux/coresight.h
index 50ad4a7c3ac10e192e4fe03c7740bea7624077de..d0a8ca3f80356a5795d16d4a1d9462c69cd1c53f 100644
--- a/include/linux/coresight.h
+++ b/include/linux/coresight.h
@@ -444,6 +444,7 @@ struct coresight_ops_panic {
 struct coresight_ops {
 	int (*trace_id)(struct coresight_device *csdev, enum cs_mode mode,
 			struct coresight_device *sink);
+	void (*pm_reset)(struct coresight_device *csdev);
 	int (*pm_save_disable)(struct coresight_device *csdev);
 	void (*pm_restore_enable)(struct coresight_device *csdev);
 	const struct coresight_ops_sink *sink_ops;

-- 
2.34.1

