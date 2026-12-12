Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079281;
	b=jHSef5+gg+wpnRg+K4QXDMVFIpygsFt+B1SaGFMtuG9yN6A+f7JOXvxjBs956c2Z+bmz
	 cgxTqbkG0SjLsPZmu3eKHB+laq8JWhziNKpCmepAahWKTvBw2lwSTKjPxD+tjWdsRzipt
	 cYpbJZoo7mcL5cgMkFWGrttd9CPR8bnXateVbrAs2pm4waANPwnN1qFhZjdNLke88qfVY
	 p5WJidVl0DOhZLSqnaOffJnFZw3YBGb/6t8FmNzDl0JeIBJV5XCxxUS0Wpqembw8EHEWG
	 cSO4GmCbBLssGqaIFEPU8mYknNspZ0A21peWuA0TT0CeRbUS5eLkqw6cg6bAxW5gNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=;
	b=Uw+TR3ZsfKGzJRrU5925mU9mpP7SpvaUuXSt0G7z2CKIK3KLDmJuKUcojW5j5Tg9IrB9
	 OFozHASI6pgxyKPp84i9EcLdQANWdB6mGekwHwDqNYYQKu7b1D23WAfe5MBOO2OkA9Fu1
	 RGta2LoODXth4VeJCSWLkAn1h2ymNpUSYfJ7X4tqKgLgmwz2s/DaTm8lVM2CwfO4587xM
	 JXFhZfBcdrR02Vp7a384vozxhbPoj0Sj5bcIEfcYsPhgwVjH+dlkPtQv4E0ncJH4KMNai
	 qT79vLdi9pKNK1xDsIB2TXRrH7raGxY02oZvIPgiRU2DZEcEkeZbSO0BZMdeu/UdIKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gHR8oW4P;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25309606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25309606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gHR8oW4P
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so157732a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797079279; x=1797684079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=;
        b=gHR8oW4PHXwg2vxzK8cZsAxwvuG22RNR5vpOk0K2QGVSIMa7L8h3tqZQmh1v77x/7h
         UhXMq+SFxyKWvJkGpqXrOKJ9/L1jv0VRSEYcVC4nzeKpRk+iZVcifq1+VnoH4jl9UYsN
         OW96G426S96cNAgLjvHrnHoq6q5rgeWwkhtCzDgbDlGM+s0C7c5cjb+I0pwLgnJFTTSN
         uwucjZCBEjOFNGN4TE0AtXh/6B86SK1ftRuqYvfhjeZiOz6t/GQYCyoYB/A0Et/Y+jNx
         f1L5Ov9Ujo1TM9Ilf4qFffcAE7xfJTS0azPvBdODHsdgFzGHatr59+DGPJJeSI+JNgas
         bQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079279; x=1797684079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0yFHbB/6yWKVGxoyKXwpghK1P7FBZyUVoAwmJnYRm4=;
        b=JT1YkexLTeRYFn84ozDXJ2bbP0bJtdEEmP4K18NFzl3sw6jyj4Tbekr2q3e08HWVUe
         7GJqSJLfTvtMnyhM+uNa2/OmXNwpXsWU+YstgK8TdyAYcwwnJ4Cn8vp9iw76h4JhCx1/
         mb9+qwd5MFI78vYmksjNgx6f7NfVkoVVTz5PRNyDhUS6oJiuL8V+Mvbqu3C5cD/1a3f7
         Yj3umw30c/9jYPH2Tc+FzS9i+MA25SV0lFU/MF4pwcjaU/wlR8FdU3ffzsM9gIa9+wzy
         cfw1MFA3bMsigI8ngqtuMcKGxar1/DM0Fhhigp7dhu/p+KGYs6I2+3uTIOXtyGiyg30A
         VnIw==
X-Forwarded-Encrypted: i=1; AL+hErFqAJY3wj+fR7Y9O4QTjCSu+vKgx15qyTp5vNpoxlGfRDtu49cHa7RDzV2kwJaG19SeUY3UnXc+b56XDZY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbxAVn4Zl1RSExWIo0kchGuez06Rf259FAoeNicMQIjKlsYgEx
	nho6V9ZtvDr7mRqb9Z36sfwa+LGA1GMFpKr12JklkbcdA2f7S+O5cWS256RcMczL7Gs=
X-Gm-Gg: AZFdTZcQm4n0HxekZBWnf959CUHl8jhdY7/38pFMUfKTIEq801yHPzpG0+Qy8IRcang
	q71Z7au6TLV4tlHyiGVL0TwsvVkqlqHGxPZQ3ZLHwevCDkIx/kV1LkRCoUbP0eYj/13cKW7G7hK
	x6Xue09CKGeIU7IeTLs/CoYM4BpdGbw8gYaGVwzNLYcj2LBmow0FYMS9lOXi0eXwbP4PrJtIjZh
	gx/CXvymbtTdd5OT8z3AsCd0jQ07SekhxgW+C8IjAQuoMRDZhMTKhbqq3+uaNS+ruQhZx6hKJpN
	Dy4+HnS8usRzJQTVGgzwyu3b38R0DyoXfDX6aydD5bsLfZjepS6jB83v84ko+os2g08726TkZX8
	6Z+de5v5gzhWz4d8c/OMQSyotAYYd3mMvBHXhTaquRivCiQLGe0WdJbTpHNP5vTYMYi8+SxSrau
	Vfr3xunjCj669fppPIuOnVp4AIKQwCQZc/NoKSjle5rizkHEnOhrutUFK1FSJ4N/wnWKE1BYreq
	0lej/KaAvu/xdhyQH05rxWE1V9mjizY9M9cgKc5MBlK+/EiuBzN2j+N+p6iih8sAuGWsPFjFYJi
	z3eJ0MLccGNNbhHd1FT/qGEu22eOCxszwtIs0oDtTYJ0zi4blDZdjAkZYBS1DOmVY43A8HWK/HT
	2fsuq6AZmof7Cr7A58TkuHiaZ/zNufOmDizgYoQ==
X-Received: by 2002:a17:90b:3f43:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b8ea004255mr547528a91.37.1797079279049;
        Sat, 12 Dec 2026 04:41:19 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:c5d0:1cb6:12ad:926d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm8085321a91.3.2026.12.12.04.41.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:41:18 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12] nvme-tcp: stop a queue that never went live
Date: Sat, 12 Dec 2026 21:41:10 +0900
Message-ID: <20261212124110.355936-1-yhlee@isslab.korea.ac.kr>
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
completed in place by nvme_tcp_complete_timed_out(). It stops the queue
first, so that nothing in the driver still refers to the request by the
time it is completed.

That stop does nothing on such a queue. nvme_tcp_stop_queue_nowait()
only calls __nvme_tcp_stop_queue() under
test_and_clear_bit(NVME_TCP_Q_LIVE), so for a queue whose own connect is
the command that timed out, the socket stays open, data_ready and
write_space stay installed, io_work is not cancelled, and queue->request
still points at the half-sent command.

Completing the request frees the bio that blk_rq_map_kern() made for
that command's inline payload: blk_mq_end_request() returns it to the
bio mempool while queue->request still points at the command and its
iterator still points into that bio. The queue is only shut down
afterwards, from nvme_tcp_start_queue()'s failure path, so anything that
wakes io_work in between sends from freed memory:

  ==================================================================
  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xc0a/0xf80
  Read of size 8 at addr ffff888008afbf78 by task kworker/0:1H/119

  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   ? __virt_addr_valid+0x209/0x3f0
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   kasan_report+0xe4/0x120
   ? nvme_tcp_try_send_data+0xc0a/0xf80
   nvme_tcp_try_send_data+0xc0a/0xf80
   ? __pfx_nvme_tcp_try_send_data+0x10/0x10
   ? nvme_tcp_io_work+0x2d6/0xa30
   ? look_up_lock_class+0x59/0x130
   nvme_tcp_try_send+0x955/0x1060
   ? _mutex_trylock_nest_lock+0x172/0x310
   ? nvme_tcp_io_work+0x2d6/0xa30
   ? __pfx_nvme_tcp_try_send+0x10/0x10
   ? __lock_acquire+0x56d/0x1ac0
   nvme_tcp_io_work+0x2e2/0xa30
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   ? lock_release+0xc6/0x280
   process_one_work+0x917/0x1c40
   ? __pfx_process_one_work+0x10/0x10
   ? lock_acquire+0x18d/0x300
   ? lock_is_held_type+0x8f/0x100
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   worker_thread+0x528/0xeb0
   ? trace_hardirqs_on+0x18/0x160
   ? __kthread_parkme+0xac/0x1f0
   ? __pfx_worker_thread+0x10/0x10
   kthread+0x300/0x400
   ? __pfx_kthread+0x10/0x10
   ret_from_fork+0x52e/0x780
   ? __pfx_ret_from_fork+0x10/0x10
   ? __switch_to+0x572/0xdd0
   ? __pfx_kthread+0x10/0x10
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 43:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x1ca/0x530
   bio_alloc_bioset+0x85e/0x1140
   blk_rq_map_kern+0x3e1/0x700
   __nvme_submit_sync_cmd+0xf1/0x320
   nvmf_connect_io_queue+0x1c7/0x410
   nvme_tcp_start_queue+0x76b/0xe40
   nvme_tcp_setup_queue_async+0x118/0x190
   async_run_entry_fn+0x8d/0x370
   process_one_work+0x917/0x1c40
   worker_thread+0x528/0xeb0
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  Freed by task 0:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x43/0x70
   slab_free_after_rcu_debug+0xd1/0x210
   rcu_core+0x6b1/0x1e00
   handle_softirqs+0x1ff/0x8e0
   __irq_exit_rcu+0x153/0x1e0
   irq_exit_rcu+0x9/0x20
   sysvec_apic_timer_interrupt+0x6b/0x80
   asm_sysvec_apic_timer_interrupt+0x1a/0x20

  Last potentially related work creation:
   kasan_save_stack+0x33/0x60
   kasan_record_aux_stack+0x8c/0xa0
   kmem_cache_free+0x109/0x520
   mempool_free+0xbd/0x110
   blk_update_request+0x25c/0x1100
   blk_mq_end_request+0x54/0x4c0
   blk_complete_reqs+0xa4/0xe0
   handle_softirqs+0x1ff/0x8e0
   __irq_exit_rcu+0x153/0x1e0
   irq_exit_rcu+0x9/0x20
   sysvec_apic_timer_interrupt+0x6b/0x80
   asm_sysvec_apic_timer_interrupt+0x1a/0x20

  The buggy address belongs to the object at ffff888008afbf00
   which belongs to the cache bio-184 of size 184
  The buggy address is located 120 bytes inside of
   freed 184-byte region [ffff888008afbf00, ffff888008afbfb8)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x8afb
  flags: 0x100000000000000(node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000000 ffff888008a57a00 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888008afbe00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888008afbe80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888008afbf00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                  ^
   ffff888008afbf80: fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc fc
   ffff888008afc000: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  ==================================================================

Keep the queue's started state separately from NVME_TCP_Q_LIVE: set it
in nvme_tcp_start_queue() before the connect command goes out, and run
__nvme_tcp_stop_queue() on a test_and_clear of it, so that the socket is
shut down and io_work cancelled whether or not the queue ever went live.
The connect's success then sets NVME_TCP_Q_LIVE under queue_lock only if
the started bit survived, so that a queue a handler has just stopped is
not raised.

The stop also has to make the two paths it cannot cancel let go. It
clears rd_enabled under the socket lock, which the poll path holds while
it receives, and it flushes send_mutex after clearing the started bit,
which pairs with the started test that the inline send in
nvme_tcp_queue_request() now does while holding that mutex: either the
send runs first and the stop waits for it, or it finds the queue
stopped. io_work and nvme_tcp_queue_rq() bail out on a stopped queue,
the latter with nvme_host_path_error(), so that a retried authentication
command is not linked onto it and the controller can still reconnect.
nvme_tcp_free_queue() cancels io_work once more: the tag set is already
cancelled by the time it runs, so that is the last point where a
dispatch that raced the stop, or an async event on the admin queue, can
have queued it again.

Finally, sync connect_q and fabrics_q before the queues they dispatch to
are freed. Those are the queues the connect and authentication commands
run on, and nvme_cancel_admin_tagset() and nvme_cancel_tagset() wait for
the completions but not for the timeout work itself, which dereferences
queue->sock while it stops the queue.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v10:

- Retitled.  v10 was "nvme-tcp: do not use a timed-out request after
  completing it".

- Different fix.  v10 unlinked the timed-out request from the queue and
  taught the send and receive paths to step over it.  This version
  instead makes the stop that nvme_tcp_complete_timed_out() already
  does work on a queue that never went live, so there is nothing left
  for those paths to step over: the socket is down, io_work is
  cancelled and no sender is inside the queue by the time the request
  is completed.  The request itself is completed exactly as before.

- Dropped Fixes: e4fdb2b167ed ("nvme: increment request genctr on
  completion").  That tag went with v10's early retire of the command
  id, which this version does not do.

- Based on nvme-7.4.

Link: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/ # v1
Link: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/ # v2
Link: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/ # v3
Link: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/ # v4 (cover letter)
Link: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/ # v5 (cover letter)
Link: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/ # v6
Link: https://lore.kernel.org/linux-nvme/20261205230458.3354447-1-yhlee@isslab.korea.ac.kr/ # v7
Link: https://lore.kernel.org/linux-nvme/20261207135741.3649557-1-yhlee@isslab.korea.ac.kr/ # v8
Link: https://lore.kernel.org/linux-nvme/20261209113902.3999512-1-yhlee@isslab.korea.ac.kr/ # v9
Link: https://lore.kernel.org/linux-nvme/20261211115455.152292-1-yhlee@isslab.korea.ac.kr/ # v10

 drivers/nvme/host/tcp.c | 51 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 45 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..1d227fbe0d5aa4 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -124,6 +124,7 @@ enum nvme_tcp_queue_flags {
 	NVME_TCP_Q_POLLING	= 2,
 	NVME_TCP_Q_IO_CPU_SET	= 3,
 	NVME_TCP_Q_TLS_RECORD	= 4,
+	NVME_TCP_Q_STARTED	= 5,
 };
 
 #define NVME_TCP_OPT_NR_QUEUES(opts) ((opts)->nr_io_queues + \
@@ -463,7 +464,8 @@ static inline void nvme_tcp_queue_request(struct nvme_tcp_request *req,
 	if (queue->io_cpu == raw_smp_processor_id() &&
 	    !nvme_tcp_queue_tls(queue) &&
 	    empty && mutex_trylock(&queue->send_mutex)) {
-		nvme_tcp_send_all(queue);
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			nvme_tcp_send_all(queue);
 		mutex_unlock(&queue->send_mutex);
 	}
 
@@ -1509,6 +1511,9 @@ static void nvme_tcp_io_work(struct work_struct *w)
 		container_of(w, struct nvme_tcp_queue, io_work);
 	unsigned long deadline = jiffies + msecs_to_jiffies(1);
 
+	if (!test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+		return;
+
 	do {
 		bool pending = false;
 		bool got_send_mutex = false;
@@ -1582,6 +1587,9 @@ static void nvme_tcp_free_queue(struct nvme_ctrl *nctrl, int qid)
 	if (!test_and_clear_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
 		return;
 
+	/* the last possible io_work: the tag set is already cancelled here */
+	cancel_work_sync(&queue->io_work);
+
 	page_frag_cache_drain(&queue->pf_cache);
 
 	/**
@@ -2283,9 +2291,18 @@ static void nvme_tcp_restore_sock_ops(struct nvme_tcp_queue *queue)
 
 static void __nvme_tcp_stop_queue(struct nvme_tcp_queue *queue)
 {
+	struct sock *sk = queue->sock->sk;
+
 	kernel_sock_shutdown(queue->sock, SHUT_RDWR);
 	nvme_tcp_restore_sock_ops(queue);
+	/* a receive already inside the socket lock sees this on its way out */
+	lock_sock(sk);
+	queue->rd_enabled = false;
+	release_sock(sk);
 	cancel_work_sync(&queue->io_work);
+	/* a send that started before the started bit was cleared ends here */
+	mutex_lock(&queue->send_mutex);
+	mutex_unlock(&queue->send_mutex);
 }
 
 static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
@@ -2303,7 +2320,9 @@ static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
 	}
 
 	mutex_lock(&queue->queue_lock);
-	if (test_and_clear_bit(NVME_TCP_Q_LIVE, &queue->flags))
+	clear_bit(NVME_TCP_Q_LIVE, &queue->flags);
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags) &&
+	    test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 		__nvme_tcp_stop_queue(queue);
 	/* Stopping the queue will disable TLS */
 	queue->tls_enabled = false;
@@ -2360,6 +2379,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	queue->rd_enabled = true;
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
+	set_bit(NVME_TCP_Q_STARTED, &queue->flags);
 
 	if (idx) {
 		nvme_tcp_set_queue_io_cpu(queue);
@@ -2368,9 +2388,16 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 		ret = nvmf_connect_admin_queue(nctrl);
 
 	if (!ret) {
-		set_bit(NVME_TCP_Q_LIVE, &queue->flags);
-	} else {
-		if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
+		mutex_lock(&queue->queue_lock);
+		/* a timeout may have stopped the queue while it connected */
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			set_bit(NVME_TCP_Q_LIVE, &queue->flags);
+		else
+			ret = -ECONNRESET;
+		mutex_unlock(&queue->queue_lock);
+	}
+	if (ret) {
+		if (test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			__nvme_tcp_stop_queue(queue);
 		dev_err(nctrl->device,
 			"failed to connect queue: %d ret=%d\n", idx, ret);
@@ -2405,6 +2432,9 @@ static void nvme_tcp_stop_io_queues(struct nvme_ctrl *ctrl)
 		nvme_tcp_stop_queue_nowait(ctrl, i);
 	for (i = 1; i < ctrl->queue_count; i++)
 		nvme_tcp_wait_queue(ctrl, i);
+	/* no timeout handler is left for the queues the connects ran on */
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 }
 
 static int nvme_tcp_alloc_admin_queue(struct nvme_ctrl *ctrl)
@@ -2520,10 +2550,12 @@ static int nvme_tcp_setup_io_queues(struct nvme_ctrl *ctrl, unsigned int first,
 	return 0;
 
 out_free_queues:
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	for (i = first; i < last; i++) {
 		struct nvme_tcp_queue *queue = &to_tcp_ctrl(ctrl)->queues[i];
 
-		if (test_bit(NVME_TCP_Q_LIVE, &queue->flags))
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			nvme_tcp_stop_queue(ctrl, i);
 		if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags))
 			nvme_tcp_free_queue(ctrl, i);
@@ -2673,6 +2705,9 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2685,6 +2720,8 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 {
 	nvme_quiesce_admin_queue(ctrl);
 	blk_sync_queue(ctrl->admin_q);
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 	if (remove) {
@@ -3174,6 +3211,8 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 
 	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
 		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
+	if (unlikely(!test_bit(NVME_TCP_Q_STARTED, &queue->flags)))
+		return nvme_host_path_error(rq);
 
 	ret = nvme_tcp_setup_cmd_pdu(ns, rq);
 	if (unlikely(ret))
-- 
2.43.0

