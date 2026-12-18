Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613206;
	b=zeAAqa7m7w+J+cY+r9MhJaoOhKk508wTFi9o4gFumKpvTtnR1qFf5mt2u5ksM84T3vs1
	 4Q3Wl+ebdtNC+L+jZsN+Ui/G5uQy7kWT0xBheqL5Rp9vU5Uv3a0LiwIjJtsmzDvr46wIa
	 /7qqF2vBJCSCxRh5z2AMtuKH9a1DWzQuUK+K8tE5oHRp0x3OcaoJ57hK9r3NLBRyoPnYW
	 F6Oe2UvF64E+uErmNBVZcvFBCS8T9UKyw/sB6vaRiLT4vxro8IhH+aLSfFLJmHOtbKv0r
	 +OcdhUIuRdK9WmWBaK5nIvgEMgZIK8zg07PqUoHnN3ncgNAvkyBxxqifSrJ/gbmDZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613206;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N1oMlXecjGL0ro2bmz5S1RKMWboJC1+jLujM1U0AGRo=;
	b=Xn2BTuZpF6PQ2DzaWXVFz7MASkCnf2uTF+wBv1C0GMzX/oc6I2QgHMk2B5p1k30JsRAG
	 eB1wUCEsdOmP54hbfuAvgk9Yvze1moEXJiUdhudst6xEdZFySYEA6+3wYndRT/0qPiiYQ
	 Q8G5nSnN8ZI1DPZPZaLU8HHDTFTrdFCYQMz5/mYWUfJNH5N0eaphTW61c8emPCTiCWVJJ
	 ZVY9y2+SjFIiXKVuEK1Y7Qxoh4neC/NbcytZD/NMQZfFqH8JrpdJp4Z/5XvwDeRxMOtXp
	 TQ+ztvfXo/9EC8xis1o2IMOm8gP1MjjfShyS/lnNmUKrhpISBgb9OooB1bilWM0PClQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=V+eSpvGR;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B1F606A680
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B1F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=V+eSpvGR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N1oMlXecjGL0ro2bmz5S1RKMWboJC1+jLujM1U0AGRo=;
  b=V+eSpvGRKya0VmcZ6JZkhMgK4NyC6OGMtImyVHqtZ1Kp2g9xIu1Nim84
   X6oZj3qZHl5PxW2HgndpgS089THqDp8hqkz8Fl9MkOO/RuCTY6M8w8s2L
   q/dwSI3jc4TQrCrsBXw+a9DrjuZkiIbn3TrkXaxkQRKb3ic5+pS4fB2bb
   Y=;
X-CSE-ConnectionGUID: ktjHF4XUREO4LGLpBQGCyA==
X-CSE-MsgGUID: 8aQtupgmR/uqWuNnF3wkQA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,113,1794870000"; 
   d="scan'208";a="311257643"
Received: from nr-lil-536.grid5000.fr (HELO gros-8.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 17:59:51 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Valentin Schneider <vschneid@redhat.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2 2/2] sched/topology: Claim sched_domain_shared by span weight
Date: Fri, 18 Dec 2026 17:59:36 +0100
Message-Id: <20261218165937.235056-2-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218165937.235056-1-keisuke.nishimura@inria.fr>
References: <20261218165937.235056-1-keisuke.nishimura@inria.fr>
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

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 9e005ed21152 ("sched/topology: Allow multiple domains to claim sched_domain_shared")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Keep the note that the transient value lasts one window and self-heals
  on the first tick.
---
 include/linux/sched/topology.h | 12 ++++++------
 kernel/sched/topology.c        | 15 +++++++--------
 2 files changed, 13 insertions(+), 14 deletions(-)

diff --git a/include/linux/sched/topology.h b/include/linux/sched/topology.h
index f96812d71c51..53ad60a88aa1 100644
--- a/include/linux/sched/topology.h
+++ b/include/linux/sched/topology.h
@@ -70,17 +70,17 @@ struct sched_domain_shared {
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
+		 * nr_idle_scan may observe the transient span weight as
+		 * the scan bound. The span weight allows a full-domain scan,
+		 * so the effect is a potentially relaxed scan bound for one
 		 * window and self-heals on the first tick.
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

