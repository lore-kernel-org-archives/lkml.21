Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=ssJdVDj40R6ssl6HhfrbFnNlwhS0qrJQBj/GQDMQaUjrFAQlf3wzCkT6bhpBd8MQI7sU
	 55Iqv2sdp/IkCo5yhk28EVyjzunAg/VfcRDEbkeGBbGXTVx0FjMk0p8thrkY6+6K4jQW7
	 BwYE2/OkinxRWO4vItANYXYMcogLFzYSgB1MQAhyY7096vudnG44VCij1jmbvk+P3TXql
	 OihaJE3mC84GIzNP779+xGUs/2FjOd8ylCQ9cw49pPdLMuCmzgUEpSu4sMXRWxLzE6sC6
	 JbKrCl0wdzZyi80+cUMHW5RqnIF6Su/6eycoWD4WTwIXv+tsLVwA3rUgoIExWSc/QPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dCQ1TNcofybma1yT7r7wh+0jTU9NhcIHMqZGrb8MALg=;
	b=5qUDI4AQZgyzzU9y7V7ihj3T23ZRwd6Sd43RcXXZfvntbcEZoikF+39SdIoS3eJ4JgvJ
	 7hxR9ZBoCTMaIG3ScgjQ3G2Ej7t2av0XQY7ixFCPPXEfGmY56EJw98XP4RzMpE4xsslcy
	 Ljzw+n60xyoowsEPNeAxu/hejumLVYuub1aNV/JRCLgRXfBD6wxQ/a7JVU0VLM1x5mIJd
	 jiS1Kf3eNEn7FLZUWxv3kkNI8EAOM5hnyOp7d8aZmGD6U2MDMYnxJL5mr55UxQhXfscJF
	 KD61t8ls/1j08ZTxUUg0UjGT9Usz0tj7LVhpv+7xpaedmhNy8Bp39qQbsRb96Swg6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="em9/kkXg";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A93060A2618
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A93060A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=em9/kkXg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=dCQ1TNcofybma1yT7r7wh+0jTU9NhcIHMqZGrb8MALg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=em9/kkXg31ZCIrUNKLhjhCVHye2hegxazHqlw7B3jMvLzy3FtyitcjzVy3kJGq80z
	 IvyWvOQKwCLx9t9B1WcGz5UOS6kMmqRDBacYC82F+NzgnU5UPV0dPNOqUx7sIr5c+Q
	 ifXhwdNNopiHcmlEwa/5basZJE4hoWASgRn+xUJw81XX/kV3Ye+nlv4ie+DCo+Kjgc
	 BDuEwhpfT8ZmBKk3KdM53/ySMN04PG7dKcGdCuycmJKPkCeqHW/3gdimZ0mIuUJ128
	 61tV5U2nUt7aejLO7TI/ZVxgrIbpi/rRQN7P0Qf6y8xvpBpbTj1eGEjQ/TXlPpH7/a
	 EeiF9BfayHXUQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8202JRzhgf;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 36/51] sched/deadline: Record the start of the period
Date: Fri, 18 Dec 2026 12:16:28 -0500
Message-ID: <21deef0619af1fcc46ce184746631d8c72772093.1797611987.git.mathieu.desnoyers@efficios.com>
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

The later patch "sched/deadline: Keep the debt of a task across a
change of parameters" applies new parameters to the period in
progress at sched_setattr(). It needs the start of that period to
find the debt of the task. The debt is the runtime the task used
beyond what its old bandwidth gave it since that start.

Nothing records that start. It could be derived from the deadline,
as dl_next_period() derives the next period: deadline - dl_deadline
+ dl_period. The result is wrong in two cases:
- sched_setattr() changed dl_deadline after the deadline was set.
- A PI deboost left a deadline that came from the donor.

The later patch also makes dl_next_period() count from the start.

Add the field period_start. Set it wherever a period starts. Clear it
with the deadline. dl_release_params() keeps the deadline of a
constrained task, so that the task waits for its next period if it
comes back to the class. Keep period_start there too: dl_next_period()
needs it for that wait, once the later patch changes it. Nothing reads
period_start yet: no functional change.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h   |  1 +
 kernel/sched/deadline.c | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 5d01df6c93b0..8d42b125a5ba 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -661,6 +661,7 @@ struct sched_dl_entity {
 	 */
 	s64				runtime;	/* Remaining runtime for this instance	*/
 	u64				deadline;	/* Absolute deadline for this instance	*/
+	u64				period_start;	/* Absolute start of this instance	*/
 	unsigned int			flags;		/* Specifying the scheduler behaviour	*/
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index f3a73af0c002..4a917970a168 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1216,7 +1216,8 @@ static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 					    struct rq *rq)
 {
 	/* for non-boosted task, pi_of(dl_se) == dl_se */
-	dl_se->deadline = rq_clock(rq) + pi_of(dl_se)->dl_deadline;
+	dl_se->period_start = rq_clock(rq);
+	dl_se->deadline = dl_se->period_start + pi_of(dl_se)->dl_deadline;
 	dl_se->runtime = pi_of(dl_se)->dl_runtime;
 
 	/*
@@ -1315,6 +1316,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 		WARN_ON_ONCE(!is_dl_boosted(dl_se));
 		if (!dl_se->dl_deadline) {
 			dl_se->deadline = rq_clock(rq);
+			dl_se->period_start = dl_se->deadline;
 			dl_se->runtime = 0;
 		}
 		if (dl_se->runtime < 0 || dl_se->dl_yielded)
@@ -1336,7 +1338,8 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 */
 	if (dl_se->dl_deadline == 0 ||
 	    (dl_se->dl_defer_armed && dl_entity_overflow(dl_se, rq_clock(rq)))) {
-		dl_se->deadline = rq_clock(rq) + deadline;
+		dl_se->period_start = rq_clock(rq);
+		dl_se->deadline = dl_se->period_start + deadline;
 		dl_se->runtime = runtime;
 	}
 
@@ -1351,6 +1354,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 */
 	while (dl_se->runtime <= 0) {
 		dl_se->deadline += period;
+		dl_se->period_start += period;
 		dl_se->runtime += runtime;
 	}
 
@@ -2509,6 +2513,7 @@ int dl_server_apply_params(struct sched_dl_entity *dl_se, u64 runtime, u64 perio
 
 	dl_se->runtime = 0;
 	dl_se->deadline = 0;
+	dl_se->period_start = 0;
 
 	dl_se->dl_bw = to_ratio(dl_se->dl_period, dl_se->dl_runtime);
 	dl_se->dl_density = to_ratio(dl_se->dl_deadline, dl_se->dl_runtime);
@@ -4834,6 +4839,7 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 */
 	if (boosted) {
 		p->dl.deadline = 0;
+		p->dl.period_start = 0;
 		p->dl.runtime = 0;
 	}
 
@@ -5369,6 +5375,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_density		= 0;
 
 	dl_se->deadline			= 0;
+	dl_se->period_start		= 0;
 	dl_se->runtime			= 0;
 
 	dl_se->dl_throttled		= 0;
@@ -5406,6 +5413,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
  */
 static void dl_release_params(struct sched_dl_entity *dl_se)
 {
+	u64 period_start = dl_se->period_start;
 	u64 deadline = dl_se->deadline;
 
 	/*
@@ -5416,6 +5424,8 @@ static void dl_release_params(struct sched_dl_entity *dl_se)
 		return;
 
 	__dl_clear_params(dl_se);
+	/* Keep the start of the period with its deadline. */
+	dl_se->period_start = period_start;
 	dl_se->deadline = deadline;
 }
 
-- 
2.47.3

