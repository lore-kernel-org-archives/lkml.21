Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614209;
	b=C5ecRIWEb7wgOl1Ol2vvAlwD6XclM3kl6iCyNJYj4Y7VW2E+s8BjT+wwhtuagWIe+oT/
	 LSNo2lsDO4HMmJ8IMm/f6IzaB/pFQ3IvUcD/KEtRNBGHvDXOo0Y7jMIIXli7Ek5zK7lnr
	 rhKqhdFy2WkuM9fwcmfm42Em/IhEGdLCGSdAKjxmFuPk36rHZXe0Wm5KbIYs8oUx5RSpT
	 A3LxUpLT93O5cXfpPlVTEkwA1lJFYR1qXv6LSJeh6+2ejUM/Ic4el2+lJPJmEASIvReFv
	 Ci2eHA/SRemCUhIaNgGKYn3Hd7SFng3sbp18gUfeGjsKIqYbwjQIfHSvhtc7cnFyDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LkVwXxC64Nzt8zvClV7rJZAQHFTdwukVUSwkSyuJi3k=;
	b=YuiOajiSTgO6GvxvFTOTqjkvD///iZbDq1HnA6hZvO0brHVkezi4WAcERKv8LA7Nq7SZ
	 0l61yrHJElFhArQ/EQ7UL+m7GkuyRtr/e9Jm5k8lKFQW8sX7KQPOYkGZagUOx87kq8AOB
	 4fDHBMmUvNFb/fp+D2/kAAUe6wb8BGn8QMValwTQf2SNgmwZUdGVs0VBFBU6CaYLokJ5u
	 Hqu1gVnaa14J+k8Br4jLtgBvWLHqwOIl1xBfss3MPEmU9LUZYQ5xgW0ysXoW47IobPhwx
	 9JzCECn5TgOISejFQLaNFhgDo0LZ8Uc7R/FXT67Gg6vA5zLYb92IwriUl/nOmzmZUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=irV8w0Py;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A855E606A690
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A855E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=irV8w0Py
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=LkVwXxC64Nzt8zvClV7rJZAQHFTdwukVUSwkSyuJi3k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=irV8w0PyhsBQD3bIBRzJGtg8ii42g0jWhZ5AV0zbd9kdZZ9nSJeoWy8Ytf2WR2GFs
	 LVDZ28MzqHlnPpSjhukjwjSBM6CPyWBYOrsvt8vz2v0MUefvjPiQ1ySbdNgi5QEoOe
	 JYWW8bKteIvhQr91pIMBWG//lk27eASiQ0+AhueuWmFi/Xx4RInTR29RigZ6LPXGK2
	 tFF/7HiFBcRD/kQpz+AlSflYti3lrvRCR5vvu8aCNcQDpnYw144mHGYf2bb7ooryxf
	 UVElcJrE8Q3FOdoPcXBJgv/1BtKBd3nlYTlaGr0mQkwaMZhn21IPrx2OEgCvcrI7o8
	 I1j5i3pjJoJCw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7y5hsKzhtw;
	Fri, 18 Dec 2026 12:16:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 09/51] sched/deadline: Leave a released dead task out of a rebuild
Date: Fri, 18 Dec 2026 12:16:01 -0500
Message-ID: <faa81d663b903c80283ff7b70c689ff03ce5bf0e.1797611986.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the root domains' accounting can count again the bandwidth
which an exiting deadline task has just released. The rebuild clears
total_bw. Then it adds the dl_bw of each deadline task it finds. The
walk of the task list, added earlier in this series, finds a dead task
until it is reaped. By reading, the walk of each cpuset in mainline
finds one too during its last schedule, if its process has other live
threads. This holds since commit d245698d727a ("cgroup: Defer task
cgroup unlink until after the task is done switching out").

At its last schedule, a dead task past its 0-lag time releases its
bandwidth. Then it sets dl_bw to 0, under the same rq lock.
dl_add_task_root_domain() used to take that lock, so it never saw the
task in between. Commit 318e18ed22e8 ("sched/deadline: Walk up cpuset
hierarchy to decide root domain when hot-unplug") reads the root
domain from the cpuset of the task. It no longer takes the rq lock.

T exits on CPU 0, and CPU 1 rebuilds the accounting. bw is the dl_bw
of T, and dl_bw_cpu the CPU recorded with it:

  CPU 0 (T)                                  CPU 1 (rebuild)

  do_task_dead(): TASK_DEAD, under pi_lock
  __schedule(): T's rq lock taken
    task_non_contending(T)
      dl_task_release_bw(T)
        total_bw -= bw
        dl_bw_cpu = -1
                                             dl_rebuild_rd_accounting()
                                               dl_clear_root_domains()
                                                 total_bw reset
                                               dl_add_task_root_domain(T)
                                                 T's pi_lock taken
                                                 dl_bw != 0
                                                 total_bw += bw
      dl_release_params(T): dl_bw = 0

The walk skips a task that released its bandwidth after the clear. T
released it before, so the walk counts bw again, and nothing releases
it. Until the next rebuild, sched_setattr() would fail with EBUSY for
a deadline task that fits in the root domain. Taking one of its CPUs
offline could fail too. This needs a deadline task to exit while a
CPU hotplug or a cpuset partition change rebuilds the accounting.

Fix this by leaving out a dead task with no CPU recorded. The release
clears dl_bw_cpu under dl_departed_lock, which the walk holds. So the
walk needs no extra lock per task.

These earlier patches of this series go to stable with this one:
- "sched/deadline: Keep departing bandwidth across a root domain
  rebuild"
- "sched/deadline: Rebuild the root domains' accounting from the task
  list"
- "sched/deadline: Record the root domain holding a task's bandwidth"

The Sashiko AI review of this series found this window, by reading.

Fixes: 318e18ed22e8 ("sched/deadline: Walk up cpuset hierarchy to decide root domain when hot-unplug")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 47a0cfedb8eb..9a6a4ec07bec 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3970,6 +3970,23 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		if (recorded < 0 || !cpu_active(recorded))
 			goto unlock;
 		cpu = recorded;
+	} else if (READ_ONCE(p->__state) == TASK_DEAD && p->dl.dl_bw_cpu < 0) {
+		/*
+		 * Skip a dead task that is not on the departed list and has
+		 * no CPU recorded: no root domain should count its bandwidth.
+		 * Either its last schedule released its bandwidth and is
+		 * about to set dl_bw to 0, so counting it would leak. Or a
+		 * move to a mask with no active CPU left its bandwidth in no
+		 * root domain, and it stays out.
+		 *
+		 * A dead task with a CPU recorded is counted. Its last
+		 * schedule releases the bandwidth, or puts the task on the
+		 * departed list.
+		 *
+		 * The release clears dl_bw_cpu under dl_departed_lock, which
+		 * this walk holds. So this test needs no rq lock.
+		 */
+		goto unlock;
 	}
 	rq = cpu_rq(cpu);
 	dl_b = &rcu_dereference_root_domain(rq->rd)->dl_bw;
-- 
2.47.3

