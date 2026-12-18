Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=hUlwkE/Qybxwfe/bK2pFV0DfwGt0ltX0KmkKBkYLzBZK3nuPFVBAtxBgslx14ns35djg
	 JSmw4M9T8NUOqGG+M1NytAmogs6+8cK5pVOX/TeJ+u6fnL8O3MD5YvPpP9/b/HHZEaiB5
	 wfBilnxH1qS3KLSP0aa94lnGcgBeZ5LhFz+t/B48WWLmC7Y1+Yhkf5R+khw/hyLGsjJP/
	 JWQD1/qqyBOa8pKZ7yaW9Q3NDFrDSOA+spvTpZAct1r3GIkaAuyWEAQtMslQ8McubePt5
	 YHiGxEo3Q3FDQXCbTWWSuwRKRsZt7T4KJTcq04Ba0VO0/9wn7t3wGwIEg8c3+bVkVig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BGY5P2riu5YRjls74gYg5BsEDy06eox3RKGNAjJh5Fk=;
	b=qlBbEHc8dC7Q1+kyXLXQrDqqT4QTTssC4V90/B7utfXf50Sr6CqhlyxegySNa2BNdXBj
	 R/SjR69bfTvssx1oNCWpYLHlcxP7Mfk+HeoL+onNZi4v1hKyTJA05B009gInEjG6+/Xuj
	 hqbqz7RaZ7Tcs8meYJpK2WtlHCLbvv0IcN5htOGfiT4wBQpkCZ2phuEUwlghBhP6uo9cn
	 gIaZD1yS9T/4CWZTYT9TodVe1nRAz7OD7Q+a/w01tsdYKQ5bHTdv21rYdgqyLaZJ4vtan
	 B7ggf/vx7KF6ErOG928NHlNQ8xSZdEpEKEogs/0VqEdvAnqMeDZTv2dazRFLG/qw1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AsgtxmAe;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AC660A2611
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AC660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=AsgtxmAe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=BGY5P2riu5YRjls74gYg5BsEDy06eox3RKGNAjJh5Fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=AsgtxmAehWbPJzxazoUtpcHvvN5rwbUchSG9kxpuGohaY9kNid4k01c1e+U85ECPF
	 AQB46vZzrWSjf6/u4DEfQHgDLJc5Y5oarDHtVICnPVF9Gutcu+ffrQNvYp4PrjGtmm
	 oM65Kwwjat8Wr7QlUi+j71VyHxXfq6W5qqjEaP2Ouf0Oxd4B38MYcOna9NpZLuBlPP
	 Vq+RHjZ7+ebxHKAd6Y3wz8TOUitENoLgO95tokiZdtUBcn9+hM8N5nhhBvfEDjMtvB
	 rmwEwvlZlFIegYGnknUMztsMHfCRac4NUKNLgsEcWqaS9wQaAQK6tbv8qPlsdwUPi2
	 enamSGiTFAuHg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ815fmWzhKt;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 34/51] sched/deadline: Count only active CPUs when spreading extra_bw
Date: Fri, 18 Dec 2026 12:16:26 -0500
Message-ID: <b853b99b27e35841a40d37c9e64f40f0d3a7d02f.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

__dl_add() and __dl_sub() change the total_bw of a root domain. They
also spread the change over the extra_bw of its active CPUs, which
GRUB uses for SCHED_FLAG_RECLAIM tasks. So their cpus argument must
count the active CPUs. Most callers pass dl_bw_cpus(), which does.

Two callers pass cpumask_weight(rd->span) instead. That also counts
the CPUs of the span which are not active. Each active CPU then gets
a smaller share of the change than it should. The error grows with
the number of these CPUs. A later change made with dl_bw_cpus() does
not undo it exactly.

A span holds CPUs which are not active in two cases. A CPU which is
not online is in the span of def_root_domain, from boot and after the
rebuild which follows an offline. A CPU that goes offline is no longer
active, but it stays in the span of its root domain until that
rebuild. The two callers meet such spans:
- dl_task_offline_migration() moves a throttled task away from a CPU
  that went offline. The error lasts until the next rebuild resets
  extra_bw.
- dl_add_task_root_domain() counts each task at a rebuild. Each
  rebuild makes the error again, as long as one possible CPU is not
  online and def_root_domain has an active CPU. With isolcpus=domain
  or an isolated cpuset partition, the isolated CPUs and their
  deadline tasks are in def_root_domain. Without isolated CPUs,
  def_root_domain has no active CPU, and nothing is spread.

SCHED_FLAG_RECLAIM tasks would then reclaim more than their share
after an add, and less after a removal. A rebuild only adds. This was
found by reading.

Fix this by passing dl_bw_cpus() of the CPU whose root domain changes.

Fixes: 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all levels after offline migration")
Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 9c72905dd0dd..35292083895e 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1181,7 +1181,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 			dl_b = &rcu_dereference_root_domain(src_rq->rd)->dl_bw;
 			raw_spin_lock(&dl_b->lock);
 			__dl_sub(dl_b, p->dl.dl_bw,
-				 cpumask_weight(rcu_dereference_root_domain(src_rq->rd)->span));
+				 dl_bw_cpus(cpu_of(src_rq)));
 			raw_spin_unlock(&dl_b->lock);
 		}
 		/*
@@ -1193,7 +1193,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 		dl_b = &rcu_dereference_root_domain(later_rq->rd)->dl_bw;
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, p->dl.dl_bw,
-			 cpumask_weight(rcu_dereference_root_domain(later_rq->rd)->span));
+			 dl_bw_cpus(cpu_of(later_rq)));
 		raw_spin_unlock(&dl_b->lock);
 		dl_record_bw_cpu(&p->dl, later_rq->cpu);
 		WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
@@ -4599,7 +4599,7 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
 
 	raw_spin_lock(&dl_b->lock);
-	__dl_add(dl_b, p->dl.dl_bw, cpumask_weight(rcu_dereference_root_domain(rq->rd)->span));
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
 	raw_spin_unlock(&dl_b->lock);
 	dl_record_bw_cpu(&p->dl, cpu);
 	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
-- 
2.47.3

