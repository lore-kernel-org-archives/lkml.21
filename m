Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.120.193.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890609;
	b=Rf3GGjEod6RJ3i98gquwgRLtjLM0F8aEhNTSHguWU9p+QSfA8L+0BaL1Y0TSWoQDXudK
	 PrtLLXLsgcAl0NcjLiMEamFa/fAzMgev3X8BKxUIF5sl4K9VZ3fLLFTwHTvi/WA8tIuyP
	 qMCNGw9AlJdbLmtzs5kFqyzyZyTRJM8/nLeq+WUpvYQT4cUeoBv/SJUw/t+QF4EEeQ+AL
	 OssjF2Kh2eCHd0rrTU5PXH/NKg22leaUkcC5iBpVv1Vcs4kXCKPSQVhaGQM3D34CYg+Ad
	 77ds308JobNsgU+nv+d0Qjy8mrk2jNXAKcuC7Gmaogdqei1vRnD4/yXvl6PaFxCuc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890609;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBY/osW67FqyW0xfIFlHj4/qIuFringZCqRl+UQolCY=;
	b=nIXuPt7J9F+9b7xxrlJzuBtQje4Jsc5K64fcrQrjLJ5z4S5wK7v2SEgm102iHUk548Bk
	 O5u6RfT+t/5+sbJKPzyaOpd+pioKo30ENf5Zh0PzZYK9M1y2lunR9nOYueoQT+CUfo3wb
	 T3WuG0Pln+Eep5bROYOEzknKAgDAz6E9t6jxczVZ/k6U12ofXK0W0a/S2WID8EjCl8N+H
	 5zqjReMDbs+ZP5+vZFTRK1pBrerTHPboVLDZ47tTfbD/npvah3m66CTygAR0lYvhNEy1y
	 deFkbrp8CwTugNcQdn6n14AL1kSa+5ROD42PLDkno1SBNRrJ3OFPnwmTV9jeb7wwAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airmail.cc;
	spf=pass smtp.mailfrom=airmail.cc;
	dkim=pass header.d=airmail.cc header.i=@airmail.cc header.a=rsa-sha256 header.s=mail header.b="fJunZ1/K";
	arc=none smtp.remote-ip=37.120.193.123
Received: from mail.cock.li (mail.cock.li [37.120.193.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE47B606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE47B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airmail.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airmail.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=airmail.cc header.i=@airmail.cc header.a=rsa-sha256 header.s=mail header.b=fJunZ1/K
From: "M. Grove" <mgrove@airmail.cc>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=airmail.cc; s=mail;
	t=1797890599; bh=mPL5zGy7lLHGmRn1WdDYlGd9umBXKGG9nrv40S7oA8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fJunZ1/KEKzWMY8laeivrLVUarfBhgNQFWI03oaAePkUo0OsaNR2+5+3kHVnW3vLh
	 43JewBfbipY9VGQnUJq4XCtZtsCH+hwpYp+sKDg3129A3gJnyqTW5cfwlM74NnGsTZ
	 6XVq5jH1tbKPQOq1VbGng8yxSdJnuRF1PNhTh6v/ezbqAZldyjGqk/KAoocw8VhYWf
	 xJ+JIzhTo6fc8+BQQpaD+aV/2zcxXXcu1Njx2HiLCsGHmlj713BYeBRUX36qC3k2Vu
	 0XTlSj/Nn/w+eeKche/oaRpfXQxTIHB4rhAol+wqruUqX7r3+CjJs/SXMEf2xG5TEz
	 IpbFR3xzWLBJg==
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>
Subject: [PATCH v2] mm/filemap: queue non-exclusive folio waiters ahead of exclusive
Date: Mon, 21 Dec 2026 22:00:51 +0000
Message-ID: <179789045501.842117.5512830944167265831@airmail.cc>
In-Reply-To: <20261029194048.5faf664d805bff08d3001e29@linux-foundation.org>
References: <179296822701.680532.8543194155713536453@airmail.cc> <20261029194048.5faf664d805bff08d3001e29@linux-foundation.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

A task waiting on a locked folio can sleep forever even though the folio is
already unlocked, if it queued behind a task waiting to take the folio lock
itself.

When a folio is unlocked, folio_wake_bit() wakes its waiters with
__wake_up_common(..., nr_exclusive=1).  That function goes through the
waiters in queue order and stops as soon as it has woken one exclusive
waiter.  Exclusive waiters are the ones waiting for the folio lock (from
folio_lock()); non-exclusive waiters only wait for the unlock (shared
waiters, and the DROP waiters used by do_read_cache_folio() and
filemap_update_page(), which drop their reference to the folio before
sleeping).

folio_wait_bit_common() put every waiter at the back of the queue.  So if
an exclusive waiter was already queued, a non-exclusive waiter added after
it sat behind that stop point and was never visited: it was not woken, and
the waker never set its WQ_FLAG_WOKEN flag, even though the wakeup ran and
the folio became unlocked and uptodate.  The task stayed in uninterruptible
sleep (D state) in folio_wait_bit_common() until some later lock or unlock
of the same folio woke it; a fresh read of the page returned immediately in
the meantime.

How it is hit: a task adds a shared or DROP wait on a locked folio after
another task has already queued a folio_lock() wait on the same folio, and
the folio is then unlocked.  On x86-64 servers we saw reader threads stuck
in this wait while fresh reads of the same range answered in 4-108 ms; they
only progressed one page each time the same folio was locked and unlocked
again.

Measured with a temporary counter added to __wake_up_common(): after the
walk stops, it counts the matching non-exclusive waiters left behind.  On
an unmodified kernel one 10-minute userspace stress run counted 363 skipped
waiters; after changing the folio_wait_bit_common() site it counted 1, and
after also changing softleaf_entry_wait_on_locked() it counted 0.  A small
in-kernel test (one folio: one task holds the lock, an exclusive waiter
queues 50 ms later, a shared waiter 100 ms after that, then the lock is
released) counts 1 skipped waiter on the base kernel and 0 with this patch.
The counter and the test were only for measurement and are not part of the
patch.

Fix: keep exclusive waiters at the back as before (they keep their FIFO
order and are still woken one at a time), and put non-exclusive waiters at
the front.  Then the wake loop meets every non-exclusive waiter before it
can stop at an exclusive one.  This is done at the two places where
non-exclusive folio waiters are queued: folio_wait_bit_common() and
softleaf_entry_wait_on_locked().

Rebased onto mm-stable 68d9de88d78d.

Signed-off-by: M. Grove <mgrove@airmail.cc>
---
Answers to the review questions:

* What the bug is, how it is hit and how it was observed: see the commit
  message above.  A test kernel built from mm-stable 68d9de88d78d with the
  temporary counter and in-kernel test reports folio_skipped=1 on the base
  and folio_skipped=0 with this patch.

* syzbot report 9db0864859224b833108 ("INFO: task hung in read_cache_folio
  (6)"): no, this patch does not fix that report, and I am no longer
  claiming it does, so there is no Reported-by/Closes tag.  Its console log
  from the 2026-12-19 crash (arm64) shows that the reproducer's NBD server
  disconnected at t=43 s while four reads of nbd3's first page were in
  flight (read@0,1024,2048,3072, 1024 B each); with nbd's timeout set to 0
  the driver only prints "Possible stuck request ... Runtime 330 seconds"
  every 30 s and restarts its timer.  A read that never completes keeps its
  folio locked, so when udevd later scans the partition table,
  do_read_cache_folio() waits for a lock that those unfinished reads still
  hold.  That is a wait for I/O that never arrives, not the missed wakeup
  fixed here: in our bug the unlock has already happened, PG_locked is
  clear and the folio is uptodate, but the waiter was never woken.

* The 2026-10-26 series (now 8ccb6ded6a47 "mm/filemap: don't lose a folio
  lock wakeup to a signal", in 7.4-rc2 and in mm-stable): a different bug.
  There, an exclusive waiter leaves the wait loop on a fatal signal; if the
  unlock then happens before finish_wait(), the wakeup stops at that
  waiter, and the waiter returns -EINTR without taking the lock, so waiters
  behind it are not woken either.  Josef's fix retries taking the lock
  after finish_wait().  Our bug needs no signal and no such race: the
  non-exclusive waiter is put behind an exclusive waiter when it is queued,
  and the exclusive waiter is woken normally.  The test still counts 1
  skipped waiter on mm-stable 68d9de88d78d (which already has
  8ccb6ded6a47) and 0 with this patch.

* "#sys test": syzbot's #syz test email interface has been disabled since
  2026-11-11 (google/syzkaller issue 8122, still open), so I did not send
  one.

* Current mainline (after the wait-tail-only series merged for 7.5):
  __add_wait_queue() now adds at the back and the *_tail helpers are gone.
  There the same two places become: exclusive waiters use
  __add_wait_queue(), non-exclusive waiters use list_add(&wait->entry,
  &q->head).  That series' own comment in __wake_up_common() still says
  that non-exclusive waiters queued behind an exclusive waiter are not
  woken.  I can send that version if you prefer it against a rebased
  mm-stable.

 mm/filemap.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)
diff --git a/mm/filemap.c b/mm/filemap.c
index b529d7511cbd..d34d00a2ee26 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1295,8 +1295,18 @@ static inline int folio_wait_bit_common_timeout(struct folio *folio, int bit_nr,
 	 */
 	spin_lock_irq(&q->lock);
 	folio_set_waiters(folio);
-	if (!folio_trylock_flag(folio, bit_nr, wait))
-		__add_wait_queue_entry_tail(q, wait);
+	if (!folio_trylock_flag(folio, bit_nr, wait)) {
+		/*
+		 * A non-exclusive (shared/DROP) waiter must queue ahead of
+		 * exclusive folio_lock waiters: the nr_exclusive=1 wake walk
+		 * stops at the first exclusive match, so a non-exclusive
+		 * waiter behind one is never visited and never woken.
+		 */
+		if (behavior == EXCLUSIVE)
+			__add_wait_queue_entry_tail(q, wait);
+		else
+			__add_wait_queue(q, wait);
+	}
 	spin_unlock_irq(&q->lock);
 
 	/*
@@ -1451,7 +1461,7 @@ void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *ptl)
 	spin_lock_irq(&q->lock);
 	folio_set_waiters(folio);
 	if (!folio_trylock_flag(folio, PG_locked, wait))
-		__add_wait_queue_entry_tail(q, wait);
+		__add_wait_queue(q, wait);
 	spin_unlock_irq(&q->lock);
 
 	/*

