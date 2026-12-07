Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637785;
	b=ejx/dZrcEx/IexZdIMfYs+f4BaLxgohuxX0fHj4aqBSwkW8rW/VEvGdY+PLtHHCx1Ayw
	 tlRz441/BRF995PMrl9hjHP+VTrpbEn4Wdb3g1tEVv5Sh2eU1kx1ZIVRmoe5iutLshX/L
	 KpibsU+ohU4fx3KDInbl8rI70AQ4vsoyH9/Nb6tBOlEOnV6WRQBlO0E297xVQXKBfsPJ/
	 UPTelnsDHQlKRmHU/LnIvJA8S6W7E6VGB7GiHjcLQqBpYGdLHwyZBzKxi47HWPdfZoDR3
	 c8r5QGtrpajCXRGe4t9oCai1AevcfLTmFvXCeyiwN0uZ6l5w7V9bHJhjfRRpWIvXylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637785;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=v2j74NnFrufurBKE9QX/KtBewqn5RvEN3eQuQnxxIHg=;
	b=rnMn+ux30q7wGS7OBPxEO0WaJzAWdg2A4DP+DrAO9QdEQTmh+PX9Exlu5bXkk2f/Cm2O
	 +NXfi5hB7cOHC5MU/o1KB3YVaiKRPFG9hLEq6XlUhZ1Vgt0YMQOQRTxrPeXOawlZiwA6y
	 SEnZLAOCMhtnytPlx/uSN/c6+hbHcPn3ZV4dlg3hf2EJpGtCVWYVIKrkFDqzS/xJPgLZl
	 RQ4d+oAdV0HnVEDJXCY0CblkEbqO5zaLOOqTr2ZOFITvXaOPJryk9/89w4Ku2pqeEjZHD
	 02dzoS2OMwyN41HfTEyqJd7E/WVSr8JfOWapaPlcICDvAlanSwLTahvG4clzo6IS+sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=k8O6ajgo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Oyg1jN+p;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03603606A688;
	Mon,  7 Dec 2026 10:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03603606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=k8O6ajgo;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Oyg1jN+p
Date: Mon, 07 Dec 2026 10:03:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796637781;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v2j74NnFrufurBKE9QX/KtBewqn5RvEN3eQuQnxxIHg=;
	b=k8O6ajgoxTrevVRMPIlD9YhzR9S1a6EFagrREu+0nOLwHWqFu79xNrDfo0ZPYKaPvV7m8u
	SdDGn9rCwHUUVasDAS375arsbbqjAoNrxXGhCxWB/nl4Lha/ViAjNr/kqbM1T5yz3CckiN
	HRyjA2h0DZC83iWfXTGiZ+idIz6ekBpZF/MMyJ8a/O3NFNtxVWFx8kMs7KCnn8Xo7gIyFb
	e5ytHZ9/ZJXS5GTNJYyyFeX0N8EgxtWch8M78ENB5hShHUMII241csiPQlDe4b5WDzcUV3
	wP47RHXYcqEQdWPMXu2ee339dyNUMmpte4zAhV8Naxym/VZt/Kc2FxiZ07lgRg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796637781;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v2j74NnFrufurBKE9QX/KtBewqn5RvEN3eQuQnxxIHg=;
	b=Oyg1jN+p42kPDUhoL1/NDU73tmIR7g+VYYQJpTgcwdn3TnAXkm3hNKQUYFGfGpkcjDbI4r
	Dxy8N/kkBOnoPpCw==
From: "tip-bot2 for Bart Van Assche" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: locking/urgent] locking/rwlock: Pass rwlock to __acquire*() and
 __release*()
Cc: Bart Van Assche <bvanassche@acm.org>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To:
 <bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org>
References:
 <bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179663778018.2286038.252402788299897500.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the locking/urgent branch of tip:

Commit-ID:     77baf13e36316535beeb299ab7706ef2dd479eaa
Gitweb:        https://git.kernel.org/tip/77baf13e36316535beeb299ab7706ef2dd4=
79eaa
Author:        Bart Van Assche <bvanassche@acm.org>
AuthorDate:    Fri, 04 Dec 2026 13:58:06 -08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Sat, 05 Dec 2026 00:44:41 +01:00

locking/rwlock: Pass rwlock to __acquire*() and __release*()

The !CONFIG_DEBUG_SPINLOCK definitions of do_raw_read_lock(),
do_raw_read_unlock(), do_raw_write_lock(), and do_raw_write_unlock() in
include/linux/rwlock.h pass the hardcoded identifier lock instead of the
macro parameter rwlock to __acquire*() and __release*(). This compiles
only by coincidence when callers name their local rwlock_t pointer lock.
Pass the macro parameter rwlock instead.

Fixes: b97c4bc16734 ("locking: Make sparse work with inline spinlocks and rwl=
ocks")
Fixes: f16a802d402d ("locking/rwlock, spinlock: Support Clang's context analy=
sis")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/bab365b09cb3f7da69aae4e92f20e4129c647533.17964=
21357.git.bvanassche@acm.org
---
 include/linux/rwlock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
index 4e67cd9..396eb02 100644
--- a/include/linux/rwlock.h
+++ b/include/linux/rwlock.h
@@ -36,22 +36,22 @@ do {								\
 extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lock);
  extern void do_raw_write_unlock(rwlock_t *lock) __releases(lock);
 #else
-# define do_raw_read_lock(rwlock)	do {__acquire_shared(lock); arch_read_lock=
(&(rwlock)->raw_lock); } while (0)
+# define do_raw_read_lock(rwlock)	do {__acquire_shared(rwlock); arch_read_lo=
ck(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_read_trylock(rwlock_t *rwlock)
 	__cond_acquires_shared(true, rwlock)
 	__no_context_analysis
 {
 	return arch_read_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock=
); __release_shared(lock); } while (0)
-# define do_raw_write_lock(rwlock)	do {__acquire(lock); arch_write_lock(&(rw=
lock)->raw_lock); } while (0)
+# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock=
); __release_shared(rwlock); } while (0)
+# define do_raw_write_lock(rwlock)	do {__acquire(rwlock); arch_write_lock(&(=
rwlock)->raw_lock); } while (0)
 static inline int do_raw_write_trylock(rwlock_t *rwlock)
 	__cond_acquires(true, rwlock)
 	__no_context_analysis
 {
 	return arch_write_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lo=
ck); __release(lock); } while (0)
+# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lo=
ck); __release(rwlock); } while (0)
 #endif
=20
 /*
