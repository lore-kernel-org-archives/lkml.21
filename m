Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523418;
	b=foDw/mk4zK18TwDPf575jik4pawIDcvxFpqZoxhg7t9Gwqtg61RYkiJZBrclUY3tqnUR
	 BevEyHEyMUKFA38xsHyv7ukXzJpjICcncB1iAIRKD5Uve30juotR7opVKzLg1s6x3f7cW
	 do7aRPnjL2/wIqckAh3FWFhEqNDtCAMw1gbB3Gv/6VSRW4F1UZnmewbUUy/DSU5/9Hty3
	 /oBUTV4D6BIpxjCY0Et+1npM8bqkOx1PiJpNnOqon+46aKBZPJ0sNgH//ES+o8x2inQsh
	 qcNNoZiAF8VxZRA9CTDsVk0oOaNzo1JF6KQixAo4tOGBgQsy55w/00kr71d++/DdRqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523418;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/dxHO2AyJog9CsR0CCHQ09PwwO/msMyPNqIVXLgnNcc=;
	b=AFwiPSw0ikq5KUikDvh0YscGm/h7dH92vUO0RPvl8Sn4ziY821iaz31m++HppHY1Lqc0
	 zxZSBfTo/sL3/BD+dxXQ/3xq4SeifgCF7fi06o0EqxKS1lbPp53OpRXXqE3WuvBITGA3Z
	 KsBnDHG/dalmJ86Ao3ZgV6J1a5zupkPbullUVtLjlS73Col7od08e71yrhjefUDGliFpe
	 ocPh6r28sveALEVRQOQ07B4Ksf94gAReCqBhhDpyjusAhN1w44FH4AW0aaiVFIjmaFROu
	 vOJ+q1368FTb8um6limvEiOgTjqS/Q63/8U4iMRg2oLsJCs7Vt1IBZaJxyxVfySjEOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o3zqBQev;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCBF9606B7C1
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCBF9606B7C1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o3zqBQev
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 973241575;
	Thu, 17 Dec 2026 08:03:34 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 719F23F628;
	Thu, 17 Dec 2026 08:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523417; bh=njQeL3f2WqCZ6YnExIngHBz9RM7azC15Bw75gCAl2U4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=o3zqBQeva4WvQ9fKZsO9XAU0dQdlhP6pfF/CNB5yBLlnTga+MAwNP7pLtvc779M1G
	 ZZj77pm+cMUpcB7foBgX8uFkvAA0Sv8gqQiurwpN7TwC/YsGqBUfZf+B/jkwzEUzY1
	 fxzfJ6zneXq7ewMU/a/ncFc43KlZN8SQLjSmU0kY=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:59 +0000
Subject: [PATCH v3 20/20] coresight: trbe: Read TRBSR after prohibiting and
 flushing trace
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-20-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=3819;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=njQeL3f2WqCZ6YnExIngHBz9RM7azC15Bw75gCAl2U4=;
 b=XecMrFD6KgFTh17yqER5NNIeSWbFm2lv1HZLYxkVeRGmTd3zIcRo6H9ipOedvkLu8LYDh0faL
 a4I1/c/fXbGAPiLkEEgitWnLiY431MmQc6jKUTAdGk9tQVrX9OM5bAD
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The IRQ handler needs a stable TRBSR_EL1 value before classifying the
interrupt. If the PE can still generate trace, or if pending trace has
not been flushed, TRBSR can still change while the handler is sampling
it. This is especially important for TRBSR.S bit, which is used to
decide whether the TRBE has stopped.

Move the drain buffer into arm_trbe_prohibit_trace(), so the handler
first prohibits trace and flushes trace before reading TRBSR_EL1. Once
this has been done, the IRQ path no longer needs the unconditional
trbe_drain_and_disable_local(); it only needs to disable TRBE before
handling the stopped-buffer status.

Refactor the IRQ exit path accordingly: restore TRFCR on non-truncated
exits, while the truncated path still runs the perf IRQ work to shut
down the event.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 51 +++++++++++++++++++---------
 1 file changed, 35 insertions(+), 16 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 615432bc883c6ae8aa39c00c2f5e9164667fda52..7853edfff409ae486ea42ac69da257c735c9fc30 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1209,24 +1209,41 @@ static bool is_perf_trbe(struct perf_output_handle *handle)
 	return true;
 }
 
-static u64 cpu_prohibit_trace(void)
+static u64 arm_trbe_prohibit_trace(void)
 {
 	u64 trfcr = read_trfcr();
 
 	/* Prohibit tracing at EL0 & the kernel EL */
 	write_trfcr(trfcr & ~(TRFCR_EL1_ExTRE | TRFCR_EL1_E0TRE));
+
+	/*
+	 * Flush the program-flow trace so that the trace data is visible
+	 * to the local CPU and any external aborts are resolved before
+	 * we read TRBSR_EL1.
+	 */
+	trbe_drain_buffer();
+
+	/* Ensure hardware updates to TRBSR_EL1 are visible */
+	isb();
+
 	/* Return the original value of the TRFCR */
 	return trfcr;
 }
 
+static void arm_trbe_allow_trace(u64 trfcr)
+{
+	/* Allow tracing at EL0 & the kernel EL */
+	write_trfcr(trfcr);
+}
+
 static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
 	struct trbe_cpudata *cpudata = dev;
 	struct perf_output_handle *handle = cpudata->handle;
 	enum trbe_fault_action act;
-	u64 status;
 	bool truncated = false;
-	u64 trfcr;
+	u64 status, trfcr;
+	irqreturn_t ret;
 
 	if (!handle || !perf_get_aux(handle))
 		return IRQ_NONE;
@@ -1234,22 +1251,21 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	if (!is_perf_trbe(handle))
 		return IRQ_NONE;
 
+	/* Prohibit the CPU from tracing before we disable the TRBE */
+	trfcr = arm_trbe_prohibit_trace();
+
 	/* Reads to TRBSR_EL1 is fine when TRBE is active */
 	status = read_sysreg_s(SYS_TRBSR_EL1);
 	/*
 	 * If the pending IRQ was handled by update_buffer callback
 	 * we have nothing to do here.
 	 */
-	if (!is_trbe_irq(status))
-		return IRQ_NONE;
+	if (!is_trbe_irq(status)) {
+		ret = IRQ_NONE;
+		goto out;
+	}
 
-	/* Prohibit the CPU from tracing before we disable the TRBE */
-	trfcr = cpu_prohibit_trace();
-	/*
-	 * Ensure the trace is visible to the CPUs and
-	 * any external aborts have been resolved.
-	 */
-	trbe_drain_and_disable_local(cpudata);
+	set_trbe_disabled(cpudata);
 	clr_trbe_irq();
 	isb();
 
@@ -1274,12 +1290,15 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Otherwise, restore the trace filter controls to
 	 * allow the tracing.
 	 */
-	if (truncated)
+	if (truncated) {
 		irq_work_run();
-	else
-		write_trfcr(trfcr);
+		return IRQ_HANDLED;
+	}
 
-	return IRQ_HANDLED;
+	ret = IRQ_HANDLED;
+out:
+	arm_trbe_allow_trace(trfcr);
+	return ret;
 }
 
 static int arm_trbe_save(struct coresight_device *csdev)

-- 
2.34.1

