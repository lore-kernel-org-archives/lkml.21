Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797553547;
	b=11aopCdDtGT62RR2mbJS6Yjbd0fK51GoHIseEtgqscFIEys0xnd8jQF7rVoTlJAw3Xxf
	 LaQYItjCHlVp4yKFF8VAWuUjVrhGFps+SyRGhMh3GjeVt9oWQ7lI4EzcyXY1DjHFc6AlQ
	 pbSPUIKyg6h3wnvOXDOk3u+ru0lnvAFRIcFqX3es3pz588aYjvPRNtWEay6elws627RAP
	 i1FRlC1KnBC5mSLDaYdTV5lZhTVa2uBIvRAzfFTEeTDmQHAg9nWLsqGn6MhtnAaUp8lA7
	 2U+bgYK323YoaTzb6jvzJGCYLYldP6uGkVcGeOxEcIA3vDFrvF1LdAOvt8BJsOqofoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797553547;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOKnkLdaenCtK5Y6xX+hdMDEfwhRTob4fKRfQzNtrjU=;
	b=XNhclwZqeDdpYzF0vxAeQgARuY7Gds29LD0jGFmqFc2e+r3k5cjxYAhCAlNw64vaw2Oc
	 hCeL0r2E+Wwm0toQBh6e8MSTzYZtlGxSjskKinERy44OBNKSE/GbsL1/fEZhDVHS9k2yZ
	 gLB44/lgVlFN0libGdIn8sAT4ABhS84BM8uJbgvf13YuyXi668IzcPbAL7imj50NuQ/fC
	 pop/CxAHfcHNc5Vzs5CIaSIWyv1bwFrwXOK39ph57Qc6aEn9B1Q/2A2NkeOiSjr4r9sYt
	 lW58LgB+9nD3s9tboixf2NfcMb+gXKpg7//2tkbokQ6bcDJRFc/aHjsrNJT41EvIEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=DrPh41GX;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734C5606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=DrPh41GX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=fOKnkLdaenCtK5Y6xX+hdMDEfwhRTob4fKRfQzNtrjU=;
  b=DrPh41GXarf2WxB1dv/QSJUipjWJyiaupQSce4GT8/1zL25kQpzIYPCe
   mdk5aAE6sowkk/Koj3HGgo0LHnCFtvApV9tSGi1FMUgTmmPk3AEXcx/Gz
   5QYpQZgBzODzERK1Li0mJpkHbzWTzZAc2e1RVdQLG/X97eTmfoLxPbf8R
   8=;
X-CSE-ConnectionGUID: AmaTXefpTGWdNPhojtb2iA==
X-CSE-MsgGUID: 1o2AY9odSSScRuTEpfsm2w==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="166010977"
Received: from nr-lil-536.grid5000.fr (HELO gros-100.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:25:36 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2] sched/deadline: Do not register offline runqueues in cpupri/cpudl
Date: Fri, 18 Dec 2026 01:25:06 +0100
Message-Id: <20261218002507.799120-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

When a DL task is enqueued, cpupri of the CPU in the root domain is
set to CPUPRI_HIGHER. When it is dequeued, cpupri is set to the highest
priority among the remaining tasks.

When a CPU goes offline, set_rq_offline() sets its cpupri to
CPUPRI_INVALID. However, DL tasks (e.g., the fair server) can still
be enqueued and dequeued on the rq afterwards; inc_dl_deadline()
and dec_dl_deadline() may overwrite CPUPRI_INVALID without checking
rq->online. rq->online is cleared in sched_cpu_deactivate() while
cpu_online() is still true. cpuhp/N, ksoftirqd and per-CPU kworkers
keep running and may start the fair server. sched_cpu_dying() then
stops it with the rq already offline.

The stale value stays in the root domain after the rq moves to another
one, because rq_attach_root() cleans up the old root domain only if the
CPU was online there. Tasks in the old root domain may then be placed
on the CPU. Consider the situation (isolcpus=1), where CPU 2 goes
offline, a DL entity is enqueued and dequeued on it, and CPU 2 goes
online ("def" is def_root_domain):

                     initially       CPU 2 offline     CPU 2 online
                     def  other      def    other      def    other
  CPUs               1    0,2,3      1,2    0,3        1      0,2,3
  valid in cpupri    1    0,2,3      1,2    0,3        1,2    0,2,3

After CPU 2 goes online, cpupri of def_root_domain still has CPU 2. An
RT task woken on CPU 1, with CPU 2 in its affinity, is then placed on
CPU 2. A similar update runs on cpudl: if a DL entity is enqueued
before sched_cpu_activate(), the CPU stays in cpudl, and find_later_rq()
may place a DL task there.

To keep cpupri and cpudl consistent, update them only if rq->online, as
inc_rt_prio_smp() and dec_rt_prio_smp() do on the RT side.

This issue was found through random testing on QEMU. I used coding
agents to help write this patch.

Fixes: 6bfd6d72f51c ("sched/deadline: speed up SCHED_DEADLINE pushes with a push-heap")
Fixes: b13772f81356 ("sched/cpupri: Add CPUPRI_HIGHER")
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
v2:
- Explain how DL entities reach an offline rq (Juri)
- Keep updating earliest_dl.curr before cpudl_set() (Juri, Sashiko)
- Describe the cpudl problem and add a Fixes: tag for it (Juri)

v1: https://lore.kernel.org/all/20261207144641.295484-1-keisuke.nishimura@inria.fr/
---
 kernel/sched/deadline.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 61b6a6d78171..c869968c4e63 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2220,11 +2220,12 @@ static void inc_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
 
 	if (dl_rq->earliest_dl.curr == 0 ||
 	    dl_time_before(deadline, dl_rq->earliest_dl.curr)) {
-		if (dl_rq->earliest_dl.curr == 0)
+		if (rq->online && dl_rq->earliest_dl.curr == 0)
 			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
 				   CPUPRI_HIGHER);
 		dl_rq->earliest_dl.curr = deadline;
-		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
+		if (rq->online)
+			cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
 	}
 }
 
@@ -2240,14 +2241,17 @@ static void dec_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
 		dl_rq->earliest_dl.curr = 0;
 		dl_rq->earliest_dl.next = 0;
 		cpudl_clear(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, rq->online);
-		cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
-			   rq->rt.highest_prio.curr);
+		if (rq->online)
+			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
+				   rq->rt.highest_prio.curr);
 	} else {
 		struct rb_node *leftmost = rb_first_cached(&dl_rq->root);
 		struct sched_dl_entity *entry = __node_2_dle(leftmost);
 
 		dl_rq->earliest_dl.curr = entry->deadline;
-		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, entry->deadline);
+		if (rq->online)
+			cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu,
+				  entry->deadline);
 	}
 }
 
-- 
2.34.1

