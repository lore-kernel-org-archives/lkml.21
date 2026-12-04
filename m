Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392440;
	b=Um4QIAk3uHdk3Evn1zizcSXMxovtJXbQ/p3El2/dvTXGxTrWuFHrgsFyP7UTxuudm+Yi
	 sAApKtrQFeS9Zw73APMcVQf9kZsJB2kAU6wIy/aENf9cNzH1vB2P5IMH1svjraFrHomLJ
	 iuatQMVtLSAkrW1wPyg1+7ILz7a1bghfffbWZmOuC8RxWbTzkTvKt5PoaX3z5B7eovBhg
	 OhjUmHWqiOMccSvHrzwxg8iRrlJJvuhWUqhhj9z0vxM9a3SFUYLcAR6QPCcZ/k25glsYk
	 SX6GqUc3SjwrEz1cyu2nRzNppmOcVKEGL1BgIy0TeEntbUtrcpjPZ05UcknNwLMUvVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=;
	b=t9x9sw7wkwMRDXkVVXM9gRZBIru4iMpzEF7Dl+7dem46QoB3xy2ov3hIcqCSTU+Ye70Z
	 P+dPTV/LmtyW1dVh6RbDFerYrysy62/B1mY0uJehMTriezcHi3zYK9uUZirwHKtZJDMnF
	 KH2RjEBxwHNz6IN/Lhhi1Gam1L/OpGRkVKUSiZ0DFSCU/zDsWGaq5pGwWw+SmEJ/sNjsG
	 nwCBdTjzN7pq++230IP6vh2oEpmvrhqdQwNhfGvGO8HhSmpD5sBldGDyNldI8uhLoqGvh
	 MbSpMjmCfF/IKYFnX7jKJdMrodZt36vDAU1BjXH4pgU26yTenTQ9SRJTXqEcrLknGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxqHnHC1;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1B3606A33F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1B3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UxqHnHC1
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so428014b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796392440; x=1796997240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=;
        b=UxqHnHC1FwBIVOiggP8J6z/9fKWZG5VO7xeh8iiAfRfkLm8/Q9yjARZvRGjHt/ZnLH
         Q+u8510AM2HGIzRFWdIA/JLXbjA50bqYHaq8TsakCc5ah0grUrOPcYXp2r2AGU9RDZlt
         17ufOwyW4YKRKptM/RZmQqTM6dt73HnpmRo72/0hdxyfNCj6oSg7GKepfrAiTVnkI9Ob
         IHtqs80kuu27UhKtPB358PnaCMkjMmhF7rM5mwxcraMMBWjS2q0vwUwC5TKILPk0dIrb
         0A541112lMzkgHIevOaaTSqYpKPU5vDfARFsSNQ2cj8uMiYhy4whJ3imh5Bt7f29/uo4
         qA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392440; x=1796997240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMb7xpFFVxc+wB/HKRpzQCLG9x6FQ39A/4VRAPz2ljA=;
        b=ea8lgsVbTj8WGxW4KpycKlual8P4JCLDzcR27ttKJvwUPs3jHsq/S40Lq2eqpYhs2S
         0iwzpNKzHXrYVm7J73HjvStwSl56kOyTFHtAq/q1KGhy+ZASsNbrbHLPLK0arfiB7P3u
         RSqvitSoDcs0rfJsmHphAJtmRT/+azfgVqVWBLl+nCBfDocMd8zK7TuNzPIFlKZhcMbB
         DDRsKe0E4esN+PubJRPgimrJFuC9QdqFo98TZNRd+tagOO9lLBbHeh7HJOdFejLqkQW3
         Lxq1pcsc37P8XySWKkoSSs/nId8kKoBEFK+3vjWWAGJIxJ7zBVrlIxpMzviyVv+CuUdf
         gagQ==
X-Forwarded-Encrypted: i=1; AL+hErGcgjn8QAkwi619nOasfhAq4fksugMYXCZGqHQBSNe/uwYXFY84wbvGTgD0fKa0PfK2xGLVWSptODLvO0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gce5CvIDjalXSDMrHbqobSXYixex0pT+MTqEsajynpguDvlAS
	FGiEwZaVSqqVuP9VjdJ6S6/5V1iBqnzZ4/mVPp7PyqFoMUNX0zpPf7FFrQ+qWyAoz4nvXWSWMOn
	VZlMr7Bo=
X-Gm-Gg: AZFdTZcDWs4gFhPZFaJx7o+wN1jBKhZICzQQ2V2Ad3iDqEJjIVuv1X7LR0PL0eE4AMC
	XrAI+D7C3MT5PBG7wJMhp4nH46XLmo3VBHAFKIEV7QhyspyWAYCVZh7iLj/UBeYs4RezPmP/wLp
	Ry3KxOYsHHoDrTZHokms0QK0cAzMY0oH4wStgNV8yTCpwPLY/VV9/SeahDSmMNDr7k5KjfhnalY
	sK/nPNUIe6bqnd+wKvZqAuDLnmVmwTBxCknhmyfQhgIu2Wb6xpcxCDdtXKSx0Nufnf1YzwtwbNL
	bCenHcAAcYLJmDJu/C/sblm4oD90ji71140uPBAOM1849ITOAr6cbx1VZPo9RtObnRnuqnNpehH
	z7FX8joyqrFDYeMPJYsAx6rAH+4LC+wgAktdE2Sftltzn36kfEXt4ENLNZJow+JGzxEOpkunAZv
	hdFG0FLTUZdVG+ABniOSGGz/Rc3gsGPCeY/tWWO+BDxzjGe91VBXZ+qboi8zpcCNilNhx+NopBp
	cFuQj7dxXcP79KT5pcVkPJYCGVPZgDqh3x8F+Ye6kR2COrjC3iGLlkQa/DuOrSAAV5x+5NqIgDC
	mPDcXaP2L3HHyW52XGZidXsah5ezeON5hrowe03fFN8s2xZy50JDQbbNQzMX1HLN1xMGd1Ht2Rr
	TkUAkOvoQSEbzN4gwVdg7Ef2iPkKt3W0aT3pN5UsNXIB1D6RAq7IL9nlQ7IM=
X-Received: by 2002:a05:6a00:39a3:b0:8b1:3137:d78b with SMTP id d2e1a72fcca58-8de2e3dca71mr1901923b3a.48.1796392439769;
        Fri, 04 Dec 2026 05:53:59 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:d140:cd17:6950:d2f5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f3f95sm1611157b3a.11.2026.12.04.05.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:53:59 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] nvme-tcp: do not leave a timed-out request reachable from its queue
Date: Fri,  4 Dec 2026 22:53:45 +0900
Message-ID: <20261204135345.2994739-3-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
References: <20261204135345.2994739-1-yhlee@isslab.korea.ac.kr>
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

nvme_tcp_error_recovery() can only move the controller to RESETTING from
NEW or LIVE, so a command that times out while it is CONNECTING is
completed in place: nvme_tcp_complete_timed_out() stops the queue and ends
the request, which frees its bio.  That does not take the request away
from the queue, and for a queue that never reached NVME_TCP_Q_LIVE - the
one carrying a connect or an in-band authentication command -
nvme_tcp_stop_queue_nowait() neither shuts the socket down nor cancels
io_work.  The send references, queue->request and the send_list and
req_list links, are dropped only by the send path; io_work may already
have resolved the command id; and a C2HData header leaves the receive
context aimed at this request, where nvme_tcp_recv_data() resolves it with
nvme_cid_to_rq() and no generation check.

The send references are enough on their own.  The completion releases the
reconnect's freeze wait and the controller goes LIVE while this queue is
still stopped, so it is dispatched to again and the send path walks the
freed bio:

  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb12/0xd10
  Read of size 8 at addr ffff888009432b70 by task kworker/0:1H/105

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

So retire the request first: the command id, while the socket is still up;
then cancel_work_sync(), which lets a resolve already in flight finish;
then the send references under send_mutex; then the receive context and
the completion under the socket lock, which the receive path holds across
read_sock().  Retiring the id last does not work - the lock serialises the
receive path but does not order it, so an io_work armed after the cancel
can take it first and resolve with the generation still unchanged.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/tcp.c | 46 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..b89d763372b5c2 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,13 +3031,59 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+
+	mutex_lock(&queue->send_mutex);
+
+	if (queue->request == req)
+		queue->request = NULL;
+
+	/* a single entry cannot be unlinked from a lockless list */
+	nvme_tcp_process_req_list(queue);
+	if (!list_empty(&req->entry))
+		list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
+
+	mutex_unlock(&queue->send_mutex);
+}
+
+/* the data and digest paths resolve this id without a generation check */
+static void nvme_tcp_drop_recv_ctx(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+	struct nvme_tcp_data_pdu *pdu = (void *)queue->pdu;
+
+	if (nvme_tcp_recv_state(queue) == NVME_TCP_RECV_PDU)
+		return;
+
+	if (nvme_cid_to_rq(nvme_tcp_tagset(queue), pdu->command_id) !=
+	    blk_mq_rq_from_pdu(req))
+		return;
+
+	nvme_tcp_init_recv_ctx(queue);
+}
+
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
 	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
+	struct sock *sk = req->queue->sock->sk;
+
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
+		nvmf_retire_timed_out_command(rq);
 
 	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+
+	cancel_work_sync(&req->queue->io_work);
+	nvme_tcp_drop_queue_ref(req);
+
+	/* the receive path holds this across read_sock() */
+	lock_sock(sk);
+	nvme_tcp_drop_recv_ctx(req);
 	nvmf_complete_timed_out_request(rq);
+	release_sock(sk);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
-- 
2.43.0

