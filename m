Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576988;
	b=1cUTVLrGhPciNoFNOmSNIVa/r55FdCEb0egyjTNmaolhOXvbwGalLYZFyedogQF17vbS
	 IU2ETLuQ6BSOQwEIIf47hBBu37bTKW5mwJpoyjv5TLrr4NaEPtqtwWEY5LOI42lJB0gfr
	 KjKP3QJZSZ/64jOxJ/lQXParhLKg1Ti5wj+BrqEanawt1VC4I7ERhmiqN2peO+aObBfOy
	 phN1dRlxpAIoFolwWhj26I5whc1VnnJ2L5XAL1uPQPoEQrK5SnZ9oSz37B+TC6fphW6ER
	 jG7JPPuSkr9epMhbirGWlbBtMPc+lL+E7PKSFvD7apoA7cvVO9iBnbnBUgXiqAsyWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0MIqExuu+9PgNTO1ZClZlnzV1KCQYNDDTrZywJKBXcg=;
	b=1hHskd+LdFVHSgNr8aDgHtlM3gKZqXypM0ddvnayxICKHYyceUL2j/29OOm0lvcdZen6
	 ww20xxi7eE1we1Bcewu3+CZz8KrCq8udJ3r1138GjLyWZ2jGw5Dy+Q9XShascfGptBYHU
	 J3rBAeAq61M2uDd48ggrIeCmekq+KazZKO9FLFmNSH3xHl9d+IyTKuAlF1rP0aQGzk23H
	 t1emGuuh1w+qFSOGeGJUmjK565j9q05CaeY1g1qxXKsvJtg2X9qx53QlsGIbSJu+dW62/
	 ET1itAPv2IsdtjJoz9vX6RP06hSCfaM9SnOfJ4rq+9VO6Q+Qg9utE6r9F/c4aPcN5AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KOp6UFsB;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B369606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B369606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KOp6UFsB
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2217036a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576988; x=1798181788; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0MIqExuu+9PgNTO1ZClZlnzV1KCQYNDDTrZywJKBXcg=;
        b=KOp6UFsBoFd/TOTk/kB2YFAyPbKlgGD4bzVN22rS/ZUAdWmeOmjeGTpfmQmHQNVtqI
         lIvhdxcUIBDcf/sOocC+pj9gnJvg6b+uNTfwg3GCRtISYyAp/aaCFbN70N2I+AuFOrCV
         T68isz5zvfaZC/ne84J01UemhbNewC/X2ebkmheuO31+Ztjgcwi2QtgcoBYIDatIzQy4
         zPelAZ/bKMMm8hhQlztZeZzonYkAFqOb31wNxLVrIszFJk0Ug6RbOZVOLoPFAHd1dXbA
         0TJAEcArhJH5Kw59asJZ3vTUTnr2tAoduekM8aVXkNGkgPR1EgFeva8UuM/5KemKGT+t
         uJow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576988; x=1798181788;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MIqExuu+9PgNTO1ZClZlnzV1KCQYNDDTrZywJKBXcg=;
        b=xD/XUWYxVgk/zAHd24B8UaMbqyU8qkQ2OUDa05OG6t3boVrxWwuRgvfcyQcvfewyRh
         5Co3vmHtg8iN8gdF/GAxmKW8GGdiBidnEppe32Xz8XN6le95p4q3bDrfniy+V5GW148z
         EgjW3hFNmUpRMLqH8GKi+4Y/gaFxTSQE3ZKCNtJ0/BHDR4Mk16JxUB8Gk+FSUmzimlbz
         sHTxjNnqQo7NqhoMMT/OYorj83vJDZLKd6jGlowNQDCqkFBS/vcAVDCzuUjcfgP1c3FX
         kWbVrj1gm532vx3yY0iuKB7sUyrFlbeWkiGgfV4HPAIh7OF/rGELUpqPUdLhLiEVXCIk
         WuYw==
X-Gm-Message-State: AB4q+uFYdqZ8jzcicdxFORfBgT345yJAMZ1QaP59Cc96Dp0SNyPYrjq0
	E7GiwghWMhoYTyd+4BRLOt8UbpbqrqAoBJ7KuNkGjQfAqJ64b7bk7hNQCbZwoYu9a6ZpWF9q49+
	u+Arwmu52pr987ETVs8PDPRJ1PEvwbCan9TeJjufKoNzG8ZdILNJXpDHcBqCxOrv3xduIAC5Gh5
	lr/TGimDr0tMIsJehtD+BRftfFA7YVRvmQfNRUR+HqgEX66O+L
X-Received: from pjbbl15.prod.google.com ([2002:a17:90b:98f:b0:3b4:3183:3616])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4b02:b0:3b9:5a39:fd2b
 with SMTP id 98e67ed59e1d1-3b98f5d0b59mr1142110a91.9.1797576987474; Thu, 17
 Dec 2026 22:56:27 -0800 (PST)
Date: Fri, 18 Dec 2026 06:56:03 +0000
In-Reply-To: <20261218065616.865477-1-jstultz@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218065616.865477-1-jstultz@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218065616.865477-5-jstultz@google.com>
Subject: [RFC][PATCH 4/4] sched/deadline: Don't offline-migrate running or
 donating DL tasks
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Andrea Righi <arighi@nvidia.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

Its possible that dl_task_offline_migration() gets called on a task
that is either the active rq->donor or even a task that's on_cpu.

The latter is unintuitive, but possible because it seems
dl_task_timer() assumes if the dl_se->dl_throttled then the task
isn't on the rq and can't be running. But with proxy-execution
this isn't the case, as we may be running a dl_throttled task on
behalf of a lock waiting donor task.

Since dl_task_timer() misses this, if the cpu is going down, it
may erroniously try to migrate the actively running task.

Similarly, if the task is the active rq->donor, we don't want
to try to migrate it away either. In both cases this can cause
the system to try to be running the same task on two cpus at
once which will quickly cause crashes.

So similar to the migration_disabled case, lets also check
that if the task is on_cpu or the current rq->donor and
refuse to migrate those tasks. The tasks can then finish
up and later be pushed away normally.

Additionally, use the dl_task_can_offline_migrate() helper in
the rq relock validation check, and since that's getting long
winded, move it to its own helper dl_task_offline_stale()

Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Ben Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: kernel-team@android.com
---
 kernel/sched/deadline.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 34dc043a22935..8cce1616cc219 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -740,6 +740,9 @@ static struct rq *find_lock_later_rq(struct task_struct *task, struct rq *rq);
 static inline bool dl_task_can_offline_migrate(struct rq *rq,
 					       struct task_struct *p)
 {
+	/* Don't migrate tasks currently running or donating */
+	if (task_on_cpu(rq, p) || task_current_donor(rq, p))
+		return false;
 	/*
 	 * Here we also check cpumask_test_cpu() because
 	 * the task might be proxy-migrated outside of its
@@ -749,6 +752,13 @@ static inline bool dl_task_can_offline_migrate(struct rq *rq,
 	       !cpumask_test_cpu(cpu_of(rq), p->cpus_ptr);
 }
 
+static inline bool dl_task_offline_stale(struct rq *rq, struct task_struct *p)
+{
+	return task_rq(p) != rq || !task_on_rq_queued(p) ||
+	       !dl_task(p) || !p->dl.dl_throttled ||
+	       !dl_task_can_offline_migrate(rq, p);
+}
+
 static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p)
 {
 	struct rq *later_rq = NULL;
@@ -785,8 +795,7 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	 * Both find_lock_later_rq() and double_lock_balance() may have dropped
 	 * rq lock so double check the task state is valid before continuing.
 	 */
-	if (unlikely(task_rq(p) != rq || !task_on_rq_queued(p) ||
-		     !dl_task(p) || !p->dl.dl_throttled)) {
+	if (unlikely(dl_task_offline_stale(rq, p))) {
 		double_unlock_balance(rq, later_rq);
 		return NULL;
 	}
-- 
2.98.0.rc1.299.g237ac43ce3-goog

