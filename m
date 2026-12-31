Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710367;
	b=AlNAp2g0XtzlYZzgGmzhnKm0s9W63sERsGmE+5KnDu4+wIDJaLeIrRfP3oCmobW5JTC+
	 s+up95yR8988HiB5oXUB+SH0RaW7427PffOP0BW6Qw58Mf68VBKIKwSkUXa+jcXkpYccx
	 EJNRVKIp5Ciox1ZsZ9wf+PBfBWW7aWYf4SgWg2uTueMMBC/cntJ1q0MxVwfZiSRJCv2vM
	 476LiAyM64yIXrsFp2+qukJmY+ddC8Tuuq6aHE2ikhOp4hkloLAvmLAeowYVfs7wMISp6
	 LAnOGaDlbkuY6zwEKezzLfQIsje1o9Y6tiFLj2/laXJ3rGBzgGsC3QCbBM85d8oy/FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
	b=Y1AMv3y2sv8PijTn30LZwYPauCxZq7C4n0rcIcPrrc8jTMNnbeLokJ/x7ge07pYDeudg
	 oRKYDApvSm3BpsRXRx1u+QvgBb0WtLJOb7AioMlO4Nq7M55XL/qqsoumQJLwpmX/1E+rK
	 9+3b9tqooA7f1JozcEFN+rS3uxyXppVDUMwBKOnKwQVNI9/sD1s2Stnb0bUmsu0IP5CL5
	 dlThdgTjlFI7FCC0YYOS/lKqbYybwwxZ0x8ah1ibovzRg5c7BaDIzhyd+j9offZ5zvKbb
	 7sKmQaFhnbiq5KTRFKqIa7d40FwZoeKC82MrRyGN9QZ4jZOnj1Pgzd9zWc6SDDh/Jew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L6b2ybPo;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85AC606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85AC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=L6b2ybPo
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503370eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710366; x=1799315166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=L6b2ybPo1U0LLu7P+hIVjZlMP3c6J2D+JdkzfFg5VGxXmp46fT5xOjlNtauATr9mtT
         SdhL30HZaZ6V7Swz7WCEu/et3SZZtfcvj00Rr5+fjElUHFSBxlUONZGJeBNV6Nu475nw
         IfwNOAryHnT+fSW/XAi3WVuCL836inGYCdroZAWvJmMjWun5RgAaMhb5gfGMAkEjjH/L
         E0CgxJIy+q8HYJVY+3CfCjJR/bUcjBUmM2uS/hw/AzAw+CmhV2ppFSF6ez8f33tUDWOW
         J7YYqWKhCj4/QvMgMa8uA5JipLfcuY6LG19SdSaoblkKh4akqg1gfXWZlbRMGk4p0eg+
         CL6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710366; x=1799315166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z5U+ZtRXRRMKgyO6Dm2Y4L9vkEWnpgUTayvNxRSIOLI=;
        b=t7Z8ixDqoLVYPTDl0Fzft4di8DU9v3dS7ED/htB4D60lBw1uXhr/5+y1GrWjiFj4kT
         UP6CIDqjDJMs4FDuUwcaHeZSY3VYfH5ge02Fz6qaRhniZSh7J47Kss6xbyAQUwblZ5js
         HCsV04TI2CuK8ETMrBzheLT9rUyprmKpDGAuIH5aiPHWyHIIwZJMoKzWhsUPUrW/d8Mg
         woO+VEL38JTPaTHvY2DKt478DXPRzYDMdxTW5H/+aO3D819nhNQIJd+Inq3+2OrnHZKM
         Mn186/MJMbt/T+Ew9ZYbIX/cmtL/OBLx1DhRUIjHmAsdT99zfMcCb3R3qfiFaGTs4Zxz
         oT2g==
X-Forwarded-Encrypted: i=1; AL+hErEaZB32Whrc6eRoZYG894uRzCEGNGQlYixwoaSzFx/Lk5USN9F0EF8CJQR4VgNXYHV2zOpJJ2Sl0/PrDMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSUAldYoW0XR+wHewYw3kkO1G1rJnISWjjrImBz3Z7IEcu+Msz
	HfamQORnRoSHEtVMYNRXebF1KUBP+S2FlUG0H9Ad4dATyaHH+xv0LjlzwBjHKiiuyls=
X-Gm-Gg: AZFdTZcILnKoQp1z0sueRkqWy5mxBiuoI7eC843THM++5yu1w92awPPtAg2yDaVCd8j
	8uFrZa76xRi9zSRH1vP8MTIof0anA/Y26U0lQcL3/9AitmydnpAxcnyjuyClUWBHw9begW+YxxU
	/5gx3dV7vSAbzpwdKElKLVxKE20XCQrbfACG2LO6z72w6s8/GnHeZG9VCXWKC9qHyNVj+m5iUbd
	uitvs/9xOms5nNBYSx6aNJYap1lE2PvrPC7+MjGFTBnR3bfZ05LiS+IhF0aQU0mwdKE+wSBzVGl
	16LrffAjmw+tXBjGtkXEfSv89yK4pyd/Rr1VAwA/9ZgEIXoAC8Xj3r1zdbbS6MwBuVak2CgSIA+
	lnnaMuCCSDhFFatYc+RmLUWT5uhZx+89B16rS+a5GYC8dATjt+B/LG93DETbfJTHWvsPLtcWV8Q
	uYf4B9to/Xx0uYNfEdQ9R3u94poXe7YvmCr5+VpJ0H/nokAopY/OYl674kuvfjxI8SLypJWJpyO
	CIQGpA4caKjtoaM+m36ogt/QOaa1mz4KJ5wDNMmM1V/+/fuCAxWMEo5sxVVpZurqFFmaPCxppq9
	ZYRIKiGLLR7CUK68iR6QdNRG8Y/kULI1CT+aG51LbsZdA9dN+EeC3Aw5J67oQ7ES0inATgWgWZw
	XwkcgN4lfR0/X0s3zzERSN8Ki5u9rIA==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr32980566eec.21.1798710365889;
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:05 -0800 (PST)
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
Subject: [PATCH v2 4/7] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Thu, 31 Dec 2026 17:45:39 +0800
Message-ID: <20261231094534.8784-13-zhangzhanpeng.jasper@bytedance.com>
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

kvm_riscv_pmu_overflow() calls ->start() before returning to the
overflow handler. With counter delegation, a second reload discards
counts accumulated since the callback. On the SBI path it issues
a redundant START, even if the first attempt failed.

riscv_pmu_start() clears PERF_HES_ARCH before attempting a restart.
Only clear PERF_HES_STOPPED for counters that still have the reload
marker. Exclude counters restarted by a callback from the final
reload. A stop request from perf still takes precedence.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Link: https://lore.kernel.org/r/sashiko-outbox-292538@kernel.org/
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f377389b5a..d572f81a4e 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1447,7 +1447,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1457,7 +1458,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1510,6 +1511,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1602,15 +1604,22 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 			continue;
 		}
 
+		/* KVM can call ->start() from its overflow callback. */
+		if (!(hw_evt->state & PERF_HES_STOPPED)) {
+			restarted_ctrs |= BIT_ULL(lidx);
+			continue;
+		}
+
 		/*
 		 * A sibling's overflow can trigger a group read or stop.
 		 * Keep UPTODATE set until we reload the counter from prev_count
 		 * so the old period is not counted twice.
 		 */
-		hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
+		if (hw_evt->state & PERF_HES_ARCH)
+			hw_evt->state &= ~(PERF_HES_STOPPED | PERF_HES_ARCH);
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
