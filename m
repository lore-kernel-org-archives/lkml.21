Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654832;
	b=ySSNNI9N3mdVAp9tCRmzUHOe28CCS90DfvGcczN80STqq/wejSkIJT/eB7SE9Pi1sP71
	 YI9e6rjwsst4mSpfelhStGT3xmRf1BfYyJfo4GmoOo+pGr96NEHk+cEIp8QXsGAz54tUj
	 HLq3xrUHhE09Udm+h6kXX0yyvEsAPF6ZRy1K7oTDs6BTiiayOCXp4/P7uq3R9kaOExKXq
	 CRaKw6Se+7yls4XYUjRU42oQjpc408iqWBbueMrGj+Cn9z2JHd11J1G15+r/6cNL446OE
	 d9Re1r9kUENq3cH+yzoUmByLJu6q/xujYQhv6r0nnUhQmQf0TbuvEpJTR+Lj3PgIsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654832;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KExjPE1S+nFV8/fRee9O7I1Lxf6qF9E6mfDgf4MB05A=;
	b=CGlvVCgrQr8ClBQkKotsR0rk7Ip/VLiKPaX0feVf1irSy+jasgZMIv5Be/NutuF9W+CQ
	 1ikz1pR0/1nRMVCoV9vd7JfQhIcgRkl1MOG5C6xVAdZnpn9zyLGsXoeFBVo+98vEuuI/u
	 AlyIznSPoN2gwZmdmnIFhW9W7Z9fM/N1vjzqBOP7edTX04ZQ7vpqYEdZc5WuHqvNfSq+T
	 W/1y7Q5giE/Z24VGHjGUx0MWauAtIopxfrrtkf7bl6N5FPHVbmETMltCiwoQmv9pth3fP
	 JzgMSNPeD6MIW8Otze6h0m/43d5wolwxWmq3O2e5Q/3oe1ouv0FNcczfttGLqXFvBWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JkcE2EBo;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD845606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD845606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JkcE2EBo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=KExjPE1S+nFV8/fRee9O7I1Lxf6qF9E6mfDgf4MB05A=;
  b=JkcE2EBoM7cVF+aWNoZnK1FO2BfPrP08qb4KB6OSydWwGrApUvJSHdAN
   CeE4KxLG1dXLlPvWzgyVJIVEjxut8HYO2al27WNX3Qz4eVwOoVz0VmvNe
   FJ/e0t1XkQjxqI9bPJSJucctre5mnBfuyGC04kCHvik6U4ioAxkREctSk
   I=;
X-CSE-ConnectionGUID: JVT9q9xjQxWAFt5rBH0yoQ==
X-CSE-MsgGUID: F1Vj1t7jS42lZI4yv3Td5A==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,84,1794870000"; 
   d="scan'208";a="309303772"
Received: from nr-lil-536.grid5000.fr (HELO gros-12.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:47:10 +0100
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
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] sched/deadline: Do not register offline runqueues in cpupri/cpudl
Date: Mon,  7 Dec 2026 15:46:42 +0100
Message-Id: <20261207144641.295484-1-keisuke.nishimura@inria.fr>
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
rq->online.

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
CPU 2. A similar update runs on cpudl, but I have not observed a problem
caused by it.

To keep cpupri and cpudl consistent, update them only if rq->online, as
inc_rt_prio_smp() and dec_rt_prio_smp() do on the RT side.

This issue was found through random testing on QEMU. I used coding
agents to help write this patch.

Fixes: b13772f81356 ("sched/cpupri: Add CPUPRI_HIGHER")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/deadline.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 61b6a6d78171..3a858b0ec85c 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2220,11 +2220,14 @@ static void inc_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
 
 	if (dl_rq->earliest_dl.curr == 0 ||
 	    dl_time_before(deadline, dl_rq->earliest_dl.curr)) {
-		if (dl_rq->earliest_dl.curr == 0)
-			cpupri_set(&rcu_dereference_root_domain(rq->rd)->cpupri, rq->cpu,
-				   CPUPRI_HIGHER);
+		if (rq->online) {
+			struct root_domain *rd = rcu_dereference_root_domain(rq->rd);
+
+			if (dl_rq->earliest_dl.curr == 0)
+				cpupri_set(&rd->cpupri, rq->cpu, CPUPRI_HIGHER);
+			cpudl_set(&rd->cpudl, rq->cpu, deadline);
+		}
 		dl_rq->earliest_dl.curr = deadline;
-		cpudl_set(&rcu_dereference_root_domain(rq->rd)->cpudl, rq->cpu, deadline);
 	}
 }
 
@@ -2240,14 +2243,17 @@ static void dec_dl_deadline(struct dl_rq *dl_rq, u64 deadline)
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

