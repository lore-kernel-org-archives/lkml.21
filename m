Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092822;
	b=SNGijZ8zhBQeTi9AYkHP8JWYU/GUe0lprsnawpBLMHhFBmRggV48ff5Yh42g58MEIs3q
	 M3VzpDsEbVe+R2StWNSxbuOmS0wKY5D65EzZipPUfiqex/rWyJBG+1Sd75dWem7IIPpOh
	 ntobX5EJEQMw2N75dUIVW1HR1buguMEUgs4JF9FPWKn39QJZtUaMC5i5jzs5dOjn66Vnv
	 hjrRGcoXoDyj+HCcG6NRDFogTs3A15n097RUG1IzNC0Z2emKxxbzPi2ATwaNt1l+d1qgc
	 m6YtMFvQOCShfW/0NNTaaxFgLNARjUtujKtRMy4ryWuDNkJQTo/hGY62Jj1yJjKxt7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092822;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Q/sULWZVgnFyZ4Eo6rgBI5aGFIKtH/uT8zkKlfcUJ28=;
	b=dOeIZaveIYFmrva4b7odpqbRueiE88uDIXn8GTMkKFjvpuFRzdJ/A6MALVKCmkHo6SbA
	 YozE1fwdUgRyOmpOXLiEvsQi5uEgCAaEkeoVis4iUE+QMbw1OvU4vGc7jxQt/fzC/hdSj
	 czAzhn7tCctbDtAtRXAqf5vORe8mwb4JoGLYpK4/YgDyEIP/p1Lhhe4WIQeP88HO3cPpG
	 qM7/67GV9IOlVMN1aK91zBZ/rB4jJGoHOE4cfWF84qtPxnZ/OgxCpbeKrbnqqSK2J5x5a
	 BkzuFktJ2DuKt1gBUY4+1vj4Fs6DJNPb9MjCWkYmJ6n86maeY+u9+ThEME1ZFb+TgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XY+jmO9e;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50131606A31A;
	Thu, 24 Dec 2026 06:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50131606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XY+jmO9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Q/
	sULWZVgnFyZ4Eo6rgBI5aGFIKtH/uT8zkKlfcUJ28=; b=XY+jmO9eXGw4FOQj8p
	qrkn3oHK1z2lRDq3s8S3QiA6ai5BX/5IRcCV/ZfcRaqo1beirBL4LFMpErtl5Gm+
	Z3HZmHTeKJg0FD8iDv/lsLFXzqBgb4BRpVG0AuRNNi5sKX1oqC3OI28aRGgpibtF
	6tVvEmMnUrGHZS0b6eKG73ph8=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXt8rjtyxrPYq_Qw--.53399S2;
	Thu, 24 Dec 2026 14:12:54 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex
Date: Thu, 24 Dec 2026 14:12:52 +0800
Message-ID: <20261224061252.415-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXt8rjtyxrPYq_Qw--.53399S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfGw1fAry8Jr17tr4Dtry3XFb_yoW8Xw47Co
	WxXF1Fvr1DGryjka4I9F13CrW7GrWkZrZ7Ar4UWF9F9F4UCFWav3y7Gws3XFW7XF4vkr1r
	t34UtFZ5J3W8XryDn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcveHDUUUU
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0gcN+msst+fa1gAA35

From: Yi Lu <amatri@whu.edu.cn>

In rxrpc_recvmsg(), a non-MSG_PEEK reader first unlinks the front call
from rx->recvmsg_q under rx->recvmsg_lock and only afterwards attempts
to acquire call->user_mutex. If call->user_mutex is contended (for
instance by a concurrent sendmsg()) and MSG_DONTWAIT is set or
mutex_lock_interruptible() is interrupted by a signal, execution jumps
to error_requeue_call without notifying socket waiters.

This loses wakeups in three ways:

1. While a non-MSG_PEEK reader has temporarily removed the call from
   rx->recvmsg_q before error_requeue_call puts it back, a concurrent
   rxrpc_poll() or another rxrpc_recvmsg() thread checking
   list_empty(&rx->recvmsg_q) after prepare_to_wait_exclusive()
   (neither of which holds lock_sock()) can observe an empty queue and
   go to sleep.
2. rxrpc_recvmsg() sleeps via prepare_to_wait_exclusive(), so
   sk_data_ready() wakes only a single waiter. If that waiter (with or
   without MSG_PEEK) blocks on mutex_lock_interruptible() for
   call->user_mutex and is interrupted by a signal, any remaining
   exclusive waiter stays asleep even though unread data remains queued
   on rx->recvmsg_q.
3. An EPOLLET or FASYNC reader using MSG_DONTWAIT consumes the edge
   event produced by rxrpc_notify_socket(), hits mutex_trylock()
   contention, and gets -EWOULDBLOCK; when the holder subsequently
   unlocks call->user_mutex without calling sk_data_ready(), no new
   readiness edge is generated even if all packets and completion of the
   call have already arrived.

Fix these cases without introducing an EPOLLET busy-spin while
call->user_mutex is held:

- Keep the call on rx->recvmsg_q pinned by a temporary call reference
  until call->user_mutex has been acquired, and only unlink it (and emit
  rxrpc_recvmsg_dequeue) afterwards when MSG_PEEK is not set, removing
  error_requeue_call and its unused requeue tracepoints.
- On a failed MSG_DONTWAIT mutex_trylock(), set
  RXRPC_CALL_RECVMSG_CONTENDED and re-trylock after
  smp_mb__after_atomic() before returning -EWOULDBLOCK. Release
  call->user_mutex via rxrpc_unlock_user_mutex(), which tests and clears
  RXRPC_CALL_RECVMSG_CONTENDED after unlocking and calls sk_data_ready()
  if unread items remain queued on the socket.
- When a blocking reader (including MSG_PEEK) is interrupted in
  mutex_lock_interruptible(), forward the wakeup via sk_data_ready()
  after releasing the socket lock if rx->recvmsg_q or rx->recvmsg_oobq
  is still non-empty.

Discovered by our static concurrency analysis tool and manual code
inspection of rxrpc_recvmsg(), rxrpc_poll(), and rxrpc_notify_socket().
Dynamically reproduced and verified in a QEMU/KVM VM (CONFIG_AF_RXRPC=y,
CONFIG_USERFAULTFD=y) covering interrupted non-MSG_PEEK and MSG_PEEK
exclusive waiters as well as EPOLLET + MSG_DONTWAIT no-spin and deferred
wakeup upon call->user_mutex release.

Fixes: 540b1c48c37a ("rxrpc: Fix deadlock between call creation and sendmsg/recvmsg")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v2: https://lore.kernel.org/r/20261220052927.394-1-cod2643377464@163.com
v1: https://lore.kernel.org/r/20261216043618.1511-1-cod2643377464@163.com
Changes in v3:
- Defer re-notifying EPOLLET/FASYNC MSG_DONTWAIT readers until
  call->user_mutex is released via RXRPC_CALL_RECVMSG_CONTENDED and
  rxrpc_unlock_user_mutex(), closing the post-contention edge loss
  without re-introducing a busy-spin while the mutex is held.
- Rename rxrpc_call_put_recvmsg_peek_nowait to
  rxrpc_call_put_recvmsg_nowait, remove the unused requeue trace enum
  entries from include/trace/events/rxrpc.h, and emit
  rxrpc_recvmsg_dequeue only when actually dequeuing (!MSG_PEEK).
Changes in v2:
- Defer unlinking the call from rx->recvmsg_q until after
  call->user_mutex is acquired so MSG_DONTWAIT contention neither
  creates a transient empty-queue window nor triggers an EPOLLET/FASYNC
  spin via sk_data_ready().
- Forward the exclusive wakeup when a blocking MSG_PEEK reader is
  interrupted in mutex_lock_interruptible() as well.
- Drop the extra Fixes: 2c28769a51de tag and include the discovery and
  runtime QEMU reproduction details in the commit message.
 include/trace/events/rxrpc.h |   6 +-
 net/rxrpc/af_rxrpc.c         |   4 +-
 net/rxrpc/ar-internal.h      |  16 +++++
 net/rxrpc/call_object.c      |   2 +-
 net/rxrpc/recvmsg.c          | 113 +++++++++++++++++++++++------------
 net/rxrpc/sendmsg.c          |   8 +--
 6 files changed, 100 insertions(+), 49 deletions(-)

diff --git a/include/trace/events/rxrpc.h b/include/trace/events/rxrpc.h
index 56dc9b6..31db2f3 100644
--- a/include/trace/events/rxrpc.h
+++ b/include/trace/events/rxrpc.h
@@ -324,7 +324,7 @@
 	EM(rxrpc_call_put_kernel,		"PUT kernel  ") \
 	EM(rxrpc_call_put_poke,			"PUT poke    ") \
 	EM(rxrpc_call_put_recvmsg,		"PUT recvmsg ") \
-	EM(rxrpc_call_put_recvmsg_peek_nowait,	"PUT peek-nwt") \
+	EM(rxrpc_call_put_recvmsg_nowait,	"PUT recv-nwt") \
 	EM(rxrpc_call_put_release_recvmsg_q,	"PUT rls-rcmq") \
 	EM(rxrpc_call_put_release_sock,		"PUT rls-sock") \
 	EM(rxrpc_call_put_release_sock_tba,	"PUT rls-sk-a") \
@@ -343,9 +343,6 @@
 	EM(rxrpc_call_see_input,		"SEE input   ") \
 	EM(rxrpc_call_see_notify_released,	"SEE nfy-rlsd") \
 	EM(rxrpc_call_see_recvmsg,		"SEE recvmsg ") \
-	EM(rxrpc_call_see_recvmsg_requeue,	"SEE recv-rqu") \
-	EM(rxrpc_call_see_recvmsg_requeue_first, "SEE recv-rqF") \
-	EM(rxrpc_call_see_recvmsg_requeue_move,	"SEE recv-rqM") \
 	EM(rxrpc_call_see_release,		"SEE release ") \
 	EM(rxrpc_call_see_userid_exists,	"SEE u-exists") \
 	EM(rxrpc_call_see_waiting_call,		"SEE q-conn  ") \
@@ -389,7 +386,6 @@
 	EM(rxrpc_recvmsg_hole,			"HOLE") \
 	EM(rxrpc_recvmsg_next,			"NEXT") \
 	EM(rxrpc_recvmsg_oobq,			"OOBQ") \
-	EM(rxrpc_recvmsg_requeue,		"REQU") \
 	EM(rxrpc_recvmsg_return,		"RETN") \
 	EM(rxrpc_recvmsg_terminal,		"TERM") \
 	EM(rxrpc_recvmsg_to_be_accepted,	"TBAC") \
diff --git a/net/rxrpc/af_rxrpc.c b/net/rxrpc/af_rxrpc.c
index 9ab0f22..fcd5634 100644
--- a/net/rxrpc/af_rxrpc.c
+++ b/net/rxrpc/af_rxrpc.c
@@ -386,7 +386,7 @@ struct rxrpc_call *rxrpc_kernel_begin_call(struct socket *sock,
 	/* The socket has been unlocked. */
 	if (!IS_ERR(call)) {
 		call->notify_rx = notify_rx;
-		mutex_unlock(&call->user_mutex);
+		rxrpc_unlock_user_mutex(call);
 	}
 
 	_leave(" = %p", call);
@@ -425,7 +425,7 @@ void rxrpc_kernel_shutdown_call(struct socket *sock, struct rxrpc_call *call)
 			spin_unlock_irq(&call->notify_lock);
 		}
 	}
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 }
 EXPORT_SYMBOL(rxrpc_kernel_shutdown_call);
 
diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index f0c8cbc..e019b84 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -652,6 +652,7 @@ enum rxrpc_call_flag {
 	RXRPC_CALL_EXCLUSIVE,		/* The call uses a once-only connection */
 	RXRPC_CALL_RX_IS_IDLE,		/* recvmsg() is idle - send an ACK */
 	RXRPC_CALL_RECVMSG_READ_ALL,	/* recvmsg() read all of the received data */
+	RXRPC_CALL_RECVMSG_CONTENDED,	/* MSG_DONTWAIT recvmsg() contended on user_mutex */
 	RXRPC_CALL_CONN_CHALLENGING,	/* The connection is being challenged */
 };
 
@@ -1442,6 +1443,21 @@ extern const struct seq_operations rxrpc_local_seq_ops;
  * recvmsg.c
  */
 void rxrpc_notify_socket(struct rxrpc_call *);
+void rxrpc_notify_contended_call(struct rxrpc_call *call);
+
+static inline void rxrpc_unlock_user_mutex(struct rxrpc_call *call)
+	__releases(&call->user_mutex)
+{
+	mutex_unlock(&call->user_mutex);
+	/*
+	 * test_and_clear_bit() implies a full memory barrier before and after,
+	 * ordering mutex_unlock() before the flag check; pairs with set_bit() +
+	 * smp_mb__after_atomic() + mutex_trylock() in rxrpc_recvmsg().
+	 */
+	if (unlikely(test_and_clear_bit(RXRPC_CALL_RECVMSG_CONTENDED,
+					&call->flags)))
+		rxrpc_notify_contended_call(call);
+}
 int rxrpc_recvmsg(struct socket *, struct msghdr *, size_t, int);
 
 /*
diff --git a/net/rxrpc/call_object.c b/net/rxrpc/call_object.c
index 817ed9a..652a3f9 100644
--- a/net/rxrpc/call_object.c
+++ b/net/rxrpc/call_object.c
@@ -416,7 +416,7 @@ error_dup_user_ID:
 	rxrpc_prefail_call(call, RXRPC_CALL_LOCAL_ERROR, -EEXIST);
 	trace_rxrpc_call(call->debug_id, refcount_read(&call->ref), 0,
 			 rxrpc_call_see_userid_exists);
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 	rxrpc_put_call(call, rxrpc_call_put_userid_exists);
 	_leave(" = -EEXIST");
 	return ERR_PTR(-EEXIST);
diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f1..d637d3d 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -61,6 +61,36 @@ void rxrpc_notify_socket(struct rxrpc_call *call)
 	_leave("");
 }
 
+/*
+ * Re-notify socket waiters after releasing call->user_mutex if a non-blocking
+ * recvmsg() hit contention on this call while it remains queued.
+ */
+void rxrpc_notify_contended_call(struct rxrpc_call *call)
+{
+	struct rxrpc_sock *rx;
+	struct sock *sk;
+	unsigned long flags;
+	bool notify = false;
+
+	rcu_read_lock();
+	if (!test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
+		rx = rcu_dereference(call->socket);
+		if (rx) {
+			sk = &rx->sk;
+			spin_lock_irqsave(&rx->recvmsg_lock, flags);
+			if (sk->sk_state < RXRPC_CLOSE &&
+			    (!list_empty(&rx->recvmsg_q) ||
+			     !skb_queue_empty_lockless(&rx->recvmsg_oobq)))
+				notify = true;
+			spin_unlock_irqrestore(&rx->recvmsg_lock, flags);
+
+			if (notify && !sock_flag(sk, SOCK_DEAD))
+				sk->sk_data_ready(sk);
+		}
+	}
+	rcu_read_unlock();
+}
+
 /*
  * Pass a call terminating message to userspace.
  */
@@ -474,10 +504,10 @@ try_again:
 		goto error_trace;
 	}
 
-	/* Find the next call and dequeue it if we're not just peeking.  If we
-	 * do dequeue it, that comes with a ref that we will need to release.
-	 * We also want to weed out calls that got requeued whilst we were
-	 * shovelling data out.
+	/* Pin the front call on rx->recvmsg_q and leave it queued until we
+	 * hold call->user_mutex, so a failed trylock/wait never transiently
+	 * hides the call from poll() or other readers.  We also want to weed
+	 * out calls that got requeued whilst we were shovelling data out.
 	 */
 	spin_lock_irq(&rx->recvmsg_lock);
 	l = rx->recvmsg_q.next;
@@ -504,32 +534,52 @@ try_again:
 		rxrpc_put_call(call, rxrpc_call_put_recvmsg);
 		goto try_again;
 	}
-	if (!(flags & MSG_PEEK))
-		list_del_init(&call->recvmsg_link);
-	else
-		rxrpc_get_call(call, rxrpc_call_get_recvmsg);
+	rxrpc_get_call(call, rxrpc_call_get_recvmsg);
 	spin_unlock_irq(&rx->recvmsg_lock);
 
 	call_debug_id = call->debug_id;
-	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_dequeue, 0);
 
 	/* We're going to drop the socket lock, so we need to lock the call
 	 * against interference by sendmsg.
 	 */
 	if (!mutex_trylock(&call->user_mutex)) {
-		ret = -EWOULDBLOCK;
-		if (flags & MSG_DONTWAIT)
-			goto error_requeue_call;
-		ret = -ERESTARTSYS;
-		if (mutex_lock_interruptible(&call->user_mutex) < 0)
-			goto error_requeue_call;
+		if (flags & MSG_DONTWAIT) {
+			set_bit(RXRPC_CALL_RECVMSG_CONTENDED, &call->flags);
+			/*
+			 * Pairs with test_and_clear_bit() in
+			 * rxrpc_unlock_user_mutex().
+			 */
+			smp_mb__after_atomic();
+			if (!mutex_trylock(&call->user_mutex)) {
+				ret = -EWOULDBLOCK;
+				rxrpc_put_call(call, rxrpc_call_put_recvmsg_nowait);
+				goto error_no_call;
+			}
+			clear_bit(RXRPC_CALL_RECVMSG_CONTENDED, &call->flags);
+		} else {
+			ret = -ERESTARTSYS;
+			if (mutex_lock_interruptible(&call->user_mutex) < 0) {
+				rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+				goto error_wake_next;
+			}
+		}
+	}
+
+	if (!(flags & MSG_PEEK)) {
+		spin_lock_irq(&rx->recvmsg_lock);
+		if (!list_empty(&call->recvmsg_link)) {
+			list_del_init(&call->recvmsg_link);
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+		}
+		spin_unlock_irq(&rx->recvmsg_lock);
+		trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_dequeue, 0);
 	}
 
 	release_sock(&rx->sk);
 
 	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
 		rxrpc_see_call(call, rxrpc_call_see_already_released);
-		mutex_unlock(&call->user_mutex);
+		rxrpc_unlock_user_mutex(call);
 		rxrpc_put_call(call, rxrpc_call_put_recvmsg);
 		goto try_again;
 	}
@@ -584,30 +634,19 @@ not_yet_complete:
 	ret = copied;
 
 error_unlock_call:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 	rxrpc_put_call(call, rxrpc_call_put_recvmsg);
 	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
 	return ret;
 
-error_requeue_call:
-	if (!(flags & MSG_PEEK)) {
-		spin_lock_irq(&rx->recvmsg_lock);
-		if (list_empty(&call->recvmsg_link)) {
-			list_add(&call->recvmsg_link, &rx->recvmsg_q);
-			rxrpc_see_call(call, rxrpc_call_see_recvmsg_requeue);
-			spin_unlock_irq(&rx->recvmsg_lock);
-		} else if (list_is_first(&call->recvmsg_link, &rx->recvmsg_q)) {
-			spin_unlock_irq(&rx->recvmsg_lock);
-			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_first);
-		} else {
-			list_move(&call->recvmsg_link, &rx->recvmsg_q);
-			spin_unlock_irq(&rx->recvmsg_lock);
-			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_move);
-		}
-		trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_requeue, 0);
-	} else {
-		rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
-	}
+error_wake_next:
+	release_sock(&rx->sk);
+	if ((!list_empty(&rx->recvmsg_q) ||
+	     !skb_queue_empty_lockless(&rx->recvmsg_oobq)) &&
+	    !sock_flag(&rx->sk, SOCK_DEAD))
+		rx->sk.sk_data_ready(&rx->sk);
+	goto error_trace;
+
 error_no_call:
 	release_sock(&rx->sk);
 error_trace:
@@ -689,7 +728,7 @@ read_phase_complete:
 out:
 	if (_service)
 		*_service = call->dest_srx.srx_service;
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 	_leave(" = %d [%zu,%d]", ret, iov_iter_count(iter), *_abort);
 	return ret;
 
diff --git a/net/rxrpc/sendmsg.c b/net/rxrpc/sendmsg.c
index 312be27..e1df758 100644
--- a/net/rxrpc/sendmsg.c
+++ b/net/rxrpc/sendmsg.c
@@ -458,7 +458,7 @@ success:
 	    call->error < 0)
 		ret = call->error;
 out_unlock:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 	_leave(" = %d", ret);
 	return ret;
 
@@ -479,7 +479,7 @@ wait_for_space:
 	ret = -EAGAIN;
 	if (msg->msg_flags & MSG_DONTWAIT)
 		goto maybe_error;
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 
 	ret = rxrpc_wait_for_tx_window(rx, call, &timeo,
 				       msg->msg_flags & MSG_WAITALL);
@@ -778,7 +778,7 @@ int rxrpc_do_sendmsg(struct rxrpc_sock *rx, struct msghdr *msg, size_t len)
 	}
 
 out_put_unlock:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 error_put:
 	rxrpc_put_call(call, rxrpc_call_put_sendmsg);
 	_leave(" = %d", ret);
@@ -858,7 +858,7 @@ bool rxrpc_kernel_abort_call(struct socket *sock, struct rxrpc_call *call,
 
 	mutex_lock(&call->user_mutex);
 	aborted = rxrpc_propose_abort(call, abort_code, error, why);
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(call);
 	return aborted;
 }
 EXPORT_SYMBOL(rxrpc_kernel_abort_call);
-- 
2.43.0

