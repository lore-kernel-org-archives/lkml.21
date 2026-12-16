Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395833;
	b=DdxLaYeAapmmZ4CYWnAGX11hW3zszZucW3fKubCrpceIolLcP2UQ5s/Dmnu0iFlFcz3r
	 deIQX9VpJAJptyUGJsLsndCbvcR3STve6wPu9NDlFG5GhtvXQ0RFnlnafm7uGexjIpJFl
	 YqppE2yzGOoZHHhFqGBJElLqyZ09Gy8lDlfdRQ9ek7/wi5ujGNRrhIO3P2sfSqWef8V1u
	 he2wwUaynkoKEroEAh56U9NXJEe6fa9nbUcYIzXzjnZDD77TNkoXdEmmFWG58RPrpY6N6
	 PM2Mgl/YIy4gCym4L/M5Pi3lLhWkozVb+h3SuLOOLKX6rQBdNoh3ZosjJvKZRXp1kzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395833;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fJdP5fz009Tp/VKl+bLQMHt2gnJQ3Q4H683Jv2asRMg=;
	b=DYxXexF6+HS55FG8o+ab1qloi4Fajl26hiKF9By9weMhdMgXL/wXqWq1yjkfg0xF4XGK
	 MPSmFIOe+wFFnq4ev2OeFCZDmXnrLW1hi9wf2KVnhH4ygxEIn2Gwoz4/fCrWs4N/UB/Rb
	 5RWjL5VRvPNFRqOOmC1qUElEVF0qXqS1A2KrHcNKcLU8+/XLPKm3ApxHNENsV0jyJTe6A
	 nwGjsurID5aYrOwDDtdG88ZzA1z42Y8OCwUNRas/89sJEjysnbCQu2WaY9ueKM0Q/tfls
	 do3dSjre/UVo2UjOTiu0KZDBzS2zpzgotU72VMDAEFpkQ9EX1Gh1yu0zibD8lWof2nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TwcINoIu;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0DF606A31D;
	Wed, 16 Dec 2026 04:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TwcINoIu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fJ
	dP5fz009Tp/VKl+bLQMHt2gnJQ3Q4H683Jv2asRMg=; b=TwcINoIuDxMljsrxUa
	W5jV4LGW8jINS5FoRufBWMUG8MGX11wtv/7SYCKilSNQdXpK1udWvqSWlYHrB2p+
	Q8OzbUtBaf/RWuMijpwYeGsfXkh0emzWNvq4zJKXvWhrpAU6QtBE3cRi4OWFj568
	cfU/XPOzYfcY7AJl9vbu3VOsw=
Received: from DESKTOP-8BCJEBG (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3_4dAFSJruMNlPQ--.48984S2;
	Wed, 16 Dec 2026 12:36:17 +0800 (CST)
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
Subject: [PATCH] rxrpc: Wake socket waiters when requeuing a contended call in recvmsg()
Date: Wed, 16 Dec 2026 12:36:17 +0800
Message-ID: <20261216043618.1511-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.55.0.windows.2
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
X-CM-TRANSID:_____wD3_4dAFSJruMNlPQ--.48984S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1rXry5AF45Gw1fXrWDArb_yoW5WFW7pF
	45GrsxJ3y8Zw1Syrs3XFW8XF1UZrsrW3y7Jr1rW3Z3Ar409FsYqFyrKa13ZF1FkwsrAr1U
	XF4q93yjyr45Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jFq2NUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8wG4pmsiFUHZvQAA3V

From: Yi Lu <amatri@whu.edu.cn>

In rxrpc_recvmsg(), a non-MSG_PEEK reader first dequeues the front call
from rx->recvmsg_q under rx->recvmsg_lock and then attempts to acquire
call->user_mutex. If call->user_mutex is contended (for instance by a
concurrent sendmsg()) and MSG_DONTWAIT is set or
mutex_lock_interruptible() is interrupted by a signal, execution jumps to
error_requeue_call and re-inserts the call onto rx->recvmsg_q without
notifying socket waiters.

This can lose wakeups in two ways:

1. While the call is temporarily off rx->recvmsg_q before
   error_requeue_call re-adds it, a concurrent rxrpc_poll() or another
   rxrpc_recvmsg() thread checking list_empty(&rx->recvmsg_q) after
   prepare_to_wait_exclusive() (neither of which holds lock_sock()) can
   observe an empty queue and go to sleep.
2. rxrpc_recvmsg() sleeps via prepare_to_wait_exclusive(), so the
   original sk_data_ready() notification only woke one waiter. If that
   waiter aborts on mutex_lock_interruptible() and requeues the call
   silently, any remaining exclusive waiter stays asleep even though
   unread data remains queued on rx->recvmsg_q.

Invoke sk_data_ready() after releasing the socket lock whenever
error_requeue_call puts a dequeued call back onto rx->recvmsg_q, matching
rxrpc_notify_socket().

Fixes: 540b1c48c37a ("rxrpc: Fix deadlock between call creation and sendmsg/recvmsg")
Fixes: 2c28769a51de ("rxrpc: Fix recvmsg() unconditional requeue")
Cc: stable@vger.kernel.org
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 net/rxrpc/recvmsg.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f1..51ee036 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -413,6 +413,7 @@ int rxrpc_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
 	struct list_head *l;
 	unsigned int call_debug_id = 0;
 	size_t copied = 0;
+	bool requeued = false;
 	long timeo;
 	int ret;
 
@@ -596,6 +597,7 @@ error_requeue_call:
 			list_add(&call->recvmsg_link, &rx->recvmsg_q);
 			rxrpc_see_call(call, rxrpc_call_see_recvmsg_requeue);
 			spin_unlock_irq(&rx->recvmsg_lock);
+			requeued = true;
 		} else if (list_is_first(&call->recvmsg_link, &rx->recvmsg_q)) {
 			spin_unlock_irq(&rx->recvmsg_lock);
 			rxrpc_put_call(call, rxrpc_call_see_recvmsg_requeue_first);
@@ -610,6 +612,8 @@ error_requeue_call:
 	}
 error_no_call:
 	release_sock(&rx->sk);
+	if (requeued && !sock_flag(&rx->sk, SOCK_DEAD))
+		rx->sk.sk_data_ready(&rx->sk);
 error_trace:
 	trace_rxrpc_recvmsg(call_debug_id, rxrpc_recvmsg_return, ret);
 	return ret;
-- 
2.55.0.windows.2

