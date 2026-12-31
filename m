Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710371;
	b=QOmVCiR49zz5cdgzSKBkwW/Gl0TZ5KIKKGRWaUxRXaoULyxFXt2fukLnlhOnwcc5vjjZ
	 ZOOpPlDqYaup6bIOKXOOnYMmeML5Q6Q7KROrWY0DsI7O9tjaFq6ov16NW3qu1XvpU/sze
	 t1Plepiisf5/9S/AZTDLKyZ34qZMxzr1ijft+LVLqxlGqGImbpMLVtwDiyD2uBWw5cmcE
	 vG9KbJVB1xK5CcpaLOkG5WY01eulTWID5JUh/GYlIigo7uR18MiPbmceQwdO9HM/s9Fbu
	 Ja/mkWgxzuFd4d4J2SQwpMXlCdPrY+Wpnyv+c3DdBpFdK1p8pu0Jc/wTlzgxxSEGWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
	b=ViEOv8bqO43VoSWAxWYQGXSs0xVJt3mZPqFX6c8vRJBj13ackgAv9IoFYwbuLhIQThW+
	 E1L70o0QxBqNzS16nfdPfUnWbmOM0jT0qBrrdB0iQWcP35wbRDh91ZcRYnhubXy/O9P4D
	 DlZTsMRq1jviEdUiEnUBH4jW7AhIutfP3qXLkRAvpNb2IVg8jKJgNwEqb31KOBep/lr5K
	 grPWOMWo5wCssfSfgf/HFb0C5LXWSm53CwD5EWXzZ5XIT+OO9aLuezGvt/p1Z355T2DGT
	 j24LxfkSvGq0iBjKs7qU/EuWmR3Xjog+etVvGBf5gPgyyw+p3Zzu50ydJr53b9dI6/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R4DfMAZY;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72701606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R4DfMAZY
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so11986152eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710370; x=1799315170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=R4DfMAZYUojU7mKIxD+Qk2H3bt2k/XPqG3G6vPMpZerp7AYB4+4dY0Elxr8StLJycz
         NSBuRs29pdxZUFS9LUcjsHgHj1tOKd+84R5xtVlnGU7dWNJggap5TMN0mId5vUUTY5dt
         NLHry+ylWLZ3mGbZPGSzujL6ivhrhCgFNfVyu9AWrjaIcGic0dNNiQroXjyP1P0ElXFb
         aPP6+lFCh2qasZVo1cez4KZQniwMR/5Zgv9soElJmuVvnZAV4wVovTTvyR7b7IBVA8tv
         cQbE2lohF/DqOBe9ouEnNxwQYQwSDArOsmxE1I4OcKwf5j7qgZujlGft9YNT/sUKehkT
         Nt0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710370; x=1799315170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jlTMCzl5PhnHbtpYYoz+ZfVcX38wBIv3EHHF1V6P6TM=;
        b=SH2Ysl+mnk0orgjkHavXpFRyImOfDNYA8U3kvT5dB34ylGr1Gza7wdLIeBN5hstZdY
         U8MpDEsRcTCvSXcxQM9HPG8cJTkiDR4WjR4mIhpJMmNVKpyE3HKJnc/b68TgJ4BmhY7f
         JXclEbWQIiqrcd1vF/JsLa1qBJCoKN+t6S+zESzWw9JcPghAdRhM/4c7MClDTSPUSDhZ
         4cSQsRCiZwjVPcvVJouFI9T66Ujf7DgiSdQrtVPPqLp6B1E++xIi1TnCthsvwfMLxZoI
         +6RSBTGKovGYF8ZRN1O096eWpfP0Upu5zKXc8hB1SX0shP6nye2HMKESui1ElF+FKA41
         asdA==
X-Forwarded-Encrypted: i=1; AL+hErH+4NIO/DHbKFA5Kcx2MIMfDsAT+G/dS9of1vg14Zbw3i20LBu618JzXho1Z8IVs6MX6c19F+2sr7+i2yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjytVVovtT6g0Fs+YtIYcngU5Y9cz8hfmU7RE/gentOczcofiW
	u7dNZxcEoENHNiifo33A5jO9MDkLdNGW/HqcoeqPq+uQTw938oIxkk9s8Ct6JiUNHJ4=
X-Gm-Gg: AZFdTZfeE9J9IiwCsp6XIT4MNUXnCGueys+jdRGyTs+Ne4DOF/f91V3O8zSDKsfv+zH
	Yi4ixH//eTFL+rO1XnKVzMsrvUlj9p8qHC4w2t7oYTAXiQGBROyfIQhvnyt8wcfv71Ub5LNBDay
	QD6uT92NTQcOzMuMU8yTTehF0PobclUua/k9mCFr1/RBTJHOHf918O5WlkRkUHpPcL6BZ1j8Nva
	m4hFy6lAHVPU8lJduWS7p/2nNoi+A/xPRILKT9zr9MR2bcfChYKQFh+57wUAsXggA3LqcBTRBsv
	kjlOj/+DR789Uugmjq4WvpRidsixkv3+CQAEhLjHQoStzc+vx2hGNw8wKGimzQBWQUTeerrj3pN
	yGPlladVYG4dkzAbuktoulH++0HX5gzECX4c7QoDbrNx6Lzhsh0EaNwO2yiTJVwQ11tghVJD8Ig
	uQBXbfQQ3RyWwyWoRhkcMKuSz/e845bDPIiq0iCtUQCq5w+jTmyEEQa3cG3f281ccGoAmieMllW
	3fcQmLxa0+iBxnUXb+the27jl3TpYNNu59ihoplX8MrzFv6j/zq4chPm/duxjxQVlsF4lcQdJGh
	2trd6mcnd88pj5NpaFtYecZ+Z1caPipQud/tk75PcnE9QbQMNxpKdIIoEAm1JobJjYD8y/L4rqN
	WOXXAPm8unWk7sgEK3VqOzAb2aWxT
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr41508800eec.17.1798710370346;
        Thu, 31 Dec 2026 01:46:10 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:09 -0800 (PST)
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
Subject: [PATCH v2 5/7] drivers/perf: riscv: Resume counters on an empty overflow interrupt
Date: Thu, 31 Dec 2026 17:45:40 +0800
Message-ID: <20261231094534.8784-14-zhangzhanpeng.jasper@bytedance.com>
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

An event can overflow while interrupts are disabled and be scheduled
out before the IRQ arrives. Resetting its counter can clear the
overflow bit while the interrupt remains pending.

The handler pauses the remaining counters before reading the
overflow status. Returning IRQ_NONE on an empty mask leaves those
counters frozen even though perf still considers them running.

Publish the mask collected by the current STOP requests, including
zero. Resume active counters from their current values before
returning IRQ_NONE.

KVM stops the counters before copying the snapshot to guest memory.
If the copy fails, an empty mask can hide a real overflow. Resuming
a counter that just wrapped can delay the next sample by nearly a
full wrap.

On SBI_ERR_FAILURE, read the affected counters with rvpmu_ctr_read()
while their perf state still indicates they were running. This reads
the CSRs directly. Check each sampling period and reload sampling
counters individually so the restart can proceed even if the snapshot
page remains inaccessible.

Fixes: 4905ec2fb7e6 ("RISC-V: Add sscofpmf extension support")
Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Link: https://lore.kernel.org/r/sashiko-outbox-292529@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 40 +++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d572f81a4e..18127dbc1f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1296,7 +1296,7 @@ static u64 rvpmu_get_running_ctr_mask(struct cpu_hw_events *cpu_hw_evt)
 	return ctr_mask;
 }
 
-static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
+static inline u64 rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 {
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
 	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
@@ -1305,6 +1305,7 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	int i, idx;
 	struct sbiret ret;
 	u64 temp_ctr_overflow_mask = 0;
+	u64 fallback_ctrs = 0;
 
 	if (sbi_pmu_snapshot_available())
 		flag = SBI_PMU_STOP_FLAG_TAKE_SNAPSHOT;
@@ -1326,7 +1327,17 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 				cpu_hw_evt->snapshot_cval_shcopy[i * BITS_PER_LONG + idx] =
 							sdata->ctr_values[idx];
 			/* Save the overflow mask to avoid clobbering */
-			temp_ctr_overflow_mask |= sdata->ctr_overflow_mask << (i * BITS_PER_LONG);
+			temp_ctr_overflow_mask |= (sdata->ctr_overflow_mask & ctr_stop_mask)
+						  << (i * BITS_PER_LONG);
+		} else if (flag && ret.error == SBI_ERR_FAILURE) {
+			/* KVM stops the counters before writing the snapshot. */
+			for_each_set_bit(idx, &ctr_stop_mask, BITS_PER_LONG) {
+				int lidx = i * BITS_PER_LONG + idx;
+
+				cpu_hw_evt->snapshot_cval_shcopy[lidx] =
+					rvpmu_ctr_read(cpu_hw_evt->events[lidx]);
+				fallback_ctrs |= BIT_ULL(lidx);
+			}
 		}
 	}
 
@@ -1334,9 +1345,10 @@ static inline void rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 	if (sbi_pmu_snapshot_available()) {
 		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
 			sdata->ctr_values[idx] = cpu_hw_evt->snapshot_cval_shcopy[idx];
-		if (temp_ctr_overflow_mask)
-			sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
+		sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
 	}
+
+	return fallback_ctrs;
 }
 
 static void rvpmu_deleg_ctr_start_mask(unsigned long mask)
@@ -1448,7 +1460,7 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 }
 
 static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
-				      u64 restarted_ctrs)
+				      u64 restarted_ctrs, bool snapshot_failed)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1461,8 +1473,9 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
 	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
-	/* Delegated counters must not be re-armed from stale snapshot memory */
-	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
+	/* A failed snapshot must not be used to reload counters. */
+	if (ctr_ovf_mask && !snapshot_failed && sbi_pmu_snapshot_available() &&
+	    !riscv_pmu_cdeleg_available())
 		return rvpmu_sbi_start_ovf_ctrs_snapshot(cpu_hw_evt, ctr_ovf_mask, ctrs_to_restart);
 
 	/* Counters that did not overflow can resume without a reload. */
@@ -1510,6 +1523,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct riscv_pmu *pmu;
 	struct perf_event *event;
 	u64 overflow;
+	u64 fallback_ctrs = 0;
 	u64 overflowed_ctrs = 0;
 	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
@@ -1538,7 +1552,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	if (riscv_pmu_cdeleg_available())
 		rvpmu_deleg_ctr_stop_mask(cpu_hw_evt->used_hw_ctrs[0]);
 	else
-		rvpmu_sbi_stop_hw_ctrs(pmu);
+		fallback_ctrs = rvpmu_sbi_stop_hw_ctrs(pmu);
 
 	/*
 	 * Overflow status register should only be read after counter are stopped.
@@ -1547,7 +1561,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 * snapshot is also available.
 	 */
 	if (sbi_pmu_snapshot_available() && !riscv_pmu_cdeleg_available())
-		overflow = sdata->ctr_overflow_mask;
+		overflow = sdata->ctr_overflow_mask | fallback_ctrs;
 	else
 		ALT_SBI_PMU_OVERFLOW(overflow);
 
@@ -1557,9 +1571,11 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	 */
 	ALT_SBI_PMU_OVF_CLEAR_PENDING(riscv_pmu_irq_mask);
 
-	/* No overflow bit is set */
-	if (!overflow)
+	/* The event that triggered the IRQ may have been scheduled out. */
+	if (!overflow) {
+		rvpmu_start_overflow_mask(pmu, 0, 0, false);
 		return IRQ_NONE;
+	}
 
 	regs = get_irq_regs();
 
@@ -1619,7 +1635,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs, fallback_ctrs != 0);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
