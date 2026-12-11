Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987059;
	b=t4Osn/iwMsTEZeqk/NECIvGiircTt0pYbeDzeKAX27vXGGrmaJiS1xRFaMR4YUAITi10
	 2Z5y5P73R+FChLUooNKaq1ZHUyjkxNn0qO0S4ZjMM3aNdZADSDtlfAFxt4IOWcjRWtVVJ
	 Q9yefnJrFPgBPOlF4ZBN+aIPUy6MOrWgVk4/7AI0dq8aMlaLBZJE4cax0pBxuROgscE02
	 BYiOc2FSk4nzoyFSKEc66TE2TP5HNK829JYBi0fJMytcaNV/qFq8gvivj/2eNQ6I9xcZm
	 mgVYquVr4oT3P45r1OcDbhvx3ZQPQp0fJfwSfm9CVP69IObJQifS4np4CAwVuOMhEsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987059;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W1qEI5qPXBsIh4yLUrbdMnSbfnYnCjJ6XyWdhOddnp8=;
	b=SHJPhwuX9qd+uX+XzYCQx0lXjjzLQBKFPD6mpSDUGwypNuZUcQRvTqodBZqWLc4/lqHr
	 3dpVcOgCgIgi4geqQ8lgcf9tiezoKZioIEuld34WKtl6vt34nYBLUTjIsBf4pcSUGudtF
	 h2h1ivYr8vY62LYBEK559EzquYwItSkOCgOudzg9S4NVLo1P7ov/TJdL8bkwjJAToO2dl
	 8e1+mGgLpm7OT07EaRBlAOinYfvN1ertApSJfZujncEcxXe9uQipPdvDBLl9er4VHCoEM
	 d2X0SUMhobAyOctGNxodGD2oa4kcDlXO9aPV2HVEUhQtk8O4L7wm6ftQT58KeMfu8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DW15rGul;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0E10606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E10606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DW15rGul
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44C3C1476;
	Fri, 11 Dec 2026 03:04:15 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 2EB293F7B4;
	Fri, 11 Dec 2026 03:04:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796987057; bh=j3bHqzmjumcHDKA6pFPTwnsj7geNk28HSK3CiLs0Ga0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DW15rGultko+qh9swPTPsgPRtPwTAX4cIJ9146JbtUFe5bsBbRPDTyX+oj/obSlxM
	 J7V4oDJqwsc9+lcY9eUQJPVfA+ngYlvNzU3aTyxMCqr4Nm0i9LhPqZIFi73fjyHgLJ
	 j5gBpKJPu0IOELpZ+UCyKURHgnpAsU3yAoEi7HLY=
From: Christian Loehle <christian.loehle@arm.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	mehmet.fide@gmail.com,
	linux-kernel@vger.kernel.org,
	Christian Loehle <christian.loehle@arm.com>
Subject: [PATCH v3 1/2] sched/fair: Update blocked PELT on CPUs without balance domains
Date: Fri, 11 Dec 2026 11:04:02 +0000
Message-Id: <20261211110402.701512-1-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211100907.680042-1-christian.loehle@arm.com>
References: <20261211100907.680042-1-christian.loehle@arm.com>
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

When a runqueue has no sched_domain, sched_balance_trigger() returns
before raising SCHED_SOFTIRQ. On UP this prevents periodic decay of
blocked PELT averages, so schedutil can retain stale utilization after
a task stops running. The same problem affects CPUs without a domain
on SMP.

Raise SCHED_SOFTIRQ on active CPUs with a NULL domain so its handler
updates blocked averages with the usual runqueue locking. Since
sched_balance_domains() cannot advance rq->next_balance without a
domain, set the next deadline to one PELT period in the trigger. This
avoids raising the softirq on every tick and also covers HZ_PERIODIC
kernels, where rq->has_blocked_load is not maintained.

Exclude CPUs outside the domain or kernel-noise housekeeping masks to
avoid periodic softirqs on isolated CPUs. On a housekeeping NULL-domain
CPU with a running tick, the softirq still fires every PELT period even
without blocked load (including idle UP with nohz=off); suppressing the
tick also stops the periodic trigger.

Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional") # UP
Fixes: 9ee474f55664 ("sched: Maintain the load contribution of blocked entities") # SMP
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
---
 kernel/sched/fair.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..3b942b0533f8 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15037,17 +15037,25 @@ static __latent_entropy void sched_balance_softirq(void)
 }
 
 /*
- * Trigger the SCHED_SOFTIRQ if it is time to do periodic load balancing.
+ * Trigger the SCHED_SOFTIRQ for periodic balancing or blocked load updates.
  */
 void sched_balance_trigger(struct rq *rq)
 {
-	/*
-	 * Don't need to rebalance while attached to NULL domain or
-	 * runqueue CPU is not active
-	 */
-	if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
+	if (unlikely(!cpu_active(cpu_of(rq))))
 		return;
 
+	if (unlikely(on_null_domain(rq))) {
+		if (!housekeeping_cpu(cpu_of(rq), HK_TYPE_DOMAIN) ||
+		    !housekeeping_cpu(cpu_of(rq), HK_TYPE_KERNEL_NOISE))
+			return;
+
+		if (time_after_eq(jiffies, rq->next_balance)) {
+			rq->next_balance = jiffies + msecs_to_jiffies(LOAD_AVG_PERIOD);
+			raise_softirq(SCHED_SOFTIRQ);
+		}
+		return;
+	}
+
 	if (time_after_eq(jiffies, rq->next_balance))
 		raise_softirq(SCHED_SOFTIRQ);
 
-- 
2.34.1

