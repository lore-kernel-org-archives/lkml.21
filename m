Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814913;
	b=q6bkrqIbhw3nkdA/ZxuhX5aDL1m3d/HnXd8ZqigXFVLh0M/9IbTdESTrV60VRYYdL00T
	 C5NKbCjHop636ENXjNmH4zVeHoZNfS0MF2co0GBgX6X5NUjgyPtbQg0Q1WSAMgbwRCqx5
	 G8m140SjBWCbwtHvtHYHUQRcE5P0OeKfK7N/NTXAVeXTk3GGUWof0sNka21Gg38Lhwm1B
	 HwjqRpAVQbeERBJyWkb9p+8nnGeR2+BsZEHr8c37lL+7g7u6oa7T0du6LwxF6u86gwtmi
	 fRngDfUYrJAoNwzl4N2lMOKdT8tb0TUhraa0bgkV7Fb4Gof2ipnG7iaoiMy0gLQ6SFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=RDXd58a7/d8E32VIK50Wn2ujB3OZGY2nHRA2ZNYsoHs=;
	b=paYjVARow34pLG/ZtQ7CiPAZ9b5gBzV6WwS1ypLXxEdVnQ8Pb7HtCdxVNssuHOTYZChy
	 b62XJxLKnBaAbGx78XEa/46iOwEioLmwR6Au5HrEzSkYZw5OaBQQ/N9pJZTeGcRMnOcOG
	 d2Q9ZlCkJyRQqPjhB9l6NwJyGwh5WdcFS4MOQHUcJTS0v1fTy5zWm/xoErwPQNUH1cTxJ
	 mr34Bq1/L+Fgen4qE2FhCiFIAmBk3VaezQ89ZyS2Q9LM8fCQ9mGc5dlxkKOJ+j4pwS6fi
	 lvfyQMtbgQ/NJ5Yjeg6iLz1LYC6xzP2sKPPoCt9xtzAHkMV+eZ+mfgbdghNiW4kXecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--michalblk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hR6IhwCc;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A1E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--michalblk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hR6IhwCc
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c558b447cdaso52923366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796814911; x=1797419711; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDXd58a7/d8E32VIK50Wn2ujB3OZGY2nHRA2ZNYsoHs=;
        b=hR6IhwCchI6JnVqIWU8W3Nz702JK+yCIcapA9wYtFpd1ATY3uMnCXcC846x6nl7TA3
         a6CTQrZpjqYfCGbL21E0Sb2cAG8PpbgoFs2xY+TVsVKX+eDji9T6WpFdQkduOLaOsQe2
         DxIaDrL30nSPuWX53iT/iSaOwdQz38wEgOKz0bhdH6aRiwidEFkzIshdQsaZol/iTBtN
         6BDh2RyskzxWBywCRaEIoZklAS6mk3BYtnxdBlnsIcnMxDV8zGqd1se08LSErNUsPVwN
         WlBylLbE8WqV6/m6JkwnFb2RpwVH1CrgNmDsVY6PNQN/o1TeNKB47gEjXYcYQTuD6zh8
         wGDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814911; x=1797419711;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RDXd58a7/d8E32VIK50Wn2ujB3OZGY2nHRA2ZNYsoHs=;
        b=DZYtPbUpHTeBsjlTgKgtjC2qEuQkyaoF+YwSlH+ZTWFbYFPTpdJdWZKYlMT5c29vv8
         fFHmgsxyNXAPg56vw1+7Nk5zxVTbhKzcywVfs2XUbxuiucQJMmETijyt6bTSwFkbkcSB
         pwZa4yhdAWiZAH0mWVMHEbKvjkuI9k/PYAearwUCuFBhih1I+uxxCVEFjGr9EwATsFPf
         wwRvzM7cTp5SixKnZHJdFQw+4nWDkg4L++ltN/UbDlrWTooe/YlXKtvl8IGUo2yALyR4
         Cmvsvl/fzNb4mW5FQJVnf22xv9DoCyZSFcsT8+CixyPTHhrtGzXW4gLr9EUDboXzkL43
         /0TQ==
X-Forwarded-Encrypted: i=1; AL+hErHyJFGzIBJtd39PfVwwFkY2qt8WbBhYGUgfzmj7XP8sdTy/to7yQnGqX0gVXbjZ1INsQwMEToJRKwogDFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Eyd35T3s2FnTUiddmRvFxzVdKvwt1bn4zf4HQO/gu6k7fwuJk
	YBQivQb2qsInHP7YzUuNcN29y9zTG3pYiirjKu1kxxIlUp1/uvGF7j+uLS1MoVoZbbg7Hc9l9yn
	S9OKfXCt16XvxQLWsYQ==
X-Received: from ejbg19.prod.google.com ([2002:a17:906:3493:b0:c55:83a1:59fb])
 (user=michalblk job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:6b02:b0:c52:bd88:642d with SMTP id a640c23a62f3a-c55962a198amr143891466b.22.1796814910873;
 Wed, 09 Dec 2026 03:15:10 -0800 (PST)
Date: Wed,  9 Dec 2026 11:15:10 +0000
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
Message-ID: <20261209111510.346562-1-michalblk@google.com>
Subject: [PATCH] sched/deadline: Update the tick dependency when a dl_server
 is (de)queued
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

Fixes: 52d15521eb75 ("sched/deadline: Don't count nr_running for dl_server proxy tasks")
Signed-off-by: Michal Blaszczyk <michalblk@google.com>
Change-Id: I575bd5c5fe3d7554677b9507a08f0344825f0c57
---

Notes:
    Whether a queued dl_server should need the tick at all is a separate
    question, see Juri Lelli's "sched/deadline: Make dl-server nohz full
    aware" (not merged). This patch only restores the dependency update and
    is independent of it.

 kernel/sched/deadline.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index dfae08625342e..597be18dfd9d8 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2257,8 +2257,11 @@ void inc_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	dl_rq->dl_nr_running++;
 
+	/* Servers aren't in nr_running, but sched_can_stop_tick() sees them. */
 	if (!dl_server(dl_se))
 		add_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	inc_dl_deadline(dl_rq, deadline);
 }
@@ -2271,6 +2274,8 @@ void dec_dl_tasks(struct sched_dl_entity *dl_se, struct dl_rq *dl_rq)
 
 	if (!dl_server(dl_se))
 		sub_nr_running(rq_of_dl_rq(dl_rq), 1);
+	else
+		sched_update_tick_dependency(rq_of_dl_rq(dl_rq));
 
 	dec_dl_deadline(dl_rq, dl_se->deadline);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

