Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710376;
	b=DpOndW4Wib9RcfNRNob2NOeGngP7cYrejWlyKOz5N1iJE4gqL+brHx6NR8HeDTK1BSKm
	 6nJLFMMDkM7SKBaYqSSG7bS5qvUaxQ4aAGZyvAd+2O5/X2gE6XW5a3nE7DKL0h4y6PLiU
	 /5Kp0R/jp4v36cj9PjEda3QyOgpCMxn6DF0QOUl4WpBxPYddF6abSZitydzzFFO/XZk5A
	 qqj8m0usrsen3gmYTzXjEXaDZnO91cUY/SvmQXfeEWd9hNl7MS3I3qROSPTM5X5NXw1f3
	 WRHxKTPqP99vzyF6fTLa0E4NXe4ls/QL0OxooU/SmLQMMD0c/s4WNbW7+EQGLHMsAoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
	b=CFzhV0Ce7khVn3p5NX6vf0gzP9r3QmxpTMAxRQPjHPQqcTSEB8H/wEieir1lgVwkYWUG
	 8+OxA99Ax2SUye1nW+WkkJOlhKERNGziRQ9Md5C7+Di82IelLR1zo+vVliu1ZXeCzqA32
	 1PNbAn2Xjnqwh7PPD/TnmQncWCdnRIOXA5BYgArKVF9sg5DWeNlx6Y6ENDSwHq/YZVfTA
	 Z3LATSK/WQwpsZRF+ZqOO/FXxS9P/EWC+3uJce4xkRvqv3joIb1mEmMSfREz1Ci8kqr2M
	 n9NblliZKkF+loVDKjivZoeNQiOHyK7PMS/8AYAIfV1zwWawdH/EtJk9usVfd3SrPCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cK362huQ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6ACD606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6ACD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=cK362huQ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa699ce1cso13503479eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798710375; x=1799315175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=cK362huQzcOK5ymweGoFspZDOHftT9w7qX3eM7dx5PnmS3/cQBHcJluV2fkT8erWjN
         +JWgC6VNinsEDDPCXQAjiDd8xNBwSIaremcpyc40GNMqWXYlaw+Zieu72lzPZhYdRvDb
         gTqAUXc0CTFd5Z8+S2q4WYzq6ttulP3sRgknLDZwNSjpD9NlrnTD7H0q/UE7o8LvSZFy
         q36oTcIin/nm9w63jqc8J0KRDfjOqgOwNveEVDGb+BbUDt84hcwQhAzVcXLTtcrCDjUx
         lCKD/MOa5XabP84sq4YVx404pQAx32EjFNJmf2sYHbOFymA88j3HYbBko/SqFgLxt//y
         gW9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798710375; x=1799315175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HEFyP2WFPMCpKcuvWn6GaAxjoeNf6ZOhC0HXi5addt0=;
        b=yLTkf9hTsuq9FxU/G4W5ROmPHkD+35pVtGIXKvQh85tQ8s0ZeXL9tru5NYOpIXNR8T
         6qUc6z3i399000kf6fxHMYNkeqI7ypwgvBiakR8aHNptEhmuxlBz8rKGGm6FYzDX7GYv
         qLnrbaX0RPMHDJkh8vfzG82dIkTDdX1RT0tggb4Qi/h6gEvKSgsdu59pFh3k1Ws49jAb
         Inuen6G9iUTtJC7Ozu8ENUDr/auWqNv6pQODwkSHf128Lr3+wKEMWjWm6XcSwRyEETx1
         EzZDwp+cUqs8H3Mkf2YMozFrBpVdmom/2xCaXzmIyJzwp4StJKO93IjKhTwBRdvUFnLx
         esjA==
X-Forwarded-Encrypted: i=1; AL+hErG9z9ydjv0w1Xqo3bzHKtpyOvIOWDH0o0h0NBgvSl0VCposnA7vU/yNodX+kF3RCMeHsduJnEAcXlDZOnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdSvI4sGltUDGvoWpILhZ0viGD9rz+uy6VYYfSX+MRgBLXkBbZ
	BR3UjOzzMd45zVeDce8lIi4I/BLrsyw7r8n/5YDSOmehv6+RZRGOuFULaQZcsZTJBc8=
X-Gm-Gg: AZFdTZdDNj1j+6wLk/s3GNRyxfMGeVqtigLAjHtWUashvPnaQZReaBPej1pA5E0NKeU
	uc5F4jAX7cvdFXpLw+q/SKltviJVMmcmoiUwnzMsShR+LWNlNQre46MR3F4b4qH2N/U1+LWFvLb
	RNl0GLU378QcnuE55Wh1cIf9T2NRU78XYqG9OXCxYibG+PJGOpNihnlkiu0PD9jqNqW7CHAkPBr
	mg6aQPdelyerZD/wDLdzBR5J+HvkRAi9ikGYUMRHxJJHZyqB61BU3F7EoYhipRkkUBBqffPvyyF
	fcOy6OaBg2s/NLav2lm81DKEmiqIIzJOzkvzKQ3vRUprRfapmq5oCpbthBs0sfeza59jtyQ/zZi
	cEgjQrLSuu9LaJwGHiKeVpcX8uhjDsNAul+kewghZklPADXYRB07ftq7/ctW3L6Kw8BXaLJh7LQ
	Q2j6LR4qjF81UCzJc729bAgoMcnlMoDpduL0hZEhxykJ1OsDz2oyXB8P9s+hJHkwcJdbXK1tc+T
	nPbAGDfY12OKwQGQvkUfSPeCcgfb+N4gYsbFohVhlwzRg1T+qJ6Tv1+2F1Y/LiviuFRUUsw31vW
	YPYy58qCdcCBKDASmSQ5qqMkSKGoFUuC8VoYwi/Jyi7edk3EATMFC/+/x7QPxSi9PTDIAaDqrqb
	Uvdct3dHAcw0IIRfrZqDuwUu9hOZ6
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr40278555eec.11.1798710374693;
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm68901157eec.27.2026.12.31.01.46.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:46:14 -0800 (PST)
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
Subject: [PATCH v2 6/7] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Thu, 31 Dec 2026 17:45:41 +0800
Message-ID: <20261231094534.8784-15-zhangzhanpeng.jasper@bytedance.com>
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Fixes: e9a023f2b73a ("drivers/perf: riscv_pmu: Add riscv pmu pm notifier")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 18127dbc1f..b358424ae5 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2086,20 +2086,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
 		switch (cmd) {
 		case CPU_PM_ENTER:
+			if (event->hw.state & PERF_HES_STOPPED)
+				break;
+
 			/*
-			 * Stop and update the counter
+			 * Mark only events stopped by CPU PM so throttled events
+			 * stay stopped on resume. riscv_pmu_start() clears the bit.
 			 */
+			event->hw.state |= PERF_HES_ARCH;
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
 			break;
 		case CPU_PM_EXIT:
 		case CPU_PM_ENTER_FAILED:
-			/*
-			 * Restore and enable the counter.
-			 */
+			/* Restore the configuration even for throttled events. */
 			if (rvpmu_is_deleg_event(event))
 				write_deleg_hpmevent(idx, event->hw.config,
 						     get_deleg_priv_filter_bits(event));
-			riscv_pmu_start(event, PERF_EF_RELOAD);
+
+			if (event->hw.state & PERF_HES_ARCH)
+				riscv_pmu_start(event, PERF_EF_RELOAD);
 			break;
 		default:
 			break;
