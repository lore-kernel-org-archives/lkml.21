Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523390;
	b=mWNzO4cd8837Uao69WXgZsth+6BcNnlqXOzs2FgfS5iPSgsrVdUtBiiooqb2ra48IXZV
	 6nCJT4g8QJhQPsyAVYkrdVo+Vd8g+nW6I0b/XqgfmDIouCK+IQZtqEzo6/kIxDBXVM2eB
	 WfP2pnEAavI8t3D/c07fbTf9ayqlimvfuVcxwL1UHtfehHKoVNw3mJHdcS9D/j/QHSM7h
	 COw75Nnxa5bfcytVt2BcOlSbQ5PAMFaumVV9sVB7w6mrtqnyhNM6dnymyzTqRNcqkYVQR
	 ETz69NL2/gYaKNROTNlHwKF4YLRK20aF/IDSF7Ue3N7SBqiEta5kt3W/iDoEJlSlcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523390;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=otXDHc/fHFA20kvkCUETe9DssBAyvmMoUwvWqQT0VR0=;
	b=nSiWgN2pVo79b4zQ+XOTg489Ho/N0AVoDiuswLxfDqv+mAr/SS8RDM1qm2aqN/oHL7dQ
	 vQ38wjZkWMD2DxafQV59+5YDPJMAB0zFmpeidh7BRlWyieRSYyBOYDsORYOWy+p94BQ4E
	 v1eOX7uUl//KEfvBR88lmHLqxm7AlV8VphZJOQrgCGrwlNC/tZ3N7GmCFRYB6Qi7a/3pV
	 mnM9RmtdmReU98cu7yXhQg5i9RvivJhU5I5HX+Bs4KN/cbe8yN+u5NepgkoluO8+S6qh0
	 pN5an7+UZHAYSuFdpqZCqjIbS7t1voNdqX5Ktew6Vw0opJkUslAaSuYOScVdGUF0oPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=et8f688h;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5FE260A3801
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FE260A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=et8f688h
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6D377143D;
	Thu, 17 Dec 2026 08:03:06 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 45AA33F628;
	Thu, 17 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523389; bh=LYvgy81BRlkrB8WK6LX4BgbPtzB/t7O2JOtuwz1acWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=et8f688hnI2T86MUvbG32KMQqkRuUexeOBUt4EDEYGdVP2Ug+wp9YHU04OwPsAa0R
	 X47Vgim9cDeulYkRxBfyY6wxlewvRgHnl4THWErqaeD8qyoJqeXCv8zwHV727S1AM7
	 +OYW8i4is/UmeSZME47uTr6lWdQae/grTB5l1kg8=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:46 +0000
Subject: [PATCH v3 07/20] coresight: trbe: Validate perf handle before
 using sink data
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
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-7-5dd125dcbc15@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2253;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=LYvgy81BRlkrB8WK6LX4BgbPtzB/t7O2JOtuwz1acWU=;
 b=gn83xatyrQawOSk8f8GVlXVNFqgKidqS0/TXjx9yhHVJYDKYEMKFK/UUO7HR7Eg49/xhR1pm8
 6hlV9/o7eiEChD8JVkF7pIJlJhaC6Z2/aUABg+kr6IDoizJ434szyM4
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

The TRBE IRQ handler calls etm_perf_sink_config(handle) before
validating the per-CPU perf handle and its AUX transaction. This may
dereference a NULL handle after disabling TRBE or access stale sink
data after perf_aux_output_end().

Validate the handle and AUX transaction before accessing the sink
configuration. Move the local buffer lookup closer to its use.
Remove the warning for a NULL handle, which is expected after
disabling TRBE.

Fixes: ac0ba2100298 ("coresight: trbe: Work around the ignored system register writes")
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 797a080292c3055993b4aa14563427a8e9d5c202..be3f6dbdd15d1b59f5b5a88c32b96fa1ab1c7b9d 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1171,12 +1171,18 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
 	struct perf_output_handle **handle_ptr = dev;
 	struct perf_output_handle *handle = *handle_ptr;
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	struct trbe_buf *buf;
 	enum trbe_fault_action act;
 	u64 status;
 	bool truncated = false;
 	u64 trfcr;
 
+	if (!handle || !perf_get_aux(handle))
+		return IRQ_NONE;
+
+	if (!is_perf_trbe(handle))
+		return IRQ_NONE;
+
 	/* Reads to TRBSR_EL1 is fine when TRBE is active */
 	status = read_sysreg_s(SYS_TRBSR_EL1);
 	/*
@@ -1192,16 +1198,11 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
+	buf = etm_perf_sink_config(handle);
 	trbe_drain_and_disable_local(buf->cpudata);
 	clr_trbe_irq();
 	isb();
 
-	if (WARN_ON_ONCE(!handle) || !perf_get_aux(handle))
-		return IRQ_NONE;
-
-	if (!is_perf_trbe(handle))
-		return IRQ_NONE;
-
 	act = trbe_get_fault_act(handle, status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:

-- 
2.34.1

