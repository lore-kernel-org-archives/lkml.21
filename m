Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217565;
	b=GxyOFWBa+grQ5FQ9q8L1MbHi1mV+uKZSvgB8hFcPnnxUBpsm91OGqq++KRRSerBXZDvh
	 5UQB3/Fv7AzYQqb1jRHgp4FZM7LFHSRz6Owug5fZRNVrKc4+28gfdBSNV2kfd1GY6qr/H
	 AiiNf8t/25ntbIl07q+YnVU9k+baS6YePq3h5Ox40fwWqZ7//KV7HNWUHqkmUeUDM9Dzr
	 NyANOgCub0dR24IhLCatPfYtHGspTmNDYQz+uFfF1sQhlHo9GW/Tf4sewniNAf7e6cfyq
	 8AhGktWn4tA+Fm7oJHi61phDYn6+G407043BPJ4gqPYkaozZ+GSg3ZdLya1PXS2LP+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=;
	b=YqrTaKsn6wN7OjCO2zoGHkqHsW3veul0MqG0srKiUoFlqd+bzRwKNS8K5gZbOZI/1u+h
	 3L/K8CpslZcGGwZTgSSlBQzsnTvfMriJxjTbjn4jBn+HE37z4D9yskTTTTZj+N3Eju9qo
	 bAiVctvxLoCBrtsSuf3ejMn1gNySjdru9dqdb86NbZvTYorVHx73svfnRJg6718uTKk3K
	 O6OHX2guFV8zq2EhqWCqrDmRl0T8uQTCSh3xEMxtMScCcCGWPXISQm6Y6pSHs35aNA3V1
	 CHHE4j/+01Mjl28rqbHpEoyJAjSKtyMV/4pjwnFvIqUmGwjpQjW22FCNUFaCKC1XqSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DEL2KDP9;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478FF606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 478FF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DEL2KDP9
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so6156097a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796217564; x=1796822364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=;
        b=DEL2KDP9t2OV/t/bUQU22x6C+s8UkYWvqILsqzaLjBExz7dfSyUqqlz4jG/7Y7Wb9e
         /KWJaNjhF3yIRROUjbe+L441YnwSvICCBO6orZzjZ/7Ve4q+EDt4zwsh+pPQ70w+6sop
         PI1dRzDumDMWznoJfHZbtz/nMXHnFVyljSv/4vTIntCelhWMNz2165cxx5xogoWZurEL
         Iba3JD4/3ec7ZO7jioeI2n8yDB0xuN6Yf1nSkyFPC6odnzkxeyoj/HQllpNELwXMGuYf
         GMc8sxguBRrUkx/4XC31QN9KLD32hrmk3P0VRZKJNAADEQp1IypAz5rUZv+83K+dBadE
         RcGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217564; x=1796822364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rTxDLkOrMdGlYNbUnF85RGbaesso7oupOT8MqkUpoKA=;
        b=tZvUp6ULgBhP9tZusPfnrOsgFE7XYWmESxRfEtypY1XL8gIjVPcKHde8Z0sCny1zgj
         3R849SZak5ev9wz+BF7KyT8qan8WkY0TpOVcBzzjTGccaWTS8tN332bFsvyW1sHlVtVX
         OWWApkvWAIy46u3BGtDZQLZl/vkSNUM5pkwRXP/UgvHlbNLV7dCKVlNRzPccSR8i1LCl
         8l0DL4jsagZAk3QZfGIFjoTdcwUlF22sgVqs7DPk96NmEbcKdy6m4WqSzUiNMaApRTwE
         NJVtDh+m/wfULj0YDo3wvxxxOcCRCBTDjuCnDx37W0BIAn3QXkI24uluXxEypn+AVvcy
         OFaw==
X-Forwarded-Encrypted: i=1; AL+hErHPKyrqGM7akL8ocLnzR+hcczpxjz98eBEMcERL1kXXICqIq6rV2p3J3aJq9eV8VQY2gz8ysE3SlBqYcuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K7KLOLPKFY4fwOblBjmI6V5jFJg0hipeQodalI4uu6UGHdfbZ
	ZHgDBcSkK71TOMRD2Mp5W1TNMlS/ZtwA1qJ5YjYnwplz/eyoZ47JxtBqIpoejMIQOmk=
X-Gm-Gg: AZFdTZcW3gVojhTZgqD0ZopWs5xcQyCMFHbqJ4/q5G25/nvdZR7pQQCzEbqpptjhYU0
	pfrV9NFYc18UlWCptI9THAhM1aKm9pzqNXzBvitsjXaqvtVfBOKkXCEgWiY8t/G/J9sxyy9Hpaz
	443T2DxXfJ94utHMjabci23idnZ7DEhKPJZR2I6mks2J3YJvs4kYwyk+6ZZ7SGHr8DG6ApXxpya
	4+HDjNFqGsJu+K2jh6hp+0SGYPhMTfvxxfq4SQrkmBaqKTl3hGFZcCZtGVVYVUmVkr+/AvGrEJT
	JKHy7HK3dWf+sbxN0ubzlRM5SfTMouqT9RGiajR+auYiGEhvv9W/BycvtD4v5j3lDJ80qPi3dnM
	t5GzgHAiG7DHQfVG3veVFNvE4nHjFQz0wKhUWu4UcWBYtIfxiz5/XMXLJstHE9jwR9p9/i9ELvq
	KWn7CFOpGPzT5EWN5eKng8c6j3w09tq5J/pfyUaxsG73Hh4ILk3n05NrHqPbZ2DNqqwnPQCK+Uo
	X1Il/BRd1l5C1l3zj09luYCp5yqoX4PxWk8IErb3bClWzXwDRUuwnEu8biX7oAWY+N0gHDINMIB
	1Ksksl8iyFTTpEBJttYFbJXr2N6zQO9ydLPUJ9D+w5N/Fq3DZBscEKs3/WO7i23RNM729S3/h2v
	ZV5rtPOjWFCicdvK8Q4qggRgeH34e6tJIPeCoRg==
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id 98e67ed59e1d1-3b41c8ffa9fmr42652141a91.17.1796217564314;
        Wed, 02 Dec 2026 05:19:24 -0800 (PST)
Received: from localhost.localdomain ([2406:5900:1044:110c:692b:79be:9ef5:6ca5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm64821740a91.3.2026.12.02.05.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:19:24 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] nvme-tcp: drop the queue's reference to a timed-out request
Date: Wed,  2 Dec 2026 22:19:08 +0900
Message-ID: <20261202131909.2556796-2-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
References: <20261202131909.2556796-1-yhlee@isslab.korea.ac.kr>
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
NEW or LIVE, so a command that times out while the controller is
CONNECTING is completed in place instead: nvme_tcp_complete_timed_out()
stops the one queue the command was on and ends the request, which frees
its bio.

Stopping the queue cancels io_work but drops none of the queue's own
references to that request.  The queue refers to it as queue->request
while it is being sent, and through send_list or req_list while it waits
its turn; all three are dropped only by the send path, in
nvme_tcp_fetch_request() and nvme_tcp_done_send_req(), and stopping the
queue is what shuts that path down.

The same completion releases the reconnect's freeze wait, so the
controller goes LIVE while that queue is still stopped - NVME_TCP_Q_LIVE
is set only by nvme_tcp_start_queue(), which needs a new connect.
nvme_check_ready() looks at the controller state and not at the queue, so
blk-mq dispatches to the stopped queue, nvme_tcp_queue_request() arms
io_work, and the send path walks the freed bio:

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
re-established reaches the state above - a LIVE controller dispatching to
a stopped queue - with no help from the host.  The queue is only left
referring to the completed request if the association also dies while
that request is being sent, so the window is narrow.

Drop the queue's references before completing the request.  The
nvme_tcp_stop_queue() call right above has already shut the socket down
and cancel_work_sync()ed io_work under the queue lock, so the only thing
left in the send path is a direct send from .queue_rq; take send_mutex
against that.  send_mutex is valid for as long as the controller is.
This closes the second completion too, which can only reach the request
through the same references.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
 drivers/nvme/host/tcp.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..5320375d6f691f 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3031,12 +3031,36 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
 	nvme_tcp_queue_request(&ctrl->async_req, true);
 }
 
+/*
+ * Completing the request below frees its bio, but the queue can still refer to
+ * it - as queue->request, or linked on send_list or req_list - and only the
+ * send path drops those, which stopping the queue has just shut down.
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
+	/* a single entry cannot be unlinked from a lockless list */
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

