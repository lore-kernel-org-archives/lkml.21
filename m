Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.15.219.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671747;
	b=f1YUgOhQ8EB/eGzt4hLaoPNZBpG/1b/99B1ozW8llpfU/GRJwvW4GyAVSnSkkeVq9NPf
	 HhaeOMDokCMVCNIhxGNm0MdvuJpgIkexedT/GTs+wGyDZdp+L9eBspdOHS4r8o54nm8kN
	 ZnHGJd9nptz4V5Lth1IUVjAEL6g7YWUSBM4kH7USu3dV3/N/845laKxcWUOFfmXB5MT5n
	 +CDVOT//0wBg+VrUYDNjk3wAdgkHFwlYujtozOkuMv3zCvEhZpwh72tz+Aas8s+3kbFje
	 Vrx063Q/nZKeIysllq0GZsvosU9cc7YvEtFhL2FOO9udm9hqYjPSQNPgvh9pKjXzAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671747;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WQ0QRA3knBhlL6nBBgFNuKbqwdoqQozIRH6Qh8b6pD8=;
	b=d0xR1tGVUlgFN2WZl4eiopAnPRDHbZtzRo4dj6Y6LfYs/DUyVy20pEtvdYot98j7k6Ze
	 D91Xzgag3E4G8btmT4SybdhUglRrpi1MN37gdMUQD821w+6aRqmd3ypSWoROLMIIBhiAp
	 DeXy995lzlgZ1ggMW97vpGXp1mDJ3G3xLqT9sPMoc+VSJeZJqq8Pbq+cgYnfJ7MCMaBMZ
	 /ijayp6sdz3OuUioyHajh807uNjUfY/o+Mvp+T7IRMqzNHnuqpR7oux5ryfHY0ebLF7GC
	 EEc/KItwwtkegbOwwG9EWcm5JnRUjepFlSODQtYxt6Fcs9pwIWf7rBwKxt4FhEn7hXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mavimax.com;
	spf=pass smtp.mailfrom=mavimax.com;
	dkim=pass header.d=mavimax.com header.i=@mavimax.com header.a=rsa-sha256 header.s=default header.b=Xy2wUse6;
	arc=none smtp.remote-ip=85.15.219.213
Received: from prod.silodev.com (mail2.elkosia.lv [85.15.219.213])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63830606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63830606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mavimax.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mavimax.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mavimax.com header.i=@mavimax.com header.a=rsa-sha256 header.s=default header.b=Xy2wUse6
Received: from localhost.localdomain (unknown [192.168.18.163])
	(using TLSv1.2 with cipher AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by prod.silodev.com (Postfix) with ESMTPSA id 9FDC63241B9;
	Thu, 31 Dec 2026 01:02:16 +0200 (EET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mavimax.com;
	s=default; t=1798671736;
	bh=WOpYOOf3A0/Lmq150SPyI5TLy7TYbeX+MvSg40RwBS0=;
	h=From:To:Cc:Subject:Date;
	b=Xy2wUse6z9NkrTElxD/cpYHK1BK7lpDPG4VeEVwUA8jJFz/4wEFzkIGBDerzCKFcH
	 8jRYCU7CUYMWm5pb7s4GRS1rsfa9QUsnhVhn6lVxD9vblCwuU4ntgtU7m181elAp1i
	 /6G5Jdzh3bIph8Odxi0tdK3f4NhUZgEkiZYLfxtw=
From: Madars Vitolins <madars@mavimax.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Manfred Spraul <manfred@colorfullife.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	linux-kernel@vger.kernel.org,
	Madars Vitolins <madars@mavimax.com>
Subject: [RFC PATCH] ipc/mqueue: wake up pollers after dropping info->lock
Date: Thu, 31 Dec 2026 01:02:12 +0200
Message-ID: <20261230230212.4883-1-madars@mavimax.com>
X-Mailer: git-send-email 2.52.1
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

mq_timedsend() and mq_timedreceive() wake up the tasks that wait for the
queue in poll() or epoll while they hold info->lock. With epoll this
runs ep_poll_callback() for the registrations on the queue and wakes up
a task in epoll_wait(), all with the queue locked. Other senders,
receivers and mqueue_poll_file() spin on info->lock meanwhile.

Do the wakeup after info->lock is dropped, as it is already done with
wake_q for tasks that block in the syscalls. The queue update, the
mq_notify() handling and the decision to wake stay under the lock.

This keeps the ordering between waiter registration and the readiness
check: mqueue_poll_file() adds the caller to info->wait_q before it
reads the queue state under info->lock, so a poller either sees the new
state or is on the wait queue when the wakeup runs. The syscalls hold a
reference to the open file, which keeps info alive until the wakeup is
done.

Request/reply benchmark on v7.4 in a 36 vCPU KVM guest: clients send to
one shared queue and wait on a private reply queue, servers wait for the
shared queue with epoll (EPOLLEXCLUSIVE) and read it with a non-blocking
mq_receive(). Calls per second, mean of seven 5 s runs on v7.4 and of
fourteen runs on two boots with the patch:

  clients/servers                   v7.4   patched
   4/4                            223437    243367    +8.9%
   8/8                            206874    205735    -0.6%
  16/16                           139137    150964    +8.5%
  32/32                            80561     97349   +20.8%
  64/16                           134925    187688   +39.1%
  16/16, 64 idle registrations     39744     62905   +58.3%
  16/16, 256 idle registrations    12532     69472  +454.4%
  16/16, no EPOLLEXCLUSIVE        140885    126542   -10.2%
  16/16, one-way (no replies)     434190    392982    -9.5%
  16/16, blocking mq_receive()    590049    590006     0.0%

Idle registrations are epoll instances the queue is registered in that
nobody waits on, like servers that are busy.

For 16/16, perf lock contention shows the average wait for info->lock
going from 57 us to about 1 us. The contention moves to the wait queue
lock taken in __wake_up(), with an average wait of about 100 us.

Two configurations get about 10% slower. Without EPOLLEXCLUSIVE
a poll wakeup can invoke the epoll callbacks of all 16 servers,
and the share of EPOLLIN events after which mq_receive() returns
EAGAIN goes from 0.1% to about 9%. Single runs give 127k to 133k
calls per second with the patch, one outlier of 70k aside, and
129k to 145k without it. The one-way case is slower on average
and varies more between runs. The cause is not confirmed.

The Enduro/X middleware, which uses POSIX queues with epoll in this
way, goes from about 70400 to about 82700 calls per second (+17%) in
its exbench benchmark with 36 clients and 36 servers.

Signed-off-by: Madars Vitolins <madars@mavimax.com>
---
RFC, because the result is mixed and comes from one machine, a VM.

The patch is against mainline f69035c81d74 and was tested on v7.4.

With 64 clients and 16 servers the median round trip improves from 459
to 316 us, but p99 gets worse, from 0.9 to 1.4 ms.

The benchmark, the scripts and the raw results are in a reply to this
mail.

Tool use (Documentation/process/generated-content.rst): AI coding
assistants were used. The code change was drafted with ChatGPT/Codex.
The comment update, the changelog and the benchmark were written with
Claude, which also ran the builds and the measurements at my direction.
I have reviewed the change and the results.

 ipc/mqueue.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/ipc/mqueue.c b/ipc/mqueue.c
index 8bbe32d..cee340a 100644
--- a/ipc/mqueue.c
+++ b/ipc/mqueue.c
@@ -69,9 +69,15 @@ struct posix_msg_tree_node {
  *
  * Accesses to a message queue are synchronized by acquiring info->lock.
  *
- * There are two notable exceptions:
+ * There are three notable exceptions:
  * - The actual wakeup of a sleeping task is performed using the wake_q
  *   framework. info->lock is already released when wake_up_q is called.
+ * - Tasks that wait for the queue in poll() or epoll are woken through
+ *   info->wait_q after info->lock is released. mqueue_poll_file() adds
+ *   the caller to info->wait_q before it reads the queue state under
+ *   info->lock, so a poller either sees the new state or is on the wait
+ *   queue when the wakeup runs. The reference to the open file held by
+ *   the syscall keeps info alive until the wakeup is done.
  * - The exit codepaths after sleeping check ext_wait_queue->state without
  *   any locks. If it is STATE_READY, then the syscall is completed without
  *   acquiring info->lock.
@@ -839,7 +845,6 @@ static void __do_notify(struct mqueue_inode_info *info)
 		info->notify_owner = NULL;
 		info->notify_user_ns = NULL;
 	}
-	wake_up(&info->wait_q);
 }
 
 static int prepare_timeout(const struct __kernel_timespec __user *u_abs_timeout,
@@ -1025,20 +1030,19 @@ static inline void pipelined_send(struct wake_q_head *wake_q,
 
 /* pipelined_receive() - if there is task waiting in sys_mq_timedsend()
  * gets its message and put to the queue (we have one free place for sure). */
-static inline void pipelined_receive(struct wake_q_head *wake_q,
+static inline bool pipelined_receive(struct wake_q_head *wake_q,
 				     struct mqueue_inode_info *info)
 {
 	struct ext_wait_queue *sender = wq_get_first_waiter(info, SEND);
 
-	if (!sender) {
-		/* for poll */
-		wake_up_interruptible(&info->wait_q);
-		return;
-	}
+	/* Return true to request a poll wakeup after dropping info->lock. */
+	if (!sender)
+		return true;
 	if (msg_insert(sender->msg, info))
-		return;
+		return false;
 
 	__pipelined_op(wake_q, info, sender);
+	return false;
 }
 
 static int do_mq_timedsend(mqd_t mqdes, const char __user *u_msg_ptr,
@@ -1053,6 +1057,7 @@ static int do_mq_timedsend(mqd_t mqdes, const char __user *u_msg_ptr,
 	ktime_t expires, *timeout = NULL;
 	struct posix_msg_tree_node *new_leaf = NULL;
 	int ret = 0;
+	bool wake_pollers = false;
 	DEFINE_WAKE_Q(wake_q);
 
 	if (unlikely(msg_prio >= (unsigned long) MQ_PRIO_MAX))
@@ -1134,11 +1139,15 @@ static int do_mq_timedsend(mqd_t mqdes, const char __user *u_msg_ptr,
 			if (ret)
 				goto out_unlock;
 			__do_notify(info);
+			wake_pollers = true;
 		}
 		simple_inode_init_ts(inode);
 	}
 out_unlock:
 	spin_unlock(&info->lock);
+	/* The open file keeps info alive throughout the poll callbacks. */
+	if (wake_pollers)
+		wake_up(&info->wait_q);
 	wake_up_q(&wake_q);
 out_free:
 	if (ret)
@@ -1214,14 +1223,17 @@ static int do_mq_timedreceive(mqd_t mqdes, char __user *u_msg_ptr,
 		}
 	} else {
 		DEFINE_WAKE_Q(wake_q);
+		bool wake_pollers;
 
 		msg_ptr = msg_get(info);
 
 		simple_inode_init_ts(inode);
 
 		/* There is now free space in queue. */
-		pipelined_receive(&wake_q, info);
+		wake_pollers = pipelined_receive(&wake_q, info);
 		spin_unlock(&info->lock);
+		if (wake_pollers)
+			wake_up_interruptible(&info->wait_q);
 		wake_up_q(&wake_q);
 		ret = 0;
 	}
-- 
2.52.1

