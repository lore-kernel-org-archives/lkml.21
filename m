Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576988;
	b=Yn4qo/zRbsJASueWWRcxNy+zJn9BDXgVsnFtDmGJJzd/r5q5XJrDNhHW2ocpQ+hGa0c2
	 9DItBjpaKhfiGvdARJ4uMf7ogeub+hdroXVx4GLkiw+PfZFwKaiLPvq7IJUsL4m1dJ3aL
	 AMiC+xKJyhGtEAHuPbZN3F2zcM1yNeXeJVbTp6wEwNs3kUBcnNKd3eleJfsG6Uxh5uVHP
	 LDzahaP5+vEnC7ddUT7TAKeu3en4tMqfdQF85/FXMwmhUnj34KNMi+mh1GLeIxG3eFqcp
	 5jHGE9afeiwerTDF9eyXtvPD9ojaXDbpKm9cBASc5osetK7KY9MPqjdkYEkdebkqx8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XhYJqGGIX/mVJemv4XZ7aVghfSWJsy49za5PcCS2A3g=;
	b=qcwjeTRCErMdX+QB1nXVbGAGeIPOy7mdck6ivbUJiWwk1AjnQAS8hAD1tcOQ11lSqbrE
	 e4KMYlQybz6PXpJ/9xWAAmLwKkXk90fW2As/hz1oRzDrfAA8NZ8lcR17NBJxJ1J16aBbp
	 iexOMx07tvP1UGwmbkqWo+lIHG23PzLisTGMZSJ3j2dOqcNvTS/VBogEOP4dIXU66VK3u
	 oHmgdGxyCdRXIAX55yDObEBkXjwi/T9dDIdqfcuxfhdCuwoU/vFevdtaYMCCSQ6t+8dU/
	 QP/tKdVQ1OKsPWkiHAB5YJq3WDzAOj1lhrFO1uTpdYKfcz1IKwYO5sn3RxBPmgrp9aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P8zuJ0ai;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D75606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D75606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P8zuJ0ai
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso16621115ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576987; x=1798181787; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XhYJqGGIX/mVJemv4XZ7aVghfSWJsy49za5PcCS2A3g=;
        b=P8zuJ0aipJVEw4kyY8Un+r+5gieONBj99O5HJPyLSdZET9tWZVWm82cfyuqc/EP6oA
         K3CIjaqgCltA5lsL4whnoeLmOsxAswX6QPllXtvj7die09G/SoaPglNRq3q3JHBeUfKY
         k0+H0Gt+UVi2WiS1KgKjYQvzlLozy8GRu0H/RlVJmGHiwnyUD/pGtf42NSoxkdIxWQFJ
         JoFH8zCIxhUQk6kk690/ikOr7JyQqTssbYjiqd8FGhQdO7LWZUuzl5/hxsDo+0nDDO+l
         YuS/ayB4UPQ2fVoShjwBuMozDNZgKZ3TwfAnxEKH1rssdfhKPH6PUDHtV9DyaJJzndvS
         ILxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576987; x=1798181787;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhYJqGGIX/mVJemv4XZ7aVghfSWJsy49za5PcCS2A3g=;
        b=Mh7wTrccduBvY4oDlOrE+VNl0PGIfhQfqcyCMrfRFq7XUMdncoL2tljmtPfOAeLM3V
         DEBG243D3e/wWbRQDDRLHnDF4jjmSsai+oyCMAOvoxwc1rpmehnK0GAlQIVClfhr6n0V
         dQqB7q2S5MgTHCZ7Q2rkejeOurSWBAA8BgnFsOcSmTI6+pbtZU5QeWp8N9p/NDIdtVQD
         M6gQ4AEYpD5ZXt1MlOC/1bG9FPTZT36MFSuh7TKFXIcI78+Y4dKRT4tRr2KnUSzZ1sJ2
         mPNOq7dskZF2UMNaTg2qCdW4jnymaJ2OOrUUkutq0MDT8uagaEEHruJD3NNWqQbTg+sE
         S24Q==
X-Gm-Message-State: AB4q+uGWJ6crR6xJhSbB/gVtsCZ6lCGD7MsuoiHc8/pST70UO3EzFZXI
	CboonRF5l+x9H50zVXp6FHegO1gyBzy/2PMiaCNtXrdi3ErDRa/0wXtCQ7Q7iQypTQjYgRd46On
	PX3vYXMwTJooWz9rRoWP1sGLZ50y19M7HjGRe24vWcW7R/9qsIiBnhv1n2LOCGCJZchtrGVi6l+
	wBKMa3//cyC0yma/iwOIbr165dCa1slQhNxWX+2r4/ogE2jOQv
X-Received: from plkn7.prod.google.com ([2002:a17:902:6a87:b0:2f4:6168:20d6])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:32ce:b0:2f0:4168:fb35
 with SMTP id d9443c01a7336-2f548eb9274mr41468425ad.11.1797576986613; Thu, 17
 Dec 2026 22:56:26 -0800 (PST)
Date: Fri, 18 Dec 2026 06:56:02 +0000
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
Message-ID: <20261218065616.865477-4-jstultz@google.com>
Subject: [RFC][PATCH 3/4] sched/deadline: Don't offline-migrate a
 migration-disabled task off its cpu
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

If a deadline task is throttled in a migrate-disabled section
(effectively pinned), and then the cpu it was on goes down (edge
cases, eh?), dl_task_timer() will move the task to a different
cpu, which would be outside of its cpus_ptr set (tripping
multiple warnings).

This will also cause the later migrate_enable() to decrement the
new cpus nr_pinned instead of the old, causing the new cpu's
nr_pinned to be corrupted and potentially underflow, while the
old cpu being hot-unplugged will get stuck in
balance_hotplug_wait().

Since there is no where to safely move the task, leave migration
disabled tasks on the cpu they are pinned to, and wait for the
task to run and get to migrate_enable() and be pushed away
normally.

Further, since proxy-exec can move a task outside of its
affinity mask, add a helper to test p->cpus_ptr as well as
is_migration_disabled()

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
 kernel/sched/deadline.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index c979f1aae054d..34dc043a22935 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -737,6 +737,18 @@ static inline void deadline_queue_pull_task(struct rq *rq)
 
 static struct rq *find_lock_later_rq(struct task_struct *task, struct rq *rq);
 
+static inline bool dl_task_can_offline_migrate(struct rq *rq,
+					       struct task_struct *p)
+{
+	/*
+	 * Here we also check cpumask_test_cpu() because
+	 * the task might be proxy-migrated outside of its
+	 * affinity mask.
+	 */
+	return !is_migration_disabled(p) ||
+	       !cpumask_test_cpu(cpu_of(rq), p->cpus_ptr);
+}
+
 static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p)
 {
 	struct rq *later_rq = NULL;
@@ -1409,7 +1421,7 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 		goto unlock;
 	}
 
-	if (unlikely(!rq->online)) {
+	if (unlikely(!rq->online) && dl_task_can_offline_migrate(rq, p)) {
 		struct rq *later_rq;
 
 		/*
-- 
2.98.0.rc1.299.g237ac43ce3-goog

