Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033068;
	b=mkiPD6hDUTZUFyiGumBC6Bw+oXzJED4vj2rj9F3yzh7uya6H4a3xWYd0feYKTEd05Z81
	 zUzl1DztBPiL2U3zxvzdEYn/NfFKu0vwP9XXMLD9zI+TilDzk7JVSx0paod/F0eNg81Jq
	 lpDeC6+6kWmET8DsP2FMp/blgLY/LZN3uCGwQ/vB8uqRRlrZXpe6jFLPyZdA9Kgw6SLFY
	 98Zx673fxN+DPhq1zaKn629ATGprIw7Tojdi6rEJzNwo6kJOPxnH3iurWF+uARMFIay3A
	 FYackC46TRvBAnK8kYemQm+1+gOtWjBJS3hMndWeSm4pzpbuxTR6FBtWKhkMU+V0wsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033068;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=5Ii0BQjpNfSkJnl4smEpEw4u0WdPCH+EE4wiNzTwj+4=;
	b=hKWG4egYoIwDCWX2YyRGgEpneNDu+Yx/kP8lxlPyMkf1dRzbVdnovnW2IhLX+V1tcsOf
	 MrDCB9zQuKgtxcnBLfuG6+IL9j9WLQWMBPgfkc+rGb6BmTXD0DsVeZzGc0ow+TIyDY2Hm
	 mKOXiKGvKoIekBd+k18hqEpTEZFJhgkTAa/l0TiTeK8bonK7e2ZNoedzVZWsRbDUfwRPw
	 KKBOeAZ0QTuX/mB3wNH92XFzIHwC/sQ3wjIk5/tC7rsYKJUd/TB3lKLe6LXEL+Jijx1Z7
	 2NtWjU9IvfVrMgpoCbE1pFSMkH4t2s/2RyfPsF7k/RHg77IyvCzdEa4ixxaacjttwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CxzrmmHv;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C6E2606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6E2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CxzrmmHv
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DFDA21477;
	Wed, 23 Dec 2026 05:37:44 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B56C23F85F;
	Wed, 23 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033067; bh=RbtOcXh5pqOmE9/2r+pEztlPn8zEW1EMb/B0FuHYQ3s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CxzrmmHvuTl0BY7SmeE+mOzHy7N0xdLVbGKAbj1THQX2RdWK+N3mjXjWAb9Ti5hCf
	 P6vy1acz1Dd+8XtHaCpSPA9T6EHKtgZQkGg1KVcSRYNesm9ZaJqPVLtKqKHvaLYAeR
	 yiLrAMaHbneFETj8a56fWd0r9lyLU8pESLMjzhyc=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:04 +0000
Subject: [PATCH v4 20/20] coresight: trbe: Read TRBSR after prohibiting and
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
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-20-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=3839;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=RbtOcXh5pqOmE9/2r+pEztlPn8zEW1EMb/B0FuHYQ3s=;
 b=n69ZJCfH30oU0JrKFQfsLjgz50ajsjyizk3Td/R2FoDCA8Ff85tN0O8TjejVklVTZS0vYAw2+
 ao+jzCiyU5jAbgqBz371K15E0/DomD6bAR5ysRXBW2CDFBqQKLC4uA3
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
index ac5ee7fdedf88cde8674597e65fc320c7915fd13..fe007165e1ddd149bebfb3e86a4a6de487b58424 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1210,24 +1210,41 @@ static bool is_perf_trbe(struct perf_output_handle *handle)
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
@@ -1235,22 +1252,21 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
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
 
@@ -1275,12 +1291,15 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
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
 
 static void arm_trbe_pm_reset(__maybe_unused struct coresight_device *csdev)

-- 
2.34.1

