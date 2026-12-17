Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527338;
	b=XaAIX8YruB/lxz5cu/rzFUMSfQfEC2E5jMRnTqHGgFm80bjr1Zn3GreKOpNbPcs3d9mU
	 PARufxAfPBbg30dXCCmDPDlyMwTRyMiVzgqOD3UwO2pTADNBSf1LLPaPOQrMJuPENp6j0
	 SmbKE310GXoTJjW7n7WhykIH+hsZhj+N8JamGjlpGPFPgFxcpiiEPycJmcAiuYX/G8XIV
	 uzeWwsH8pek72P2cmBsu4beZKRO9z2t8KZYmSQpwn9TdxxlRat9igEzRnIMOQfmvDJRfz
	 KG9ZhHrFyfNgM/ob/YLJi97gubYYfCAxvT+FyHB1Mggd3JJ4Vs2m4PYM97jaltqG3lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
	b=hMae0RZD3FXoTy/Kaz9wbWtKqGswz9RKqEioMkTiXD27UXNeAquYq4B6hdKCdlbfHquJ
	 uCO5VOVN6CxhJGtQr+Zs/XxpKOmEln9tOuG/4E1cL6xStkPLEaoEO1RBswJB82IBxmSa9
	 Up/AkMkkxUZo1lNf7y1Xz4ISK+8rpLIpbNlFZaG0bqxcwOWZmc+jonXt/CSz9if3jrwdG
	 a3emsaY+Ugv8y4H9QL6NMavIK8oin/hFrKUmraRsojYw493pJaLd50odXK28hDN/s1N9v
	 XJpTGTl39/i5LD8eLbBRbNu/ZoWQ9sGx2c8PicaAR3skSU1qv369bJ5LtInhziQJv2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YNrcT93d;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B59606A6AF
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B59606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--penghuang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YNrcT93d
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-72738a1bea3so705697eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527336; x=1798132136; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
        b=YNrcT93dEWsNIFlg2EVYykdPFyqLsF9twAt3rVOTBJ7TWHZH4kIO1KyXQXtJkF5esy
         IeSPioBXPyZuUBOrdoK4fv9rEz3HNBfwy4QE5/U0wJHao5AuGvZV++e6nX9oT3hIWun8
         U4YCKLrSi5rpAiu+cH+F3uYIJl8jBoarh2FSaC6wF1wqdCfmcF8L/E2dnGaqCZIa5w1I
         C0q6fh4HQ9Rru3XHChZwOsElt51kJMVZzGsyHoPA0g84paOVK1gK6L64kat+RNJNiDRL
         UwuMWqb+lr49sVMeCI6MvpJdqhswuvBoaOBvq+5dFtsB6f8dYaeEW/0INctTDikNtgKp
         yQUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527336; x=1798132136;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOZCoAD+aGRhu4q7Y1pSNljZ3zRjGWbSX9iohk7/+Zc=;
        b=2A986gUggbBsa9Nnw2QRiermtzPbSKGHtXvvrUA1xNgZi8o7coPG7k3HQxc5LKke9C
         ZnS8FSch76Jq6Ev/2nrRcVqEhyi7Qb+hI9PIxcm1qlhO73+Ftwt5sWCP9Qh/7cFMXBCq
         tPU9/ExIUjsQ+AocRtUxv2Tv7vdTDOcuY5AbF8rxd5d3udQEfAFVgDjpGocby1MFQs8O
         gh5fn40t1dwaDgIbTFw24S+Xsng4m9skzM7bxSAIkaoSTpt/Z8XF80IStOAZ2lXt7jxz
         +xF4TpXBd0U83pfVPyKnWUzG8dSNkEwifU9BSVVUhczOfJaWwauP8ZEyYgE+DBXM2DA8
         oV4w==
X-Forwarded-Encrypted: i=1; AL+hErFm2r/lwpv4jqPfMQqFu3FHsj565I1ZnnFQIgfqUVKr6TTw8S7kRZ7IgQg32d12cSyrNnFAxV9SHFrLXOk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0128lFqw2P69tHVGGIR4eYBj75UIPHs7RiCNdwMqFxiy1p8St
	eGAbSW8dXYGQLRUV0x0j3PvRMJo3Jcy4jwTTyvlYlQo07KQws4TTza0tCIU2GL2SemxHSX0L2vV
	0foZIcLk3WhEBMimURQ==
X-Received: from oobhz13-n2.prod.google.com ([2002:a05:6820:4d4d:20b0:71a:ef5f:73d])
 (user=penghuang job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:d418:0:b0:714:b51d:f512 with SMTP id 006d021491bc7-725d542ebb0mr1533693eaf.17.1797527336249;
 Thu, 17 Dec 2026 09:08:56 -0800 (PST)
Date: Thu, 17 Dec 2026 09:08:42 -0800
In-Reply-To: <20261217170850.3003141-1-penghuang@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170850.3003141-1-penghuang@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217170850.3003141-4-penghuang@google.com>
Subject: [RFC PATCH v3 3/6] locking/rwsem: Publish the top waiter priority
From: Peng Huang <penghuang@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Waiman Long <longman@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	John Stultz <jstultz@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Christoph Hellwig <hch@infradead.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-btrfs@vger.kernel.org, Peng Huang <penghuang@google.com>
Content-Type: text/plain; charset="UTF-8"

Holders need to know how urgent their waiters are without walking the
wait list.  Pack the top waiter priority into sem->count bits 3..8
(encoded as MAX_PRIO - prio, 0 = no demand) and expose
rwsem_top_waiter_prio(), shifting the reader count up by one bit so
struct rw_semaphore stays 32 bytes (54 reader bits on 64-bit, 22 on
32-bit).

Each waiter samples its priority before taking wait_lock: RT/DL
waiters cap at MAX_RT_PRIO (nice -20) and SCHED_IDLE waiters ask for
no boost.  The field is maintained under wait_lock alongside existing
sem->count updates; rwsem_mark_wake() tracks skipped writers in pass
1 to avoid a second scan when it reaches the tail, and
rwsem_waiter_prio_recalc_delta() stops on the first remaining match
and caps scans at 64 waiters so IRQ-off wait_lock hold time stays
bounded.  Nothing reads it yet.

Signed-off-by: Peng Huang <penghuang@google.com>
---
 include/linux/rwsem.h  |  31 ++++++
 kernel/locking/rwsem.c | 245 ++++++++++++++++++++++++++++++++++++++---
 2 files changed, 259 insertions(+), 17 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 4bd533bc74f4..9385a721ddcd 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -16,6 +16,9 @@
 #include <linux/atomic.h>
 #include <linux/err.h>
 #include <linux/cleanup.h>
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#include <linux/sched/prio.h>
+#endif
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 # define __RWSEM_DEP_MAP_INIT(lockname)			\
@@ -87,6 +90,34 @@ static inline void rwsem_assert_held_write_nolockdep(const struct rw_semaphore *
 	WARN_ON(!(atomic_long_read(&sem->count) & RWSEM_WRITER_LOCKED));
 }
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Top waiter priority packed into sem->count bits 3..8: 0 = MAX_PRIO,
+ * 1..NICE_WIDTH = MAX_PRIO - prio (no extra struct rw_semaphore bytes).
+ */
+#define RWSEM_BOOST_PRIO_SHIFT	3
+#define RWSEM_BOOST_PRIO_BITS	6
+#define RWSEM_BOOST_PRIO_MASK	(((1UL << RWSEM_BOOST_PRIO_BITS) - 1) << \
+				 RWSEM_BOOST_PRIO_SHIFT)
+
+/**
+ * rwsem_top_waiter_prio - Priority of the most urgent waiter on @sem
+ * @sem: the rw_semaphore
+ *
+ * Lockless snapshot; RT and deadline waiters count as MAX_RT_PRIO.
+ *
+ * Return: the lowest waiter priority, or MAX_PRIO if no waiter asks
+ * for a boost.
+ */
+static inline int rwsem_top_waiter_prio(const struct rw_semaphore *sem)
+{
+	unsigned long count = atomic_long_read(&sem->count);
+
+	return MAX_PRIO - ((count & RWSEM_BOOST_PRIO_MASK) >>
+			   RWSEM_BOOST_PRIO_SHIFT);
+}
+#endif
+
 /* Common initializer macros and functions */
 
 #ifdef CONFIG_DEBUG_RWSEMS
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index dbad91bb6f47..15275a0822ed 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -274,6 +274,13 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
  * Bits 8-30 - 23-bit reader count
  * Bit  31   - read fail bit
  *
+ * With CONFIG_RWSEM_SCHED_BOOST, bits 3-8 hold the priority of the
+ * most urgent waiter (see rwsem_top_waiter_prio()) and the reader
+ * count starts at bit 9: 54 bits on 64-bit, 22 bits on 32-bit.  Like
+ * the handoff bit, the priority bits only change with wait_lock held.
+ * They are non-zero only while the waiters present bit is set and are
+ * cleared by the same atomic operation.
+ *
  * It is not likely that the most significant bit (read fail bit) will ever
  * be set. This guard bit is still checked anyway in the down_read() fastpath
  * just in case we need to use up more of the reader bits for other purpose
@@ -296,7 +303,12 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
 #define RWSEM_FLAG_HANDOFF	(1UL << 2)
 #define RWSEM_FLAG_READFAIL	(1UL << (BITS_PER_LONG - 1))
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+#define RWSEM_READER_SHIFT	(RWSEM_BOOST_PRIO_SHIFT + RWSEM_BOOST_PRIO_BITS)
+#else
+#define RWSEM_BOOST_PRIO_MASK	0UL
 #define RWSEM_READER_SHIFT	8
+#endif
 #define RWSEM_READER_BIAS	(1UL << RWSEM_READER_SHIFT)
 #define RWSEM_READER_MASK	(~(RWSEM_READER_BIAS - 1))
 #define RWSEM_WRITER_MASK	RWSEM_WRITER_LOCKED
@@ -304,6 +316,13 @@ static inline bool __rwsem_boost_untrack(struct rw_semaphore *sem)
 #define RWSEM_READ_FAILED_MASK	(RWSEM_WRITER_MASK|RWSEM_FLAG_WAITERS|\
 				 RWSEM_FLAG_HANDOFF|RWSEM_FLAG_READFAIL)
 
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+static_assert(NICE_WIDTH < (1UL << RWSEM_BOOST_PRIO_BITS));
+static_assert((RWSEM_BOOST_PRIO_MASK &
+	       (RWSEM_WRITER_LOCKED | RWSEM_FLAG_WAITERS |
+		RWSEM_FLAG_HANDOFF | RWSEM_READER_MASK)) == 0);
+#endif
+
 /*
  * All writes to owner are protected by WRITE_ONCE() to make sure that
  * store tearing can't happen as optimistic spinners may read and use
@@ -516,6 +535,10 @@ struct rwsem_waiter {
 	struct list_head list;
 	struct task_struct *task;
 	enum rwsem_waiter_type type;
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+	/* Fits in the 4-byte padding hole after @type on 64-bit. */
+	u8 boost_prio;
+#endif
 	unsigned long timeout;
 	bool handoff_set;
 };
@@ -526,6 +549,174 @@ enum rwsem_wake_type {
 	RWSEM_WAKE_READ_OWNED	/* Waker thread holds the read lock */
 };
 
+static inline
+struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
+				 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	struct rwsem_waiter *next = list_first_entry(&waiter->list,
+						     struct rwsem_waiter, list);
+	if (next == sem->first_waiter)
+		return NULL;
+	return next;
+}
+
+#ifdef CONFIG_RWSEM_SCHED_BOOST
+/*
+ * Sample current's priority for boost decisions before taking
+ * wait_lock, so recalc never chases w->task.  SCHED_IDLE ranks below
+ * nice 19 unless PI-boosted into RT, and nice -20 caps it to protect
+ * RT/DL.
+ */
+static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
+{
+	int prio;
+
+	waiter->boost_prio = MAX_PRIO;
+	if (!static_branch_likely(&rwsem_boost_key))
+		return;
+
+	prio = READ_ONCE(current->prio);
+	if (READ_ONCE(current->policy) == SCHED_IDLE && prio >= MAX_RT_PRIO)
+		prio = MAX_PRIO;
+	waiter->boost_prio = max_t(int, prio, MAX_RT_PRIO);
+}
+
+static inline unsigned long
+rwsem_waiter_prio_bits(const struct rwsem_waiter *waiter)
+{
+	return (unsigned long)(MAX_PRIO - waiter->boost_prio) <<
+	       RWSEM_BOOST_PRIO_SHIFT;
+}
+
+/*
+ * Return the sem->count delta that publishes @waiter's priority, or 0
+ * if it does not outrank the queued waiters.  The published value is
+ * the maximum over the queue; wait_lock serializes all its updates.
+ */
+static inline long
+rwsem_waiter_prio_add_delta(struct rw_semaphore *sem,
+			    const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	unsigned long cur_bits, new_bits;
+
+	cur_bits = atomic_long_read(&sem->count) & RWSEM_BOOST_PRIO_MASK;
+	new_bits = rwsem_waiter_prio_bits(waiter);
+	if (new_bits <= cur_bits)
+		return 0;
+	return (long)(new_bits - cur_bits);
+}
+
+#define RWSEM_PRIO_RECALC_LIMIT	64
+
+/*
+ * Waiters whose best encoded priority is @gone_bits left while others
+ * remain.  Only losing a top waiter can lower the published maximum,
+ * so stop at the first remaining waiter that still matches (or beats)
+ * @top_bits.  Scan from @start with @bits already accumulated from
+ * earlier remaining waiters, capping at RWSEM_PRIO_RECALC_LIMIT nodes
+ * under wait_lock: if capped, publish the max of the scanned prefix so
+ * @top_bits never stays pinned stale, and allow later rescans to raise
+ * it back if a higher-priority waiter enters the prefix.
+ * Return the sem->count delta relative to @cur_count.
+ */
+static long rwsem_waiter_prio_recalc_delta(struct rw_semaphore *sem,
+					   long cur_count,
+					   unsigned long gone_bits,
+					   struct rwsem_waiter *start,
+					   unsigned long bits)
+	__must_hold(&sem->wait_lock)
+{
+	unsigned long top_bits = cur_count & RWSEM_BOOST_PRIO_MASK;
+	struct rwsem_waiter *w;
+	int scanned = 0;
+
+	if (top_bits == 0 || gone_bits < top_bits) {
+		/*
+		 * O(1) check of the new head waiter heals @top_bits if a
+		 * prior capped scan dropped it below a waiter that now
+		 * reached the front (including after 64 SCHED_IDLE waiters).
+		 */
+		unsigned long first_bits =
+			rwsem_waiter_prio_bits(sem->first_waiter);
+
+		if (first_bits > top_bits)
+			return (long)first_bits - (long)top_bits;
+		return 0;
+	}
+
+	for (w = start; w && bits < top_bits; w = next_waiter(sem, w)) {
+		if (++scanned > RWSEM_PRIO_RECALC_LIMIT)
+			break;
+		bits = max(bits, rwsem_waiter_prio_bits(w));
+	}
+	return (long)bits - (long)top_bits;
+}
+
+/* Publish @waiter's priority if it outranks the queued waiters. */
+static inline void rwsem_waiter_prio_add(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	long delta = rwsem_waiter_prio_add_delta(sem, waiter);
+
+	if (delta != 0)
+		atomic_long_add(delta, &sem->count);
+}
+
+/* Republish the top priority after @waiter left; others remain. */
+static inline void rwsem_waiter_prio_del(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+	__must_hold(&sem->wait_lock)
+{
+	long delta;
+
+	delta = rwsem_waiter_prio_recalc_delta(sem,
+					       atomic_long_read(&sem->count),
+					       rwsem_waiter_prio_bits(waiter),
+					       sem->first_waiter, 0);
+	if (delta != 0)
+		atomic_long_add(delta, &sem->count);
+}
+#else
+static inline void rwsem_waiter_init_prio(struct rwsem_waiter *waiter)
+{
+}
+
+static inline unsigned long
+rwsem_waiter_prio_bits(const struct rwsem_waiter *waiter)
+{
+	return 0;
+}
+
+static inline long
+rwsem_waiter_prio_add_delta(struct rw_semaphore *sem,
+			    const struct rwsem_waiter *waiter)
+{
+	return 0;
+}
+
+static inline long rwsem_waiter_prio_recalc_delta(struct rw_semaphore *sem,
+						  long cur_count,
+						  unsigned long gone_bits,
+						  struct rwsem_waiter *start,
+						  unsigned long bits)
+{
+	return 0;
+}
+
+static inline void rwsem_waiter_prio_add(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+{
+}
+
+static inline void rwsem_waiter_prio_del(struct rw_semaphore *sem,
+					 const struct rwsem_waiter *waiter)
+{
+}
+#endif
+
 /*
  * The typical HZ value is either 250 or 1000. So set the minimum waiting
  * time to at least 4ms or 1 jiffy (if it is higher than 4ms) in the wait
@@ -555,6 +746,7 @@ bool __rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
 						     struct rwsem_waiter, list);
 	}
 	list_del(&waiter->list);
+	rwsem_waiter_prio_del(sem, waiter);
 
 	return true;
 }
@@ -573,22 +765,11 @@ rwsem_del_waiter(struct rw_semaphore *sem, struct rwsem_waiter *waiter)
 	lockdep_assert_held(&sem->wait_lock);
 	if (__rwsem_del_waiter(sem, waiter))
 		return true;
-	atomic_long_andnot(RWSEM_FLAG_HANDOFF | RWSEM_FLAG_WAITERS, &sem->count);
+	atomic_long_andnot(RWSEM_FLAG_HANDOFF | RWSEM_FLAG_WAITERS |
+			   RWSEM_BOOST_PRIO_MASK, &sem->count);
 	return false;
 }
 
-static inline
-struct rwsem_waiter *next_waiter(const struct rw_semaphore *sem,
-				 const struct rwsem_waiter *waiter)
-	__must_hold(&sem->wait_lock)
-{
-	struct rwsem_waiter *next = list_first_entry(&waiter->list,
-						     struct rwsem_waiter, list);
-	if (next == sem->first_waiter)
-		return NULL;
-	return next;
-}
-
 /*
  * handle the lock release when processes blocked on it that can now run
  * - if we come here from up_xxxx(), then the RWSEM_FLAG_WAITERS bit must
@@ -609,6 +790,7 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 {
 	struct rwsem_waiter *waiter, *next;
 	long oldcount, woken = 0, adjustment = 0;
+	unsigned long woken_bits = 0, rem_bits = 0;
 	struct list_head wlist;
 
 	lockdep_assert_held(&sem->wait_lock);
@@ -704,10 +886,13 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 	INIT_LIST_HEAD(&wlist);
 	do {
 		next = next_waiter(sem, waiter);
-		if (waiter->type == RWSEM_WAITING_FOR_WRITE)
+		if (waiter->type == RWSEM_WAITING_FOR_WRITE) {
+			rem_bits = max(rem_bits, rwsem_waiter_prio_bits(waiter));
 			continue;
+		}
 
 		woken++;
+		woken_bits = max(woken_bits, rwsem_waiter_prio_bits(waiter));
 		list_move_tail(&waiter->list, &wlist);
 		if (sem->first_waiter == waiter)
 			sem->first_waiter = next;
@@ -731,13 +916,27 @@ static void rwsem_mark_wake(struct rw_semaphore *sem,
 		adjustment -= RWSEM_FLAG_WAITERS;
 		if (oldcount & RWSEM_FLAG_HANDOFF)
 			adjustment -= RWSEM_FLAG_HANDOFF;
+		adjustment -= oldcount & RWSEM_BOOST_PRIO_MASK;
 	} else if (woken) {
+		unsigned long top_bits = oldcount & RWSEM_BOOST_PRIO_MASK;
+
 		/*
 		 * When we've woken a reader, we no longer need to force
 		 * writers to give up the lock and we can clear HANDOFF.
 		 */
 		if (oldcount & RWSEM_FLAG_HANDOFF)
 			adjustment -= RWSEM_FLAG_HANDOFF;
+		if (next)
+			rem_bits = max(rem_bits,
+				       rwsem_waiter_prio_bits(sem->first_waiter));
+		if (!next || rem_bits > top_bits)
+			adjustment += (long)rem_bits - (long)top_bits;
+		else if (rem_bits < top_bits)
+			adjustment += rwsem_waiter_prio_recalc_delta(sem,
+								     oldcount,
+								     woken_bits,
+								     next,
+								     rem_bits);
 	}
 
 	if (adjustment)
@@ -840,7 +1039,8 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 			new &= ~RWSEM_FLAG_HANDOFF;
 
 			if (list_empty(&first->list))
-				new &= ~RWSEM_FLAG_WAITERS;
+				new &= ~(RWSEM_FLAG_WAITERS |
+					 RWSEM_BOOST_PRIO_MASK);
 		}
 	} while (!atomic_long_try_cmpxchg_acquire(&sem->count, &count, new));
 
@@ -855,13 +1055,19 @@ static inline bool rwsem_try_write_lock(struct rw_semaphore *sem,
 		return false;
 	}
 
+	/*
+	 * Publish ownership before __rwsem_del_waiter() so optimistic
+	 * spinners do not observe OWNER_NULL while wait-list priority
+	 * recalculation runs.
+	 */
+	rwsem_set_owner(sem);
+
 	/*
 	 * Have rwsem_try_write_lock() fully imply rwsem_del_waiter() on
 	 * success.
 	 */
 	__rwsem_del_waiter(sem, waiter);
 
-	rwsem_set_owner(sem);
 	return true;
 }
 
@@ -1240,6 +1446,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	waiter.type = RWSEM_WAITING_FOR_READ;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
+	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 	first = sem->first_waiter;
@@ -1264,6 +1471,7 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 	} else {
 		list_add_tail(&waiter.list, &first->list);
 	}
+	adjustment += rwsem_waiter_prio_add_delta(sem, &waiter);
 
 	/* we're now waiting on the lock, but no longer actively locking */
 	count = atomic_long_add_return(adjustment, &sem->count);
@@ -1340,6 +1548,7 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 	waiter.type = RWSEM_WAITING_FOR_WRITE;
 	waiter.timeout = jiffies + RWSEM_WAIT_TIMEOUT;
 	waiter.handoff_set = false;
+	rwsem_waiter_init_prio(&waiter);
 
 	raw_spin_lock_irq(&sem->wait_lock);
 
@@ -1348,6 +1557,7 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 		list_add_tail(&waiter.list, &first->list);
 		rwsem_cond_wake_waiter(sem, atomic_long_read(&sem->count),
 				       &wake_q);
+		rwsem_waiter_prio_add(sem, &waiter);
 		if (!wake_q_empty(&wake_q)) {
 			/*
 			 * We want to minimize wait_lock hold time especially
@@ -1360,7 +1570,8 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 	} else {
 		INIT_LIST_HEAD(&waiter.list);
 		sem->first_waiter = &waiter;
-		atomic_long_or(RWSEM_FLAG_WAITERS, &sem->count);
+		atomic_long_or(RWSEM_FLAG_WAITERS |
+			       rwsem_waiter_prio_bits(&waiter), &sem->count);
 	}
 
 	/* wait until we successfully acquire the lock */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

