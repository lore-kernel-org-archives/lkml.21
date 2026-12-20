Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797744626;
	b=Ejpoix13dMmx/oJQQ11MOe8A5wzp5fhD24efiXKSYIlp4G9mW63/PHokT5RNNokXhP8B
	 DczMfWi541i/x2xJeoZBZMPsKht7S7jVaZ8noIIxEKtMHER7RzrgvtI5dzrTUKHWyWPeH
	 zwRbU0DEr8L2UTymlQ1H7RuZMe0vbsr5It6XsPikrDcMpt8FQ+nqhrqhZoX77qNjbbM5r
	 8iyLx/bUdw9+BR2UB1vwtImWF9BgnJdhFsoQJmv2gKP/wbN0ZHazg3dlUKjrY696kJSvg
	 Jl8hm0BT5aeRQXigI4EQNlaiUP02MFLwKkX5NI+rCOEHRX9MIhd5aVZ2ZYDDZTqoFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797744626;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Im70e1NBAGI+lFxOwqXlHgSKvgbd9dwl9g5Ebl5+boU=;
	b=2iH98xD+Nh4Dmh/Nyv7ivbb9qVGW6Ho2vkR/8wa6ls0mZlj8sL+s8Mt92RyTOUGhK4HT
	 iZGyQPbMuugVHAZRB9PC44OSjBkpU2wbz/NnwSCBLEwYCvlm29eCBtebitDWBR4E7wIay
	 r9ykn9DzlJxsJfiQ2ReXE29bPeyGV9BKbBpGiudjlXNEgFBjnvA+PnE0Ftr7soDR8oW27
	 rJseAKtT8lZZbBxsEuOJM2AcFOfUbZyXEV3lGm4cxT1BBdJTKS0q8yhZ2TCLzpA4j+0Mr
	 syeYrb4z8kKZ75mUjyms0vXCQz8ULhYdNPz0np+fLKFo95vLwFZ9gklL+DOEOvSWxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aptSuKRm;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6FE606A31A;
	Sun, 20 Dec 2026 05:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF6FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aptSuKRm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Im
	70e1NBAGI+lFxOwqXlHgSKvgbd9dwl9g5Ebl5+boU=; b=aptSuKRmeMU/oSA/tD
	jB5lsdB0geCchs/f4oyNlYS8oe2A6maIbCK/ImNq2ciNwY5XvViW3+XJPyqoOdCb
	G1Av2iTyr4YCI/fiFn+IEdUKAgqp+MB2iegZn7Ry0Bhvrzg28cjCZAsV/ga9A1jR
	ILcIzxmUNs4fkdoLu8uPfFaq0=
Received: from DESKTOP-8BCJEBG.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgB3ppu3Zydrx5JNMw--.49226S2;
	Sun, 20 Dec 2026 13:29:28 +0800 (CST)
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
Subject: [PATCH v2] rxrpc: Fix lost wakeups when recvmsg() contends on call->user_mutex
Date: Sun, 20 Dec 2026 13:29:27 +0800
Message-ID: <20261220052927.394-1-cod2643377464@163.com>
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
X-CM-TRANSID:QCgvCgB3ppu3Zydrx5JNMw--.49226S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3XrW8ur17KFW5JFWxZF1UWrg_yoWxZFW5pF
	4rXrZxGw48Xw1IyrZaqFyxWF1rXr4xW3y7Gr1ru3Z3Cr18uFZYqF18KwsxXF1Ykws7Jr1j
	qr1q93yjkr45Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYNtxUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0hmsmmsnZ7kFwAAA3q

From: Yi Lu <amatri@whu.edu.cn>

In rxrpc_recvmsg(), a non-MSG_PEEK reader first unlinks the front call
from rx->recvmsg_q under rx->recvmsg_lock and only afterwards attempts
to acquire call->user_mutex. If call->user_mutex is contended (for
instance by a concurrent sendmsg()) and MSG_DONTWAIT is set or
mutex_lock_interruptible() is interrupted by a signal, execution jumps
to error_requeue_call without notifying socket waiters.

This loses wakeups in two ways:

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

Keep the call on rx->recvmsg_q by taking a call reference until
call->user_mutex has been acquired, and only unlink it afterwards when
MSG_PEEK is not set. Consequently:

- A failed MSG_DONTWAIT mutex_trylock() never removes the call from
  rx->recvmsg_q and never consumes an exclusive wakeup, so it drops the
  temporary reference without calling sk_data_ready(), avoiding an
  EPOLLET or FASYNC busy-spin while call->user_mutex remains held.
- When a blocking reader (including MSG_PEEK) is interrupted in
  mutex_lock_interruptible(), forward the wakeup via sk_data_ready()
  after releasing the socket lock if rx->recvmsg_q or rx->recvmsg_oobq
  is still non-empty.

Discovered by our static concurrency analysis tool and manual code
inspection of rxrpc_recvmsg(), rxrpc_poll(), and rxrpc_notify_socket().
Dynamically reproduced and verified in a QEMU/KVM VM (CONFIG_AF_RXRPC=y,
CONFIG_USERFAULTFD=y) with user-space AF_RXRPC loopback tests covering
interrupted non-MSG_PEEK and MSG_PEEK exclusive waiters as well as
EPOLLET + MSG_DONTWAIT under call->user_mutex contention.

Fixes: 540b1c48c37a ("rxrpc: Fix deadlock between call creation and sendmsg/recvmsg")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
v1: https://lore.kernel.org/r/20261216043618.1511-1-cod2643377464@163.com
Changes in v2:
- Defer unlinking the call from rx->recvmsg_q until after
  call->user_mutex is acquired so MSG_DONTWAIT contention neither
  creates a transient empty-queue window nor triggers an EPOLLET/FASYNC
  spin via sk_data_ready().
- Forward the exclusive wakeup when a blocking MSG_PEEK reader is
  interrupted in mutex_lock_interruptible() as well.
- Drop the extra Fixes: 2c28769a51de tag and include the discovery and
  runtime QEMU reproduction details in the commit message.
 net/rxrpc/recvmsg.c | 63 ++++++++++++++++++++++-----------------------
 1 file changed, 31 insertions(+), 32 deletions(-)

diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f1..cbc1f8a 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -474,10 +474,10 @@ try_again:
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
@@ -504,27 +504,37 @@ try_again:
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
 		ret = -EWOULDBLOCK;
-		if (flags & MSG_DONTWAIT)
-			goto error_requeue_call;
+		if (flags & MSG_DONTWAIT) {
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg_peek_nowait);
+			goto error_no_call;
+		}
 		ret = -ERESTARTSYS;
-		if (mutex_lock_interruptible(&call->user_mutex) < 0)
-			goto error_requeue_call;
+		if (mutex_lock_interruptible(&call->user_mutex) < 0) {
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+			goto error_wake_next;
+		}
 	}
 
+	if (!(flags & MSG_PEEK)) {
+		spin_lock_irq(&rx->recvmsg_lock);
+		if (!list_empty(&call->recvmsg_link)) {
+			list_del_init(&call->recvmsg_link);
+			rxrpc_put_call(call, rxrpc_call_put_recvmsg);
+		}
+		spin_unlock_irq(&rx->recvmsg_lock);
+	}
+	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_dequeue, 0);
+
 	release_sock(&rx->sk);
 
 	if (test_bit(RXRPC_CALL_RELEASED, &call->flags)) {
@@ -589,25 +599,14 @@ error_unlock_call:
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
-- 
2.43.0

