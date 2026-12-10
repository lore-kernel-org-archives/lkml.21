Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901790;
	b=smyiwpPbxoy4jEWrB5FmgK+iSa8U9cXhPUT345OMUqjYv8S5aCId7uTV4+uVA5/qwt+C
	 EOsf4ENt4p4moeNUVK/21zHNi43Eh6wP78IYAilCk+FygbJIUWOzUI7jrHsyL7GA4jpY8
	 80p4zZN0Ve1cTSyJ6UW5Q9FkKSW3Oxhf1JDZGs8xOOzb7bPvMlVr1mwkiroJGlfoTplbM
	 B18rfvXmcP3TqN7QJ27ZnFU4v02pn2Z9Fq0sM+/c+B+DSom6YNGGqdsQmgDRLRAe2e4h0
	 8a6IVLFh79xXv6wOqlsWMfI5V3bfvDJywgssZCuzns+56cY4lA+6Y3aSh3+cIiQEGzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901790;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OVEYkJDkIYNrwJs/y0UAI4Sd93SZcFXFYlNdTiBrk70=;
	b=Qq4c3k1TvVMz8HX+903fuLHZk3xdIVgii/PjvbH6Q6onbmgHRLpW5a/7faZ0Hq9qxcx3
	 D9YB4hv2OaLeywzccxjIvsKQGqFzmlK8fgFdIPOfRZA/lxxkryZSUnPF+P0i5MzfMA5JV
	 SzhBQsgi3NruPQMBSpF0hCJs/la0L6N6/0o0Os5kCR/se5rhNKKfUvYW3fOqMXmV2lem8
	 0OQtBeGbOXpeOh+z4OiQZ/rYtpyBTxH8aOuRyohTtgdpaM3El/L1AafvwVvOYygixMlyt
	 Kfh7gyzx6EV0DrzLpqWjW1XAnfz5OC9j2CJH4PRWB4ItuvmCCwQogEEM0fhqTBL1N+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ezao+7bk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B5FB606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5FB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ezao+7bk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3B15E16F8;
	Thu, 10 Dec 2026 03:23:06 -0800 (PST)
Received: from e127648.cambridge.arm.com (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id E7A1B3F7B4;
	Thu, 10 Dec 2026 03:23:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796901789; bh=GHEDiBKzxto5DAA5MePhey6BqLQ1dyKkTBqGJMyAWyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ezao+7bkDxhR+45z8XsbhZAwUU5DAD16XjfHDFPIIvTEoORP4AH1/TAW/Oe8QzUAd
	 oZQ/PCg5Gj2bAsfygbHUCdeROGRPTFHzi6MO6C0fQaz8rVsYStqRRacKcPzuU1ueET
	 4Dugobofsw6JsLsD1GKC0/ykEY/44CngCCb/9tP0=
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
Subject: [PATCH v2 1/2] sched/fair: Update blocked PELT on CPUs without balance domains
Date: Thu, 10 Dec 2026 11:22:50 +0000
Message-Id: <20261210112251.143643-2-christian.loehle@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210112251.143643-1-christian.loehle@arm.com>
References: <20261210112251.143643-1-christian.loehle@arm.com>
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

Fixes: cac5cefbade9 ("sched/smp: Make SMP unconditional")
Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
---
 kernel/sched/fair.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..1cafcdd8abe6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15037,17 +15037,21 @@ static __latent_entropy void sched_balance_softirq(void)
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

