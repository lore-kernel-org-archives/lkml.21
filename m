Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302435;
	b=4M1oV6DPnKGHgLIQKSxNzXVzvvv/AzsL/IMJbHBQ6PiN4EWSXTqnOsrjHdPAV5dIYFZz
	 6eGdUAdiosKrYbi/oiUpSSvuzJlC9+jHQQqtupEe25HysZ3NyxQ3T2PmqsjShdoS8cI8O
	 Eix9KlyiV5ZtylYv/ZW+t7saaAYUbO1oCmNmzfz9b7WsyoySs9EDQ+D76IJKP19wFulq8
	 emuZiO7SYAKgCdLDE8ttNZrzZoVR31pYz2bjvoXZHN+l0y3mC+qZVu7GbpQYZ/qAVUO1R
	 0QpFB3be0m65uhYacKP+XTrRglTQKXL70rWRBZ0imjXXocIC2CiVVgPDX1Cfzj+pLQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302435;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2DZdKSJUZyQxQidOX8j7f6jW16YKg/z0D5Fyn8dae8w=;
	b=l7GN2coGUbf1qdiMexBTRlCQA5c3Ln3uhn+o/H4x2xuXax33qyu/elZRrjN54dBPUxj2
	 +9/MO18oJqHK57jZfD29dGzfOPAmKp5QAF33dNwCixGa8orox30W7AU1i8kD2EMZSvE9m
	 HqCUeKwhlSbKwHTDfG3b/60+AsY6Bbxljam0KW9u96/Ffqz1wechQ8A3nwLXsVA97T/D3
	 HJyw9BtpFh0T6p7buhqvUYL4CTawIV65KInNUE3xSAL540RmDhPX71lyhaugn2id+itPH
	 zOcJqxek1h5b0KWBNZEncouV1pF2rES3z8ne6NkOFKpLqyeW8xRcRvKS9xM6FyNRjEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vYPuGbTS;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ACF606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ACF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=vYPuGbTS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=2DZdKSJUZyQxQidOX8j7f6jW16YKg/z0D5Fyn8dae8w=;
  b=vYPuGbTSBdxXQG34GOq6+J3BY/UZUr3e82PCuLQL+hdhO8tSMjcHEc1i
   aAYxspz5pPZyK/oaHg1orqP6k/hUwyejr1Qi9asrZs+3+lnc9uWrOpBIF
   9avsTNiKm04t0REEXMulfg2/l0/8gdLvvt1lJKv9Sa3rFFikPg+pkjHUq
   o=;
X-CSE-ConnectionGUID: VqWsUUMNQaWeo1YCBgqn1A==
X-CSE-MsgGUID: er4MkoLrRXas67pXBthTcw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,248,1794870000"; 
   d="scan'208";a="164655741"
Received: from nr-lil-536.grid5000.fr (HELO gros-124.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:53:52 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Davi Chaves Azevedo <davichazbh@gmail.com>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] sched/topology: Claim sched_domain_shared by span weight
Date: Thu,  3 Dec 2026 13:52:35 +0100
Message-Id: <20261203125235.180354-2-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
References: <20261203125235.180354-1-keisuke.nishimura@inria.fr>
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

Currently, init_sched_domain_shared() selects the first
sched_domain_shared in the domain span that is either unclaimed
or claimed with the same SD flag (SD_ASYM_CPUCAPACITY or SD_SHARE_LLC).

This allows nested domains with different spans to share the same
sched_domain_shared when both claim it with SD_ASYM_CPUCAPACITY.
Consider the following nested SD_ASYM_CPUCAPACITY_FULL domains:

CPU                                 0     1     2     3
Capacity                           512   1024  1024  1024
SD_ASYM_CPUCAPACITY_FULL (inner)   [---------]
SD_ASYM_CPUCAPACITY_FULL (outer)   [---------------------]

          Current                         This patch
Domain    alloc_flags         SDS         Span weight  SDS
Inner     SD_ASYM_CPUCAPACITY  SDS[0]      2            SDS[0]
Outer     SD_ASYM_CPUCAPACITY  SDS[0]      4            SDS[1]

Use the span weight instead of the SD flag as the claim key.
Neither caller claims SD_NUMA domains, and non-NUMA domains
containing the same CPU are nested, so they have different weights
whenever their spans differ.

Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 include/linux/sched/topology.h | 11 ++++-------
 kernel/sched/topology.c        | 15 +++++++--------
 2 files changed, 11 insertions(+), 15 deletions(-)

diff --git a/include/linux/sched/topology.h b/include/linux/sched/topology.h
index f96812d71c51..378cd469134b 100644
--- a/include/linux/sched/topology.h
+++ b/include/linux/sched/topology.h
@@ -70,17 +70,14 @@ struct sched_domain_shared {
 	union {
 		int	nr_idle_scan;
 		/*
-		 * Used during allocation to claim the sched_domain_shared
-		 * object at multiple levels.
+		 * Span weight used to claim this object during allocation.
+		 * Distinct overlapping spans (non-NUMA) have different weights.
 		 *
 		 * Note: between build and the first periodic LB tick, which
 		 * rewrites the union via update_idle_cpu_scan(), readers of
-		 * nr_idle_scan may observe the transient SD_* flag value as
-		 * the scan bound. The flag bits are small positive integers,
-		 * so the effect is just a slightly relaxed scan bound for one
-		 * window and self-heals on the first tick.
+		 * nr_idle_scan may observe the span weight as the scan bound.
 		 */
-		int	alloc_flags;
+		int	alloc_weight;
 	};
 #ifdef CONFIG_SCHED_CACHE
 	unsigned long	util_avg;
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index c9f91da1462b..fe75a7876388 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -2954,7 +2954,7 @@ static void adjust_numa_imbalance(struct sched_domain *sd_llc)
 }
 
 static void
-init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
+init_sched_domain_shared(struct s_data *d, struct sched_domain *sd)
 {
 	struct sched_domain_shared *sds = NULL;
 	int cpu;
@@ -2967,8 +2967,7 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 	 * load balancing.
 	 *
 	 * Find the first CPU in sched_domain_span(sd) with an
-	 * unclaimed domain (!alloc_flags) or where the alloc_flag
-	 * matches the requested flag (SD_* flag)
+	 * unclaimed object (!alloc_weight) or one with the same span weight.
 	 *
 	 * If the domain only has single CPU, allow temporary overlap
 	 * in allocation since the domains will be degenerated later.
@@ -2976,9 +2975,9 @@ init_sched_domain_shared(struct s_data *d, struct sched_domain *sd, int flags)
 	for_each_cpu(cpu, sched_domain_span(sd)) {
 		sds = *per_cpu_ptr(d->sds, cpu);
 
-		if (!sds->alloc_flags ||
-		    sds->alloc_flags == flags) {
-			sds->alloc_flags = flags;
+		if (!sds->alloc_weight ||
+		    sds->alloc_weight == sd->span_weight) {
+			sds->alloc_weight = sd->span_weight;
 			sd->shared = sds;
 			break;
 		}
@@ -3035,7 +3034,7 @@ static bool claim_asym_sched_domain_shared(struct s_data *d, int cpu)
 	if (!sd_asym || (sd_asym->flags & SD_NUMA))
 		return false;
 
-	init_sched_domain_shared(d, sd_asym, SD_ASYM_CPUCAPACITY);
+	init_sched_domain_shared(d, sd_asym);
 	return true;
 }
 
@@ -3196,7 +3195,7 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
 			 * sd->shared and leaks the first reference.
 			 */
 			if (!sd->shared)
-				init_sched_domain_shared(&d, sd, SD_SHARE_LLC);
+				init_sched_domain_shared(&d, sd);
 
 			/*
 			 * In presence of higher domains, adjust the
-- 
2.34.1

