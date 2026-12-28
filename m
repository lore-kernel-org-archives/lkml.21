Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490074;
	b=1e5J8iSrp17FrFIhVo8KNh3v0IpDaGB1M1pVmK1ENkJZRU5dWcpCiSTV6wOOCQ1FjfdE
	 PeFuZGdM+1Ek80MEBT0hKMIw3sSolI6qMflZWxLGfUsfiD/4vUJmnBGEZMe7uVkp/C5Ed
	 ByUIh5XfQ3yImCMS7Mo3bqq3hhnWOaovZAJFCIkk8NaPAcu6DUrGZFaUuzqdRdcWGFeal
	 G+vdYs66gnS3287QiEvKiy5p5zm0bal5vrvg0k+MTcOCw+okJLUycp07kxPllaVaSQLVb
	 kJMOXGu3tsHiWNvuVjyT56yS/kDwHzOH6NqeLF2EPHDYmabhNfGBkyWY1KhqHwWPe9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490074;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=P3L4aGCPkUgc5bTYiOFEdMvijoWle0hF/nCPhTY9qxw=;
	b=tAhcpJnRXN2qFztctV7uaIP3/Qo8G1IXaiTFyHjc+DA+K0zM6cSM8X4s0XW7Jrj5uJnk
	 etCJBYUi93ZiGPLGUz92dSCpacb9VBIrArnpiX0GzL32rU0mdLHaxWSWk6IBCaiEhtGsq
	 6uLZ+N5rK5unYbMNoe4jquum/SD87juWoIbBemntKgpPi98jp9Uz53Sm7/3YlZFMkW5SB
	 +OeJ7bOAUtb06yKmrgsfIG/JQLvtn3QDDZ2i9GZ/rbHbY7hPmnTENu6EVugYzxA3Ai0UD
	 KE8EclqujxIPEST7GFXuN1/QpV+OzJ4+s6sD7r6cFJteIIzXv34Xk2KqbB+I8CJUKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gKOj7RRz;
	arc=none smtp.remote-ip=91.218.175.86
Received: from out-86.mta0.migadu.com (out-86.mta0.migadu.com [91.218.175.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897DB606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gKOj7RRz
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eJkyBsIHhT40Ka9FnqmxhcQXfogJi7msxMI/kY44QkU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490071; v=1; x=1799094871;
 b=gKOj7RRzp3dxdp/gvZO6UMcMvMv2qQHFzBjSAKMjI1BSCkRapx3f3u00p8ecddKASYYHDdf6
 3mW5yuIvMwOjYGvq2jbenmpAzPJoNEwUmIO9If1qZxnOgde2I23gINLWg5MBK00JQjkdFprB6cF
 J99IRYR8WVBixwuD+wJk2BHY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 9e6f280b8c38dc1e;
	Mon, 28 Dec 2026 20:34:31 +0000
X-Mizu-Trace-ID: 9e6f280b8c38dc1e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:18 -0800
Subject: [PATCH v2 3/8] drivers/perf: riscv: Fix legacy user access with
 counter delegation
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-3-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

With perf_user_access=2, scounteren permits user reads of CY, TM, and IR
only. However, hpmcounters are allocated for counter delegation usecase.
Reading the counter advertised in the perf mmap user page
traps with SIGILL.

Pin non-sampling legacy PERF_TYPE_HARDWARE cycles and instructions to CY
and IR in rvpmu_deleg_ctr_get_idx(), and share the same predicate in
rvpmu_event_mapped()/unmapped() so only non-sampling hardware cycles and
instructions advertise rdpmc in legacy mode.

If CY or IR is not delegated, or cannot filter privilege modes without
Smcntrpmf, fall back to a programmable counter and don't advertise rdpmc
for those events. KVM guest events are never mmapped, so they don't need
the pin either.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 99 +++++++++++++++++++++++++++-----------------
 1 file changed, 62 insertions(+), 37 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ab7518d5ece93..620ab0443a6d6 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1716,42 +1716,73 @@ static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t
 #endif
 }
 
+/*
+ * In legacy mode, user space may read CY, TM and IR only (scounteren is
+ * 0x7), so counting cycles and instructions must use the fixed counters
+ * for rdpmc to work.
+ */
+static int rvpmu_legacy_fixed_ctr_idx(struct perf_event *event)
+{
+	int idx;
+
+	if (is_sampling_event(event) || event->attr.type != PERF_TYPE_HARDWARE ||
+	    (event->attr.config1 & RISCV_PMU_CONFIG1_GUEST_EVENTS))
+		return -1;
+
+	if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+		idx = 0;
+	else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
+		idx = 2;
+	else
+		return -1;
+
+	if (!rvpmu_is_deleg_event(event))
+		return idx;
+
+	/* Fixed counter must be delegated to pin it here */
+	if (!(cmask[0] & BIT(idx)))
+		return -1;
+
+	/* Without Smcntrpmf, CY and IR cannot filter privilege modes */
+	if (get_deleg_priv_filter_bits(event) &&
+	    !riscv_isa_extension_available(NULL, SMCNTRPMF))
+		return -1;
+
+	return idx;
+}
+
 static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 {
-	struct hw_perf_event *hwc = &event->hw;
 	struct riscv_pmu *rvpmu = to_riscv_pmu(event->pmu);
 	struct cpu_hw_events *cpuc = this_cpu_ptr(rvpmu->hw_events);
-	unsigned long hw_ctr_max_id;
-	u64 priv_filter;
+	u64 priv_filter = get_deleg_priv_filter_bits(event);
+	u32 avail = cmask[0] & ~cpuc->used_hw_ctrs[0];
 	int idx;
 
-	if (!is_sampling_event(event)) {
-		idx = get_deleg_fixed_hw_idx(cpuc, event);
-		if (idx == 0 || idx == 2) {
-			/*
-			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
-			 * use a programmable counter if any filtering was requested.
-			 */
-			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
-			    !get_deleg_priv_filter_bits(event))
-				goto found_idx;
+	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
+		idx = rvpmu_legacy_fixed_ctr_idx(event);
+		if (idx >= 0) {
+			if (!(avail & BIT(idx)))
+				return -ENOENT;
+			goto found;
 		}
 	}
 
-	if (!cmask[0])
-		goto out_err;
-	hw_ctr_max_id = __fls(cmask[0]);
+	if (!is_sampling_event(event) &&
+	    (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF))) {
+		idx = get_deleg_fixed_hw_idx(cpuc, event);
+		if (idx == 0 || idx == 2)
+			goto found;
+	}
+
 	idx = get_deleg_next_hpm_hw_idx(cpuc, event);
-	if (idx <= MAX_FIXED_HW_CTR_ID || idx > hw_ctr_max_id)
-		goto out_err;
-found_idx:
-	priv_filter = get_deleg_priv_filter_bits(event);
-	if (test_and_set_bit(idx, cpuc->used_hw_ctrs))
-		goto out_err;
-	write_deleg_hpmevent(idx, hwc->config, priv_filter);
+	if (idx <= MAX_FIXED_HW_CTR_ID)
+		return -ENOENT;
+
+found:
+	set_bit(idx, cpuc->used_hw_ctrs);
+	write_deleg_hpmevent(idx, event->hw.config, priv_filter);
 	return idx;
-out_err:
-	return -ENOENT;
 }
 
 static void rvpmu_ctr_start(struct perf_event *event, u64 ival)
@@ -2057,12 +2088,9 @@ static void rvpmu_event_mapped(struct perf_event *event, struct mm_struct *mm)
 	if (event->hw.flags & PERF_EVENT_FLAG_NO_USER_ACCESS)
 		return;
 
-	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
-		if (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
-		    event->attr.config != PERF_COUNT_HW_INSTRUCTIONS) {
-			return;
-		}
-	}
+	if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
+	    rvpmu_legacy_fixed_ctr_idx(event) < 0)
+		return;
 
 	/*
 	 * The user mmapped the event to directly access it: this is where
@@ -2092,12 +2120,9 @@ static void rvpmu_event_unmapped(struct perf_event *event, struct mm_struct *mm)
 	if (event->hw.flags & PERF_EVENT_FLAG_NO_USER_ACCESS)
 		return;
 
-	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
-		if (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
-		    event->attr.config != PERF_COUNT_HW_INSTRUCTIONS) {
-			return;
-		}
-	}
+	if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
+	    rvpmu_legacy_fixed_ctr_idx(event) < 0)
+		return;
 
 	/*
 	 * Here we can directly remove user access since the user does not have

-- 
2.53.1-Meta

