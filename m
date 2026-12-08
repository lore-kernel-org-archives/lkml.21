Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738851;
	b=TWQOy/NXe4/yZN5VZd5b8my6zUKKd8hDHtqvuT/iqZ8py0JNlO0wMJWpKPMXHpZsBNFA
	 MPjXS6ocxS/LwVA7nIJ0EuXXCo9QIf93ZDeVsZA55wMlyNjzzqSGb2vtzFgEry6Bpay1w
	 1EPebi/xorCwW5lfzeqho7Md8g00GVPxZrSKsPwCMPenQUA9k/8PTAdpmbXXBl0nf/oib
	 5a7IGZxSxJuosYCGrVRdUBPvOQVSxSgfD7vnLJbTfkv0w/syRfrkxfoxAtljVWpuBhd/M
	 p8vrCXgmA9FCzbf7JpLQTRQOm6QlHs1N1Fu3uDxILVHtihhDxw5sh5qmaYpvHivraAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738851;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ptng00i8VKBhrW/AsJZ5Yde3qnDljxoRwSgighU9ATA=;
	b=FvMxUAE83WOiUv2R1CYCqV3oYfhGpx/fZhpeozawi+C1MpEqgvIKeAjfAxxcYHK5p1Nt
	 Lf31CceztWp1pxVlT/PuvfVsCsdVDh0UzxkEtw81LGj3kIfeOVWpFrSdbC/3/73kMO2Ag
	 SQitPJa84W3CaYz3GqAijh/bW/OYSGmlIDnVO27hOBNMJwkAmz2H9jZr3MrAJDmWdPxRI
	 uU//Xg80kCSTBROZzhHy+5S8uHL2UCAOkAV7lSitDtR2v6nH1Mugb7WsFW7WYH6ukzRBk
	 c3874+B1wa61ZPYURJQ2p1/LXrUBFCghJ2v9zZnJU6EgHHjZcwiOoE2r/32mjEHYUXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="HHW/o7pH";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D1R4I2Pm;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393CC606A6B3;
	Tue,  8 Dec 2026 14:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393CC606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HHW/o7pH;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=D1R4I2Pm
Date: Tue, 08 Dec 2026 14:07:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738842;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ptng00i8VKBhrW/AsJZ5Yde3qnDljxoRwSgighU9ATA=;
	b=HHW/o7pHm4pyNspKiKValvsoLCEPcohlbXuCYnreyvZzGwxAijbJboyXf+rh8fa+/kAe8c
	5hY8GQBvTs2ZdS+WQ568mwmZXAMbT1A6U+LNgBBa/S7tuJSnRsnOiKCDMjwy1lv2ZQL8xM
	oi2xRz9E6+WBl3eYtyiziV0Vi36xyFub0S4d+CGrrY/ohRkGfiDj7sVlPy4qA3dDGX1vMi
	4EfHZ7FD5lcLQYLqnLl02YIJXEENMCZyLrBL/DrqzYg77hGuK1eU1V2GIXDk/MkGNme3w8
	jDvq2l5UWxU12nBfpoCQWWeESQX97uz7bnX2JfLqvKtieTiMQubqXnsCVy2SPg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738842;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ptng00i8VKBhrW/AsJZ5Yde3qnDljxoRwSgighU9ATA=;
	b=D1R4I2PmnIvG1BWsZpPVpS3SvBQSvhWarfqquXpw5qBDcfU42/Bl2sox2jpOJMGbyGmfvf
	X3imv6GCD0Oy2dAA==
From: "tip-bot2 for Andrea Righi" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/numa: Ignore stale task placement state
Cc: K Prateek Nayak <kprateek.nayak@amd.com>, Andrea Righi <arighi@nvidia.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261124070011.2498455-2-arighi@nvidia.com>
References: <20261124070011.2498455-2-arighi@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673884041.2286038.15157831053067454319.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     e1aca2da0b1c5864d1a0cab194e8b6db2d0f83ed
Gitweb:        https://git.kernel.org/tip/e1aca2da0b1c5864d1a0cab194e8b6db2d0=
f83ed
Author:        Andrea Righi <arighi@nvidia.com>
AuthorDate:    Tue, 24 Nov 2026 07:59:07 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:00:05 +01:00

sched/numa: Ignore stale task placement state

NUMA balancing maintains the task placement state, such as
p->numa_preferred_nid, p->numa_faults and the cache-aware footprint
derived from them, from the hinting faults recorded by
task_numa_fault(). None of this state is reset when NUMA balancing is
disabled at runtime: task_numa_fault() bails out early and the state
simply stops being updated, so it can become arbitrarily stale. Some of
its users don't check whether NUMA balancing is enabled at all:

 - find_idlest_group() steers the slow wakeup path toward the preferred
   node when there is spare capacity at the NUMA level;

 - the fbq classification in the load balancer, based on
   rq->nr_numa_running and rq->nr_preferred_running, skips runqueues
   whose tasks look ideally placed according to their preferred node.

Gate both on the sched_numa_balancing static key, like the other users
of the placement state. For the fbq classification return the same
values as the !CONFIG_NUMA_BALANCING stubs, so a disabled NUMA balancing
behaves as if it was not built in. The static key can change between
the group and the runqueue classification of the same balancing pass,
but any combination only makes the "rt > fbq_type" skip less likely, so
no runqueue can be skipped incorrectly.

Keep updating nr_numa_running and nr_preferred_running at enqueue and
dequeue regardless: gating the accounting would leave the counters
unbalanced for tasks enqueued and dequeued on opposite sides of a
change.

Switching kernel.numa_balancing from 1 or 3 to 2 (memory tiering only)
has a similar issue. In that mode only the folios promoted from the
slower tiers feed the placement state, but top-tier PTEs armed before
the switch can still fault, and task_numa_fault() records them as if
NUMA_BALANCING_NORMAL was still set, possibly migrating the task.
Without NUMA_BALANCING_NORMAL, only record the faults that migrated the
folio: this drops the leftover faults and keeps the promotions.

Suggested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261124070011.2498455-2-arighi@nvidia.com
---
 kernel/sched/fair.c | 33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2318094..547ade1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4163,6 +4163,15 @@ void task_numa_fault(int last_cpupid, int mem_node, in=
t pages, int flags)
 	     !cpupid_valid(last_cpupid)))
 		return;
=20
+	/*
+	 * Without NUMA_BALANCING_NORMAL top-tier folios are not armed for
+	 * hinting faults, the only top-tier faults are the folios just
+	 * promoted from the slower tiers. Any other one was armed before
+	 * NUMA_BALANCING_NORMAL was cleared, don't let it drive placement.
+	 */
+	if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_NORMAL) && !migrated)
+		return;
+
 	/* Allocate buffer to track faults on a per-node basis */
 	if (unlikely(!p->numa_faults)) {
 		int size =3D sizeof(*p->numa_faults) *
@@ -12541,6 +12550,13 @@ has_spare:
 #ifdef CONFIG_NUMA_BALANCING
 static inline enum fbq_type fbq_classify_group(struct sg_lb_stats *sgs)
 {
+	/*
+	 * The preferred nodes behind nr_numa_running and nr_preferred_running
+	 * are not updated while NUMA balancing is disabled, don't classify on
+	 * stale values.
+	 */
+	if (!static_branch_likely(&sched_numa_balancing))
+		return all;
 	if (sgs->sum_h_nr_running > sgs->nr_numa_running)
 		return regular;
 	if (sgs->sum_h_nr_running > sgs->nr_preferred_running)
@@ -12550,6 +12566,8 @@ static inline enum fbq_type fbq_classify_group(struct=
 sg_lb_stats *sgs)
=20
 static inline enum fbq_type fbq_classify_rq(struct rq *rq)
 {
+	if (!static_branch_likely(&sched_numa_balancing))
+		return regular;
 	if (rq->nr_running > rq->nr_numa_running)
 		return regular;
 	if (rq->nr_running > rq->nr_preferred_running)
@@ -12851,17 +12869,20 @@ sched_balance_find_dst_group(struct sched_domain *s=
d, struct task_struct *p, int
 		if (sd->flags & SD_NUMA) {
 			int imb_numa_nr =3D sd->imb_numa_nr;
 #ifdef CONFIG_NUMA_BALANCING
-			int idlest_cpu;
 			/*
 			 * If there is spare capacity at NUMA, try to select
 			 * the preferred node
 			 */
-			if (cpu_to_node(this_cpu) =3D=3D p->numa_preferred_nid)
-				return NULL;
+			if (static_branch_likely(&sched_numa_balancing)) {
+				int idlest_cpu;
+
+				if (cpu_to_node(this_cpu) =3D=3D p->numa_preferred_nid)
+					return NULL;
=20
-			idlest_cpu =3D cpumask_first(sched_group_span(idlest));
-			if (cpu_to_node(idlest_cpu) =3D=3D p->numa_preferred_nid)
-				return idlest;
+				idlest_cpu =3D cpumask_first(sched_group_span(idlest));
+				if (cpu_to_node(idlest_cpu) =3D=3D p->numa_preferred_nid)
+					return idlest;
+			}
 #endif /* CONFIG_NUMA_BALANCING */
 			/*
 			 * Otherwise, keep the task close to the wakeup source
