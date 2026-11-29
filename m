Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922148;
	b=nfRn+TRmgzioTPhqX9e+tdR5PgGHdZVvmxn5ubwDkXL0fFbIGlnHunnz1tzpEocIyJpp
	 qw/xMSMcig90PHCaSiIkkdWtGAjjdKS2Dw8uY9jrFeEgyz1o8jYMErp0YYJcPn7exdGSa
	 gU7kplnRaMEvRZKx7AMlHRraEQTWUTFEznRwjqkNodAFDU0jHK9u0QNnSDrOnOw24mc0b
	 ge7hAwYoY5owmU5INkIOsfqutWDrhX6G0AcJLqBRavm3U52OFpgfWO4bHhtfJ0E1JtyqC
	 UeeOJi/ytAnhAmM++Gctq/7Z4wqyONnbSJJo81+DqXLFEY+fLfzGO/p1S2cz+QJkZvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D0BtVyabZcMT8OnX8tcKwiJNt01EVtGjrJESxKq1mxg=;
	b=PiygrZS3dJVGUielTrbTzLP9OGL6ykbTWRihEC9N+Jf+8kPmNKTKRzx7dlNMhD0y/MWF
	 aOeJqSTWb8m3Z6O8ucz/R6ELv2RHyf7uX56lHuM5zZb5+5PnjyUpLbzcf3em7AY26RIfr
	 EZckCLg8miCkUpC5+Jibjz9Rsz5X6m6rkq4jmbF/otGl+KNKeKy30CEPJerj2o9Jc/OJF
	 sV9+7WPiuZLdUiETkddxM3lMejiI9VW4KXJlJEuoV3K2aw9bq6u198iXTkCfcWhqOGA1W
	 32xI+8BLf4njVg0C10FndhGG22AXVInar4kiIuyBHE2ddGQ4wzafgQhw8b2OoGmbcog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="RrzX3/Cs";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25C8606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25C8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RrzX3/Cs
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f03920c477so78063025ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1795922147; x=1796526947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BtVyabZcMT8OnX8tcKwiJNt01EVtGjrJESxKq1mxg=;
        b=RrzX3/CsepMbhB5N0xv7xf42NqRg9zNm8PtgLdrvEjShJl3Fo47Rx1w3/heZxMKO52
         1sPLRakGDmhN2jgytJo5qCMVaB58CiZJVC5iTyX06f5okAtT3Yh4EUFIkWUOmIziPPFc
         fT8g/uVlfW3Rg00buotZJQLT++qvb14fjVG+buEpeI+0Hl/kzTkGsW2b/UjqksPGq0uW
         425qLu1amx/v0nQpOF86GAy3C+JlfBjgPvUP7HRFKUSTx8WL+Dlm92vc0Mnov05FRuYO
         /m1zSR5RqSGKXyehZN3q6LCHEL+30HQWxqFgRaQxW/lQKvL94+8off23zLFSdjD9n2up
         SksQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795922147; x=1796526947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BtVyabZcMT8OnX8tcKwiJNt01EVtGjrJESxKq1mxg=;
        b=qXg5eJfCKwW+EW6yKMtySu+IVo3G+ANvj5rzKLJlCkcEac5vPbSZM4k6Hun1b5bsm2
         P+wFfMHo34M8q8a3yy9OppqcRLRYvcYEROH4shncQyyHzy0iEU3q/KMnCLB6an898CST
         4w+LfyMhNqC7NbGcSTq8ei/w0Ufo/1C8rgEXYp2II26APzuMGmDJlfrwQYc3C+lZUCiv
         YCQFNVJ2eCUjUG1AwQCjgArq73kfm77y7LXblw1/U4ctMfeabuBKVqiDLFYupBIAwXsz
         7cHQmHK8mes9YVEyZZo31QlXfOnkyLL2H+iG5THenPFVkqFXuhrcl4j0Ng9p749LJbfr
         BgXQ==
X-Forwarded-Encrypted: i=1; AL+hErGrJ1kC95QqIMRZZ++m4Jhne3xOKFXUss3DBd0HmPzAHRLVHqwcptrwfeeYmhUaPT6xC+CQwi0PXWGoDgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bE7ufrn/7PChntT3tsNPUVs5wzdbXP7+UGIzs86v3eleCl6+u
	B8ehEE1AS1figmnB/9ePdwVIwDijcWDO2z3KbjfYLNsr/nWlbPivCRHN/zbAZjiKYnswKA9VZeQ
	B+Aa1
X-Gm-Gg: AZFdTZfXSWd++kEsWeJtv5IMIf6x4OefSiYIuicBzkaUOsGRJYU3POsP2ngzGUl8LLJ
	uPrKAzZsK/t11Tt6H9jhlKREvv7DUHZ4LemQAMWxoFL77HG05HjO3Bke0FBhpA4F3BRJAneqf4l
	fxdPyFZTu1RsQ/dEq9ghMk89lPFMagS4M/Fhp2xLTOq0bPh+BO6ppjuH6cxb9AbtPreXMq6Iw+9
	h69kFvzJz9oB7QFqi0B4Xw7Va9O7dk2Y6SbYzoobriMKfjK4tt+0OT/++P+u4eDpOClHcU7F3R5
	5MJMOnLyNa8ggKGHfcXDSN/kcQ58Ij6rENerYh19RQEKeZ2m3exk79RLtE8Os9DR/deo+xLdyuk
	2ADVdo5+qhp+sHMQ94vqfInqpQQk1lKVRRpx8Gng1HMdIOpHPNex7qS7npI0Swb+1KMWpI3a10e
	ZTVdqE1kSbcyQPubhXnUd1PwFMzFfqPcaUYraK9qSbaj7E4wJYshdSVasQ7d1566cmUnOwTkYm2
	p7NUa7sQbWh7so2n8Ljimy4ZVRplS7JtUmzVKd6QdhnbKaT3d4aMygVrCkmObJlaPydGJQ++UEV
	5KY+3U1hCqgtb1+9M84+ER/U9DfSEDLZLtoi9Qew8BpF9jR/huoDgXNershFVL2N0BWfK2P5+gf
	+23JOHvtrt+Xk2KQVr9eGZ6UiEXYqqOwNIeMspQ==
X-Received: by 2002:a17:902:ef45:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f03f0fc429mr313192295ad.14.1795922146616;
        Sat, 28 Nov 2026 19:15:46 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:6f59:47a4:ea7d:c825])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1482c3sm140205335ad.73.2026.11.28.19.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:15:45 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme-tcp: drop the queue's reference to a timed-out request
Date: Sun, 29 Nov 2026 12:15:37 +0900
Message-ID: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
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

When a command times out while the controller is not LIVE, error
recovery is not an option: nvme_tcp_error_recovery() can only move the
controller to RESETTING from NEW or LIVE, so from CONNECTING it returns
without doing anything and no teardown runs.  nvme_tcp_timeout()
therefore completes the command itself.  nvme_tcp_complete_timed_out()
stops the one queue the command was on and ends the request, which
frees its bio.

Stopping the queue cancels io_work, but it does not drop the queue's
own references to that request.  The queue refers to a request as
queue->request while it is being sent, and through its send_list or
req_list while the request waits its turn.  All three are dropped only
by the send path itself, in nvme_tcp_fetch_request() and
nvme_tcp_done_send_req(), and stopping the queue is what shuts that
path down, so the references outlive the completion.

The same completion releases the reconnect's freeze wait, so the
controller is switched to LIVE while that queue is still stopped:
NVME_TCP_Q_LIVE is set only by nvme_tcp_start_queue(), which needs a
new connect.  nvme_check_ready() lets a command through as soon as the
controller state is LIVE without looking at the queue, so blk-mq
dispatches to the stopped queue, nvme_tcp_queue_request() arms io_work
again, and the send path walks the bio that was freed:

  [   74.380132] BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb12/0xd10
  [   74.380204] Read of size 8 at addr ffff888009432b70 by task kworker/0:1H/105
  [   74.380213]
  [   74.380222] CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Not tainted 7.4.0-rc4-N1SORC-00743-gb6be37eaaa07 #9 PREEMPT(lazy)
  [   74.380233] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  [   74.380240] Workqueue: nvme_tcp_wq nvme_tcp_io_work
  [   74.380256] Call Trace:
  [   74.380261]  <TASK>
  [   74.380266]  dump_stack_lvl+0x53/0x70
  [   74.380305]  print_report+0xd0/0x640
  [   74.380384]  kasan_report+0xce/0x100
  [   74.380405]  nvme_tcp_try_send_data+0xb12/0xd10
  [   74.380459]  nvme_tcp_try_send+0x856/0x1140
  [   74.380491]  nvme_tcp_io_work+0x125/0x720
  [   74.380520]  process_one_work+0x6bb/0x1090
  [   74.380577]  worker_thread+0x45b/0xd10
  [   74.380605]  kthread+0x2c8/0x3b0
  [   74.380635]  ret_from_fork+0x36e/0x5a0
  [   74.380683]  ret_from_fork_asm+0x1a/0x30
  [   74.380695]  </TASK>
  [   74.380698]
  [   74.380700] Allocated by task 135:
  [   74.380706]  kasan_save_stack+0x33/0x60
  [   74.380715]  kasan_save_track+0x14/0x40
  [   74.380724]  __kasan_slab_alloc+0x6e/0x70
  [   74.380732]  kmem_cache_alloc_noprof+0x10e/0x340
  [   74.380740]  bio_alloc_bioset+0x214/0x1130
  [   74.380759]  blkdev_direct_IO+0xd6c/0x1900
  [   74.380769]  blkdev_write_iter+0x756/0xdc0
  [   74.380778]  vfs_write+0x5d2/0xcd0
  [   74.380787]  ksys_write+0xf7/0x1c0
  [   74.380796]  do_syscall_64+0xdf/0x4c0
  [   74.380805]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  [   74.380812]
  [   74.380814] Freed by task 105:
  [   74.380818]  kasan_save_stack+0x33/0x60
  [   74.380826]  kasan_save_track+0x14/0x40
  [   74.380835]  kasan_save_free_info+0x3b/0x60
  [   74.380842]  __kasan_slab_free+0x57/0x80
  [   74.380850]  kmem_cache_free+0x1b8/0x380
  [   74.380858]  mempool_free+0xbd/0x110
  [   74.380871]  bio_free+0x1ab/0x250
  [   74.380878]  blk_update_request+0x229/0x10e0
  [   74.380886]  blk_mq_end_request+0x48/0x70
  [   74.380894]  nvme_tcp_timeout+0x7d3/0xc20
  [   74.380902]  blk_mq_handle_expired+0x256/0x420
  [   74.380909]  bt_iter+0x24b/0x340
  [   74.380918]  blk_mq_queue_tag_busy_iter+0x587/0x12a0
  [   74.380928]  blk_mq_timeout_work+0x39e/0x4e0
  [   74.380935]  process_one_work+0x6bb/0x1090
  [   74.380943]  worker_thread+0x45b/0xd10
  [   74.380952]  kthread+0x2c8/0x3b0
  [   74.380958]  ret_from_fork+0x36e/0x5a0
  [   74.380964]  ret_from_fork_asm+0x1a/0x30

The queue still refers to the completed request after io_work fails,
so nvme_tcp_fail_request() ends it a second time:

  [   74.383642] Oops: general protection fault, probably for non-canonical address 0xdffffc000000001f: 0000 [#1] SMP KASAN NOPTI
  [   74.693982] KASAN: null-ptr-deref in range [0x00000000000000f8-0x00000000000000ff]
  [   74.703238] CPU: 0 UID: 0 PID: 105 Comm: kworker/0:1H Tainted: G    B               7.4.0-rc4-N1SORC-00743-gb6be37eaaa07 #9 PREEMPT(lazy)
  [   74.705263] Tainted: [B]=BAD_PAGE
  [   74.705896] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
  [   74.707920] Workqueue: nvme_tcp_wq nvme_tcp_io_work
  [   74.708785] RIP: 0010:blk_mq_complete_request_remote+0xce/0x7d0
  [   74.712738] RSP: 0018:ffffc90000697a78 EFLAGS: 00010203
  [   74.713688] RAX: dffffc0000000000 RBX: ffff888009226740 RCX: 1ffffffff0c15b94
  [   74.715088] RDX: 000000000000001f RSI: 1ffff11001244d08 RDI: 00000000000000fe
  [   74.716498] RBP: 1ffff920000d2f53 R08: 0000000004208060 R09: 1ffff110012064f6
  [   74.717769] R10: ffffc900006975a7 R11: 0000000000000028 R12: 0000000000000000
  [   74.718971] R13: 00000000ffffffe0 R14: ffff8880090e002c R15: 1ffff920000d2f6c
  [   74.720109] FS:  0000000000000000(0000) GS:ffff88811dff1000(0000) knlGS:0000000000000000
  [   74.721514] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  [   74.722599] CR2: 00000000059e5021 CR3: 0000000009354003 CR4: 0000000000770ef0
  [   74.723869] PKRU: 55555554
  [   74.724361] Call Trace:
  [   74.724801]  <TASK>
  [   74.726775]  nvme_tcp_try_send+0x618/0x1140
  [   74.728929]  nvme_tcp_io_work+0x125/0x720
  [   74.731636]  process_one_work+0x6bb/0x1090
  [   74.736361]  worker_thread+0x45b/0xd10
  [   74.738504]  kthread+0x2c8/0x3b0
  [   74.740811]  ret_from_fork+0x36e/0x5a0
  [   74.743691]  ret_from_fork_asm+0x1a/0x30
  [   74.744374]  </TASK>
  [   74.744840] ---[ end trace 0000000000000000 ]---

The controller is a remote peer.  A target that stops answering for
longer than the command timeout while the association is being
re-established is enough to reach the state above - a LIVE controller
dispatching to a stopped queue - with no help from the host; that much
was measured with a namespace whose completions were delayed past the
timeout.  The queue is only left referring to the completed request if
the association also dies while that request is being sent, which had
to be forced to reproduce it, so the window is narrow.  Both halves
are on the wire side of the host.

Drop the queue's references to the request before completing it.  The
nvme_tcp_stop_queue() call right above has already shut the socket down
and cancel_work_sync()ed io_work under the queue lock, so the only
thing left that can be in the send path is a direct send from
.queue_rq; take send_mutex against that.  send_mutex is initialized in
nvme_tcp_init_queue() and destroyed in nvme_tcp_exit_queue(), so it is
valid for as long as the controller is.  Closing the reference closes
the second completion too, because that can only reach the request
through the same two references.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/tcp.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..ca3a63d260ed87 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,12 +3031,46 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+/*
+ * The timeout handler below completes the request itself, which ends it and
+ * frees its bio.  The queue the request was being sent on can still hold a
+ * reference to it: as queue->request if a send was in progress, or linked on
+ * the queue's send_list or req_list if it was waiting its turn.  Stopping the
+ * queue cancels io_work but drops none of those references, and nothing else
+ * drops them either - only the send path does, and that is what was just shut
+ * down.  If the queue is handed work again the send path picks the request up
+ * and walks the bio this completion is about to free.
+ *
+ * Drop the queue's references to the request before completing it.
+ */
+static void nvme_tcp_drop_queue_ref(struct nvme_tcp_request *req)
+{
+	struct nvme_tcp_queue *queue = req->queue;
+
+	mutex_lock(&queue->send_mutex);
+
+	if (queue->request == req)
+		queue->request = NULL;
+
+	/*
+	 * req_list is a lockless list, so a single entry cannot be removed
+	 * from it; splice it onto send_list first, as the send path does.
+	 */
+	nvme_tcp_process_req_list(queue);
+	if (!list_empty(&req->entry))
+		list_del_init(&req->entry);
+	init_llist_node(&req->lentry);
+
+	mutex_unlock(&queue->send_mutex);
+}
+
 static void nvme_tcp_complete_timed_out(struct request *rq)
 {
 	struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
 	struct nvme_ctrl *ctrl = &req->queue->ctrl->ctrl;
 
 	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	nvme_tcp_drop_queue_ref(req);
 	nvmf_complete_timed_out_request(rq);
 }
 
-- 
2.43.0

