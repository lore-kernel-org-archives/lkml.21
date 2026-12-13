Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171229;
	b=z9Cpl/CUsD7i1l7qxPz4FCoObzRCufqoxz78yvmNjaA6lzjwbUrg+QCfKBoWfU73XV4Y
	 Ng2MwYjW95cd7QVDXv6DoGKDXaRvbCjLpI9jboAuYcgTPjIfcTh/C6dABzr+MO8lV3Kvi
	 Dbu0iV2XzaVQZnwDugLwQgrxwN56XrgHJC/oiS4Z64//v0rCLw02o7gyLKWBGlUYl8Nht
	 4CsW3gaCgb2TIxbIjVVxBvOyDYGofbqPfYdqB0ko9t8ZB89O9dCo5b9jDU/oTSqfwLNBh
	 TM0HJym3itSDS8a3uxcOLxsrkQ7V70rW6T/JbTawWssrsui+1TaNyV+/585YeudsW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
	b=EPYriYhi83CdnhxuUrw2q2YYuPhVceOm/vOBBgpizqpE8em+6M/XGLRqyJVJlWOywod2
	 e4wh0y3rW45lmYqrYibFNVEPcTCKpQ7PY3q1Ow3oCQ6Aya/qg4zZogyLBuL29Gv7R0toe
	 g7C+s4v+QgG0xzNxztmVKkr/An09mSgLbUyg0wG/EJXBBFGn7JjH5CkFQ0cgEaLIOe9xV
	 rYqzutl7h/K6ozi9R8jk5EGJhtgeATfdE4CfGqwhdGt+XOWjuwkcCYIXDWlN4l5tDhwsd
	 Wrz7Kt8MQogLrUnWXisTOr4n86Y7KgCe8psnISXCSKi63WUpz30XTJ6pGhbkRuzwa2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="FSs/QajK";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCAA606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FSs/QajK
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1242909a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797171228; x=1797776028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=FSs/QajKhec+fa81LlGcuAdqZQRHU8Wr4P9SfoMq0GCvbrH1I0f636I6mdyLAK3UMd
         biIHDyPudcec1gQqqZyNCck/RXZnFJgi34Bero1XOnJKsCiAjOkVUjD2GnzHrYN+IG1o
         wiEqwIWW0/nydvfXC5VdPmDUYZDe/36ZgKn6vmyFNDtSerlCUejpOyaZr92j6B8XB5jC
         svYuBcyYgMR8SKzfC9oOTsfXCiIGurnTdPk1waoyjCYmfgkUfMFL5JNk61u9AqycM18v
         ONWzVABTvSBofEGhID3LHzpZKHesUTumC4jIdhzhuz+g8irg8D1geBhWW/asDlCCHZjj
         6Qyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171228; x=1797776028;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+a5FqGdWU3FjAJ72zPiB44OOfVcaEm52paPqlIn9k7I=;
        b=C7saAvezteowMgZiPOUNiJgm8MCI7V1va/H48TlR4YdXttUCUs0dyGB435TIgalDVO
         imMi9Uz3HPUUl1jl4N/AlaBAaYCYLaRLsAAhnyK5YEg8Kj90M2stCr+ttUgAes8Jyuig
         j3mdcupAZT7VMCKmqx3BPRDznlllJ3VH6apETYCSHW5zfcIKyGqJyS9/JNC/FvcRLxLv
         tYBhS18oU3C3kDz0/YaQBnv9+UnhiqqCSsKWwwzRxVrKxLewSNSLeAzu1Edrj5U7Gfpd
         qz13wjEYCWZU13RWJbwT6egy/AHnYvQ2e07tba9PYUW9/h9c5lFyeYHLvnCn+V+wGI1v
         z7sQ==
X-Forwarded-Encrypted: i=1; AL+hErG+GJTTNOHAs8ym2w35pvx1bTrfYEoshrFipIbH17Qnk8ppgqGZGArTbPTtGlRg6Ff20lAto3ORroHG7GQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnPL1SJBnlzDVarlaVEanFcYqudweTbL4RuUSz4wMJTLA/mNA3
	o9cyIOb+3PODyjtB9BoGXa37yijbBkuNrXhaEIL6igcaLaKLkp+yNj0TXtlcy83Lq5c=
X-Gm-Gg: AZFdTZdD4YO+D3Wl46pBUXeBcAfiGCiR5QAvnwwe7yCxzEEClfkcP7GzTTnVnkCnCzb
	uoMs/+T2FPsRT8wUqPTkjqPTEIw9X/g7WoMMZYTOyVQ2um1vvVrDw1XBafd3ckt5Ilr1uKvLF34
	lHdbMLBqLV/stkTZn7Y2NtqbQyjGspQuK+bGu75BjwfV93w45p3gRVmOrX9q6yJUNJw+U52rjiK
	EI8eQxeAD54DkfFZtIYi6idIKzHW5osCtdpwEPh/bkGCas6J3UzH1ltmSyC+MuVW/YkNUSOZ+mb
	/EZB1o8DkjnXJ+OnoXtICxkThNEfjUKvcqmp0Mvr3TvpKjXcv0jOQa90BVD5rLP8BPr//gL9KbK
	c/F3mCc4lhSUNgkeDocqV52y/NMvZsyUUPKQ35mwhcDXuCeiayCeWaXazh3e4qKZbTcoXUKVrbY
	spzqFMEIw/gpfdO0mdpRrFqgJ6XBeSiAKiTbNxRWg7qKxpHvD2I+GzxlKrKOTkad5q7cGwmlsx0
	uGr3+HoVOQNGzkhtU8fh5zJkbFjhgjFM7sg7wIc6LzBW/mzlXuTtLBCIBjHztrMjciE+RkJjp5K
	CP3boCWKWr6fwgAWZWKKaF+6sDq5hnvZXBtQdrvk420dX5GQI+yNQpKysopNL2bx5PxwvhEyHoB
	hTWieL8axhpSSFDbcFl5yq/xcfb5I1R8jZx4Le4moC/3s9Glx
X-Received: by 2002:a17:90b:4a05:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b8e07595acmr3244403a91.66.1797171227994;
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm12001400a91.5.2026.12.13.06.13.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:13:47 -0800 (PST)
Message-ID: <b975a6bf-d391-43eb-bef7-c7511e3251d2@kernel.dk>
Date: Sun, 13 Dec 2026 07:13:46 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] block: don't hold the RCU read lock across ->poll in
 iocb_bio_iopoll()
To: Yehyeong Lee <yhlee@isslab.korea.ac.kr>, linux-block@vger.kernel.org
Cc: hch@lst.de, kbusch@kernel.org, sagi@grimberg.me,
 linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261213034847.723872-1-yhlee@isslab.korea.ac.kr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 8:48 PM, Yehyeong Lee wrote:
> iocb_bio_iopoll() calls into ->poll with the RCU read lock held.
> nvme-tcp's ->poll handler takes the socket lock, which may sleep:
> 
>   BUG: sleeping function called from invalid context at net/core/sock.c:3910
>   in_atomic(): 0, irqs_disabled(): 0, non_block: 0, pid: 154, name: x1poll
>   RCU nest depth: 1, expected: 0
>   locks held by x1poll/154: 4
>    #1: (rcu_read_lock){....}-{1:3}, at: iocb_bio_iopoll+0x25/0x130
>    #3: (sk_lock-AF_INET-NVME){+.+.}-{0:0}, at: nvme_tcp_try_recv+0xcb/0x520
>   Call Trace:
>    __might_resched+0x31c/0x520
>    lock_sock_nested+0x47/0xd0
>    nvme_tcp_try_recv+0xcb/0x520
>    nvme_tcp_poll+0x141/0x3f0
>    blk_hctx_poll+0xf0/0x1f0
>    bio_poll+0x1a4/0x480
>    iocb_bio_iopoll+0x78/0x130
>    io_do_iopoll+0x4f0/0xd20
> 
> The RCU read side is only there to keep @bio from being freed while it is
> dereferenced, because the bio cache uses SLAB_TYPESAFE_BY_RCU.  It is not
> what keeps the queue, the hardware queues or the requests alive: the
> q_usage_counter reference does that.  The hctx array is only reallocated
> once a queue freeze has completed, which cannot happen while that
> reference is held.
> 
> So for the blk-mq case resolve the device, the queue and the cookie under
> RCU, grab the queue reference, and drop the RCU read lock before polling.
> A stale cookie is only a hint and is already handled by blk_mq_poll(), and
> nothing past the rcu_read_unlock() dereferences the bio or the block
> device.  The passthrough path dropped its RCU read lock for the same
> reason in commit a7a7dabb5dd7 ("nvme: core: don't hold rcu read lock in
> nvme_ns_chr_uring_cmd_iopoll").
> 
> Bio based drivers are passed the bio itself in ->poll_bio, so that case
> keeps the RCU read lock.

Have to say I hate this patch - it open codes and duplicates a bunch of
code, but worst of all it's fixing the problem in the wrong way and adds
overhead to the normal path. Nobody else sleeps in ->poll, so you work
around the issue in the core rather than fix the one problematic
nvme-tcp case. Nope.

Let's fix it where the problem is at, something like the below.

diff --git i/drivers/nvme/host/tcp.c w/drivers/nvme/host/tcp.c
index 0a21860e9ada..270a4ef9aef7 100644
--- i/drivers/nvme/host/tcp.c
+++ w/drivers/nvme/host/tcp.c
@@ -1476,6 +1476,21 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 
 static int nvme_tcp_recv_tls_record(struct nvme_tcp_queue *queue);
 
+/*
+ * nvme_tcp_recv_skb() handles its own errors, so a queue that is still
+ * enabled failed inside read_sock() or while reading a TLS record.
+ */
+static void nvme_tcp_recv_failed(struct nvme_tcp_queue *queue, int consumed)
+{
+	if (likely(consumed >= 0 || consumed == -EAGAIN || !queue->rd_enabled))
+		return;
+
+	dev_err(queue->ctrl->ctrl.device, "queue %d: receive failed: %d\n",
+		nvme_tcp_queue_id(queue), consumed);
+	queue->rd_enabled = false;
+	nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+}
+
 static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 {
 	struct socket *sock = queue->sock;
@@ -1509,23 +1524,41 @@ static int nvme_tcp_try_recv(struct nvme_tcp_queue *queue)
 			clear_bit(NVME_TCP_Q_TLS_RECORD, &queue->flags);
 		}
 	}
-	/*
-	 * nvme_tcp_recv_skb() handles its own errors, so a queue that is
-	 * still enabled failed inside read_sock() or while reading a TLS
-	 * record. Handle it before release_sock() processes the backlog.
-	 */
-	if (unlikely(consumed < 0 && consumed != -EAGAIN &&
-		     queue->rd_enabled)) {
-		dev_err(queue->ctrl->ctrl.device,
-			"queue %d: receive failed: %d\n",
-			nvme_tcp_queue_id(queue), consumed);
-		queue->rd_enabled = false;
-		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
-	}
+	/* Handle a failure before release_sock() processes the backlog. */
+	nvme_tcp_recv_failed(queue, consumed);
 	release_sock(sk);
 	return consumed == -EAGAIN ? 0 : consumed;
 }
 
+/*
+ * Receive for ->poll, must not sleep. Called from iocb_bio_iopoll() inside an
+ * RCU read side section. Handle it like softirq.
+ */
+static int nvme_tcp_poll_recv(struct nvme_tcp_queue *queue)
+{
+	struct socket *sock = queue->sock;
+	struct sock *sk = sock->sk;
+	read_descriptor_t rd_desc;
+	int consumed, ret = 0;
+
+	rd_desc.arg.data = queue;
+	rd_desc.count = 1;
+	local_bh_disable();
+	bh_lock_sock(sk);
+	if (!sock_owned_by_user(sk)) {
+		queue->nr_cqe = 0;
+		consumed = sock->ops->read_sock(sk, &rd_desc,
+						nvme_tcp_recv_skb);
+		nvme_tcp_recv_failed(queue, consumed);
+		ret = queue->nr_cqe;
+		if (unlikely(consumed < 0 && consumed != -EAGAIN))
+			ret = consumed;
+	}
+	bh_unlock_sock(sk);
+	local_bh_enable();
+	return ret;
+}
+
 static void nvme_tcp_io_work(struct work_struct *w)
 {
 	struct nvme_tcp_queue *queue =
@@ -3420,14 +3453,19 @@ static int nvme_tcp_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
 		goto out_unlock;
 
+	/*
+	 * kTLS receive sleeps. io_work is queued from ->sk_data_ready() as
+	 * long as NVME_TCP_Q_POLLING is clear, leave a TLS queue to it.
+	 */
+	if (nvme_tcp_queue_tls(queue))
+		goto out_unlock;
+
 	sk = queue->sock->sk;
 	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
 	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_queue))
 		sk_busy_loop(sk, true);
-	ret = nvme_tcp_try_recv(queue);
+	ret = nvme_tcp_poll_recv(queue);
 	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
-	if (ret >= 0)
-		ret = queue->nr_cqe;
 out_unlock:
 	mutex_unlock(&queue->queue_lock);
 	return ret;

-- 
Jens Axboe
