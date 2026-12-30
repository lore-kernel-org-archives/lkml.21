Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620140;
	b=uaJZzXhGtnsWSOsyDI8ufITP7HDMFYmKq2Zr6zmvTuHDLrv9btOn40Hn3LLFY8PQGTii
	 nl2ve5hteAXcnMkFIpQvHwMFjJ7RT3HFAaJRBKgwnd4vnE7t1mmFWG05XD8/IaNoSgWak
	 ujU+8+aADwA3GyWbK79bYtu1HWwpk2zIy131woY0+TKXyNSbN++dTFgwEx2yoZ4/wnZrX
	 Jbxs19sFCF8MLA6mB0V+7Tc33LqIWDB0BsugZBP51S3f3O9ZIsiGEExgXDMkUz30aXwyU
	 igPBtu/bymIEzfkqMjxIe/ULgLYt4DsfsAysb/rPBrj+PlrpBwxaMOXpT2pAhRjf8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JYWVxwrpfZi4kdFQ7s7wjYhZOf/b4O0KK3hgrjGFbWM=;
	b=PZnOaUg5dW1kdV/poJWqkJMEtRVd1tfjXkOr9fud0I8FDsUpvW5cqNhlbO0wMJRT6Tev
	 IEMwI/pqdzEGwDEG0sbEDSYI/feGz/utJv1pTlf/uXH6IBlBdWlH0vO2myQixbsGy7wJ+
	 1s5QjBmFjujWZ+uwMK8xqBttNOze/+hZBC4+62yju6VPl7YG5xpLV5FhiQ8p0Cm4T2jcJ
	 pQKivZ1hDQIVJT99csx2u0zxiJSKDEDbVVFPaqs3quB6ZInznZ4BV5Srf6Lgln/b64hM4
	 Q0ynQ9ZW/ZBKraxB9nASYnbztytT5vyxZbOraoDzYtvRykB8iTkHuFT37ealVaoSKXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cD0Pib6j;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BFA606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BFA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cD0Pib6j
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so10977700eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620139; x=1799224939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYWVxwrpfZi4kdFQ7s7wjYhZOf/b4O0KK3hgrjGFbWM=;
        b=cD0Pib6jHeEu3MZLs0cH7MJZ4prR7DrmXLfLxcC8XL70Y2lzRLrg2dx6vRyhCwtsM3
         y6AlN2Pe8z+LftiVhwsBLUe138SbkCL9SGZQ9ho+QWEYKngQMOCzgroXZ6lvyIlLunHv
         1zt57JUfmmJGs+IQHaR06EMwq/rcMVMnxqa1Ri4IEyI7vElKjPJsbKJ/Vf4EZuZcjvbV
         QzgHGYRwBZPR2anuUHCdfnWiZEeKwUdGRbYwTILzo2plt79cRyatjGOcyI5c/HghVSY0
         eI2tZDf5ejbbCuhYMdfRRs+wiFFIe5ZBJCKxSFFlUNO7voQUpAR0AzYiH6kpBinBBVD5
         c/GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620139; x=1799224939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYWVxwrpfZi4kdFQ7s7wjYhZOf/b4O0KK3hgrjGFbWM=;
        b=2Eiv9eJHbqvXXDrSkDXNFgxfeEbI3B1RoA356zaj2eQPlT5oOyOmruzUch1aSc7Pe5
         fLxPceNT4UiP6Ue8HE8R8QTl8Dzio22Hd2ti3IHwVi6wpbwy5rzCEaAsBFKvaxz6yDDu
         gaYFC+MxHPPoePJ2zVp2Em4LUVXaqYsN1HB+qs9WCt3S800+SYQxeEnfQPsVLTmGLapV
         +cyo8whqHoq6KZFc3DnzAw5RywALbpHhx/8VhmRPXhu70K1SqXssbaantBe2bVsba4Tn
         8O2bfsMZDIHKAn8HVJUEGKNcQW7/luXOUS6xUc5KzNhDH8cPb7rcinvriSeNQwxz51hV
         Tv1A==
X-Forwarded-Encrypted: i=1; AL+hErEnvkgagStaa2D5EWv9PbunlZHbRxiFc19sE+i5GRL0xHZ10my7MXPWuk76R1BJKuAzEILewDmrlhDXbis=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVGkB+6gU+twxcFCHbu3kz79lkyzxG8D9gG9wdLmQ89obPJs4X
	G2jEOEAZT2JqbEmVomxI6n1I3MU9CIRcngwHXK1rMkqvaWCZ6FyA97zr+2S5+UqWiH+ctAN6z/v
	zErHu
X-Gm-Gg: AZFdTZcJ69oGBEQG4HbO+zipxede2JkFrEZ9b3gnmcOYQ8073uaXAr8Wu7K+TIJeXuL
	XBgWucek2DMdsbLjw3jvfbLSRquphdc7Xhi5AcWf2X/tdyk4yQB7WJpMbpP5ShY0TcCTraziuZR
	ZVxK9Ba53LVo4y7QTds6Xa+o0jL75qOoR+YgeUmKidBU3hAbjaKSbKGohZs9Uj04kxaNq1HsEbk
	Ap2BN4NBdTFS9lbSRAzDbkuzDmhST0mXPt+2sYrD0T8OiKPSXBnY+N+2ZbnIEaCNuqFJtwE+94P
	tP8kUO+TM2QcuntsPAZom21EATclgZmS9mS5Or0sxSwZZ5+Ftg4pGbVVWp50HHfwg9Hp+Ym2Ioh
	uzDMZcK2Qus9qbD0kVtB8yCDvseIWAXmNkrDOsVv2p3tejvgCo5vuDpIyhel4bBekO+YiUrF3V/
	Bxe7aRPgglbkBTxX6ndwSi4Om/O8hg7xPZEBm4USpGihRg+Mdz8H7Eruyl0oKq0IDATCMGIq2gR
	wdHreCayCV5cSVD8/Qy5rzpTvU+7D1HWNE5eeEGBtdFAiH7PHTRZ3sZg2DyVU68VBbaNN80HPWs
	mxNvl7noKvJ7DNSbLpDk6wgN4Y/Q6jwA90zVOIMJPrpLrOcyN6fBcWmwnMr/rHCiHIuYgN5TeLo
	eoMCWJ+irvp06nYg9nwUODAT+UZBR
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr33209897eec.4.1798620138548;
        Wed, 30 Dec 2026 00:42:18 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:18 -0800 (PST)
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
Subject: [PATCH 3/6] drivers/perf: riscv: Keep throttled events stopped after overflow
Date: Wed, 30 Dec 2026 16:41:57 +0800
Message-ID: <20261230084153.81032-11-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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
 drivers/perf/riscv_pmu_sbi.c | 113 +++++++++++++++++++++--------------
 1 file changed, 69 insertions(+), 44 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index e106c24524d8..d41b268b47f5 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1275,10 +1275,27 @@ static inline void rvpmu_sbi_stop_all(struct riscv_pmu *pmu)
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
@@ -1291,12 +1308,16 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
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
@@ -1381,7 +1402,7 @@ static void rvpmu_deleg_ctr_stop_mask(unsigned long mask)
 }
 
 static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_hw_evt,
-						     u64 ctr_ovf_mask)
+						     u64 ctr_ovf_mask, u64 ctrs_to_restart)
 {
 	int i, idx = 0;
 	struct perf_event *event;
@@ -1394,6 +1415,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 		if (ctr_ovf_mask & BIT_ULL(idx)) {
 			event = cpu_hw_evt->events[idx];
 			hwc = &event->hw;
+			hwc->state &= ~PERF_HES_UPTODATE;
 			max_period = riscv_pmu_ctr_get_width_mask(event);
 			init_val = local64_read(&hwc->prev_count) & max_period;
 			cpu_hw_evt->snapshot_cval_shcopy[idx] = init_val;
@@ -1405,56 +1427,60 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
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
@@ -1531,12 +1557,6 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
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
@@ -1553,6 +1573,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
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
@@ -1564,19 +1589,19 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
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
+		hw_evt->state &= ~PERF_HES_STOPPED;
 	}
 
 	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
