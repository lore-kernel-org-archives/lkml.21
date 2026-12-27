Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351061;
	b=vWfczLxsUAXrHw0MNsBEVaevT7yekqzLS+Ei3w8kCzZeERpn1muHYApmkh49H5aWmLlY
	 +6PMXMlvmeQkMZKDxCyUy+N3zpcPMiPlY+19V1vJVwQ2FmYKJ/3hsOC0xATSF/qnNAm3Q
	 Q2OHbO68o6JxwpU0+1OLPmyz6bzrNbrX+dwqN9UivNPZZ0nSYjNpIZYJjO4Skq8WDEBTj
	 QqLZt5lrh/wSKMngwP95cFo13EQ6ZpLq6xXMRJQLnW2bSdR4SbPeNji0jYx+6v8fGOWPn
	 d92oZ+OxC0BoQmEaTH4PUDyDGJBYVLKkMYsmfnY+rnINm3yUvQR6W4bSq2m5cJupXuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351061;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=xbl19NhSI6J6QqZoDo+9LMNBzFwr/xmFDDRnfKJb8hc=;
	b=xRHgvGojRgmqTTkCdgssB9mGL0NbPXor2NBiLZAkidn1+/hGHvTGrim0Cfbl9X7yEEl2
	 4OrLlhwuUxPcu7z46/2fliQydIB4DahFqPm9peG0OJl0tQP8kykjE//Ymvxe79MSd9pfV
	 MqdmvHPynG7hBRc1V+GtvMfoEuNhSELibHmse8qTwj95B1nnCuegwhSJMFSPspQkI0Kon
	 2Z0Xs9gU1tTWTYnH95pI4PX9wxivuuer0SPZenXuigKFOzBHDmlVLG9edINSVyobWl8g/
	 K9hEkGe4WKPY4IaTed+XH1vB9rdQtLs/Vx7KYcjeqIGRZ7sEHNUGpPBNa4im4pt31iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BvaeurMa;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A13606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A13606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BvaeurMa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798351059;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xbl19NhSI6J6QqZoDo+9LMNBzFwr/xmFDDRnfKJb8hc=;
	b=BvaeurMabPE7NkRPr7G3ZSaZV5UstxDleED7/0qBrPvbPvaOKkfZwd2LYSYok6dBly3MGb
	03AzTV7pMiQpbjUBV35xHmRYzafUr6I1K7Hm4o9cx0IFiw1fu20NCcmCaVXC3xjyd3IIw+
	MQkU1xsFdbsV4quOY/A2kmfnCSx33B0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-48-sWe_F47VOBanrxXyAL7lKw-1; Sun,
 27 Dec 2026 05:57:33 +0000
X-MC-Unique: sWe_F47VOBanrxXyAL7lKw-1
X-Mimecast-MFC-AGG-ID: sWe_F47VOBanrxXyAL7lKw_1798351051
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DCBF41956096;
	Sun, 27 Dec 2026 05:57:30 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 809511956087;
	Sun, 27 Dec 2026 05:57:25 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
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
	Yicong Yang <yangyicong@hisilicon.com>,
	linux-kernel@vger.kernel.org,
	Seiji Nishikawa <snishika@redhat.com>
Subject: [PATCH] sched/deadline: Fix stale TICK_DEP_BIT_SCHED when a dl_server is dequeued
Date: Sun, 27 Dec 2026 14:56:57 +0900
Message-ID: <20261227055657.2868706-1-snishika@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Commit 52d15521eb75 ("sched/deadline: Don't count nr_running for
dl_server proxy tasks") stopped calling add_nr_running() and
sub_nr_running() for a dl_server. These functions also call
sched_update_tick_dependency(), which sets or clears TICK_DEP_BIT_SCHED.
It is no longer called when a dl_server is queued or dequeued.

On a nohz_full CPU that is busy with a SCHED_FIFO task, a fair task
runs through the fair server. The steps below show what happens to
TICK_DEP_BIT_SCHED from the time the fair task is enqueued until the
fair server is dequeued:

  1. The fair task is enqueued. enqueue_task_fair() calls
     add_nr_running(). The fair server is deferred and not queued
     yet, so TICK_DEP_BIT_SCHED is not set.
  2. The fair server is queued. inc_dl_tasks() no longer calls
     add_nr_running() for it, so the bit is not set. The tick stays
     stopped while the fair task runs, although the fair server
     needs it.
  3. The fair task exits or sleeps. dequeue_task_fair() calls
     sub_nr_running(). The fair server is still queued, so the bit
     is set.
  4. The fair server is dequeued. dec_dl_tasks() no longer calls
     sub_nr_running() for it, so the bit is not cleared.

After 4, only the SCHED_FIFO task is left, but the tick keeps running
at HZ.

The problem after step 4 can be reproduced when CPU 1 is a nohz_full
CPU (the kernel is booted with nohz_full=1) and HZ is 1000:

  # chrt -f 90 taskset -c 1 sh -c 'while :; do :; done' &
  # taskset -c 1 true

After these commands, the number of local timer interrupts on CPU 1
(LOC in /proc/interrupts) in 10 seconds is:

  without this patch: LOC/10s = 10003
  with this patch:    LOC/10s = 0

Step 2 causes the opposite problem. The tick is stopped while the fair
server is queued, so the runtime of the fair server is not checked in
time. This can be seen with a fair task that keeps running:

  # chrt -f 90 taskset -c 1 sh -c 'while :; do :; done' &
  # taskset -c 1 sh -c 'while :; do :; done' &

The fair server has 50 ms of runtime per second, so the fair task is
expected to run 1000 ms in 20 seconds. Its CPU time in 20 seconds (the
first field of /proc/<pid>/schedstat) is:

  without this patch: 1405 ms
  with this patch:    1005 ms

Without this patch, the fair task takes about 40% more CPU time from
the SCHED_FIFO task than the fair server allows.

Call sched_update_tick_dependency() when a dl_server is queued or
dequeued. nr_running still does not count the dl_server, so the CPU
offline stall fixed by commit 52d15521eb75 ("sched/deadline: Don't
count nr_running for dl_server proxy tasks") does not come back.

This may raise a concern. Setting TICK_DEP_BIT_SCHED sends an IPI to the
CPU, and the fair server has a period of 1 second, so this patch could
send an IPI every second to a nohz_full CPU even if it runs only one
fair task. In fact, that does not happen. The time that the fair task
runs is charged to the fair server. On such a CPU the fair task runs all
the time, so the fair server always uses up its runtime. In that case
dl_server_timer() does not queue the fair server. It only sets the timer
again for the next period, so the bit is not set. When a SCHED_FIFO task
is running and a fair task is waiting, the fair server is queued and the
bit is set. Even without this patch, dl_server_timer() sends an IPI to
the CPU at this point, through resched_curr(), to switch to the fair
task. The IPI from this patch is sent together with it, so the
SCHED_FIFO task is not interrupted more often than before.

Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
Cc: stable@vger.kernel.org
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
---
 kernel/sched/deadline.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..ca5b553319e2 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2393,6 +2393,8 @@ void inc_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	if (!dl_server(dl_se))
 		add_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	inc_dl_deadline(dl_rq, deadline);
 }
@@ -2405,6 +2407,8 @@ void dec_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	if (!dl_server(dl_se))
 		sub_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	dec_dl_deadline(dl_rq, dl_se->deadline);
 }
-- 
2.56.1

