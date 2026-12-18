Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594991;
	b=1EOeTkFQdUriaZkgzRUmASdB0uT0wFDQfiBNsSba1I+aeCaKusVFuyqTjxdjaESv+9RJ
	 PLRkNtdSWbLCfG/NDTusJARAbxgw87tvsrozb89tFl+74f4nSh9925SLJTPocmdNzeQVJ
	 c8jr3XLdkivKilQtV5jJ4U2mPSbICrXvGiy6vk19pja4h1gVzqBzT0uxaPO/RhH2oaZGS
	 Fdit+witp7QkI7sazqKFQrfwBBgmmwWsQ4KLhcT0E9HlM6zz1hxqI8gWgxgOgw+KVuaKE
	 QavqcgldGbQ+or827cRVSlkn59xUCRutJC5yGH2SooQTaQe3+0OP/qgsXuncFTbynYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=;
	b=hqkz5+JSP/5E9n0q69JZ5YnsSr4EEPfCvehqEjgReScWXFsla25kTt3bmL8L0KTEaqOf
	 yS7OUXFAw7mNaV8bBg0wiOgZSfc6GDTYNffhG5DnJCyQxSHXG+8S5dRiXu5NGmQGxsq1s
	 iPKDQzc5tstRbHxtapD4DOWcBipxBTNKi0FHy2OR8bQpOHlLRGjWPFDvi/wWqlxCyQZgP
	 +qTjvsPqlw9Ib91rAxXx62IjOvKFRtFw2J3nEN5viPJk55R0x9uy7baTcPaN7aYfrFKkP
	 p/n9uyd5ALVdnCqW70TweXb/WZLAu3/Ydo8duhxGFK38i9NRqjVjuA59bhz1fguqHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UuX4cdyI;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61AD60A260F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61AD60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UuX4cdyI
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f02f04a426so13719285ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1797594989; x=1798199789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=;
        b=UuX4cdyIsBfXHD89MYoB0E0NvR1U4mYcPelQZHdGocsszG/bv0Uq8qmR8Hja3aRjnR
         y/VQUNLo5B5y+ZScY22nQibQmT79R8ZWk473dSScb6sXxsXQipu0PwZ0PwRyMRxOY94e
         KawFVTQy3bOaBCunFCYkEw8zcbnzqerQZJH2w/3OIABPwzrnojSHIy7DBSRCHu/38c4m
         QjCudDf+dAJID0WRpcXJq3ntLe2FfUJbWkes1tAznZ+OdM+f0iRJccTp4wVU5iyVu8oD
         1SZvzgrCE06aXDolYUNZXP9EOLF6j18ycVIBp9Kd4dmEsHrSoNRTHM0ulnM9djD/cSPD
         UE0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594989; x=1798199789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9EUhOKvM/w5Pn6wViWJYyZc9FgR/M4XiNI2ig7bPc+o=;
        b=kqiQWWMRvbpsuSfncIqBAGpLkAS67xt7RmyLbRVypLbjgH/X8PQp78B4B0Maae4rkd
         21YndY5Ltag1a0MdP/GnKSsUPmecFr0c5kxcbamSxDW3jwGADiC2vs3lu0OtPKwTSFbG
         muZ0u05XROBMa4oHdx2jmtv9m9RgRnK+kVrhoYn1ggI1ryEaiyLVdv2x7v4YFp/ddnlH
         7m9SgfOlzAXyr2kRMrRoDN4dMqnaG735xo2+dC+h8tMw8j0elXq/ptSwRDc82+4r/n4a
         ttsyJtMlhiPS96bYq+d53uDhW42QLhkPRkILKiafgtbhuMpag7WCFMR+pi5wo8QMA0LP
         +ijw==
X-Forwarded-Encrypted: i=1; AL+hErG9Lebs6qCDJNNDrqwGP1sJA+u5AJqZlwfyNwwW/nQTwX/FJHcjkI1zHDpv9cZ+MqZYfyY4jGejdF9Acls=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp2DTiNM9sr9iM/7LRbEMOomyUZAip7XgzkimhKt4Yh5XayFQI
	mnvmf18nH9c5Uji14Z5O79OzNkrGyfHzjg4hRjlMkioVQDF6tetU4NRbp5c/VuTQ2lI=
X-Gm-Gg: AZFdTZcPSAQ1CFqzWl8plTuiP+h9TIskw/ee+IH2FYSywBrSAfMGeuE+DdDcV/SQuMN
	riDc5tybL2OTnCjZ1/vl13mZ/7upcSQdFAqMQjfKpfWyVx4dNKjfSGEyTaLbceddbr+LMEFZAYU
	yOViJcwdA2yRAl6XAN9BS4bWQSYMayh0Gd9smY3tBAsJnaFy8wKRYEX3StO2OclKQjpdjGQZw0F
	5WwyvLNnGyQmTvi4lFJ+7RrTMmsH6K/AkD4BTZH2LTs5m20bih3TBrfQi7VMn9tszjp9nAaBvpH
	vtt8vrdX55bhXLFEJjcnD9cb53Z7M7BZMOjbg2fjFCyapdWPZh6C6CTsxYy8NhXEpYeIRmKp9+g
	qqtN4oVkzCCxn07FNEj+AW/+1ukoKAvz4OWQZBXxvnjfk7CZbeU/udgnG10HpHzW1SSmvO5qdn9
	Hd10RhhI1FWDXQYSh9MtY+RSwcMBj7zS/Vk7e/7ShKzBTyAX8a4RTACMBr9JD3F64sMNFOzrPQj
	ijgflVwHELr3VqbYeeImEMUsZYAphGvKm4LmK8wv5FQ6vZbRdmp6jcpLoelatxQrK3eDpozsAGw
	WXZ0TQYAYEKAcEJzsYaYsb5chrHEWqN8IeHEEdgu/ZVafXGQxn9W/ifHihtOs0Amzp/ndtS7HTW
	HJ4x1cQUWZpjxTh1AhBt0qiEOO+JzMC9W/WHkcL2H5F5G0e+EpeeXkbxzQFTi4XTZ6m77IhQeHe
	BO03pK
X-Received: by 2002:a17:902:e74d:b0:2f5:64dc:6a88 with SMTP id d9443c01a7336-2f56b546fcdmr17766335ad.23.1797594988630;
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:1cfb:def1:920c:6c9e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm96243415ad.39.2026.12.18.03.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:28 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v14] nvme-tcp: stop a queue that never went live
Date: Fri, 18 Dec 2026 20:56:19 +0900
Message-ID: <20261218115619.1417516-1-yhlee@isslab.korea.ac.kr>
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

nvme_tcp_complete_timed_out() stops the queue before it completes a
timed out request, but nvme_tcp_stop_queue_nowait() only stops a queue
that is LIVE.  When the connect or authentication command of a queue
that never went live times out, the socket callbacks and io_work stay
active while completing the request frees the bio holding its payload,
and io_work can then send from the freed bio:

  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xc0a/0xf80
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
   nvme_tcp_try_send_data+0xc0a/0xf80
   nvme_tcp_try_send+0x955/0x1060
   nvme_tcp_io_work+0x2e2/0xa30

Track whether a queue was started separately from NVME_TCP_Q_LIVE and
stop it based on that, so that a queue that never went live is shut
down as well.  io_work, the inline send and ->queue_rq() check the new
bit, and the teardown paths sync connect_q and fabrics_q so that no
timeout handler outlives the queue.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v13:
- Shortened the commit log, as Christoph asked.
- Rebased onto nvme-7.5: NVME_TCP_Q_STARTED is bit 6 there, and the
  cancel_work_sync() in nvme_tcp_free_queue() follows the io_cpu
  accounting added by 524994430562.  No functional change.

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
Link: https://lore.kernel.org/linux-nvme/20261212124110.355936-1-yhlee@isslab.korea.ac.kr/ # v12
Link: https://lore.kernel.org/linux-nvme/20261212145611.420840-1-yhlee@isslab.korea.ac.kr/ # v13

The full report:

  ==================================================================
  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xbfc/0xfe0
  Read of size 8 at addr ffff888008abbe78 by task kworker/0:1H/118

  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   ? __virt_addr_valid+0x209/0x3f0
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   kasan_report+0xe4/0x120
   ? nvme_tcp_try_send_data+0xbfc/0xfe0
   nvme_tcp_try_send_data+0xbfc/0xfe0
   ? lock_release+0xc6/0x280
   ? __pfx_nvme_tcp_try_send_data+0x10/0x10
   ? _mutex_trylock_nest_lock+0x172/0x310
   nvme_tcp_try_send+0x8c0/0x14b0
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

  Allocated by task 36:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x1ca/0x530
   bio_alloc_bioset+0x85e/0x1140
   blk_rq_map_kern+0x3e1/0x700
   __nvme_submit_sync_cmd+0xf1/0x320
   nvmf_connect_io_queue+0x1c7/0x410
   nvme_tcp_start_queue+0x8aa/0x1120
   nvme_tcp_setup_queue_async+0x10f/0x180
   async_run_entry_fn+0x8d/0x370
   process_one_work+0x917/0x1c40
   worker_thread+0x528/0xeb0
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  Freed by task 33:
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

  The buggy address belongs to the object at ffff888008abbe00
   which belongs to the cache bio-184 of size 184
  The buggy address is located 120 bytes inside of
   freed 184-byte region [ffff888008abbe00, ffff888008abbeb8)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x8abb
  flags: 0x100000000000000(node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000000 ffff8880088e5b40 dead000000000122 0000000000000000
  raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff888008abbd00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
   ffff888008abbd80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
  >ffff888008abbe00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                  ^
   ffff888008abbe80: fb fb fb fb fb fb fb fc fc fc fc fc fc fc fc fc
   ffff888008abbf00: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  ==================================================================

 drivers/nvme/host/tcp.c | 62 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 56 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac88081727..7a6db35e873561 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -119,6 +119,7 @@ enum nvme_tcp_queue_flags {
 	NVME_TCP_Q_IO_CPU_SET	= 3,
 	NVME_TCP_Q_IO_CPU_USER	= 4,
 	NVME_TCP_Q_POLLED	= 5,
+	NVME_TCP_Q_STARTED	= 6,
 };
 
 #define NVME_TCP_OPT_NR_QUEUES(opts) ((opts)->nr_io_queues + \
@@ -476,7 +477,8 @@ static inline void nvme_tcp_queue_request(struct nvme_tcp_request *req,
 	    nvme_tcp_queue_io_cpu(queue) == raw_smp_processor_id() &&
 	    !nvme_tcp_queue_tls(queue) &&
 	    empty && mutex_trylock(&queue->send_mutex)) {
-		nvme_tcp_send_all(queue);
+		if (test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+			nvme_tcp_send_all(queue);
 		mutex_unlock(&queue->send_mutex);
 	}
 
@@ -1531,6 +1533,9 @@ static void nvme_tcp_io_work(struct work_struct *w)
 		container_of(w, struct nvme_tcp_queue, io_work);
 	unsigned long deadline = jiffies + msecs_to_jiffies(1);
 
+	if (!test_bit(NVME_TCP_Q_STARTED, &queue->flags))
+		return;
+
 	do {
 		bool pending = false;
 		bool got_send_mutex = false;
@@ -1618,6 +1623,9 @@ static void nvme_tcp_free_queue(struct nvme_ctrl *nctrl, int qid)
 		nvme_tcp_cpu_queues[nvme_tcp_queue_io_cpu(queue)]--;
 	spin_unlock(&nvme_tcp_cpu_queues_lock);
 
+	/* the last possible io_work: the tag set is already cancelled here */
+	cancel_work_sync(&queue->io_work);
+
 	page_frag_cache_drain(&queue->pf_cache);
 
 	/**
@@ -2416,9 +2424,18 @@ static void nvme_tcp_restore_sock_ops(struct nvme_tcp_queue *queue)
 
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
@@ -2435,7 +2452,9 @@ static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
 	spin_unlock(&nvme_tcp_cpu_queues_lock);
 
 	mutex_lock(&queue->queue_lock);
-	if (test_and_clear_bit(NVME_TCP_Q_LIVE, &queue->flags))
+	clear_bit(NVME_TCP_Q_LIVE, &queue->flags);
+	if (test_bit(NVME_TCP_Q_ALLOCATED, &queue->flags) &&
+	    test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 		__nvme_tcp_stop_queue(queue);
 	/* Stopping the queue will disable TLS */
 	queue->tls_enabled = false;
@@ -2493,6 +2512,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	WRITE_ONCE(queue->wr_enabled, true);
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
+	set_bit(NVME_TCP_Q_STARTED, &queue->flags);
 
 	if (idx) {
 		nvme_tcp_set_queue_io_cpu(queue);
@@ -2503,10 +2523,19 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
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
+		mutex_lock(&queue->queue_lock);
+		if (test_and_clear_bit(NVME_TCP_Q_STARTED, &queue->flags))
 			__nvme_tcp_stop_queue(queue);
+		mutex_unlock(&queue->queue_lock);
 		dev_err(nctrl->device,
 			"failed to connect queue: %d ret=%d\n", idx, ret);
 	}
@@ -2655,10 +2684,12 @@ static int nvme_tcp_setup_io_queues(struct nvme_ctrl *ctrl, unsigned int first,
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
@@ -2758,6 +2789,8 @@ static int nvme_tcp_configure_io_queues(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_io_queues(ctrl);
 out_cleanup_connect_q:
 	nvme_cancel_tagset(ctrl);
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (new)
 		nvme_remove_io_tag_set(ctrl);
 out_free_io_queues:
@@ -2808,6 +2841,9 @@ static int nvme_tcp_configure_admin_queue(struct nvme_ctrl *ctrl, bool new)
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
 out_cleanup_tagset:
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (new)
 		nvme_remove_admin_tag_set(ctrl);
 out_free_queue:
@@ -2822,6 +2858,9 @@ static void nvme_tcp_teardown_admin_queue(struct nvme_ctrl *ctrl,
 	blk_sync_queue(ctrl->admin_q);
 	nvme_tcp_stop_queue(ctrl, 0);
 	nvme_cancel_admin_tagset(ctrl);
+	/* no timeout handler is left for the queue the connect ran on */
+	if (ctrl->fabrics_q)
+		blk_sync_queue(ctrl->fabrics_q);
 	if (remove) {
 		nvme_unquiesce_admin_queue(ctrl);
 		nvme_remove_admin_tag_set(ctrl);
@@ -2843,6 +2882,9 @@ static void nvme_tcp_teardown_io_queues(struct nvme_ctrl *ctrl,
 	nvme_sync_io_queues(ctrl);
 	nvme_tcp_stop_io_queues(ctrl);
 	nvme_cancel_tagset(ctrl);
+	/* no timeout handler is left for the queues the connects ran on */
+	if (ctrl->connect_q)
+		blk_sync_queue(ctrl->connect_q);
 	if (remove) {
 		nvme_unquiesce_io_queues(ctrl);
 		nvme_remove_io_tag_set(ctrl);
@@ -2967,6 +3009,8 @@ static int nvme_tcp_setup_ctrl(struct nvme_ctrl *ctrl, bool new)
 		nvme_sync_io_queues(ctrl);
 		nvme_tcp_stop_io_queues(ctrl);
 		nvme_cancel_tagset(ctrl);
+		if (ctrl->connect_q)
+			blk_sync_queue(ctrl->connect_q);
 		if (new)
 			nvme_remove_io_tag_set(ctrl);
 		nvme_tcp_free_io_queues(ctrl);
@@ -3324,6 +3368,12 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	if (unlikely(ret))
 		return ret;
 
+	/* the setup cleared the request; nothing else will revive the queue */
+	if (unlikely(!test_bit(NVME_TCP_Q_STARTED, &queue->flags))) {
+		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+		return nvme_host_path_error(rq);
+	}
+
 	nvme_start_request(rq);
 
 	nvme_tcp_queue_request(req, bd->last);
-- 
2.43.0

