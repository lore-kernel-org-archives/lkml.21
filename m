Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=SLnCep7/eu8nVzO8vlDApglHnnNUD2/ypEeJg7PRKl9OG6GmS66h2L2lBoXNsTTAlNCK
	 8ZNJtQUQ72LOAfsDLDGeRZ54kUax7EAqOFKLRB5hyHUqCUo7Q52wSEudqddxYEmFftCuf
	 t5iwBf/poHOjlR/aZqUdK0zOPBm6eVBSOH8hE/MU1iw12R723WcahMuncCm5YayDXowXb
	 fd3VGZwk129kw2d24bC3AbnVsbGnVlepqLELBzlvlyy96QeVSUm3ee6n8PQIR+FswWWy9
	 Jzjag0izYtgxUlRtCCVG/MuvzUbE8qESxd7ClcCCO9ENGN8UkspJp0t9UNvxBZRLXsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8xDYLzXg6nZ7ajHpBLEI25vvx+cOXaPlPWBpbIeltIo=;
	b=ofAGaLBbSRTnfrL2++c2LCN6vPkT+ITRGYMEzUP2lHrKB22cXgNzdFjwyxUOEUDpYzcA
	 aN3daN5J231PiTzqABmgmiqOwkk23bm+6ltqv4IPpFxKAPGtOcGP5U/b8+G+yr/CatAkh
	 J7pqKAivwLeKawPY1MYOggTRIfR1GxmDM2jkKAXq+Qng579UkUfUdBAD0+OqiTRR0SYGx
	 Zk8bUxf4NfH2qbQC/1UCgjXL9AM3FAWFU3pLv32rzpzYhZPmwjN48sOqwjozNVy379DF8
	 f8sPY8BLo0CiAanb/TUZYaJufyeXh9aRXBgc1YhymHMfyTePtekL9A3qhXGfzLkCOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TMpRg1Lj;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D8960A2619
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D8960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=TMpRg1Lj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=8xDYLzXg6nZ7ajHpBLEI25vvx+cOXaPlPWBpbIeltIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TMpRg1LjLc9j+JXEpXfBhFmreqe5o2+yMtyeXavci93nn1XwQUWOYKHm49GikdHTG
	 SCfIFEQu31Y4PLBy6YjKO5awn+Nbb54UCG1G1qPL6o2AtfNY8rKc2/LdBTQKYFoelo
	 G56JPoh5gxuEn++KPOrsLpFWc4I6mshuVbp0emaV6q6bjOL04xETyWySiqKJczPMze
	 5ph361VjGlM4BUdKtPHAx0n6VKpsM4qBOVNDPuiaeNHvQfz/zlDZ+l9pKTH2+QviOi
	 nt0CFN7yzMQqH/xkMAYwuuF43C10z0qDvOEiDjkViDhKv6Wpt95H+fToGiyhGH2dw+
	 hVPCz4p7lKJhg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ816PyJzhgd;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 35/51] sched/deadline: Cancel the replenishment timer with the parameters
Date: Fri, 18 Dec 2026 12:16:27 -0500
Message-ID: <03135d9ffa04ac4ee93bb6f8638666ea7e4933a9.1797611987.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE and comes back can be replenished
by the timer of the reservation it left. Its parameters are cleared at
its 0-lag time. Its replenishment timer can still be armed then. If the
task comes back and throttles before that timer fires, start_dl_timer()
does not restart it, since it is queued. The replenishment would then
come at the period of the reservation the task left. Too early, it would
give the task runtime it has not earned. Too late, it would delay the
task by up to a period.

Commit a649f237db18 ("sched,dl: Fix sched class hopping CBS hole") armed
the replenishment timer when a task leaves the class. The timer then
reset the task if it was still out. Commit 209a0cbda7a0
("sched/deadline: Improve the tracking of active utilization") moved
that reset to the inactive timer, at the 0-lag time. Nothing cancels
the replenishment timer there.

The timer of a throttled task fires at its next period, which can come
after the 0-lag time. A task that yielded is throttled with runtime
left. Its 0-lag time comes before its next period. Without
"sched/deadline: Count the 0-lag time from the next period", the 0-lag
time of a constrained-deadline task that overran by little also comes
before its next period.

Fix this by cancelling the timer where the parameters are cleared.
This includes task_non_contending(). It clears them at once for a task
that leaves the class after its 0-lag time.

The Sashiko AI review of this series found this. It has no reproducer.

By reading, two windows remain. hrtimer_try_to_cancel() does not
cancel a timer while its handler runs. The handler can stall on
another CPU after task_rq_unlock(). Meanwhile, the task can yield,
which arms the timer again. A change to SCHED_OTHER after the 0-lag
time then clears the parameters, and the timer stays queued. A return
to the class can then get the refill of the old reservation. In the
second window, the task is boosted and throttled twice while the
handler stalls. start_dl_timer() does not move the timer that is still
queued. So the task keeps the earlier expiry, and its refill comes
before its next period.

Fixes: 209a0cbda7a0 ("sched/deadline: Improve the tracking of active utilization")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 35292083895e..f3a73af0c002 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -824,6 +824,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 				if (dl_task && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
 				dl_task_release_bw(p);
+				cancel_replenish_timer(dl_se);
 				dl_release_params(dl_se);
 			}
 		}
@@ -2756,6 +2757,7 @@ static enum hrtimer_restart inactive_task_timer(struct hrtimer *timer)
 		}
 
 		dl_task_release_bw(p);
+		cancel_replenish_timer(dl_se);
 		dl_release_params(dl_se);
 
 		goto unlock;
-- 
2.47.3

