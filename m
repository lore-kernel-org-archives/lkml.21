Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490069;
	b=Hm5mR3z+q8/aRuDSY2n1y3Uw3vmUyRaEBMh1eTkkPndEzYQmEmyqHnxzsE9RmATRFEqv
	 fcZWLYu/YEDdr+WUbrWLlKX8J0u5sbdyy1ay24s59qn83siAoZbxTbXBcHUh2uxIcDWD9
	 JHPT8IlKQOTfYHY4Gl515aS8YnxWFbEXTNzqbCWl/FTt9npwkUq6Z/6kWliWaAOKf0Sfs
	 LFnuBpccAJF2dLdfduAT8aLgSp5DAW8wxu57PJSPNIvfyOIl4VNsIUn0UiQDr8wfl1pTL
	 bzIfU4bPzYgzaEPSa3MWcYqSks09q+fGmCklBbqLDRSmOoBu+PjyPPr7KuptfWYtdyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490069;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=ldBeHnUFxi/fj3cBIitKsYkANZARwwXCrCwBs51rh1U=;
	b=Pnyj2moFFZ/lT4aiTb/HT1z3afuUhgcJ1MXxSwfl90pby9nbZUjhf34PzX4MwHgkb8M0
	 89BaOxt1sZGXePsgV2CmnROFz6tarSuCBvV6q4vnBL/jNkICCTtgPCmNaEaIAl0BOiw0+
	 2DGncVlcmAwHRLMDI5rl0DaRCqipZTPZHYGCLANwI70B6cZzds7kEewlxYe7zAzxyXq6k
	 m9v1CmN3x1tJVnqroZl6CAtlQKqbdngcprsVTQBb9EOPNYEmQO1llO2b0/2DC8Ubfc2Ju
	 ZUaAtPFrCyNLf5p2DEyjtoRoIYK3NRD7oxbIis+MN/WPNkwy5qfO4XOyVd9f8OsJs7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WqsJCEJO;
	arc=none smtp.remote-ip=95.215.58.122
Received: from out-122.mta1.migadu.com (out-122.mta1.migadu.com [95.215.58.122])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8531606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8531606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WqsJCEJO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AOLc/HXOokZX7iSYfveJZ0FxtpBJbtlqFxCfoBRUO1Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490067; v=1; x=1799094867;
 b=WqsJCEJObaQmyZQw6LwAS9JQ212kIFwGSNc0fD/d9LlTzVPNOCtUWAXAFu0rgaKxOMkS3B+d
 eEmEvZeGhiFyFkTFYMPcRuPW9tKQIyo3RNHSuv0ZfE07pKjcwC9a9Oq5SxwJR2EfhrVEo7+0xDp
 zOy2VdU5weZKEZj9/18JgQe0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 073d9d1e593265f6;
	Mon, 28 Dec 2026 20:34:26 +0000
X-Mizu-Trace-ID: 073d9d1e593265f6
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:17 -0800
Subject: [PATCH v2 2/8] drivers/perf: riscv: Fix cyclecfg and instretcfg
 writes for counter delegation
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-2-b89216655b07@meta.com>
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

Smcntrpmf extension defines only the inhibit bits (62:58) for CY and IR.
However, currently write_deleg_hpmevent() writes both event code and OF bit
into those reserved bits which is not compliant with specification.

Write only filter_bits for fixed counters to make it spec compliant.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 39 ++++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d0973adfddf2c..ab7518d5ece93 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1693,14 +1693,22 @@ static int get_deleg_next_hpm_hw_idx(struct cpu_hw_events *cpuc, struct perf_eve
 
 static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t filter_bits)
 {
-	u64 hpmevent_value = 0;
+	bool fixed_ctr = counter_idx <= MAX_FIXED_HW_CTR_ID;
+	u64 hpmevent_value;
 
-	/* OF bit should be enable during the start if sampling is requested */
-	hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	if (fixed_ctr) {
+		if (!riscv_isa_extension_available(NULL, SMCNTRPMF))
+			return;
+		hpmevent_value = filter_bits;
+	} else {
+		/* OF masks LCOFI until a sampling event clears it at start */
+		hpmevent_value = (event_value & ~HPMEVENT_MASK) | filter_bits | HPMEVENT_OF;
+	}
 #if defined(CONFIG_32BIT)
 	csr_indirect_write(CSR_SIREG2, SISELECT_SSCCFG_BASE, counter_idx,
 			   hpmevent_value & 0xFFFFFFFF);
-	if (riscv_isa_extension_available(NULL, SSCOFPMF))
+	/* cyclecfgh/instretcfgh come with Smcntrpmf, hpmeventh with Sscofpmf */
+	if (fixed_ctr || riscv_isa_extension_available(NULL, SSCOFPMF))
 		csr_indirect_write(CSR_SIREG5, SISELECT_SSCCFG_BASE, counter_idx,
 				   hpmevent_value >> BITS_PER_LONG);
 #else
@@ -1708,16 +1716,6 @@ static void write_deleg_hpmevent(int counter_idx, uint64_t event_value, uint64_t
 #endif
 }
 
-/* cyclecfg/instretcfg only exist with Smcntrpmf; writing them otherwise traps */
-static void clear_deleg_hpmevent(int counter_idx)
-{
-	if ((counter_idx == 0 || counter_idx == 2) &&
-	    !riscv_isa_extension_available(NULL, SMCNTRPMF))
-		return;
-
-	write_deleg_hpmevent(counter_idx, 0, 0);
-}
-
 static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 {
 	struct hw_perf_event *hwc = &event->hw;
@@ -1730,15 +1728,13 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 	if (!is_sampling_event(event)) {
 		idx = get_deleg_fixed_hw_idx(cpuc, event);
 		if (idx == 0 || idx == 2) {
-			/* Priv mode filter bits are only available if smcntrpmf is present */
-			if (riscv_isa_extension_available(NULL, SMCNTRPMF))
-				goto found_idx;
 			/*
 			 * Without smcntrpmf, the fixed counters can't honour exclude_*;
 			 * use a programmable counter if any filtering was requested.
 			 */
-			if (!get_deleg_priv_filter_bits(event))
-				goto skip_update;
+			if (riscv_isa_extension_available(NULL, SMCNTRPMF) ||
+			    !get_deleg_priv_filter_bits(event))
+				goto found_idx;
 		}
 	}
 
@@ -1754,9 +1750,6 @@ static int rvpmu_deleg_ctr_get_idx(struct perf_event *event)
 		goto out_err;
 	write_deleg_hpmevent(idx, hwc->config, priv_filter);
 	return idx;
-skip_update:
-	set_bit(idx, cpuc->used_hw_ctrs);
-	return idx;
 out_err:
 	return -ENOENT;
 }
@@ -1791,7 +1784,7 @@ static void rvpmu_ctr_stop(struct perf_event *event, unsigned long flag)
 		if (flag != RISCV_PMU_STOP_FLAG_RESET)
 			rvpmu_deleg_ctr_stop_mask(BIT(hwc->idx));
 		else
-			clear_deleg_hpmevent(hwc->idx);
+			write_deleg_hpmevent(hwc->idx, 0, 0);
 	} else {
 		rvpmu_sbi_ctr_stop(event, flag);
 	}

-- 
2.53.1-Meta

