Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710358;
	b=Yq21TorWK3wPHOWrGmmZEOaFbh6lB3ehMSU5u1SjXGRRlmbYzHeGeGEixk6DfujrBeaL
	 VEdTiY2NKub7g6iWB+pkQKBqfAbiswmqakr8cW8KPWwrKi1Its2Rb7Fq1Y8pLlI/7GbtH
	 UF9NhJsVfwayhuMc8dejOlX25xkrc2EwgCEnXBjmnJ2mQXgRWdmLxfTijBPXoq07/0eid
	 JbVODwMMoycKSEcs/y0fh+OXHLz5h78uMoMIRxHbAqcrHKsw1X2lKQ1FILVHezNCrVHkA
	 IbGJCKxcpbfpWsWBXQMZMJpOJmry3hlgJYJ447fZ434L3Wbvaq1MnygCTUN+2DdH09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
	b=FYRyO0+c5vHqgM6F162weieZzI/vxImHWw8Gm3/O6+a3m/1572MoS9A6kZXtlqLn0fEU
	 fY7xmoLhI8tdN/g/D+Rtf6xhJdhyRDIuNWPmdhuQkhgPgSBDmDyZpm2QOvOF14XHH6lUx
	 PNcGGr4s5ZcFrHyyUZBMp9Qbslw1GSYt6OaCZn7ZJ09HgXhrCDjCtdtHgMWLUyWe4iir7
	 Zj7nDgpGP4xD32OtZ3/hm1T72921PuKycyYAOML1c0wYGMckZuz4oDgUsMeQuVNdyCDr5
	 IGmeNJWSGWhDSGfh0l3pg15xw1b8iczOBA4X7N31LxwWLmZlJIXdJqW1NoG6K8SLkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L9KMvX9K;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B73A1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L9KMvX9K
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38acbc73b74so7622889eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710357; x=1799315157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=L9KMvX9KGZbdeA+etrJnOWogiY96yXosI1k2amFMiFw6H7EP7qKCs/EH+xXlmGyoAE
         raFRwPVVnnLMCLFKqn9ZRVTLMwrziJHrV4hov9jKpE9Eq2koic8cfskVoRD4ud6Kiy6w
         RcBlISaFgt57AosROf+yjDRHeDF8mCQQVWq+OkHeKIL9xvfYaLhbRfvi6tHPAYbg+aAH
         H6tlTT/dUUHwxnPIjpCLle4Sb7t7SiCto1BwyQM7eN4g0gjbmZQyV6tpf0qdbN+tnoxf
         7vDvniPD1jXGlUUZoZFPBGE+pv988Ay7KMr1EotGowZCuarpuG3kwahoy36Xug8NSC2U
         4wnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710357; x=1799315157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTPjSir4r92ys4FNLeIm5lno+B6oCJQNikmswreIqOQ=;
        b=S/UgO8IByrmQ2uGtnMHH8hKriURv7uZSgXvKGEctaOwzRXdNPGelOZ34vIR+uri0u3
         +h6WIAZ0vrCDDSAKxG3fNq16UTgU4XwE/vx7IQ7KcwLeesyAkiLgYz2iHu5SsjYy7qwF
         t2kJ6C3MaZ4ZFc69bkf58ahQOBH9QUJEUt4naaBzOfqtYn3aQR4ijYk5DFzPOL8JhVN+
         fLFLtUMt3fT5MdTWehM3J3/rADEpW/dmuT4vOuYJO4br9zQICM3BWldQF6oxNNCd8Fus
         CKgwQWFGdjPk6Bn9ESH+5Pt7Bji//MbdDj8NiIGsu6CmblDA+SOYi3Y51KSZT1jZ5z1V
         34bA==
X-Forwarded-Encrypted: i=1; AL+hErHhaqpFLYg7rll8jYeiuvSV/BezdZ4o0mmNtQHoTAW+3XvVHAP6r67LsOQ488AkUzoHMGy+j3XW0q1AXSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7O/OkaL0q9c3uqKU7OAPyQ+9BNzY7cBRW9k96FI1M7E3E0wdO
	eqyL+cWkwbbaCwS0e40TLeHvNGkheSHHP3Kf1wbu3vaiJVasMV5gBBqRNcc8biG+TS0=
X-Gm-Gg: AZFdTZd849VLoeXyHlcEj2b92URjNbeamfjfyERSO0fiXrJiHVBgob4sfaGpAO7BFH4
	j8ynJzTXEhsOASATlzeviT9iI7D/Lvj+SEgvOjvYClvprmWtFIdQFTt0qIzCnEsvP7RkOEEIlR7
	vTNzxFW6iVuRxOe7Vxsu94ZhUCtk3t/7Lyeuyz3x3unMScY7BIjrGsGgi/lzss97O2bN2q5mak6
	qZaQhoj8iyD8SJMIcxRg6dOSz05zY7Uc88jt92WZXlSDTU8C11x3py4e0QJYBmGBuNLQkuge6PY
	lKwlV1kWR6QFToe7Bb/ECXObfxgyo4KweLqgBnrZ+vG/Y8p+2PvssiFClSxqnkCCGAY5COvCMKB
	DyoCJYodYkLhABMb7keiZGC5cCb8eY6RNLvJmqE5enJbVwz4zy2zDRp8RGz0ikTeY7QFiJ1tAzV
	tVGgGh69Q3aaxjVAytu28QjPqyQ+r74F9+d1ua2D+ybbtQsYm4lCceB58IN8p0o6/rtlSrGa0Od
	dsoz37bAy4a03PTv9OoysW53bZZAs43jYwlMki+IwL2KnkDneyhE5HoDpLuTq09H0Rx2ve/Lv/T
	G5QkH4NmqhsEB2W25+sqrFlLcmMoDm7ImVHBWrNoXUuBdrpwMGfHl8UUCvqnEyeLNyPUNqZ5LQG
	nzoeHRTWhPb+HPMXaKLlhiQ9XOL5UpHn/xnMUO6tnFN72+i/7Tw==
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr25503188eec.1.1798710356892;
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.45.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:45:56 -0800 (PST)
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
Subject: [PATCH v2 2/7] drivers/perf: riscv: Restore event state on SBI START failure
Date: Thu, 31 Dec 2026 17:45:37 +0800
Message-ID: <20261231094534.8784-11-zhangzhanpeng.jasper@bytedance.com>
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

riscv_pmu_start() sets prev_count for the next period before asking
SBI to start the counter. If START fails, the counter still holds
its old value. A subsequent read can charge the difference to the
new period.

Mark the event stopped and up to date on failure so reads use the
saved count. Treat SBI_ERR_ALREADY_STARTED as success.

Check the event state before enabling user access on start or mmap.
The overflow handler temporarily sets PERF_HES_STOPPED to read the
snapshot. Mark the counter for reload with PERF_HES_ARCH at the same
time so a concurrent mmap can still enable access on each CPU.

A failed reload leaves the user page index at zero. Keep existing
access until unmap or counter release since the interrupt may have
preempted a reader that already fetched the old index.

Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
Fixes: cc4c07c89aad ("drivers: perf: Implement perf event mmap support in the SBI backend")
Link: https://lore.kernel.org/r/sashiko-outbox-292541@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 2a86bb4dba..ab8f830e8d 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1140,7 +1140,12 @@ static u64 rvpmu_ctr_read(struct perf_event *event)
 
 static void rvpmu_set_scounteren(void *arg)
 {
-	struct perf_event *event = (struct perf_event *)arg;
+	struct perf_event *event = arg;
+	int state = READ_ONCE(event->hw.state);
+
+	/* A counter awaiting reload is only temporarily stopped. */
+	if ((state & PERF_HES_STOPPED) && !(state & PERF_HES_ARCH))
+		return;
 
 	if (event->hw.idx != -1)
 		csr_write(CSR_SCOUNTEREN,
@@ -1170,9 +1175,12 @@ static void rvpmu_sbi_ctr_start(struct perf_event *event, u64 ival)
 	ret = sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, hwc->idx,
 			1, flag, ival);
 #endif
-	if (ret.error && (ret.error != SBI_ERR_ALREADY_STARTED))
+	if (ret.error && ret.error != SBI_ERR_ALREADY_STARTED) {
+		/* The counter still holds the old period's value. */
+		hwc->state |= PERF_HES_STOPPED | PERF_HES_UPTODATE;
 		pr_err("Starting counter idx %d failed with error %d\n",
 			hwc->idx, sbi_err_map_linux_errno(ret.error));
+	}
 }
 
 static void rvpmu_sbi_ctr_stop(struct perf_event *event, unsigned long flag)
@@ -1556,8 +1564,8 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		 */
 		overflowed_ctrs |= BIT_ULL(lidx);
 		hw_evt = &event->hw;
-		/* Update the event states here so that we know the state while reading */
-		hw_evt->state |= PERF_HES_STOPPED;
+		/* Mark the counter for reload while accounting for the overflow. */
+		hw_evt->state |= PERF_HES_STOPPED | PERF_HES_ARCH;
 		riscv_pmu_event_update(event);
 		hw_evt->state |= PERF_HES_UPTODATE;
 		perf_sample_data_init(&data, 0, hw_evt->last_period);
