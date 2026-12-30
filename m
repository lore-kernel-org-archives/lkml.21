Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620153;
	b=BGr1EtP/0rgAy/rWsWBkODAFQ5Uka5MXVXkjx1f0ImDHXYQAddn+GPXHWK+1bWxMgTpZ
	 0LEa3r7uJA7MZlQ2nPsNuqmsJrBJwDJus3ZTfljTwWCwVkzyArWgxCN2v6NjXVXqqr8lu
	 aQoVSGYiH5gddAB4eSHbQFnBKgtllEVLqEG6+4HQY59qR0sdWJSQZTkeBzpfigeTqLv35
	 570vO3Zs8Vif9rOnFgqWU6D5Cj4WL774ZGskB6jCi8wWITxZe4LYDYskEKz2r+kahOrem
	 GRArwa0KoqA2SblZrLZWSXxSBpByHr0dmKlmIcUA8U7B7Tn9d/GcxKjSCfnzbxb2FLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
	b=UjFg2uagaHx2cgGWj9zy74jHR8VLOnd1hnpYCzWU48CcfoxNuPwm32OqnriVtWAkhUG4
	 pS41RnEKLkJJhOauQXYCf5XK7R34z4ECXDlzP7X5Ked6VhlgatB3BKNlHMLgVZI2CYvbC
	 CrlxbLnIYYGhuULqugITL/5CJeLPEOx2ijYhFNs+ftzj2JN+B53FUY3liLqtkX913eg04
	 MOa7gtUXkQrtH9OCqf1QkXV933nyagnLQcjF1hwTm1GbNi0x6ns5n+I49thsWRKPeDng4
	 zuMKjYia5WsUZfFGFkVGh0n2S60GLW+QHbu9I4vWXlrmZflIxwBbfxwl90YDAUQ4qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="Pa/8Cvzc";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860E9606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860E9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Pa/8Cvzc
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso6764217c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798620153; x=1799224953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=Pa/8Cvzcere++uBpW1bqhPr/v7hlyweTl6iV/7riYVpcugSbgFZz2qemlkDOC+tnmP
         FRPH3PyQc1wyt2tmJoZ+hNqQ7Sg46KwNeEem2RYn8hwK+cZ2Fzyt/IrQB2TOjYtQPD4q
         uipCJVXRThKt7kHouDECBB8cjLfW2JVllE2uhe785Lok198RQXxiYlFYd9z75ewTMbIw
         u6wHi2eQpzmVYpHDyDsf3i/tZotqneS/tSo42TVuJNB9DIg7F6YscQG5rzBTU2GMKZCK
         4egv1ebFCLFlYjKWt/xKp5PyWLzyigC0BM3lp08MNBAPOCxd0dfsQ87sBzMhp7nVrsjp
         gtbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798620153; x=1799224953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kqo5Mfw30UPrZLZzrTauAZIBdvhk7lRNCkNCfHCteYg=;
        b=WePFxRepcloPlRhqWwLnjp1XKpBVCF6I7Y79ALhHgweWXJSS8FvnZh00sCO+qotUgl
         GbMxZa6zBepM0OIyBMzFxPk0HW9c7gONoD3hUV/Kt0OWDEY5F2lLDWcSZqCFdIFZTpKl
         FF2fb/8vB6lEv9EUVJcuBITcfrWRFTAa5s7nGOHzLTVysXqrKC6qkcWp0CemWyeX3TH6
         jUdQo4DdDLpTNH9nb6qCLkbYumlBhuIMVpiv9xzGfRO1Eutvsd3WtBfJQ9f4+o+wtfL/
         AFWRQ9rLht6i7PgbZ6hbeGy4uaf7GDUFb/yVBurMtIHkwAZn/U5DMxm78hG5gm59ol7G
         qLQA==
X-Forwarded-Encrypted: i=1; AL+hErGVLAXj0LqNzuOQ66Sq4RTJlxuuRSUnXYDMX/ZzByb1PUEcv5wF8XPzfMLHFD0YS4bz1Nf0ujDNm4zSih4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvrby3vPY8FMPvykdfsYavn7M3C/ZdVCqx5mkI5KWToC7rLPw7
	LijPvgbvSN7WHMze335P0V27zFUwLX4iBI9HycJ7Ma4ufK67jEt02pLfRxshZ7scC70=
X-Gm-Gg: AZFdTZdV1ro4gOTOzH/8GLlTxbA1/+Avqsxst0W1+1tgJOFJZCBgCUnfb/DhqjskvsN
	St/4ALFC2b0VuSnk7IzpOtZ+6+EoK39jqAv8MAdnk0/lmYvxtoRd14NB4SldSStjOrwK3XsUCQH
	CXqmgT367J7mjNoDUTORQ3mjGmtUXr+gjzBUcVGPpXwXKj7JgNk/W+PMgdQdLIgBdd8LkKZUQQr
	2s7h4ji6X3/FTWGEd1MOjKWInXlzT14hIdSOio1ELO/petG6ly9JGtcKLuuDncdqex4oc3BQvCl
	oWaX7xlxZEntQmsved9yBOsdvr5yQJhYLHzBFaPsSIzYbFr7T+0CWsxTipnEU/Apcq7tqw+cQMa
	greqKA7orCzd7Hmpd0j1E906IvA+abcK8h6txqfqlTwFOnIW9fd2yE7j+RoYN3naZvcs9WpsJad
	eyjmu5/MqD7TUUB5TKW52opILIcZQwoAveoalhaJ5Wqzq8jvNsnFzBngRK7iV2bqSrBnP5uCnqO
	35gYqzJZHVtRNxlrGWNEwUQJ+VRi2WpfW0RtwglGMFiofywjL0/nOGhIUVtmTaqAQ1/vN9w/Avw
	+Zw5kr/3wvED7Scc/rv/8bJQQAkvYmqU1XSw5i+LAm2a/P+kG4K+bcz+n7aQghRTMtt6ZaDUj17
	VJq0+jfMAQD1izl70cmleIHQXgpYsg8mmV7CWosa8/3mtYlzUdA==
X-Received: by 2002:a05:7023:c9e2:20b0:1c5:f60c:f87d with SMTP id a92af1059eb24-1c8b6996d15mr27713551c88.11.1798620152615;
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm97647824c88.1.2026.12.30.00.42.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH 6/6] drivers/perf: riscv: Restart only counters stopped for CPU PM
Date: Wed, 30 Dec 2026 16:42:00 +0800
Message-ID: <20261230084153.81032-14-zhangzhanpeng.jasper@bytedance.com>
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

A throttled event retains its counter. The CPU PM notifier restarts
all allocated events on exit or failed entry, so either path can
resume an event while perf is still throttling it.

Set PERF_HES_ARCH on the events that the notifier stops on entry.
Resume only marked events on CPU_PM_EXIT or CPU_PM_ENTER_FAILED.
riscv_pmu_start() clears the bit when it resets the hardware state.

Restore the configuration of all delegated events, including those
that perf will restart later when it lifts the throttle.

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 drivers/perf/riscv_pmu_sbi.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 1cb0dc12133f..3a039bc6969f 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -2066,20 +2066,25 @@ static int riscv_pm_pmu_notify(struct notifier_block *b, unsigned long cmd,
 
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
 			riscv_pmu_stop(event, PERF_EF_UPDATE);
+			event->hw.state |= PERF_HES_ARCH;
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
