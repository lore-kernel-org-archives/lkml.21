Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620144;
	b=IKxNdEX25qcR1Pn6UDkR0Q5CYsNWk5pxfphM4Y8fjTzf3DX6iwppueRRP/zHQHhkpndz
	 tNip6JTtXbXYsgJxkvdG38xwuWOsRaXY//utGOr7hSbI5O6nRTlx+OrlYUexjav2l+c5a
	 ebkixSBZ11ZcbGU1ZzWUpV1+FreoQTqeLbfvNmiXTf+xv4xcTsqbFuoLTOAXhu4EscLcF
	 mgXBVYfLQ8KVf65g9OcuA+bR3ZbT6cgZy8EQEkSSwG9vs2JkpUqwN/jBcFIjmQM7NT/+Z
	 VuIn/ee8p04/WQnO1u3g3HDqVjpszwyxrLP/Brk2IeBoeM0MAZ/p9iMJZX3pDhudC7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
	b=Osw/8JhtTWQV7OKXsJXmTPsymTeWuKh+O/7KSw8WB/OMc22XzzOdkWcQh6WPzaIHe0iS
	 lh1jHEAcnmp7dYzhM4ysldaX/BnapUsams5Sep1rhNON+lwd4bxhiFkLRepwow1m+BhBN
	 fLKBcY2SW9E/0I0O2jl8/LBO9KTQ/bOQredl7jk6sRbc02TIhgkKXhfh5haoQOpE4tIOk
	 GwRn2jeG31TkqCGkodIIVX8APsMbbApXOhcJKRQEw9ooUZ3cKAEY0cSUrO6LO9XX3Gjad
	 iH/hqn3KtfHNy8Up52T2P3Lx1MxLK2MvqkJPh2BRK/HbqH/2E7RmdaSxZtROpr4kn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JRMgwLcf;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3BB606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A3BB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JRMgwLcf
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc5aso1781538c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620143; x=1799224943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=JRMgwLcfhZzERVl8CHb2oiILAsdKz+NMF6G9BiMQmJPwi29JsBreRRBsLKhRKj4Yqe
         hZ4wRHHqzl5cwaENrPc5RcdcjF19EICaaVNAqm9YsE1/DyYzwvc5XJfYEqLCgMUWzdEH
         7NIdw2LFChobtP/eCxbBery3k208yBJAlpRW3I4UxY0ZW6O7kAJfNsVsYyqMkqtWL9Jb
         Fwhm1yf8iU02NoINg0A0JDrFkeMHvQbhemeq1JKtQvKb65rf54zLFZ9KkO1rfAePxvbV
         +VzirohIN+BcCkT+YziT1nSc/2eSt7GpQw2ajKIzEbNHFGzYmXit0YnsmTg0ADOi50WK
         C0XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620143; x=1799224943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jjgHVT5CauSHQHlIE9jYlbUrM/GWnsayMO16Bb47lQ=;
        b=bxZIevC7y15OHFDG8jA0DMwy2U5AxW3U53aWQ8DFJiBkppMdoPh6c0vBjSLlVv7Fls
         FuLvZzGAdfc5AptI9pHtA1XNYZMlkXdFpW04Eg30GVfvKdb4U1rkuW2VLLGO8i5WG8cD
         pRNkuL170GD2Pgn4kTaT1ABqwdRvBzzLaDEUlEiSbFctO82pOBPOsYM29V/ng/mdBFTg
         oUlKQgLdd8q5/dBF6gyf5RyOH+A8GwgOVtof9AQ60Biutjrax4cB4Zu84bHTV+x1ye43
         0+0PzHoOYRJVxIUFpGIu7S9JQ7ZZR+SycWol1JD6s+0fktymLXEuushOcynIwV6bx1xA
         X6tg==
X-Forwarded-Encrypted: i=1; AL+hErF+IAtxXOvWJynuywdYUddYZeJZvY1/i+HDhJQctyEpswiy0ZdHUa8EpB9XKqlDLW4e1iVm26pCi1HrPcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3ufb0CPuAbE9QPNMa16pVrHLBMfzML/gRb/POHCpNMiYNoUxx
	ue6qCkyZoR6+HbrjjtBoG1zT8V45pLDwlWJoE5GWl1dvLuCcIo3r3gTbxOvH0X4PNGc=
X-Gm-Gg: AZFdTZfhKJmpl+mI1E3BAMUDbXZqJRg6R03hg7GjshFTOu1SxkY1mbqOTFvPTWdpIL1
	cAcvRuallCcl7KDJS5ps5L5Q5c3RBGzptg98lOhWg3AWiyeWIB/jODgvBbteeu7t3y9Ae65jbzK
	itWkFK7R7KlYV1AlDi0qN/hKPhqfjARxsGEC+F4IFBjXahgbAvX4Pcw+ZEMF13wqyxBuCxAzvsz
	XiYGG5eZ5+dpQa+tdK0xBcJQ0fS+ww2r9NFitwx0oh5yYm++pldde0UucXwLaHCa+Sc7jjf0WUD
	bNoy3QF4HrzyVByXciOQ8iYxViK4Qck/7tSYxpxqirfpXrWcZ6Yh2i52BAarHgs1GaQKBc6N3hM
	518p3XZh+ENt0vACN5wwWzm4f/aFvrgYsfsu1dxzn2XqYnZVdikEXNNw4948Z5U7V54/F/gORBd
	pRgW0QH33IPtBNtgxO1SgAjJHX4KMD5q0wm+hky2kb2K4fxftKu8f3fXHZjjuhKZv9yhOOQgwZG
	uPNTMx5dfZugQ/hj4rnNArfBkES1MTVp6SWRNrzgvW/dEzUAyatAO7zDgkZkwZlvwpECNLV4ouO
	8Wg0YIh+3E6Nh0ce3PEq1L3fiRP7SgxJKcd9BgFu8l6FVATPp3ncOgSzGbbn8OSm86LNSITrvvk
	r14H2SJcqazKsR13Y3m6gOPZD1aRP
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr22242468c88.29.1798620143438;
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:23 -0800 (PST)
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
Subject: [PATCH 4/6] drivers/perf: riscv: Track counters rearmed by overflow callbacks
Date: Wed, 30 Dec 2026 16:41:58 +0800
Message-ID: <20261230084153.81032-12-zhangzhanpeng.jasper@bytedance.com>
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

kvm_riscv_pmu_overflow() restarts the counter before returning to
the overflow handler. With counter delegation, a second reload
discards counts accumulated since the callback. On the SBI path,
the handler issues a redundant START.

The handler sets PERF_HES_STOPPED before calling perf_event_overflow().
If the callback clears it, record the counter as restarted and exclude
it from both batch restarts and individual reloads. A stop request
from perf still takes precedence.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index d41b268b47f5..b5c8b4f6ed6f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -1442,7 +1442,8 @@ static inline void rvpmu_sbi_start_ovf_ctrs_snapshot(struct cpu_hw_events *cpu_h
 	}
 }
 
-static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
+static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask,
+				      u64 restarted_ctrs)
 {
 	int idx = 0, i;
 	struct perf_event *event;
@@ -1452,7 +1453,7 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	u64 ctrs_to_restart;
 
 	/* A later overflow can throttle a group member we already handled. */
-	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt);
+	ctrs_to_restart = rvpmu_get_running_ctr_mask(cpu_hw_evt) & ~restarted_ctrs;
 	ctr_ovf_mask &= ctrs_to_restart;
 
 	/* Delegated counters must not be re-armed from stale snapshot memory */
@@ -1505,6 +1506,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 	struct perf_event *event;
 	u64 overflow;
 	u64 overflowed_ctrs = 0;
+	u64 restarted_ctrs = 0;
 	struct cpu_hw_events *cpu_hw_evt = dev;
 	u64 start_clock = sched_clock();
 	struct riscv_pmu_snapshot_data *sdata;
@@ -1596,6 +1598,12 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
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
@@ -1604,7 +1612,7 @@ static irqreturn_t rvpmu_ovf_handler(int irq, void *dev)
 		hw_evt->state &= ~PERF_HES_STOPPED;
 	}
 
-	rvpmu_start_overflow_mask(pmu, overflowed_ctrs);
+	rvpmu_start_overflow_mask(pmu, overflowed_ctrs, restarted_ctrs);
 	perf_sample_event_took(sched_clock() - start_clock);
 
 	return IRQ_HANDLED;
