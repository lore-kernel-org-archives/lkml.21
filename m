Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931989;
	b=AXp/kaCMS41p3KelS43JUZcwd7HTCv7AwRb18gZr/0Ma0xRVq5xQPvq2z1vfbsB+X410
	 bn/SxOGnabdZM1PkHVGOEJD7Q825UYTSnAIlBAi4i8wKCaS03rvOgiZXpGl742cTLf6+S
	 i/JUI08pAkGmAc9G2dGFjncztFkK9B/+WeUzNkqoayS8KQPi4CAPowM4R/KuYcTbaZMzP
	 tyinIgZfU4cowRPr2s2hK3D/2Z7otYZH5SWtF7eTMJTTMocO5O0IpnDyu1VLJ4vBqq7ZB
	 pYmxV3NuTSwZpW1LeMYRb5jGUC8nCb0i9G31vvmiOn6CmygYB2wbGGQm5DfCaVPKMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931989;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Cf0ISyk4qZxKKdhiLjvBLJekO29AiEggeayidv5FjEQ=;
	b=VGsmiiCBvaZmbJEK1nHRU0rH1atxpwomESF1HYpAW5W4L9Cpok9DRhVmhBAMI1C8pVHd
	 CCzQz7Yks54a4CimbkZVxrbL0Hx4cUKnmtNRkjtW4FyWy5b4ctJ8Lmrob0fwTTPIX82FW
	 jIwPmrJkY4K9GzDcVrj1kEi0KZsKyiQrdpYluq8Us5D5LFpko22LX82PwNFbiaPcXEhav
	 n4kXEddhJWL9h1mQLMvl8PrUqR2nVa/ycVwYIpPd1kQlZY5J5+su7MhX3zloiGHmAca+h
	 jElQO+BOUm1oEUhzay2UiCUxQNRnlz6e4sWq8hgoZ/g+iLGqjJpMAZu6flsNWGibFVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UGWuvRQt;
	arc=none smtp.remote-ip=91.218.175.60
Received: from mta0.migadu.com (out-60.mta0.migadu.com [91.218.175.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171F606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C171F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UGWuvRQt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wk+zKXxLcbxxTa3SjtZYe2LBvlhxSsT5Rbe5rdbp3vw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797931986; v=1; x=1798536786;
 b=UGWuvRQthTncBJY+534lUc+9W+NVxag5jXWk84ZoUbkvERN3DRVidBeTJQ4nk58+kerDMsum
 uUu3PI4V9fxbxuXiDro8WitG7rPpCpE5lOeWyxl5XdY3ESB/07pb1WYPlp5qukxoiffqkmdeQtu
 f8Do+YqbiAIgiCirGSQZC+Vg=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id d7f1f7718438b172;
	Tue, 22 Dec 2026 09:33:06 +0000
X-Mizu-Trace-ID: d7f1f7718438b172
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 22 Dec 2026 01:32:58 -0800
Subject: [PATCH 2/7] drivers/perf: riscv: Fix legacy user access with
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
Message-Id: <20261222-riscv-pmu-cdeleg-fixes-v1-2-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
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

Pin counting legacy PERF_TYPE_HARDWARE cycles and instructions to CY and
IR matching the SBI path. While at it, simplify the logic and only
allow legacy for non-sampling events.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 68 +++++++++++++++++++++++++-------------------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index a04420677e1f7..ff332a6394410 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1740,40 +1740,46 @@ static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t
 
 static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 {
-	struct hw_perf_event *hwc = &event->hw;
 	struct riscv_pmu *rvpmu = to_riscv_pmu(event->pmu);
 	struct cpu_hw_events *cpuc = this_cpu_ptr(rvpmu->hw_events);
-	unsigned long hw_ctr_max_id;
-	u64 priv_filter;
-	int idx;
+	u64 priv_filter = get_deleg_priv_filter_bits(event);
+	u32 avail = cmask[0] & ~cpuc->used_hw_ctrs[0];
+	int idx = -1;
 
 	if (!is_sampling_event(event)) {
-		idx = get_deleg_fixed_hw_idx(cpuc, event);
-		if (idx == 0 || idx == 2) {
-			/*
-			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
-			 * use a programmable counter if any filtering was requested.
-			 */
-			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
-			    !get_deleg_priv_filter_bits(event))
-				goto found_idx;
+		/*
+		 * In legacy mode, user space may read CY, TM and IR only
+		 * (scounteren is 0x7), so counting cycles and instructions
+		 * must use the fixed counters for rdpmc to work.
+		 */
+		if ((event->hw.flags & PERF_EVENT_FLAG_LEGACY) &&
+		    event->attr.type == PERF_TYPE_HARDWARE) {
+			if (event->attr.config == PERF_COUNT_HW_CPU_CYCLES)
+				idx = 0; /* CY counter */
+			else if (event->attr.config == PERF_COUNT_HW_INSTRUCTIONS)
+				idx = 2; /* IR counter */
+			if (idx >= 0) {
+				if (!(avail & BIT(idx)))
+					return -ENOENT;
+				goto found;
+			}
+		}
+
+		if (!priv_filter || riscv_isa_extension_available(NULL, SMCNTRPMF)) {
+			idx = get_deleg_fixed_hw_idx(cpuc, event);
+			if (idx == 0 || idx == 2)
+				goto found;
 		}
 	}
 
-	if (!cmask[0])
-		goto out_err;
-	hw_ctr_max_id = __fls(cmask[0]);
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
@@ -2080,8 +2086,10 @@ static void rvpmu_event_mapped(struct perf_event *event, struct mm_struct *mm)
 		return;
 
 	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
-		if (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
-		    event->attr.config != PERF_COUNT_HW_INSTRUCTIONS) {
+		if (is_sampling_event(event) ||
+		    event->attr.type != PERF_TYPE_HARDWARE ||
+		    (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
+		     event->attr.config != PERF_COUNT_HW_INSTRUCTIONS)) {
 			return;
 		}
 	}
@@ -2115,8 +2123,10 @@ static void rvpmu_event_unmapped(struct perf_event *event, struct mm_struct *mm)
 		return;
 
 	if (event->hw.flags & PERF_EVENT_FLAG_LEGACY) {
-		if (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
-		    event->attr.config != PERF_COUNT_HW_INSTRUCTIONS) {
+		if (is_sampling_event(event) ||
+		    event->attr.type != PERF_TYPE_HARDWARE ||
+		    (event->attr.config != PERF_COUNT_HW_CPU_CYCLES &&
+		     event->attr.config != PERF_COUNT_HW_INSTRUCTIONS)) {
 			return;
 		}
 	}

-- 
2.53.1-Meta

