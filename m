Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348648;
	b=YRGP989RVu7XdkJKe8w0yjs3RPBfVYeye26XFM9YY9EFWqqFd6QjH9JeJxzQElOL9JoS
	 TXu7nO6+BvmHaFu2J3wC6t6zXk1SbR412hPIix+jDUOlCrMs3k/Airop24a2YkP4gzqSv
	 Fj2hjyz2KRARm3HcXV1WyfBjA0SO6DQKo9M0aqismeKSzb6LF7kaC8ytPzJ/ZosOs2T1D
	 vwDL3HDvVEH7lg/wlUxB7kvgMEvyh+7LxUbI1yrV6/6DqL00FXPlQYgqsGzfD84cXXn0Y
	 GzSiJ/Zi5gIa5G9G4GOR8q8SaBhjH4oAc2JQTiXUCmrrRZkvzzyUKLYehBLH1ap0acw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=dBHSq1zb6UH8TDJYGnsop9sR6pPAB8Z0TqDfAdUVBmw=;
	b=QQG4GKCtZaGjT+fkUzazk6OwWIzD2bWsv0S9xL0KVN+eCRBuERliHX62RG8v/G9StJv2
	 VjQ98zFaoDEVfQsKouRtrRmC3ljP75EKc9lsMLGfx6HVxQ6IOvvwPEJnaY8mgC890WrcS
	 xKldoa5v+U8BTcwUZpzW0tttTP1u26erSJmCU8w2NuLJ7DTHT7TUIoW4tW94eoyIgMk5V
	 lcArZYWhExxqKIdG2DJ1N6sVI9Bt9fuJO61I96T5/eGoJDlEoi4/l8shh4WwrhyANivPY
	 UOnbEIw+KZuStKtIP2Bf1Nqf5SJj2z39GpTfQX9XVlTSJ4vOlJztiC5UEGiV63bx08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--michalblk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bl6fly5s;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531A3606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--michalblk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bl6fly5s
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55c62103d8so99603466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797348647; x=1797953447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dBHSq1zb6UH8TDJYGnsop9sR6pPAB8Z0TqDfAdUVBmw=;
        b=bl6fly5sfOfDz+PFlq78gAN/BwVJiPQf0TmDoqBplhGy2WIybddkrPc42oOFrQDCi4
         5x8Awkx4FPe9/5T017Qy0xEklJwxFPRPrfNaWxsnJSQzaX6XBBwqeH8XVjhw0dVmZxBl
         ySwahT5aHQICer+I4fcVE+Y40d5G4m6Z8leUOy67LwINs6ljVS90x/clHcjXjRWIP/sh
         75yM4yCe91dwuJoJLvoV8TfUyBiru9nF939GKPYg74G/ErF6rk+Dobc4Zu81eHHa1mxV
         kYEak6uHwJwxBDE2Aqvql+zD3LrEfYr7sTm432XBMxzm+Jn2nIHIHAaqTPDm6yRxOYzQ
         CaQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348647; x=1797953447;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dBHSq1zb6UH8TDJYGnsop9sR6pPAB8Z0TqDfAdUVBmw=;
        b=uUz7q29KKYUGbHcjLvwCVNVFrPp/xLf3FQ45TDJFt4NuX1j08w3dxe6NvN4nrVHRJx
         Mzl9RWsumV2Dy7zCHMTiRSN/ZkhA5VhqTj0kIZVING5PwsF/7tK5zLuNElTWbWmaNo4G
         ZV3qFsBbilyuDjQ79UWWrWvE7pRUFtZyGCyu1uhOr6tGsFAkd4mmWWe67xVkB69bX2Up
         k+eAt5aYBQA2qHnybdqgjS6iqI9ALkUvxoUIKGxqn5ZV9QpNkT5zRkvOLc9sM8s+pxq7
         lzEwqS+j9gDoDa3gFVEyeIPTkja3rhCTADTrSe2JiBApr8e0ba/ulyCfT8Geah1fcqH+
         vHNA==
X-Forwarded-Encrypted: i=1; AL+hErFmDPeGOWpifHOsDbxbE40uDNJ9E44Z0FIOQ8iAMrVobTvmXbtZ9wdWDUjKOhlHcLrMJXRedE3LsoOKEng=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/Mfk4pfYYRFlJhT4tKd/W8rY+60CNtdh9+L/0W3h9tw1UjLwI
	bAa5xYSzMKCcFVMuQ3F+E0IkvkH76Qe+EstWolEi8qo+Iufnv69cXLQ92496Gi0FJaDW7bXyz9K
	20gVTcBRimvxvanIlIw==
X-Received: from ejckw6.prod.google.com ([2002:a17:907:7706:b0:c55:79e9:96df])
 (user=michalblk job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:3e0d:b0:c52:5d33:2dc2 with SMTP id a640c23a62f3a-c55f3665a3bmr674242666b.5.1797348646209;
 Tue, 15 Dec 2026 07:30:46 -0800 (PST)
Date: Tue, 15 Dec 2026 15:30:44 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215153044.1181809-1-michalblk@google.com>
Subject: [PATCH v2] sched/deadline: Update the tick dependency when a
 dl_server is (de)queued
From: Michal Blaszczyk <michalblk@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>
Cc: Ingo Molnar <mingo@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Yicong Yang <yangyicong@hisilicon.com>, Frederic Weisbecker <frederic@kernel.org>, 
	Kuba Piecuch <jpiecuch@google.com>, linux-kernel@vger.kernel.org, 
	Michal Blaszczyk <michalblk@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server
proxy tasks") fixed a CPU hotplug stall by no longer counting dl_servers in
rq->nr_running: inc_dl_tasks() and dec_dl_tasks() skip add_nr_running()
and sub_nr_running() for them. Those helpers also update the tick
dependency, so since then nothing re-evaluates it when a server is queued
or dequeued, although a queued server still counts in
rq->dl.dl_nr_running, which sched_can_stop_tick() checks first.

If the dependency is evaluated while a server is queued, e.g. when a task
is enqueued or dequeued, TICK_DEP_BIT_SCHED gets set and stays set after
the server is dequeued, until something else updates the dependency. On a
nohz_full CPU running a single task that could run tickless, nothing may
do that for a long time and the tick keeps running at HZ.

This is easy to hit with sched_ext: a task with SCX_SLICE_INF on a
nohz_full CPU runs tickless until a per-CPU kworker runs there. The kworker
starts the fair server; once the server's zero-laxity timer fires while the
CPU is busy with the EXT task, the server is queued, and the kworker's next
wakeup sets the dependency. After the server is dequeued, the tick keeps
running. In a 4-vCPU QEMU guest with nohz_full=1-3 and HZ=1000, one
CPU-bound EXT task with SCX_SLICE_INF pinned to CPU 2 (scx_simple) takes
333-1009 local timer interrupts/s, varying from run to run, after
"echo 1 > /proc/sys/vm/stat_refresh" (which queues work on every CPU),
and even before it, as kworkers run on the CPU periodically. With this
patch it takes 0-1/s. A single CPU-bound CFS task wasn't affected in this
test.

Restore the tick dependency update for servers in inc_dl_tasks() and
dec_dl_tasks(). Servers are still not counted in rq->nr_running, which is
what fixed the hotplug stall, so the stall doesn't come back. As
before the nr_running change, a queued server keeps the tick running on
a nohz_full CPU, consistent with how sched_can_stop_tick() treats
dl_nr_running.

Skip the update on an offline rq. sched_cpu_dying() stops the fair and
ext servers after CPUHP_AP_SMPCFD_DYING has flushed the CPU's irq_work
and CPUHP_AP_TICK_DYING has cleared its tick dependency mask. With both
servers queued, stopping the first one would see the other in
dl_nr_running, set the dependency and queue the local nohz_full kick
irq_work, which then doesn't run: it stays pending, so after the CPU
comes back online its nohz_full kicks are lost until some other irq_work
runs there. rq->online is already cleared by then
(sched_cpu_deactivate()), and the tick dependency of an offline CPU
doesn't matter.

Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
Signed-off-by: Michal Blaszczyk <michalblk@google.com>
---

Notes:
    v2:
    - Skip the tick dependency update for servers on an offline rq:
      sched_cpu_dying() stops them after CPUHP_AP_SMPCFD_DYING and
      CPUHP_AP_TICK_DYING, so a kick queued there would stay pending
      (Sashiko, Juri).
    - Drop the Change-Id.
    - Rebase onto tip/sched/core.
    
    v1: https://lore.kernel.org/all/20261209111510.346562-1-michalblk@google.com/
    
    An alternative to the rq->online check would be for
    tick_nohz_dep_set_cpu() not to kick an offline CPU (cpu_online() is
    already false when sched_cpu_dying() runs), which would cover any caller.
    I kept the change local to the dl_server path since that is the only
    caller known to get there; happy to move it if that's preferred.
    
    Whether a queued dl_server should need the tick at all is a separate
    question, see Juri Lelli's "sched/deadline: Make dl-server nohz full
    aware" (not merged). This patch only restores the dependency update and
    is independent of it.

 kernel/sched/deadline.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc2..ef9883f0736de 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2391,8 +2391,15 @@ void inc_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	dl_rq->dl_nr_running++;
 
+	/*
+	 * Servers aren't in nr_running, but sched_can_stop_tick() sees them.
+	 * Leave an offline rq alone: sched_cpu_dying() stops the servers after
+	 * the tick and irq_work of the CPU were torn down.
+	 */
 	if (!dl_server(dl_se))
 		add_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else if (rq_of_dl_rq(dl_rq)->online)
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	inc_dl_deadline(dl_rq, deadline);
 }
@@ -2405,6 +2412,8 @@ void dec_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	if (!dl_server(dl_se))
 		sub_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else if (rq_of_dl_rq(dl_rq)->online)
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	dec_dl_deadline(dl_rq, dl_se->deadline);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

