Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740379;
	b=tigfS560sG1WVUx5KbezBAVSNJ01L3HWiOJZqvk8YYKGj4nSQyEVohhSBu6tWWsvFQea
	 AJ6LzrwGWJxgddq3mZHQz1kTvu5kavfV9WDq2VtzP9GGueATcHbU7HUpwfwcCLS1YWeZG
	 I6IuboNwiOkd08iRDix6GkKFFX/5m7aDg1BtkelP6gW3RSHSx63uVLuAzbyBvaqKUtb9e
	 EVPLBvDA0HSARjMHSVbyYNE8wuhOMXtJONnYRROzx3h05uFJrFO4krKCOlf6FOyJHLKwR
	 yQoggCvdAOS68sDwtQW+q1jjvlHYt23MhORZ7zJD4qc5BMiWKiznmwQ12O8SaT8qzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740379;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=augEyXdDhBCg9pJczU/Fyl0FJSQ+H5VQ4w/xfqC/4Yc=;
	b=naldgVPTtD0Ya57vnZQBJYiyX875PsNmr3vfl6n3lm0VawwgHRJLDaX3SsYZITBHzMEW
	 eL1tEfiF7VYbCvq520q2G5aGfXwOO6uiZltq2qHeyoH4BJ1A4V/UlKDG7zxhKXTo7ieJI
	 PeQk0hyFfS4s9+SwFK/UPUYsapjrou69TGSims+sTBzOR2bvVsYccsv8tkNM1jpjntn35
	 Y+X6WJfXcjsBXxG4MP3d55qsFaAwd1Qq/uLQYadtNUh+ABRmWYx3HdcrWZPbzE/dQAGtX
	 oQ3o2rY/qfEiEwPyBGZ/tmYFot9CT2ScZXy89Nu6bp3S45/I8G6QStQgxq+hw4Bp7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QUjCFzP4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fGHHrKRJ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF4C606A31D;
	Tue,  8 Dec 2026 14:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QUjCFzP4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=fGHHrKRJ
Date: Tue, 08 Dec 2026 14:32:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796740376;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=augEyXdDhBCg9pJczU/Fyl0FJSQ+H5VQ4w/xfqC/4Yc=;
	b=QUjCFzP4qtGNpA6OWzL/x6AL5xiyhpdioCBkJ3Ey9F0CosxieaSE+aCtrBLLtoO2r/qP5k
	zWNK1tSxfhmQb8tqnwdA81jPXFbh/DaT4Rbs3VlvLoAcgJqKg/VbId3+utydQDF+cT2z+7
	9Fv6cYVorLEZZ/STwwXMk+0pUu19ubLHGiCba/0F2fcE/xcfzkdwJtCwpXWpcM3INWI20n
	MloAh0rsy0rI87W+ZFxp3Eji86uAg7JH5+BaVmuts8a5kTkI3ePjjiuFF3qDjKp7OWzscW
	gcIhIc37QOcA66lxiUUkJBJMzelCvLGac8v0v2bIDOrYQJVs2kbjG7Lq5WamiQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796740376;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=augEyXdDhBCg9pJczU/Fyl0FJSQ+H5VQ4w/xfqC/4Yc=;
	b=fGHHrKRJP4/7/XprOgf+NvgAGSt/IeLJr/o8o60WBxj/zFz8rrxZtAH0vrgRLIIZCtWYql
	6SHB0jhNE90C0wBA==
From: "tip-bot2 for Lorenzo Stoakes (ARM)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/core] locking/rwsem: Don't let readers retain the lock
 past a queued writer
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, Waiman Long <longman@redhat.com>,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
References:
 <20261126-rwsem-dont-steal-from-queued-writer-v2-1-9772914de49e@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179674037466.2286038.17262230445666903328.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/core branch of tip:

Commit-ID:     366f9b2ba4bc7087c302c50b39f994962b759ccb
Gitweb:        https://git.kernel.org/tip/366f9b2ba4bc7087c302c50b39f994962b7=
59ccb
Author:        Lorenzo Stoakes (ARM) <ljs@kernel.org>
AuthorDate:    Thu, 26 Nov 2026 22:14:43=20
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 15:26:19 +01:00

locking/rwsem: Don't let readers retain the lock past a queued writer

Since commit 1a728dff855a ("locking/rwsem: Enable reader optimistic lock
stealing"), a racing read lock can steal an rwsem from under a queued
writer whose handoff timeout hasn't expired yet.

This is most problematic when an rwsem read lock is released then
reacquired in order to relieve lock contention, as instead it will simply
have the lock handed right back to it ahead of the intended beneficiary.

Naturally, this behaviour rather defeats the object of doing this kind of
thing, so this is less than ideal.

Fix this by updating the optimistic read lock stealing code in
rwsem_down_read_slowpath() to explicitly check whether the first queued
lock is a waiting writer and the rwsem was last held by a reader, and to
not allow the theft if so.

This still permits reader stealing if a writer last held the lock, as
failing to do so can starve readers in favour of writers. This maintains
fairness.

When a steal is disallowed, keep the existing sem->wait_lock held when
jumping to the queue code to avoid useless lock acquisition/release.

Also update the comment describing optimistic read lock acquisition
conditions to include this newly introduced behaviour.

Care is taken to ensure correct ordering of lock acquisition, lock waking
and marking the lock reader-owned.

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Reviewed-by: Waiman Long <longman@redhat.com>
Link: https://patch.msgid.link/20261126-rwsem-dont-steal-from-queued-writer-v=
2-1-9772914de49e@kernel.org
---
 kernel/locking/rwsem.c | 50 ++++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180a..828b271 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -59,7 +59,9 @@
  * A fast path reader optimistic lock stealing is supported when the rwsem
  * is previously owned by a writer and the following conditions are met:
  *  - rwsem is not currently writer owned
- *  - the handoff isn't set.
+ *  - the handoff isn't set
+ *  - a writer isn't at the head of the wait queue while the rwsem was last
+ *    held by a reader.
  */
 #define RWSEM_READER_OWNED	(1UL << 0)
 #define RWSEM_NONSPINNABLE	(1UL << 1)
@@ -1016,49 +1018,57 @@ static inline void rwsem_cond_wake_waiter(struct rw_s=
emaphore *sem, long count,
 static struct rw_semaphore __sched *
 rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int =
state)
 {
-	long adjustment =3D -RWSEM_READER_BIAS;
+	bool reader_owned =3D atomic_long_read(&sem->owner) & RWSEM_READER_OWNED;
 	long rcnt =3D (count >> RWSEM_READER_SHIFT);
+	long adjustment =3D -RWSEM_READER_BIAS;
 	struct rwsem_waiter waiter, *first;
 	DEFINE_WAKE_Q(wake_q);
=20
 	/*
-	 * To prevent a constant stream of readers from starving a sleeping
-	 * writer, don't attempt optimistic lock stealing if the lock is
-	 * very likely owned by readers.
-	 */
-	if ((atomic_long_read(&sem->owner) & RWSEM_READER_OWNED) &&
-	    (rcnt > 1) && !(count & RWSEM_WRITER_LOCKED))
-		goto queue;
-
-	/*
 	 * Reader optimistic lock stealing.
 	 */
 	if (!(count & (RWSEM_WRITER_LOCKED | RWSEM_FLAG_HANDOFF))) {
-		rwsem_set_reader_owned(sem);
-		lockevent_inc(rwsem_rlock_steal);
-
 		/*
-		 * Wake up other readers in the wait queue if it is
-		 * the first reader.
+		 * To prevent a constant stream of readers from starving a
+		 * sleeping writer, don't attempt optimistic lock stealing if
+		 * the lock is very likely owned by readers.
 		 */
+		if (reader_owned && rcnt > 1)
+			goto queue;
+
 		if ((rcnt =3D=3D 1) && (count & RWSEM_FLAG_WAITERS)) {
 			raw_spin_lock_irq(&sem->wait_lock);
-			if (sem->first_waiter)
-				rwsem_mark_wake(sem, RWSEM_WAKE_READ_OWNED,
-						&wake_q);
+			first =3D sem->first_waiter;
+			/*
+			 * If a reader last held this lock, let a queued writer
+			 * take precedence to avoid writer starvation.
+			 */
+			if (reader_owned && first &&
+			    first->type =3D=3D RWSEM_WAITING_FOR_WRITE)
+				goto queue_locked;
+
+			rwsem_set_reader_owned(sem);
+			/* If first reader, wake other readers in queue. */
+			if (first)
+				rwsem_mark_wake(sem, RWSEM_WAKE_READ_OWNED, &wake_q);
 			raw_spin_unlock_irq(&sem->wait_lock);
 			wake_up_q(&wake_q);
+		} else {
+			rwsem_set_reader_owned(sem);
 		}
+
+		lockevent_inc(rwsem_rlock_steal);
 		return sem;
 	}
=20
 queue:
+	raw_spin_lock_irq(&sem->wait_lock);
+queue_locked:
 	waiter.task =3D current;
 	waiter.type =3D RWSEM_WAITING_FOR_READ;
 	waiter.timeout =3D jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set =3D false;
=20
-	raw_spin_lock_irq(&sem->wait_lock);
 	first =3D sem->first_waiter;
 	if (!first) {
 		/*
