Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710380;
	b=rNIxd64HNX27Vvog+hlHJLbCI5VLzh9s2nLpI8KQzGDsruGTMrCr3l+QViJjcDJbqtsD
	 VdSxyj9B8CG6+GTUUJbKW01/iA4MxsqyZh+PN37JhCyxELSqasqCfBawrtyw4CAjUUDo5
	 FWdQHQ+mVgBYpcT5lQbefukyqX/V558Wcm60UfVY1bv5V9kWcTkRmrGpsoYlL+Y13adON
	 y4fQS2bLpYpJGMr9aYuc3by2lXW2CmM6wNZZx7bbIfeThN9a4JMQfkr0m5wHuDLQy3R80
	 UcFpLIk6427Wu21Yiy1mkyCHGaY6r9rpqlMSkHws+xYTHpTV3QYeBhUfdkEx9PYa8tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IoKGstM5wARiZ7w3hIay+lG0Ljkm8KcViUMoM8TQvT4=;
	b=M97+jCotWpc339MlWj0QWX49ZtAVWTMmt3gxH/CwEC4ha8HRq6fjm72ceXRMCYTP15Nh
	 cJInW2Ngbgux4Im4ljuuVTeMlvo3ooJ0ZDDZ6Ev6vnoZ4/JxwGcdF3wZV2VNxoH0UrtGu
	 wCdG+XvK3kfLoqyQyglBke8k0gksupllUnuPdzqsdUd42B/uX8Ge20Xo0cvXDFCInG8/M
	 k+lq0bsVNXreY08A2aTMAO3FuBTR+fDycOUAQ2TFYK92dxKwL9hJZ5/scO5oqMJepbNBn
	 MsJDkhTehM7yt2lpgOXD/fGBrbtxK7aPz1EkyTjfnGkQ8j6QsBJoP4cvEipVLWBU/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dh7k3O79;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E9D606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E9D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dh7k3O79
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5035863eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710379; x=1799315179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IoKGstM5wARiZ7w3hIay+lG0Ljkm8KcViUMoM8TQvT4=;
        b=dh7k3O79+ijUCelzQS6t1MB8PT295d3XYfuqfk8W5YIxdU2QWyAnHAMWv1RSpZhI8i
         apqYN4ImoCqHz6eemJOeqQTZx65MI0IjBoaiqfWBDuAWcmwVPUrGKETOLYbMdHPFmAZM
         M7ojoGfhX9leb7hXZIjGAF9TA3Lz/aSJL+d0pFsakTKlg4OWyT0dT+AEc3ZmMTpE4XhP
         xXqIINmRzbvNeGVDFhz2jIFscaOfU3VWd/s1ZRhFMygx9unF1TWQ+Sri0M72HIMz82Qt
         czBf2g1/OXDR2fIfzGsKeW0uBoceZ3PDtAVJ/ECQbj353rTOiVrymBsq4viwABPDwHqD
         a7IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710379; x=1799315179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IoKGstM5wARiZ7w3hIay+lG0Ljkm8KcViUMoM8TQvT4=;
        b=TJJ/8OTVrYs/4lOL7p0d4y2BwHOdurPcm43Z/5LuXFnH4u3GhzE0I5gzEWjHGL+TzP
         ztftlqJ8VSHJLm1/JUg6///8f4t/qtb4iiYMYEMg74eUCQz/32onNoKbVc39rQEn5TIk
         f7Z3T1fwSmFm+3TQG2juiMMq8XLc0jZphX4l2Wf89nnPQ9A4xt7FngPNmxwx/ZG8JTIi
         OzYru+OX5+5HooC/ulMYbxGMoxz8NKtpUOmWQgNg4FVzpdfrIIgf6Fo0X2ZwHncz15r6
         +trLGFoTWp42cH7yzSk1GeBMJ/uxX3ygzscVY7t2ctScconB+ZdmVNe7WV85MjglqLxU
         GdiQ==
X-Forwarded-Encrypted: i=1; AL+hErGtQsbki6vHfu4cBbzdMBSiuOLfspzij/4Qxe8RUb7QLPtmSPmRWfCrssWSeveItI37xd6mtIX694Ek9iI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV5JoaCwVVB6l3rqlmBu3O4OqINZIHQV9FUdbZlX4za/YALNV+
	5W62RjIe/yC/EbhtoryaEZyC4lROpW1UCTfXo93toMRwX84J3Y5dgcf7ECsi92SwXo4=
X-Gm-Gg: AZFdTZdNFYjq5pyxa6zThDaSKYb7zjSO9w///pzMJroHau9JVlyHoHUT3C288dm9M8J
	hgm3LCS3jQWPDf/0aewSa4ylexGR6Pdy5UIyWhtSQeyKCPueIhO0ucM5jvxDYhncY0PSFha9aDJ
	Rk2qj82pdmb4SJ1uE+kywlwvaXG0PCZaByWHFmbpidTQ+coYmvWyt2LeHhPsxKiYXzx4i8gz9PE
	WHbEQgTowjF3hHT458XxawBBWSUWL7DzRboz1U7hcDncaH0c76pAELjvsnhPDolqVtrTlqKe32j
	91uvTDr8r0BeHP1CNtETjgKp0Os8/kreZ4+UcC8vOMgnxj+cd8Hc5REfeOCK58YJTH9INn9phao
	35W6mb1WbxbDaFmw4gxGos9OHzAwjD+LoXtuBC/582y239YqVOo057F/eTAO6KJ+96pWnltaqEB
	HfOEFA0/Xad3emB28jP9hUqRYVhrl5rfo7rKU/G6cBsirHWgvwfi0SoBhHqG90zPhO6wVRzNZlR
	v6AVbhap9SVPUbe8WJ7B3FCCnvoZa4V7qgRjvQkp4lslOVB5hulGmbwSM/PnZU1RVOa9ssWHRfZ
	eJY1vswAK2EGvDwDUfB76Z0g7xlAqJcmZ9nHr1ATEWx5TtbhiSlnHNf7zm8tH+YoDRXF9awgh+q
	2Fs96hwsA2KiOL7zTg40b2Vie0wQu
X-Received: by 2002:a05:7301:1484:b0:38a:4653:4fd5 with SMTP id 5a478bee46e88-38b27ad3efamr48664185eec.14.1798710379091;
        Thu, 31 Dec 2026 01:46:19 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:18 -0800 (PST)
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
Subject: [PATCH v2 7/7] drivers/perf: riscv: Preserve counter snapshots across single stops
Date: Thu, 31 Dec 2026 17:45:42 +0800
Message-ID: <20261231094534.8784-16-zhangzhanpeng.jasper@bytedance.com>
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

A single-counter SBI STOP returns the counter value in slot zero,
relative to the requested counter base. During group throttling,
stopping a firmware counter can overwrite the snapshot of hardware
counter zero before perf accounts it.

The hardware counter was stopped on entry to the overflow handler.
Another STOP can return SBI_ERR_ALREADY_STOPPED, leaving perf to
read the wrong value from the shared page.

Save single-counter results in the same per-CPU array as batch
results. Read stopped counters from that array so each event keeps
its value across subsequent SBI calls.

Fixes: a8625217a054 ("drivers/perf: riscv: Implement SBI PMU snapshot function")
Link: https://lore.kernel.org/r/sashiko-outbox-292532@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 32 ++++++--------------------------
 1 file changed, 6 insertions(+), 26 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index b358424ae5..fa90a7e7f0 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1100,18 +1100,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
 	u64 val = 0;
 	struct riscv_pmu *pmu = to_riscv_pmu(event->pmu);
 	struct cpu_hw_events *cpu_hw_evt = this_cpu_ptr(pmu->hw_events);
-	struct riscv_pmu_snapshot_data *sdata = cpu_hw_evt->snapshot_addr;
 	union sbi_pmu_ctr_info info = pmu_ctr_list[idx];
 
-	/*
-	 * Read from shared memory only if the counter is stopped. Delegated
-	 * counters stop via scountinhibit, so their snapshot copy is stale.
-	 */
+	/* Only SBI STOP saves the counter value in the snapshot. */
 	if (sbi_pmu_snapshot_available() && (hwc->state & PERF_HES_STOPPED) &&
-	    !rvpmu_is_deleg_event(event)) {
-		val = sdata->ctr_values[idx];
-		return val;
-	}
+	    !rvpmu_is_deleg_event(event))
+		return cpu_hw_evt->snapshot_cval_shcopy[idx];
 
 	if (pmu_sbi_is_fw_event(event) && riscv_pmu_sbi_available()) {
 		ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_FW_READ,
@@ -1197,18 +1191,8 @@ static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_STOP,
 			hwc->idx, 1, flag);
 	if (!ret.error && sbi_pmu_snapshot_available()) {
-		/*
-		 * The counter snapshot is based on the index base specified by hwc->idx.
-		 * The actual counter value is updated in shared memory at index 0 when counter
-		 * mask is 0x01. To ensure accurate counter values, it's necessary to transfer
-		 * the counter value to shared memory. However, if hwc->idx is zero, the counter
-		 * value is already correctly updated in shared memory, requiring no further
-		 * adjustment.
-		 */
-		if (hwc->idx > 0) {
-			sdata->ctr_values[hwc->idx] = sdata->ctr_values[0];
-			sdata->ctr_values[0] = 0;
-		}
+		/* A single-counter STOP uses the counter index as its base. */
+		cpu_hw_evt->snapshot_cval_shcopy[hwc->idx] = sdata->ctr_values[0];
 	} else if (ret.error && (ret.error != SBI_ERR_ALREADY_STOPPED) &&
 		flag != SBI_PMU_STOP_FLAG_RESET) {
 		pr_err("Stopping counter idx %d failed with error %d\n",
@@ -1341,12 +1325,8 @@ static inline u64 rvpmu_sbi_stop_hw_ctrs(struct riscv_pmu *pmu)
 		}
 	}
 
-	/* Restore the counter values to the shared memory for used hw counters */
-	if (sbi_pmu_snapshot_available()) {
-		for_each_set_bit(idx, cpu_hw_evt->used_hw_ctrs, RISCV_MAX_COUNTERS)
-			sdata->ctr_values[idx] = cpu_hw_evt->snapshot_cval_shcopy[idx];
+	if (sbi_pmu_snapshot_available())
 		sdata->ctr_overflow_mask = temp_ctr_overflow_mask;
-	}
 
 	return fallback_ctrs;
 }
