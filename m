Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183575;
	b=PhPSzX3gn8t6BPsZHdMIcds/m7L1qb8vFkdJsDm8qy6er8FPagRpJFbDP4uL6EOaP/qB
	 wInUg//0vgB5wZoWGHrbLJluChyRh9cA+kTP5deGxwKaXmL5JzCsC35ul6UnMnf0XPTIm
	 tMJFb73T1bQJ8aIrugdSkqpHLVbiGMum46/gDPSSOxQaPI11XF+6jRjW/zcE3fzV/j2SF
	 wjeYlJcPvzaTVsCoxOYWsAnuitOTkeKw/R+Odi+nCSsJU0ihkFTgh5A1FB0TULutK9W/T
	 nWDQt719o+jreDr5RDLt8H/zL3vRqPEy3ipMyht7LWFM32t0Qj2tj21da7gD2m12rMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Y/EyYe5O5asuAwP0Fhq+nRSzA7v5aXSPP3mvSB8pV1k=;
	b=tloKW18fIjO8TKbeRH0mYKbrt1TW/ZNjcIZKzt6BLGUjqV5TYzSr81pifPR/p/OBcV9M
	 MZSKA5Me/QIzGwQVs+A2LHevakfPsDcpap8if4jLsdLBtHbIKUTtaODhd6wy4liQ8bCRE
	 pJggVRXyuFgyeAr67wQZJqufVrEWtDEQbRVbFF24jDmuLg5OLY1m0173dnKJpsmYAi1ZD
	 7ZzrBVHmI1OawogjBXRbyHRnMIG1RXZ0A7l4G1wYI+NUhyVGxeEnEYz3/y/tUNzu9whsC
	 R9sorQNa57Ko1CRFQ7qeGDUKtIAIrrmuNQ+4hA8ew0kkK5KDPvhxvnDzOh5SBeQ4e9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oqN7tgbS;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B2A606A69F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B2A606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oqN7tgbS
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso8266816a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183575; x=1796788375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y/EyYe5O5asuAwP0Fhq+nRSzA7v5aXSPP3mvSB8pV1k=;
        b=oqN7tgbS7BC0nQatCkN2zolsjwfQqjZeUKsI1BoCamL8g58IdeDuF38b3oZ21r8Nso
         EWVDUK0eD8lF+TaoDMVmdgjEQMxy7Mox1Gf5uRPphmyMan8Nj0pvxfCw8Nqt2SI9BBeu
         PsXReJoDH6vIsY4jKdymyEo2Tk22XvV4fdczCoSTJa8HXLQSO5Uj7pLAnLpyE59CGij1
         5jrr2FM5S7mdJwjQMQKnKgN/J8WlIW+wrNU3MmysEDxJknIiz5uyCWKzFsHDpZCW8kSe
         5wShTqD7TLXu72BqHiFcDLr67fCfMSC/bV97sWEamA3Ev97Z8QFMB+ML6axxtHm5rATb
         b6eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183575; x=1796788375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/EyYe5O5asuAwP0Fhq+nRSzA7v5aXSPP3mvSB8pV1k=;
        b=fv1LNf7KzIj7fecPfI3aPCpCB8yBxK5U4Z6VchiI3KCJseAoruyJYbMdmTVEyCPOKi
         ShSKKjbzqNWJIvZeupbZzhRTML63G+0CVw6NhzvfM3p1KufvB7TXvlbbfyEytDsxfJfS
         DksIqhSW+qqOG/On/+jQrRwYrqrOM7xkDGTd5yKRXg0SryKgmCC1za0wpCe0ljbfbnoE
         sbzYgDuWrOAHK1Xyyi8JzRK22BUhlxvcivqAezMTXUCsLwJzsc27sVYdpVrZD47/k9cb
         VScZtetww/D0jwku51hcf3eGknYjdPBJUNwNDq3RIxtrb6YY6931VuEQS27qR5ULcUYP
         27bg==
X-Gm-Message-State: APuU4Z8Ia85s3Pfc8rwtczcm/qVf+5FnQx5GFgL/2VHxedua+zcP+gFp
	Yw2pygLRsU0ixtNMWYYcZDuQr25RmFmfm5w+0XTCH1wVt1ZymHlAWIC1eqlbsLLjQhO9zke7I9H
	P9g65T3xJ6V/CiZi1M63mZ4UBFW1noMmyUsRfXPnrBE656xBuCM78qxirla3EHMF4pFuhzIQt/h
	TtWcIHdpa9qgCFHs0pA1kMnfVcyyh3HG0EwijATsDqSd0p9jJZ
X-Received: from plbnc12.prod.google.com ([2002:a17:903:160c:b0:2eb:337a:cac])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:903:2b0f:b0:2f0:3278:706
 with SMTP id d9443c01a7336-2f03f181867mr362695365ad.54.1796183574446; Tue, 01
 Dec 2026 19:52:54 -0800 (PST)
Date: Wed,  2 Dec 2026 03:52:34 +0000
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
Message-ID: <20261202035248.1210026-7-jstultz@google.com>
Subject: [PATCH v34 06/14] sched/mutex: Use READ_ONCE/WRITE_ONCE for
 concurrent blocked_donor accesses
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

With Mathieu's change adding proxy_clear_curr_donor(), it is
able to clear curr->blocked_donor from a remote CPU under
rq->lock and curr->blocked_lock while curr is reading/writing
blocked_donor without holding the lock.

So switch the blocked_donor reads and writes to use
READ_ONCE/WRITE_ONCE.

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
 kernel/locking/mutex.c | 4 ++--
 kernel/sched/core.c    | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939cee957..5d9a88e925ab9 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -1009,7 +1009,7 @@ static noinline void __sched __mutex_unlock_slowpath(struct mutex *lock, unsigne
 		MUTEX_WARN_ON(__owner_task(owner) != current);
 		MUTEX_WARN_ON(owner & MUTEX_FLAG_PICKUP);
 
-		if (sched_proxy_exec() && current->blocked_donor) {
+		if (sched_proxy_exec() && READ_ONCE(current->blocked_donor)) {
 			/* force handoff if we have a blocked_donor */
 			owner = MUTEX_FLAG_HANDOFF;
 			break;
@@ -1045,7 +1045,7 @@ static noinline void __sched __mutex_unlock_slowpath(struct mutex *lock, unsigne
 			if (next_lock == lock) {
 				next = get_task_struct(donor);
 				__clear_task_blocked_on(next, lock);
-				current->blocked_donor = NULL;
+				WRITE_ONCE(current->blocked_donor, NULL);
 			}
 			raw_spin_unlock(&donor->blocked_lock);
 		}
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ff85346a9c49d..17871c8a5ab30 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7050,7 +7050,7 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
 	 * before we release the lock.
 	 */
 	proxy_resched_idle(rq);
-	for (; p; p = p->blocked_donor) {
+	for (; p; p = READ_ONCE(p->blocked_donor)) {
 		WARN_ON(p == rq->curr);
 		deactivate_task(rq, p, DEQUEUE_NOCLOCK);
 		proxy_set_task_cpu(p, target_cpu);
@@ -7225,7 +7225,7 @@ find_proxy_task(struct rq *rq, struct task_struct *donor, struct rq_flags *rf)
 		 * rq, therefore holding @rq->lock is sufficient to
 		 * guarantee its existence, as per ttwu_remote().
 		 */
-		owner->blocked_donor = p;
+		WRITE_ONCE(owner->blocked_donor, p);
 	}
 	WARN_ON_ONCE(owner && !owner->on_rq);
 
@@ -7393,7 +7393,7 @@ static void __sched notrace __schedule(int sched_mode)
 		struct task_struct *prev_donor = rq->donor;
 
 		rq_set_donor(rq, next);
-		next->blocked_donor = NULL;
+		WRITE_ONCE(next->blocked_donor, NULL);
 		if (unlikely(next->is_blocked)) {
 			next = find_proxy_task(rq, next, &rf);
 			if (!next) {
-- 
2.56.1.911.g883d8bcb20-goog

