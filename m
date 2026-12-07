Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651876;
	b=sxwuah1FQjMZdCnbnCAnFXfi9vQXi+Sw6Np8nvEk2XfoR3WlihlfPPyW4EnZnPr2FHYn
	 fUYgQYoQ6Ah3dA7RjlCmeK93F1SZOgX88pGxyK9iaKgSXW6aOM50DujJ9Xwet4OuOXSoG
	 073dB5i2vqnx8we45CKBxoJIcMkdjlKZplOsKaHyjxFwCudGLeoB7C7KQujN/uZxe4Rki
	 WGn5G1ujlF4xWt40HA2yv+f00LwKGDwlOPT5bK8aUT4Q2IXMQKNp76IoO9+UoQ2I0/DZi
	 gr/ubgBJFE5Wil6CXiW/NCwLDjmxHbfHZxkUeT4pajBmRB7FrCNKMcrd+W3V+FxH3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kSooQ1UQXYzsMBLhR8u6yiDd9UhQy0clzoeFjg7+ims=;
	b=y+L70IjyE0KgLHmHhmI45FUPrEtWN4A4TwR2KrUgbQSJ+EyWxsT1YB488oR8QISZM3pV
	 pFZtwbEviloQAMo2mfwtzfqnDfVA2pepZeQh65H/kVmKIb8GWMvhX+jDXmUn+sSqmY5Nf
	 YsNiC/B91TPAOB3SAGn0qkkHQGhlLj79wgYlQfRPM+pD5kxRdMJ3VgQ71g+hQtMlLh4C4
	 KubRXeSXLLMRc4DJZ6vP/qJOdwLrBxYMCZ//hYtK+lDx7P5rB5EGa0NfaBYvDKW4X9qug
	 2Ixiyh6sMH6Xt+GDuL1Xj6qb85s6WSpY757qpzcuphryh33/7MGZxA3t5sDsqiimVog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kR9oawRg;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4309F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4309F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kR9oawRg
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso1743915a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796651874; x=1797256674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSooQ1UQXYzsMBLhR8u6yiDd9UhQy0clzoeFjg7+ims=;
        b=kR9oawRgTT6wqd3bBJfJVImdwxqKemM0uI9/1CRrnMTd+6GdoKIDJDtEPKzM1Bmohn
         qwE7hXfL/xrSpmr/eF0EvfopVBmgDwg6a0mViWs0oa9FBqAJmV5VnxMyctra5xrwI6pC
         k4rD4LkNumset++eeXGj8AIoBTan/V7DgbcL2yHHSKvnCtVJZsA51MHQ+iIVj5jBiqVT
         IDotC1feEO26J07n7WK1IpOLZ2qwnLu900pdCzUyz24yE8nx1ronB78OhnlWpczwMx7s
         RaiiDWn/b9Dyxko0EgLqWzpqSemrAwDTEOFc7Y9G0MMZbhuUKOu73IVBCoXSLj8hdo1F
         nFsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651874; x=1797256674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSooQ1UQXYzsMBLhR8u6yiDd9UhQy0clzoeFjg7+ims=;
        b=WcVB6v814s67HDh1DkbPYCFemghnM6jY21eg+zYt3QSQLCJ7nJ3zXSE9oO9HV5M15g
         +0w3R3+EWqcKdM3bHvIyOsEqYQzUiZeuX2HQgBRNsYi+Bd2Vs6cbzn0y3wWEiBwRl1jH
         2rBtjmUEoRw5SszG9BROKbqSd3WFqkjU18joAkq0aNCELD6A+a4Nwp49EP6Rr79ZBCYw
         hYoY0ve6ol91aeVQk9RLWli/kL+EknmEuRlc/5CQ9O48C1S1IFdQvvDZYjBigP91Q+RD
         Abjm7nz4W7VxhfA4fNuIxaUBif+TabewnsblslTes6dZ7THpd16ba733FLRh0iXyiZmG
         8S7g==
X-Forwarded-Encrypted: i=1; AL+hErGFFQ6yOUplc7HaPl1ldODdYwbKy4A4ECfQ7c/nybi9pVVmkd1STQ41dURT18YGkPh3AKdHOrMlTnNil6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoPw8NH3gG6CWkI2+QAvG8EZ+U6xD0zMv7VxXiISnOt9iPIrSn
	9FQXsxf0gyEfKSeb1CLKHSpt2Cmu2p7hEySGjpr8ZYW4vL4sTb6zgr1uHCKiu0gS1AQ=
X-Gm-Gg: AZFdTZcGhlOF60MhWhh/iMX16fh6a/B+Czn8mPti/AB8cL7+nuyVOoN1ogSlzDtJC54
	4KM1AdmVyDDvxKSXtpztH1JmQiiKMbDv7C0h0TOpJRJQ6YSZJob8l1ALeswicZvCs6NaRkPgbI7
	NxVvImul8mAek9FVSos2zZhaXPFk9kgsh646t4EKYS3lXf0mmps504UOQa+SEHyGXeBU6WtPLAi
	+qfFaDiITqu6hmssNrPOgqUh8KaYZEAMOkIgDMbC9alZEfMsdkZBaoRx46/FoZoh+mBhCJEEGuR
	jJEYndngalKBPXc2W2hpIapqBb8TPnzx3jUfQFgPc5o9FlAn59/JFAYHMM5iVHqOL1maSokdJGc
	yNaMc/eu5PydK8fD82e364sP7Kwnl6raGr++8eBgPUIf/Dt0hA+8eeVTDb4PDy02leFQ1lyOFZX
	ujMhM8YP/VmmpIkKXvy6Mz63hrGIHN207q+Yq4I44zK9LvWsyuCypLia+88nPv40v6nC7iN1Qde
	MrEsrun7y+rZNRFBrIZQ9PVQOg3cPzRKqTvB6O5WqtxobOUK7tHhYn3hjdPUmHn0AIELFcODANj
	umBr8Ri2rAN/BbSQPbKs0FwvRime3c2h87Vtzm2N2k2SXj4Fy8CkOn+rAAamX+2lkC4NFSi/mEZ
	YFp3BRUyCcGKg4jTDFD5yK5JTqFZiZvDXAku3Gz0=
X-Received: by 2002:a17:90b:4e84:b0:3ac:8897:7ba5 with SMTP id 98e67ed59e1d1-3b5e06a9134mr9254327a91.59.1796651874174;
        Mon, 07 Dec 2026 05:57:54 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:a659:6b2f:e4fd:b331])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc7157dsm16897601a91.15.2026.12.07.05.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:57:53 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8] nvme-tcp: do not refer to a timed-out request after completing it
Date: Mon,  7 Dec 2026 22:57:41 +0900
Message-ID: <20261207135741.3649557-1-yhlee@isslab.korea.ac.kr>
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

A command that times out while the controller is not LIVE, such as a
connect or an authentication command on a queue that never went live, is
completed in place by nvme_tcp_complete_timed_out().  Stopping the queue
first does nothing here, because nvme_tcp_stop_queue_nowait() only stops
a queue that is LIVE.  queue->request and the send lists can therefore
still point at the request after its bio has been freed, and io_work then
sends from freed memory:

  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb12/0xd10
  Read of size 8 at addr ffff888009432b70 by task kworker/0:1H/105

  CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Not tainted 7.4.0-rc4 #9 PREEMPT(lazy)
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x53/0x70
   print_report+0xd0/0x640
   kasan_report+0xce/0x100
   nvme_tcp_try_send_data+0xb12/0xd10
   nvme_tcp_try_send+0x856/0x1140
   nvme_tcp_io_work+0x125/0x720
   process_one_work+0x6bb/0x1090
   worker_thread+0x45b/0xd10
   kthread+0x2c8/0x3b0
   ret_from_fork+0x36e/0x5a0
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 135:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x10e/0x340
   bio_alloc_bioset+0x214/0x1130
   blkdev_direct_IO+0xd6c/0x1900
   blkdev_write_iter+0x756/0xdc0
   vfs_write+0x5d2/0xcd0
   ksys_write+0xf7/0x1c0
   do_syscall_64+0xdf/0x4c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 105:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x40
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x57/0x80
   kmem_cache_free+0x1b8/0x380
   mempool_free+0xbd/0x110
   bio_free+0x1ab/0x250
   blk_update_request+0x229/0x10e0
   blk_mq_end_request+0x48/0x70
   nvme_tcp_timeout+0x7d3/0xc20
   blk_mq_handle_expired+0x256/0x420
   bt_iter+0x24b/0x340
   blk_mq_queue_tag_busy_iter+0x587/0x12a0
   blk_mq_timeout_work+0x39e/0x4e0
   process_one_work+0x6bb/0x1090
   worker_thread+0x45b/0xd10
   kthread+0x2c8/0x3b0
   ret_from_fork+0x36e/0x5a0
   ret_from_fork_asm+0x1a/0x30

  The buggy address belongs to the object at ffff888009432200
   which belongs to the cache biovec-max of size 4096
  The buggy address is located 2416 bytes inside of
   freed 4096-byte region [ffff888009432200, ffff888009433200)

The queue still refers to the completed request after io_work fails, so
nvme_tcp_fail_request() ends it a second time:

  Oops: general protection fault, probably for non-canonical address 0xdffffc000000001f: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000000f8-0x00000000000000ff]
  CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Tainted: G    B               7.4.0-rc4 #9 PREEMPT(lazy)
  Tainted: [B]=BAD_PAGE
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  RIP: 0010:blk_mq_complete_request_remote+0xce/0x7d0
  Code: c1 ea 03 80 3c 02 00 0f 85 e1 05 00 00 48 b8 00 00 00 00 00 fc ff df 4c 8b 63 10 49 8d bc 24 fe 00 00 00 48 89 fa 48 c1 ea 03 <0f> b6 14 02 48 89 f8 83 e0 07 83 c0 01 38 d0 7c 08 84 d2 0f 85 3d
  RSP: 0018:ffffc90000697a78 EFLAGS: 00010203
  RAX: dffffc0000000000 RBX: ffff888009226740 RCX: 1ffffffff0c15b94
  RDX: 000000000000001f RSI: 1ffff11001244d08 RDI: 00000000000000fe
  RBP: 1ffff920000d2f53 R08: 0000000004208060 R09: 1ffff110012064f6
  R10: ffffc900006975a7 R11: 0000000000000028 R12: 0000000000000000
  R13: 00000000ffffffe0 R14: ffff8880090e002c R15: 1ffff920000d2f6c
  FS:  0000000000000000(0000) GS:ffff88811dff1000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 00000000059e5021 CR3: 0000000009354003 CR4: 0000000000770ef0
  PKRU: 55555554
  Call Trace:
   <TASK>
   nvme_tcp_try_send+0x618/0x1140
   nvme_tcp_io_work+0x125/0x720
   process_one_work+0x6bb/0x1090
   worker_thread+0x45b/0xd10
   kthread+0x2c8/0x3b0
   ret_from_fork+0x36e/0x5a0
   ret_from_fork_asm+0x1a/0x30
   </TASK>
  ---[ end trace 0000000000000000 ]---
  Kernel panic - not syncing: Fatal exception

Under queue_lock, send_mutex and the socket lock (the order
nvme_tcp_try_send() uses), retire the command id and drop the queue's
send references before completing the request.  Skip this if the request
has already been completed elsewhere.  The socket lock keeps the receive
path out meanwhile.  NVME_TCP_Q_ALLOCATED tells whether the socket
exists, so add a barrier where the bit is set.

Retiring the id does not stop a data transfer that had already started:
nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() look up the request with
nvme_cid_to_rq(), which ignores the generation.  Use nvme_find_rq() there,
as nvme_tcp_handle_c2h_data() already does.

nvme-rdma has the same problem in its timeout handler, added by commit
0475a8dcbcee ("nvme-rdma: fix timeout handler"); it will be fixed in a
separate patch.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Fixes: e4fdb2b167ed ("nvme: increment request genctr on completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v7:

- Instead of the handler resetting the receive context, nvme_tcp_recv_data()
  and nvme_tcp_recv_ddgst() resolve the command id with nvme_find_rq(), so a
  retired id is turned away before the data is copied.  The helper that reset
  the context could read the PDU buffer before it was initialised; it is gone.
- The send-side references are dropped only while the request is started and
  not yet completed.
- Draining req_list preserves the send_list order: the drained entries go
  behind what is already queued there instead of in front of it.
- io_work is no longer requeued after the references are dropped.
- The store of queue->sock and NVME_TCP_Q_ALLOCATED are now a paired
  publish and read.

Earlier revisions:

v1: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/
v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/
v3: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/
v4: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/
v5: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/
v6: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/
v7: https://lore.kernel.org/linux-nvme/20261205230458.3354447-1-yhlee@isslab.korea.ac.kr/

 drivers/nvme/host/tcp.c | 82 +++++++++++++++++++++++++++++++++++------
 1 file changed, 70 insertions(+), 12 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..1477bd6578452c 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1001,8 +1001,14 @@ static int nvme_tcp_recv_data(struct nvme_tcp_queue *queue, struct sk_buff *skb,
 {
 	struct nvme_tcp_data_pdu *pdu = (void *)queue->pdu;
 	struct request *rq =
-		nvme_cid_to_rq(nvme_tcp_tagset(queue), pdu->command_id);
-	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
+		nvme_find_rq(nvme_tcp_tagset(queue), pdu->command_id);
+	struct nvme_tcp_request *req;
+
+	if (unlikely(!rq)) {
+		nvme_tcp_init_recv_ctx(queue);
+		return -ENOENT;
+	}
+	req = blk_mq_rq_to_pdu(rq);
 
 	while (true) {
 		int recv_len, ret;
@@ -1077,6 +1083,8 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 	char *ddgst = (char *)&queue->recv_ddgst;
 	size_t recv_len = min_t(size_t, *len, queue->ddgst_remaining);
 	off_t off = NVME_TCP_DIGEST_LENGTH - queue->ddgst_remaining;
+	struct nvme_tcp_request *req;
+	struct request *rq;
 	int ret;
 
 	ret = skb_copy_bits(skb, *offset, &ddgst[off], recv_len);
@@ -1089,11 +1097,14 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 	if (queue->ddgst_remaining)
 		return 0;
 
-	if (queue->recv_ddgst != queue->exp_ddgst) {
-		struct request *rq = nvme_cid_to_rq(nvme_tcp_tagset(queue),
-					pdu->command_id);
-		struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
+	rq = nvme_find_rq(nvme_tcp_tagset(queue), pdu->command_id);
+	if (unlikely(!rq)) {
+		nvme_tcp_init_recv_ctx(queue);
+		return -ENOENT;
+	}
+	req = blk_mq_rq_to_pdu(rq);
 
+	if (queue->recv_ddgst != queue->exp_ddgst) {
 		req->status = cpu_to_le16(NVME_SC_DATA_XFER_ERROR);
 
 		dev_err(queue->ctrl->ctrl.device,
@@ -1103,10 +1114,6 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 	}
 
 	if (pdu->hdr.flags & NVME_TCP_F_DATA_SUCCESS) {
-		struct request *rq = nvme_cid_to_rq(nvme_tcp_tagset(queue),
-					pdu->command_id);
-		struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
-
 		if (unlikely(nvme_tcp_data_in_short(queue, rq)))
 			return -EPROTO;
 
@@ -2254,6 +2261,8 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *nctrl, int qid,
 	if (ret)
 		goto err_init_connect;
 
+	/* publish the socket before the flag that advertises it */
+	smp_wmb();
 	set_bit(NVME_TCP_Q_ALLOCATED, &queue->flags);
 
 	return 0;
@@ -3031,13 +3040,62 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+	LIST_HEAD(pending);
+
+	lockdep_assert_held(&queue->send_mutex);
+
+	if (queue->request == req)
+		queue->request = NULL;
+
+	/* a single entry cannot be unlinked from a lockless list */
+	list_splice_init(&queue->send_list, &pending);
+	nvme_tcp_process_req_list(queue);
+	list_splice(&pending, &queue->send_list);
+
+	if (!list_empty(&req->entry))
+		list_del_init(&req->entry);
+}
+
+static void nvme_tcp_retire_command_id(struct request *rq)
+{
+	struct nvme_request *nr = nvme_req(rq);
+
+	if (!(nr->ctrl->quirks & NVME_QUIRK_SKIP_CID_GEN))
+		nr->genctr++;
+}
+
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
-	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
+	struct nvme_tcp_queue *queue = req->queue;
+	struct nvme_ctrl *ctrl = &queue->ctrl->ctrl;
+	struct sock *sk = NULL;
+
+	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
 
-	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	mutex_lock(&queue->queue_lock);
+	mutex_lock(&queue->send_mutex);
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags)) {
+		/* pairs with the publish in nvme_tcp_alloc_queue() */
+		smp_rmb();
+		sk = queue->sock->sk;
+		/* the receive path runs under the socket lock */
+		lock_sock(sk);
+	}
+
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq)) {
+		nvme_tcp_retire_command_id(rq);
+		nvme_tcp_drop_queue_ref(req);
+	}
 	nvmf_complete_timed_out_request(rq);
+
+	if (sk)
+		release_sock(sk);
+	mutex_unlock(&queue->send_mutex);
+	mutex_unlock(&queue->queue_lock);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)

base-commit: d647c9807cc0b0d3ae6fc4258ee473bb326603a7
-- 
2.43.0

