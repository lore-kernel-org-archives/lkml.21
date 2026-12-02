Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183576;
	b=HUZaOZze3FVFt7ByWEklzaesRzzw8gPEl5+3a0eWV4u0lJRTS5M3qtOI3++2yNPlc9Ex
	 iBEBpS0vhDS424ydIaePKw97qPiTlmaaINus8zD0Y4svIkWIktXnI3P0t4pbAPL4ujudq
	 cf4xp24Nq7ZTVrvD+YBDZ/mwfTYYQhjfr7gGtDcDJsnpNIaQCqaJTf+gTVj6K2rmaPIbt
	 Giiz6PTfJhrcfry0JSEJxUV5K4b1PcZ2LM7Oyo2CGnVQbT5Ugaruj4uUeZj7r96cik9LS
	 cch2gXM/tGKU3Y/l1uuUIIwXegyVnAoO348BeSgHzz6WQ80on/T3LoZFpFF4+yvVNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ce/OQvRAKrr0P70PC80DfQtfPgL7jKArm55iM0QvKok=;
	b=r/n8kg+J7QqzFoBA+S6YGClmj0uyWVvmyDx6yPZE29ytMu15+44Js4HK0e/QMKCIjgHw
	 6gwhAur8JneoYzD9lFIfJVdazpA1ilXwNtXNzBx26ewr7ESIxAhNp0FPFxVZs3kLAD8yS
	 5eYL1yPKzk+Vu6c6f6aMyA6acshOGCiAYvpWJwWTAuyp3mSnV5m7gPeAVKdWD9XHdFXN5
	 qEIYVR40/VlOHunD5cFMwO5CDkb/QXtFVjDmzjtIcbK2+m00d7Wj7bGxee+ZDMGD+/96T
	 +XyXEksfypxQqdILreiKPsuJNL5d9+TX/0nPuvsWM8cqA/94mjRngn8dG1qkKSRFjKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OjsJ2J8q;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58CFA606A682
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58CFA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OjsJ2J8q
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde00369ef5so7684997a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183575; x=1796788375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ce/OQvRAKrr0P70PC80DfQtfPgL7jKArm55iM0QvKok=;
        b=OjsJ2J8qg/rsMAlUh5hKqLsZlGRlhwsm5sCtFzYStjwZMzAwhRLkyy7Uy/3rJqKryP
         +lsS5kUt8kMmBhXTDl3NRAUGmh/10/5rdzcfn8Qp1/SD6IvJtNhQAPzwVje5P/mmi0Qb
         2WsZFF5F7u82auBYqlE2Z25kGbWqxBWBlauzVFx0/6GGDXgmDF5EkQ8ZDVK6/VlyrK0z
         pehmrUEwnTSJ3rVYvMCAjr5VbSW5BUy85QEpSJXs4JyBQOg7OUDm+PV6YM2HrVCIa2vE
         ap41Pn7ymG2dnzJla70AkCt8qPZuyre3MbaHaWbkoB05bqF3K0KhMLPXysfynja9GC92
         00IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183575; x=1796788375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ce/OQvRAKrr0P70PC80DfQtfPgL7jKArm55iM0QvKok=;
        b=yxcMVisGOJFXE81i1XKY5J0jPDOq27aupZGJBbijJYQlgs4g9QweIGW8gjzUbE+Q1l
         6BpstUOLJ8yCUuYIa8lTuB+S8dHy4iLipkGrW+uqOyW9WD+YXI1R0OkNF/tEwgZGqDQo
         ykoD3XEIqBzSvpRLGfgP/J9wnQQ/JKwDCEwxKJstcxjF8DVsglY4Ss/FUqseH7kI00gR
         a7cyA2AxH3LtRk1B5YhOZ5QsAPx6q8cvvPcLaxV4jyC0uoht7cj0J25aALr5V9LvKf41
         eiUOcYNh0PX6DAxBRATPT0a9xZTaDGWM3xO8Ri/344dI31nTL3v/LYVN1iELcwV01dMn
         z0Nw==
X-Gm-Message-State: APuU4Z/M4gpuPOAQuzuAxQqguIqsIwNFGrSpLooghhRmXCVLYOIRaG4z
	mw9vkNxIytmKhUrfMG4+hhqve2/FQsxbEsKNjuaLiGlyr8NUfw/4SsWsYO3c3Gf+IV6VM/qvBTZ
	z5bnyV130znPYKVy5WyS8HvLgFiAuDmfkY4sE/QmAs4CKj9NgunBM2BGsQlw9pnsUVuq72zvKE6
	/+JvpU5Jton+KbO4RUcLI1hC3Rj+ymQPO4OZoHAht4vDFUMWGA
X-Received: from pjn16.prod.google.com ([2002:a17:90b:5710:b0:3b3:ecb7:e53b])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:1802:b0:3b0:c11a:9026
 with SMTP id 98e67ed59e1d1-3b41c95fa0cmr39074256a91.55.1796183575196; Tue, 01
 Dec 2026 19:52:55 -0800 (PST)
Date: Wed,  2 Dec 2026 03:52:35 +0000
In-Reply-To: <20261202035248.1210026-1-jstultz@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202035248.1210026-8-jstultz@google.com>
Subject: [PATCH v34 07/14] sched/proxy: Avoid transient blocked_donor cycles
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>, 
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

If a lock cycle has been introduced, it is possible the
backwards pointing blocked_donor could be set to a similar cycle
before calling proxy_migrate_task()

So as we traverse the p->blocked_donor in preparation to migrate
the tasks, clear the blocked_donor value each step, so we only
visit each node once.

Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Thomas Gleixner <tglx@linutronix.de>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: Suleiman Souhlal <suleiman@google.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Metin Kaya <Metin.Kaya@arm.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Zimuzo Ezeozue <zezeozue@google.com>
Cc: Waiman Long <longman@redhat.com>
Cc: Boqun Feng <boqun.feng@gmail.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Joel Fernandes <joelagnelf@nvidia.com>
Cc: Qais Yousef <qyousef@layalina.io>
Cc: Xuewen Yan <xuewen.yan94@gmail.com>
Cc: kuyo chang <kuyo.chang@mediatek.com>
Cc: hupu <hupu.gm@gmail.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
Cc: zhidao su (Xiaomi) <soolaugust@gmail.com>
Cc: Hui Su <sh_def@163.com>
Cc: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Cc: kernel-team@android.com
---
 kernel/sched/core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 17871c8a5ab30..6a9fec7a26f67 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7050,7 +7050,11 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
 	 * before we release the lock.
 	 */
 	proxy_resched_idle(rq);
-	for (; p; p = READ_ONCE(p->blocked_donor)) {
+	while (p && task_on_rq_queued(p)) {
+		struct task_struct *next = READ_ONCE(p->blocked_donor);
+
+		/* clear blocked_donor so we can't end up in cycles */
+		WRITE_ONCE(p->blocked_donor, NULL);
 		WARN_ON(p == rq->curr);
 		deactivate_task(rq, p, DEQUEUE_NOCLOCK);
 		proxy_set_task_cpu(p, target_cpu);
@@ -7060,6 +7064,7 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
 		 * we hold the rq_lock.
 		 */
 		list_add(&p->se.group_node, &migrate_list);
+		p = next;
 	}
 	proxy_release_rq_lock(rq, rf);
 
-- 
2.56.1.911.g883d8bcb20-goog

