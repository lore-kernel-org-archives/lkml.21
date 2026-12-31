Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710363;
	b=ayuBG6Y4QFhshNfwXBHYQQnBSpHs42vdaCJdYtGxCSBxpWbXBy8Qu93AZf9C47VlXWyJ
	 iW9ckvjckLhCekK7zF9abGRsMqoZq8Q2Kfs5A5QkbxYxB1MSL3E9hEatzRjyoHWKyR0JM
	 sE8Ov84fmyPtJ00V5bZlRvpADta0WTItxqwl0N/GVAy4wh2ibrwCutRw5y0DIP7dcSLds
	 SAz4TYBoiuGY737siqmQhY9NZGqKsZd+TzpXu0En/1KbcB/O9hpvTMMP1vORsoIC1Y3uk
	 Ej/QZFqIiCuuT7PShabwmKrS0y0qkPEqHYqlGqWXexXqXjVV7192Pk2FzSPkZPXnS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KrM9aiMo/4Jv793+tGkbzgl3lDRZcUgO/z43Uzjv1I0=;
	b=XUEkDU67MPOICQyeLv6P4DfsGoFbutLwCp70wR4ZjNuTThQLXewpbobXNKWasY9W5nWQ
	 jyaqYaDrEmld0X0CJD/RlQ54n9r91rbbak2z0faGXcoVXRHsgDDkemW1kCofVkH6sFcTL
	 4WJ9xi9mMpWmao5YLX6dyWEKi/eeDanF68ar/0tYwSEuENm9HgI5QzYMp3A1wrOE4/TzM
	 DjLfOW0kEsTqULCRnqxQx2kVAkpopKy9qsRRPD246f61OaBdaorVAMU2su/Tfeom+f+AW
	 rEbG+faVyqaoFn9Ag7cavDzQ2MLMM2xE4ShBgptyTXT1+Xya/s967IadeOWMgbGOLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X6OKmbhf;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7C0606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7C0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=X6OKmbhf
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so81281eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710362; x=1799315162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrM9aiMo/4Jv793+tGkbzgl3lDRZcUgO/z43Uzjv1I0=;
        b=X6OKmbhf/lSyvzgCmeq9OVLLECi6s8huQEj8uMRx63hmJBkhvQBKTWOq0kw6K/bKZg
         a4nDlfJmefwwLmC9acV26h23GYUUpi6QIb4riHetMgDZeobMlYpBBaXBPJLOZim0KTcv
         m8CIVEEOojxErBxQBpQC8CSVwz8BZ43JR+pN5dxPM59qY6RQJJNdQHJat67Nh+paca3y
         ClX/A10n0VMZWegNlEPI8+WOh2l2OuneomEIRG8Rp7LGOnlU2dZmRRe82oUcEN+zheUD
         uoK8oeBNVr5qFUrskqbuhyaLpso3hX6UNpgXKnyVGnA1kahLY1hlwzhMcunOzs9aZatJ
         1Nmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710362; x=1799315162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrM9aiMo/4Jv793+tGkbzgl3lDRZcUgO/z43Uzjv1I0=;
        b=uEP4a2rGIWtpCbyYv6rU8PldsDgk9KzLl6fg41Vi/he+6fLij9O+yi+b8JSA9eUvhN
         n1tLHjBvfcgy2zvTs3NQYcjqOcR69bPsP49Y+Bnz+H04Oh8Er+nQ8RH3Qg5DwmK0D/82
         dzKBH5YkNUfrk652mHqMVOHGzu7jTafpuPAmWyAJ9YSOj+QkT+NNh4RVqESYSJgEGDcV
         039PO2+K/zxwGF2omrJAGM5FrmoLgnX3X5FA9RMt1KAEY9+P4NaiiZ9IVB+1/zqI53D6
         82cGrrQhJJHlDL1U5MdtNFQdWn2ujHvgD8WlXJ6+4+jYXFMJPXsw6h2VIHCGGgr4wdl2
         KHow==
X-Forwarded-Encrypted: i=1; AL+hErGaFiST26DQfpt/Wn3bl1zIC/prLZ3LlbuadMamCqYhE7ms9CzSlsByeuXLYyEf5w6/suHAB1m6tdoGVl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFlSuTR7xAEU6rzD1tJw4XIyJtYCzGccUJ0+lOnj9EDt3lzDV8
	fZSuj6EpNo4i1xtQjHcdWBBQj7WS2b5z2XJL/97kKy5ZJf64S8JJSeP72zm7+Z8kWQM=
X-Gm-Gg: AZFdTZdj/2sXgCdcB4iJDqSFK5CiXiYd2m1h/yFg0EcVddYYdotbPT0D5Qg7xoztSDO
	2kIyXVjY4EYNhycOXAwv0XaHIqEMUR4bKk3LoS41cZvbO+6jEhx8HQIPbw85cKXijtIPTZWr3Lw
	Bs+gZ+07Nb75M7Ku9H/lxV6lN9yQ80ROaXfg4bMUox3NXb9MhL4F0toABrpwjOnzpa5Kw+5IZ4L
	CrWOVCiH2FW10pj4VNpXY9gUtjivfsyKAW/1voMM+Z2xtlzkhtGk8wOaLIbX6Wjv+/QoQx1iSp5
	VYGgP2x3hRuROH0EGEjTaLRYfVrr5U8g/0Y9qekGWvKDYmJtATC0ZvW1eu1JXD6aVFf5Fpv4HSF
	jybQ6uHDRPjM0MfvaFfn9jZT5BQjNX/9eh/Iz+nOH7xtEm3G5YX52VWBD9otwR0O0u1ai3mvAYW
	JHtRApLMxWZ7TzxNV541dKH3d15QQbkovdoBVZmVWbbTJUymnSkSAk4dhGlR74UjVR6nyjtIbM/
	eIztKIIon3erwj22uTcWoL7w7u/Hm/CXdJ6hktrc0KwB3Jkv5+VkIw928u9RAbvzDsEkJBviA8y
	09fjyBmgdAb75dgHMgV0IEpcPrTf4LePHPEb1ZgVEMq82hXH0OqwEQ7tkrnNhzO5Cv/thpjcqEx
	kqJmKioVox/6ckppEdBjO4LN64rddWg==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr45160186eec.27.1798710361432;
        Thu, 31 Dec 2026 01:46:01 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:01 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: Atish Patra <atish.patra@linux.dev>,
	Anup Patel <anup@brainfault.org>
Cc: cuiyunhui@bytedance.com,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] drivers/perf: riscv: Keep throttled events stopped after overflow
Date: Thu, 31 Dec 2026 17:45:38 +0800
Message-ID: <20261231094534.8784-12-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
References: <20261231094534.8784-9-zhangzhanpeng.jasper@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A throttled event keeps its counter. The overflow handler restarts
all allocated counters, so an event with a short sample period can
keep generating interrupts while perf is throttling it.

Honor the stop request from perf_event_overflow() even if the
callback restarted the counter. A later callback can throttle the
whole group, including members already processed. Recheck
PERF_HES_STOPPED after all callbacks and use the resulting mask for
both batch restarts and individual reloads.

Keep PERF_HES_UPTODATE set until the counter is reloaded. If two
members overflow together, the second callback can read or stop the
first member while its prev_count already refers to the next period.
The flag prevents the driver from counting the old period twice.

Limit SBI STOP requests to running counters as well. Including a
stopped counter can cause KVM to return SBI_ERR_ALREADY_STOPPED,
which makes the driver discard the snapshot for the whole batch.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Link: https://lore.kernel.org/r/20260415032017.10712-1-zhangzhanpeng.jasper@bytedance.com
Link: https://lore.kernel.org/r/6f07e5eb-306a-4d29-840c-c29771cff9bd@kernel.org
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 114 +++++++++++++++++++++--------------
 1 file changed, 70 insertions(+), 44 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index ab8f830e8d..f377389b5a 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1280,10 +1280,27 @@ static inline void rvpmu_sbi_stop_all(struct riscv_pmu *pmu)
 	}
 }
 
+/* Build a mask of running counters from used_hw_ctrs. */
+static u64 rvpmu_get_running_ctr_mask(struct cpu_hw_events *cpu_hw_evt)
+{
+	struct perf_event *event;
+	u64 ctr_mask = 0;
+	int idx;
+
+	for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS) {
+		event = cpu_hw_evt->events[idx];
+		if (event && !(event->hw.state & PERF_HES_STOPPED))
+			ctr_mask |= BIT_ULL(idx);
+	}
+
+	return ctr_mask;
+}
+
 static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 {
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
 	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
+	u64 ctrs_to_stop = rvpmu_get_running_ctr_mask(cpu_hw_evt);
 	unsigned long flag = 0;
 	int i, idx;
 	struct sbiret ret;
@@ -1296,12 +1313,16 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	memset(cpu_hw_evt->snapshot_cval_shcopy, 0, sizeof(u64) * RISCV_MAX_COUNTERS);
 
 	for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-		/* No need to check the error here as we can't do anything about the error */
-		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP, i * BITS_PER_LONG,
-				cpu_hw_evt->used_hw_ctrs[i], flag);
+		unsigned long ctr_stop_mask = ctrs_to_stop >> (i * BITS_PER_LONG);
+
+		if (!ctr_stop_mask)
+			continue;
+
+		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
+				i * BITS_PER_LONG, ctr_stop_mask, flag);
 		if (!ret.error && sbi_pmu_snapshot_available()) {
 			/* Save the counter values to avoid clobbering */
-			for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
+			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG)
 				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =
 							sdata->ctr_values[idx];
 			/* Save the overflow mask to avoid clobbering */
@@ -1386,7 +1407,7 @@ static void rvpmu_deleg_ctr_stop_mask(unsigned long mask)
 }
 
 static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_hw_evt,
-						     u64 ctr_ovf_mask)
+						     u64 ctr_ovf_mask, u64 ctrs_to_restart)
 {
 	int i, idx = 0;
 	struct perf_event *event;
@@ -1399,6 +1420,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 		if (ctr_ovf_mask & BIT_ULL(idx)) {
 			event = cpu_hw_evt->events[idx];
 			hwc = &event->hw;
+			hwc->state &= ~PERF_HES_UPTODATE;
 			max_period = riscv_pmu_ctr_get_width_mask(event);
 			init_val = local64_read(&hwc->prev_count) & max_period;
 			cpu_hw_evt->snapshot_cval_shcopy[idx] = init_val;
@@ -1410,56 +1432,60 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 
 	for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-		/* Restore the counter values to relative indices for used hw counters */
-		for_each_set_bit(idx, &cpu_hw_evt->used_hw_ctrs[i], BITS_PER_LONG)
+		unsigned long ctr_start_mask = ctrs_to_restart >> (i * BITS_PER_LONG);
+
+		if (!ctr_start_mask)
+			continue;
+
+		/* Snapshot indices are relative to the SBI counter base. */
+		for_each_set_bit(idx, &ctr_start_mask, BITS_PER_LONG)
 			sdata->ctr_values[idx] =
 					cpu_hw_evt->snapshot_cval_shcopy[idx + i * BITS_PER_LONG];
-		/* Start all the counters in a single shot */
+
 		sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
-			  i * BITS_PER_LONG,
-			  cpu_hw_evt->used_hw_ctrs[i], flag);
+			  i * BITS_PER_LONG, ctr_start_mask, flag);
 	}
 }
 
-/*
- * This function starts all the used counters in two step approach.
- * Any counter that did not overflow can be start in a single step
- * while the overflowed counters need to be started with updated initialization
- * value.
- */
 static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 {
 	int idx = 0, i;
 	struct perf_event *event;
-	unsigned long ctr_start_mask = 0;
 	u64 max_period, init_val = 0;
 	struct hw_perf_event *hwc;
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
+	u64 ctrs_to_restart;
+
+	/* A later overflow can throttle a group member we already handled. */
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
 	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
-		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask);
+		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
-	/* Start all the counters that did not overflow */
+	/* Counters that did not overflow can resume without a reload. */
+	ctrs_to_restart &= ~ctr_ovf_mask;
 	if (riscv_pmu_cdeleg_available()) {
-		ctr_start_mask = cpu_hw_evt->used_hw_ctrs[0] & ~ctr_ovf_mask;
-		rvpmu_deleg_ctr_start_mask(ctr_start_mask);
+		rvpmu_deleg_ctr_start_mask(ctrs_to_restart);
 	} else {
 		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
-			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
+			unsigned long ctr_start_mask = ctrs_to_restart >> (i * BITS_PER_LONG);
+
 			if (!ctr_start_mask)
 				continue;
-			/* Start all the counters that did not overflow in a single shot */
-			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
-				  ctr_start_mask, 0, 0, 0, 0);
+
+			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START,
+				  i * BITS_PER_LONG, ctr_start_mask, 0, 0, 0, 0);
 		}
 	}
 
-	/* Reinitialize and start all the counter that overflowed */
+	/* Each overflowed counter needs its own reload value. */
 	while (ctr_ovf_mask) {
 		if (ctr_ovf_mask & 0x01) {
 			event = cpu_hw_evt->events[idx];
 			hwc = &event->hw;
+			hwc->state &= ~PERF_HES_UPTODATE;
 			max_period = riscv_pmu_ctr_get_width_mask(event);
 			init_val = local64_read(&hwc->prev_count) & max_period;
 			if (riscv_pmu_cdeleg_available())
@@ -1536,12 +1562,6 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	regs = get_irq_regs();
 
 	for_each_set_bit(lidx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS) {
-		struct perf_event *event = cpu_hw_evt->events[lidx];
-
-		/* Skip if invalid event or user did not request a sampling */
-		if (!event || !is_sampling_event(event))
-			continue;
-
 		info = &pmu_ctr_list[lidx];
 		/* Do a sanity check */
 		if (!info || info->type != SBI_PMU_CTR_TYPE_HW)
@@ -1558,6 +1578,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		if (!(overflow & BIT_ULL(hidx)))
 			continue;
 
+		event = cpu_hw_evt->events[lidx];
+		if (!event || !is_sampling_event(event) ||
+		    (event->hw.state & PERF_HES_STOPPED))
+			continue;
+
 		/*
 		 * Keep a track of overflowed counters so that they can be started
 		 * with updated initial value.
@@ -1569,19 +1594,20 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		riscv_pmu_event_update(event);
 		hw_evt->state |= PERF_HES_UPTODATE;
 		perf_sample_data_init(&data, 0, hw_evt->last_period);
-		if (riscv_pmu_event_set_period(event)) {
-			/*
-			 * Unlike other ISAs, RISC-V don't have to disable interrupts
-			 * to avoid throttling here. As per the specification, the
-			 * interrupt remains disabled until the OF bit is set.
-			 * Interrupts are enabled again only during the start.
-			 * TODO: We will need to stop the guest counters once
-			 * virtualization support is added.
-			 */
-			perf_event_overflow(event, &data, regs);
+		if (riscv_pmu_event_set_period(event) &&
+		    perf_event_overflow(event, &data, regs)) {
+			/* A callback may have restarted a throttled event. */
+			hw_evt->state &= ~PERF_HES_ARCH;
+			riscv_pmu_stop(event, PERF_EF_UPDATE);
+			continue;
 		}
-		/* Reset the state as we are going to start the counter after the loop */
-		hw_evt->state = 0;
+
+		/*
+		 * A sibling's overflow can trigger a group read or stop.
+		 * Keep UPTODATE set until we reload the counter from prev_count
+		 * so the old period is not counted twice.
+		 */
+		hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
 	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
