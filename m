Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858363;
	b=xuBsv9ia3zEMT+h93YgVy7Hwmxy3WyIugkmvbuRy86nSZfOIU6tKPdeV6q8h2UHlf0LJ
	 JBhVaOB3pIEEnxNWew4ogYYnPHeLs0NURsaAnSiPPAKpQlyK3QO1dZcdeD614raVUkI9Z
	 YGL37gP0x/EVrW5x7ipWizqqEK+xrAy4+pyC9UIctRl7eUAiXuygPjOYo6GbT5w+trXcr
	 aZj9dsgElwdAtfJdtsTRllvwz3qTq9ljGblyz+g3d3or3Kcrx3b8XAsexp/0454tdty8+
	 dDouKGSpOemcBvYdKzvcfqAcC296Z6yMPy/Xw82+PGyL2/6C0iqcFQCzPTdFujYE48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858363;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GLXJrbUSw4NCZCnhbktkt3bVj9/lZBB6cJqsCmr1qR4=;
	b=y5f5bFc3weWwrR4HIDLvjB56qPfUynP71eqY3nTyH25HydLDCptvih5UwpSQACSz96Tk
	 yS3uZPoNVfCQRRPLXEOeTDliknF3E6159njpZf9YWYB/4K2PWv8QDy+KvaOpOW3Si+v7x
	 CWTMc3xOnhzfnPXueQDaD8maIz7PvrA9QexC531G5GG+h91mO0Ka1Oj+k3F3a6eVnf5Xy
	 hQZd/TFtHHyLBeYv8h7nhAxZN3Ltnt60YM2o6SeUjCfKT9e6TmOAHeWxmVjXIJ2ZZ4npe
	 3Balc9x293oRL50uZqEeFuvD0lOWmom0/xh5e4WrEiXaQAbJp1aIXrufok72+96ILFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ud4oVc5s;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EF9606A31F;
	Sat,  2 Jan 2027 02:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ud4oVc5s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=GL
	XJrbUSw4NCZCnhbktkt3bVj9/lZBB6cJqsCmr1qR4=; b=Ud4oVc5sQEKuoHAUeU
	EEfoWVi2NvZH28cQg3Ikp9Ws4qzM74SoRYUZJjr5Lw/PgTv0OFG7gM6FSFDvSYvJ
	aJR2+PyVNave1rkvSmwTYetfFzQLJ+KxnmkHKE9yXdyn0SaSRlrojwFPWdwsjIz0
	6FshjLCN5H+qNs5rpCsNMcTcQ=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wAnFjhFZjhrb8vhTA--.27363S2;
	Sat, 02 Jan 2027 10:51:49 +0800 (CST)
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
Subject: [PATCH v5] rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex
Date: Sat,  2 Jan 2027 10:51:50 +0800
Message-ID: <20270102025150.377-1-cod2643377464@163.com>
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
X-CM-TRANSID:_____wAnFjhFZjhrb8vhTA--.27363S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfGw13KrW7tFyxJF45Cry3Jwb_yoW8WFW7to
	WxXr4Fvr1DGryjka4I9w13Cry7GrW8Z393Ar4DWr9I9F4UCFWav3y7Gws3XFW7XF4vyr1r
	A34UtFZ8J3W8Xrykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2BOJUUUUU
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0QaTgWs4ZkZceAAA3S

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
   call->user_mutex (or exits the wait loop on a pending signal or
   socket error after an incoming notification selected it) and aborts,
   any remaining exclusive waiter stays asleep even though unread data
   remains queued on rx->recvmsg_q.
3. An EPOLLET or FASYNC reader using MSG_DONTWAIT consumes the edge
   event produced by rxrpc_notify_socket(), hits mutex_trylock()
   contention, and gets -EWOULDBLOCK; when the holder subsequently
   unlocks call->user_mutex without calling sk_data_ready(), no new
   readiness edge is generated even if all packets and completion of the
   call have already arrived.

Fix these cases without introducing an EPOLLET busy-spin or slowing down
the uncontended fast path:

- Attempt the initial mutex_trylock(&call->user_mutex) before dropping
  rx->recvmsg_lock so uncontended receives keep a single lock section
  and adopt the queue reference directly. When contended, pin the call
  on rx->recvmsg_q until call->user_mutex is acquired. Once user_mutex
  is held (on either path), re-verify under rx->recvmsg_lock with
  skb_queue_empty_lockless() that the call was not released or drained
  before unlinking it for non-MSG_PEEK readers, removing
  error_requeue_call and its unused requeue tracepoints.
- On a failed MSG_DONTWAIT trylock, record contention in a dedicated
  call->recvmsg_contended field (avoiding non-atomic call->flags RMWs)
  and retry mutex_trylock() after smp_mb() without clearing the flag on
  retry success so another reader's pending edge request is preserved.
  Release userspace call->user_mutex holds via rxrpc_unlock_user_mutex(),
  which skips kernel sockets and performs a read-only check after
  smp_mb() before xchg()-clearing recvmsg_contended and waking socket
  waiters if unread items remain queued on the socket.
- When a blocking reader (including MSG_PEEK) is interrupted in
  mutex_lock_interruptible() or aborts at wait_interrupted/wait_error
  after registering as an exclusive waiter, return sock_intr_errno(timeo)
  where applicable and forward the wakeup via
  rxrpc_notify_socket_if_pending().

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
v4: https://lore.kernel.org/r/20261229044410.377-1-cod2643377464@163.com
v3: https://lore.kernel.org/r/20261224061252.415-1-cod2643377464@163.com
v2: https://lore.kernel.org/r/20261220052927.394-1-cod2643377464@163.com
v1: https://lore.kernel.org/r/20261216043618.1511-1-cod2643377464@163.com
Changes in v5:
- Forward any pending wakeup via rxrpc_notify_socket_if_pending(rx)
  after finish_wait() on the wait_interrupted and wait_error exits as
  well so an interrupted exclusive waiter cannot swallow a wakeup there.
- Add __releases(&call->user_mutex) to rxrpc_unlock_user_mutex() to
  match mutex_unlock() and rxrpc_send_data() context annotations.
- Unify the post-user_mutex released/drained re-check across both the
  uncontended and contended paths and use skb_queue_empty_lockless() for
  call->recvmsg_queue.
Changes in v4:
- Move the contention marker out of call->flags into a dedicated
  call->recvmsg_contended field next to call->user_mutex, avoiding both
  races with non-atomic __test_and_clear_bit() on call->flags in the I/O
  thread and atomic RMW cacheline traffic on uncontended unlocks; skip
  the post-unlock check on kernel sockets and only convert userspace
  unlock paths.
- Keep call->recvmsg_contended set when a MSG_DONTWAIT retry trylock
  succeeds so a concurrent contended reader's deferred notification is
  not erased, and perform the deferred check socket-wide via
  rxrpc_notify_socket_if_pending(rx) regardless of RXRPC_CALL_RELEASED
  or RXRPC_CLOSE.
- Perform the first mutex_trylock(&call->user_mutex) under
  rx->recvmsg_lock to preserve the single-lock/zero-refcount fast path,
  move rxrpc_put_call() outside spin_unlock_irq() on the contended path,
  re-check for drained/released calls after waiting on user_mutex, and
  use sock_intr_errno(timeo) when mutex_lock_interruptible() is
  interrupted.
Changes in v3:
- Defer re-notifying EPOLLET/FASYNC MSG_DONTWAIT readers until
  call->user_mutex is released, closing the post-contention edge loss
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
 net/rxrpc/ar-internal.h      |  19 +++++
 net/rxrpc/recvmsg.c          | 132 ++++++++++++++++++++++++-----------
 net/rxrpc/sendmsg.c          |   6 +-
 4 files changed, 116 insertions(+), 47 deletions(-)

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
diff --git a/net/rxrpc/ar-internal.h b/net/rxrpc/ar-internal.h
index f0c8cbc..4dbf87f 100644
--- a/net/rxrpc/ar-internal.h
+++ b/net/rxrpc/ar-internal.h
@@ -721,6 +721,7 @@ struct rxrpc_call {
 	struct key		*key;		/* Security details */
 	const struct rxrpc_security *security;	/* applied security module */
 	struct mutex		user_mutex;	/* User access mutex */
+	int			recvmsg_contended; /* MSG_DONTWAIT contended */
 	struct sockaddr_rxrpc	dest_srx;	/* Destination address */
 	ktime_t			delay_ack_at;	/* When DELAY ACK needs to happen */
 	ktime_t			rack_timo_at;	/* When ACK is figured as lost */
@@ -1442,6 +1443,24 @@ extern const struct seq_operations rxrpc_local_seq_ops;
  * recvmsg.c
  */
 void rxrpc_notify_socket(struct rxrpc_call *);
+void rxrpc_notify_socket_if_pending(struct rxrpc_sock *rx);
+
+static inline void rxrpc_unlock_user_mutex(struct rxrpc_sock *rx,
+					   struct rxrpc_call *call)
+	__releases(&call->user_mutex)
+{
+	mutex_unlock(&call->user_mutex);
+	if (rx->sk.sk_kern_sock)
+		return;
+	/*
+	 * Order mutex_unlock() before the recvmsg_contended load; pairs with
+	 * WRITE_ONCE() + smp_mb() + mutex_trylock() in rxrpc_recvmsg().
+	 */
+	smp_mb();
+	if (unlikely(READ_ONCE(call->recvmsg_contended)) &&
+	    xchg(&call->recvmsg_contended, 0))
+		rxrpc_notify_socket_if_pending(rx);
+}
 int rxrpc_recvmsg(struct socket *, struct msghdr *, size_t, int);
 
 /*
diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f1..70eb172 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -61,6 +61,25 @@ void rxrpc_notify_socket(struct rxrpc_call *call)
 	_leave("");
 }
 
+/*
+ * Wake socket waiters if unread calls or out-of-band messages remain queued on
+ * the socket.
+ */
+void rxrpc_notify_socket_if_pending(struct rxrpc_sock *rx)
+{
+	struct sock *sk = &rx->sk;
+	unsigned long flags;
+	bool notify;
+
+	spin_lock_irqsave(&rx->recvmsg_lock, flags);
+	notify = !list_empty(&rx->recvmsg_q) ||
+		 !skb_queue_empty_lockless(&rx->recvmsg_oobq);
+	spin_unlock_irqrestore(&rx->recvmsg_lock, flags);
+
+	if (notify && !sock_flag(sk, SOCK_DEAD))
+		sk->sk_data_ready(sk);
+}
+
 /*
  * Pass a call terminating message to userspace.
  */
@@ -413,6 +432,7 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
 	struct list_head *l;
 	unsigned int call_debug_id = 0;
 	size_t copied = 0;
+	bool pinned;
 	long timeo;
 	int ret;
 
@@ -504,36 +524,83 @@ try_again:
 		rxrpc_put_call(call, rxrpc_call_put_recvmsg);
 		goto try_again;
 	}
-	if (!(flags & MSG_PEEK))
-		list_del_init(&call->recvmsg_link);
-	else
-		rxrpc_get_call(call, rxrpc_call_get_recvmsg);
-	spin_unlock_irq(&rx->recvmsg_lock);
-
 	call_debug_id = call->debug_id;
-	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_dequeue, 0);
+	pinned = false;
 
 	/* We're going to drop the socket lock, so we need to lock the call
-	 * against interference by sendmsg.
+	 * against interference by sendmsg.  Try under recvmsg_lock first so
+	 * the uncontended path avoids an extra lock/refcount round-trip, while
+	 * contention leaves the call queued until user_mutex is held.
 	 */
 	if (!mutex_trylock(&call->user_mutex)) {
-		ret = -EWOULDBLOCK;
-		if (flags & MSG_DONTWAIT)
-			goto error_requeue_call;
-		ret = -ERESTARTSYS;
-		if (mutex_lock_interruptible(&call->user_mutex) < 0)
-			goto error_requeue_call;
+		pinned = true;
+		rxrpc_get_call(call, rxrpc_call_get_recvmsg);
+		spin_unlock_irq(&rx->recvmsg_lock);
+
+		if (flags & MSG_DONTWAIT) {
+			WRITE_ONCE(call->recvmsg_contended, 1);
+			/*
+			 * Pairs with smp_mb() in rxrpc_unlock_user_mutex().
+			 */
+			smp_mb();
+			if (!mutex_trylock(&call->user_mutex)) {
+				ret = -EWOULDBLOCK;
+				rxrpc_put_call(call,
+					       rxrpc_call_put_recvmsg_nowait);
+				goto error_no_call;
+			}
+		} else {
+			ret = sock_intr_errno(timeo);
+			if (mutex_lock_interruptible(&call->user_mutex) < 0) {
+				rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+				goto error_wake_next;
+			}
+		}
+
+		spin_lock_irq(&rx->recvmsg_lock);
 	}
 
-	release_sock(&rx->sk);
+	if (unlikely(test_bit(RXRPC_CALL_RELEASED, &call->flags) ||
+		     (!rxrpc_call_is_complete(call) &&
+		      skb_queue_empty_lockless(&call->recvmsg_queue)))) {
+		bool dequeued = !list_empty(&call->recvmsg_link);
 
-	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
-		rxrpc_see_call(call, rxrpc_call_see_already_released);
-		mutex_unlock(&call->user_mutex);
-		rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+		if (test_bit(RXRPC_CALL_RELEASED, &call->flags))
+			rxrpc_see_call(call, rxrpc_call_see_already_released);
+		if (dequeued)
+			list_del_init(&call->recvmsg_link);
+		spin_unlock_irq(&rx->recvmsg_lock);
+		release_sock(&rx->sk);
+		rxrpc_unlock_user_mutex(rx, call);
+		if (dequeued) {
+			trace_rxrpc_recvmsg(call_debug_id,
+					    rxrpc_recvmsg_unqueue, 0);
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+		}
+		if (pinned)
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
 		goto try_again;
 	}
 
+	if (!(flags & MSG_PEEK)) {
+		bool dequeued = !list_empty(&call->recvmsg_link);
+
+		if (dequeued)
+			list_del_init(&call->recvmsg_link);
+		spin_unlock_irq(&rx->recvmsg_lock);
+		if (pinned && dequeued)
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+		if (dequeued)
+			trace_rxrpc_recvmsg(call_debug_id,
+					    rxrpc_recvmsg_dequeue, 0);
+	} else {
+		if (!pinned)
+			rxrpc_get_call(call, rxrpc_call_get_recvmsg);
+		spin_unlock_irq(&rx->recvmsg_lock);
+	}
+
+	release_sock(&rx->sk);
+
 	ret = rxrpc_recvmsg_user_id(call, msg, flags);
 	if (ret < 0)
 		goto error_unlock_call;
@@ -584,30 +651,16 @@ not_yet_complete:
 	ret = copied;
 
 error_unlock_call:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(rx, call);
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
+	rxrpc_notify_socket_if_pending(rx);
+	goto error_trace;
+
 error_no_call:
 	release_sock(&rx->sk);
 error_trace:
@@ -618,6 +671,7 @@ wait_interrupted:
 	ret = sock_intr_errno(timeo);
 wait_error:
 	finish_wait(sk_sleep(&rx->sk), &wait);
+	rxrpc_notify_socket_if_pending(rx);
 	call = NULL;
 	goto error_trace;
 }
diff --git a/net/rxrpc/sendmsg.c b/net/rxrpc/sendmsg.c
index 312be27..cc76d66 100644
--- a/net/rxrpc/sendmsg.c
+++ b/net/rxrpc/sendmsg.c
@@ -458,7 +458,7 @@ success:
 	    call->error < 0)
 		ret = call->error;
 out_unlock:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(rx, call);
 	_leave(" = %d", ret);
 	return ret;
 
@@ -479,7 +479,7 @@ wait_for_space:
 	ret = -EAGAIN;
 	if (msg->msg_flags & MSG_DONTWAIT)
 		goto maybe_error;
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(rx, call);
 
 	ret = rxrpc_wait_for_tx_window(rx, call, &timeo,
 				       msg->msg_flags & MSG_WAITALL);
@@ -778,7 +778,7 @@ int rxrpc_do_sendmsg(struct rxrpc_sock *rx, struct msghdr *msg, size_t len)
 	}
 
 out_put_unlock:
-	mutex_unlock(&call->user_mutex);
+	rxrpc_unlock_user_mutex(rx, call);
 error_put:
 	rxrpc_put_call(call, rxrpc_call_put_sendmsg);
 	_leave(" = %d", ret);
-- 
2.43.0

