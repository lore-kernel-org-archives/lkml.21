Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614210;
	b=4XdTzb4SBjp9jNfJUvfkyfyFeG6Eog9KmLgh/re2k6CJdcVJKcUOeX0iDQGD8JBuH/4G
	 U1YpS9zZwpjHuJh5deoIgkUJbCeGylxLfiJr7Uca2wT90tqU/kc+Tc/qaQqnXUd0dfu0p
	 ITvxshYTwMRF3ksQ7xi/AESCgHa6YFCM8jjB8ZoLnv0n9EbhqKjPog8fTf1AFfWRm1/AG
	 b56hz3uxrq8Lj/f3rf2nRCR9CRGcaLdOz8u04vx8sjg2sG4oVN3XJ6AJih+ResJjE5X5t
	 u8aX7ogXVieCFAvDZ6aZg05gNDyYEA3Qq4Mp7Wn1W+BuwQCIl9NZKZUVQrGAOwJMJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614210;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6n7XyvMo9pguRJGwCZ/59jUxTR/N2EIWbboyWekevDo=;
	b=aep4ujgRmrhYnQPv23tkpU20523vMm6dniYSyqcH1RbgW/nS8ZJFuJ9oKmI+6INl2mu/
	 m3+kMcdxBq6dsshG21R6xDSbJP+w8gxFve8Q6x/c9vSkV/A0zuUedB8rwLF/ULWWjhZPF
	 bioaLAkLxhYv5/6im7lqnxdgbYmcO+K8BfvvBuJ8PoyJpNe8PzvrjveNJ4BgjvYyL6LdB
	 tu+IoZtbTiuyXxM2jOlOe2EKCVZuFkYNJ/8ykEXIskZvcwOJ17nxk+x6IBSaxaY6qqONb
	 kolt0zdgEeeYZBzDUuNRIYlo4TgxNnArHk8crMfo2GbtrJW4DXRgDJLbZvD15SyjF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=IYmrPRsj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A2F606A6BE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A2F606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=IYmrPRsj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614208;
	bh=6n7XyvMo9pguRJGwCZ/59jUxTR/N2EIWbboyWekevDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IYmrPRsj7PYjeyVYWEdZDBC5Pl2nPrCSXEenm9TgvLZA6UCrOkN3kPU7C+MYyvt85
	 g1jM3okXkad2GajhqAKGR7TCM9sMYZrjGAHQ4s5k4GuDm6UK5vuQxd8CHvATJQxZpf
	 T7kjFtJkaRiXStYZTgpQK3ZHJM6IA8destfccV9eXZLw3nTYRDugmmUu426zEuIYRK
	 0goF84E/DcXzTBEPr12LFqzR9WiOFTueZjAAWKnwuzzYk28NBRUftG61qQ7qwNjqLs
	 UA7wK98q+QgCzz+5vJ3NDriN9/68c0fWuNKRzn+FWRNiYg6JxGyeMD0flSZUBwFkE+
	 qSM5uVueDy1uw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ805M7Dzhv7;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 25/51] sched/deadline: Keep a migration-disabled task on its CPU at an offline
Date: Fri, 18 Dec 2026 12:16:17 -0500
Message-ID: <bd12c4ba960fec8d0dc23cc29941a44e6595e682.1797611987.git.mathieu.desnoyers@efficios.com>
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

When a CPU goes offline, its runqueue goes offline first. The CPU keeps
running the tasks with migration disabled until they enable migration:
the offline waits for rq->nr_pinned to drop to zero. A throttled
deadline task is not queued, so the offline does not see it.
dl_task_timer() moves such a task off an offline runqueue, with
dl_task_offline_migration().

Since commit af449901b84c ("sched: Add migrate_disable()"), a task can
be preempted while migration is disabled. A deadline task can also be
throttled there. dl_task_timer() then moves it too. Its cpus_ptr holds
only the CPU going offline, so dl_task_offline_migration() finds no
active CPU in it. It warns when admission control is on, and moves the
task to any active CPU. set_task_cpu() warns too: a task with migration
disabled must not move.

The task then ends its migrate_disable() section on another CPU. From
the code, migrate_enable() decrements nr_pinned of that CPU, not of the
CPU going offline. So the offline waits forever.

A reproducer on PREEMPT_RT runs six deadline tasks that free pages in a
loop. On PREEMPT_RT, the per-CPU page lists take spinlock_t locks, which
disable migration. The reproducer takes the CPU of one task offline and
back, in a loop. In each of two runs without this patch, both warnings
fired and the offline hung. In each of two runs with it, neither warning
fired and all offlines completed (about 280 per run).

Fix this by leaving such a task on its runqueue. It runs on that CPU
until it enables migration. The offline then moves it, as it moves any
other task. Its bandwidth follows the same path as that of a task that
sleeps with migration disabled on that CPU.

Fixes: af449901b84c ("sched: Add migrate_disable()")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 0e3bf4d1606a..312103a446d0 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1738,11 +1738,13 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 		goto unlock;
 	}
 
-	if (unlikely(!rq->online)) {
-		/*
-		 * If the runqueue is no longer available, migrate the
-		 * task elsewhere. This necessarily changes rq.
-		 */
+	/*
+	 * If the runqueue is no longer available, migrate the task elsewhere.
+	 * This necessarily changes rq. Leave a task with migration disabled
+	 * here: it runs on this CPU until it enables migration, and the
+	 * offline waits for that.
+	 */
+	if (unlikely(!rq->online) && !is_migration_disabled(p)) {
 		lockdep_unpin_lock(__rq_lockp(rq), rf.cookie);
 		rq = dl_task_offline_migration(rq, p);
 		rf.cookie = lockdep_pin_lock(__rq_lockp(rq));
-- 
2.47.3

