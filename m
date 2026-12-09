Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816357;
	b=CvwdHoTkKx3KZtizmNApnbkAQEwGB0I/yLpDdAeY785veLDvSmjtFEohR4omHFOxXh6w
	 u9BuzPxbEpLZGj9ATefQv1liqnVOKtQYV0Ao+zOkA4aGUIc8n3wdVunAZGWNxGZ+Sz9EU
	 GklSeYq5ebGWBAN34RRXYdUnrWcmVjMET/fzrdW5TQhMezS+hwJqQl3npORatXhyBSFU3
	 rzIXF/2SjUF+rb4nQLH5AaoYlM/VqtSH+SkyXtOjAIv/u2bg2UyloH2Db6ZUO043lohYS
	 hPLLOJFbCfyn0M2vHpEnRRKIXZXTOPzPgDR8Bl7t7fJJhnl11cALjtSyBneGQ5jr3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/PK8rc8trb3h+Gs5MII7YRc8ZO+KbmevH1gC1CdG8V8=;
	b=32sQ05MwuhUX/Mmt9m3zP/keFiVF6JwTNLAFoSiQScHyg7JMHugcJyppnT9gEIQtb9Xi
	 eSvAn6NNjh7/2CIyzg/Mj1IB0iIi26HgID4D5rSSRx+KEknMe284yW7fGOYKUNkOPIjuy
	 R6myIOgZVnvY0DsJzpCSinePTszHvAgvHYeOBt6SMXJSs8gr1sHRRGRbtOwqVziS3qeBA
	 i8Ix8YShVkcB4XyDJxRRiPSR492TPp3tr9aS8RAcnCrkNco3QdIYUbNzMiWZoUn8hvTQO
	 KWBRzbkVSo/BBU9Wp/G3fw6MHYkFC0PBHyor4/snZr5R+ocSF3EpvjqVzGMVKARqnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nOoONirw;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBCE606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBCE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nOoONirw
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso1047813a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796816355; x=1797421155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PK8rc8trb3h+Gs5MII7YRc8ZO+KbmevH1gC1CdG8V8=;
        b=nOoONirwgOPH60H0qdNHwqToq4N5eNE7qyCUFk2tl7QRrialqYf0jtKQB/5mvLZJMP
         GmdRT47ct5717LTspk3qs1pI8SBDuCD5XU0KXriho9nN1YUcyAW4IeFiuon87Cp/rUNK
         MTzAVf9Z2Y/fEM+epwvoARAyyIvkfvYzDCfbwdctoY2F+toDJ9xyMwSVRDQUeHLRLX6X
         3a81ZIBP0ZN6DoT7WxgAOGzFtAQ7ENq0sxfdbE94GucijCv8RNIKb9Wc2v01awq4OMhU
         zBM46JxRIm53eJK5+wLLOnwB4qeGAkKpEkaAqx9p9U68vxaq94Uai9yReIc9y0BcV9aP
         5eew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816355; x=1797421155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PK8rc8trb3h+Gs5MII7YRc8ZO+KbmevH1gC1CdG8V8=;
        b=iUmFYmoErYfO5UAKUIzOh+KZzz2dy9tN6QJJPixahLKr/kao5ygVFzTDyQYze0kPZ+
         J4DUdx6ex3C9NTrvPpyqDDMEJQIXjqVuPZB8zZcwjIfQijQtCo7mz5Z3sAYHXXOFstnd
         P7XH4MjrGnOs1/QGut5LoE1EWDH6BWh27jOJVDo90c1DE+pjChf4ilhutQLylOjTkFQ4
         vW8EFqu8A6vHr8OWDwiVnAWCQ+uUcOD4RiSsm/VGGbPt8tynRDHmtwWhc7e0g9RfMjVU
         Kkod4gBAxM+B19HI2KZw/g1VxkpSjdZXXB8X87Hfq3CPMIoWOWll7T7VlGSmh2B+efbY
         jALQ==
X-Forwarded-Encrypted: i=1; AL+hErFZyz0A2rr9+cRMiydUcCnc/BY1fYLoNZAxBVhKIU+RAq8ER5XkBQ6d6jXLPuq4WGih96ZNRebuMttJobo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XpEL8bpwb2VmpQX+HRFRip++hHJFIf77ghltc9uaWPmPPjuvS
	p8XL/Ki8XmcMJ4vGjUHXMYJ/a4KV8bwkbOYA2kq6AhDL88VQi4gaC/iYJKCBuKbQ1Vs=
X-Gm-Gg: AZFdTZd/4eRY6gpV9Aow76gmpep4gXE6w8ZNwQqmkIuLrJO3guKAhsUesVYttNKnjs2
	yp+G4UKItl5VU0xum1VSIlLiitJRxYR/r4yqEeZMzbhIGrOReY0YoLNXBr+5cGbDGK1uKucaDzE
	brndrKDpFNB2Ss7oXOxEq+FQ2vpyziRqaZj1MaF6/F24JNx/867QEs/JBI1CnN8N0pp8MjvhH7z
	mGpitkNDJjM7GAlW+GSLlvADtgCbY4LojNCkBUTNNhZ2/813f8AO1zeWTWARBMVSWNeyZEyR5x2
	TQsWzj9JPJxj7PWdTKJmmhBRiWQfKCAVmcnPbWPNovLtcpq2MwIu6f8h/wdrdueOubPdr4Xw9Mo
	5drR4O53o3ud2uIJjmDHgkyBhskm14DNzdq1B46BFlqoXaz2M9PBEd7jR2TEdH5Nx3gRBpl/MSU
	BnylgOjNCP5hoHqovjkyLZ8bnSiYHJDazQagjfERIIovBzRD4l2sie/sYrE7fdUoeoVJKdYm+7P
	QVhIJQeUybGlsYjhgNj/zQ8KbUQs/aqI8oTlFXauLr513VXYBcUHOO41k6OhKICFo3mB6dY/2AJ
	/loh1m/hgGr+zKinFgeuOs8CtQOa0BBtXgNsDZEyr9mAdv5r/2NssBnlxlyBbQkj2Xt0sdQQ/CC
	nPMnNrlpUxoaRPUix3eiOb6X5Hg+qWSdisWdz
X-Received: by 2002:a05:6a21:2d96:b0:3f9:16d6:f227 with SMTP id adf61e73a8af0-41ac4c5e4ecmr4733477637.10.1796816354950;
        Wed, 09 Dec 2026 03:39:14 -0800 (PST)
Received: from localhost.localdomain ([2406:5900:1044:110c:e98e:cff0:a2c:dd7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm1336113a12.6.2026.12.09.03.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:39:14 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: kbusch@kernel.org,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	axboe@kernel.dk,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9] nvme-tcp: do not use a timed-out request after completing it
Date: Wed,  9 Dec 2026 20:39:02 +0900
Message-ID: <20261209113902.3999512-1-yhlee@isslab.korea.ac.kr>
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
first does nothing, because nvme_tcp_stop_queue_nowait() only stops a
LIVE queue.  queue->request and the send lists still point at the request
once its bio has been freed, and io_work sends from freed memory:

  ==================================================================
  BUG: KASAN: slab-use-after-free in nvme_tcp_try_send_data+0xb69/0xd60
  Read of size 8 at addr ffff88800b782b70 by task kworker/1:0H/25

  CPU: 1 UID: 0 PID: 25 Comm: kworker/1:0H Tainted: G        W           7.4.0-rc1 PREEMPT(lazy)
  Tainted: [W]=WARN
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x66/0xa0
   print_report+0xd0/0x630
   ? nvme_tcp_try_send_data+0xb69/0xd60
   ? __virt_addr_valid+0x209/0x3f0
   ? nvme_tcp_try_send_data+0xb69/0xd60
   kasan_report+0xe4/0x120
   ? nvme_tcp_try_send_data+0xb69/0xd60
   nvme_tcp_try_send_data+0xb69/0xd60
   ? __pfx_nvme_tcp_try_send_data+0x10/0x10
   ? __lock_acquire+0x570/0x1b00
   ? nvme_tcp_io_work+0x121/0x730
   nvme_tcp_try_send+0x782/0xd10
   ? _mutex_trylock_nest_lock+0x172/0x310
   ? nvme_tcp_io_work+0x121/0x730
   ? __pfx_nvme_tcp_try_send+0x10/0x10
   ? reacquire_held_locks+0xdd/0x200
   nvme_tcp_io_work+0x12d/0x730
   ? lock_acquire+0x18d/0x300
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   ? lock_release+0xc6/0x280
   process_one_work+0x8d2/0x1c40
   ? __pfx_process_one_work+0x10/0x10
   ? lock_acquire+0x18d/0x300
   ? lock_is_held_type+0x8f/0x100
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   worker_thread+0x528/0xeb0
   ? __pfx_worker_thread+0x10/0x10
   kthread+0x300/0x400
   ? __pfx_kthread+0x10/0x10
   ret_from_fork+0x52e/0x780
   ? __pfx_ret_from_fork+0x10/0x10
   ? __switch_to+0x572/0xdd0
   ? __pfx_kthread+0x10/0x10
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 142:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   __kasan_slab_alloc+0x6e/0x70
   kmem_cache_alloc_noprof+0x1ca/0x530
   bio_alloc_bioset+0x21a/0x1140
   blkdev_direct_IO+0xd6c/0x1980
   blkdev_write_iter+0x75c/0xdc0
   vfs_write+0x5e9/0x1050
   ksys_write+0xf4/0x1c0
   do_syscall_64+0x109/0x5e0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  Freed by task 10:
   kasan_save_stack+0x33/0x60
   kasan_save_track+0x14/0x30
   kasan_save_free_info+0x3b/0x60
   __kasan_slab_free+0x43/0x70
   kmem_cache_free+0x1fe/0x500
   mempool_free+0xbd/0x110
   bio_free+0x203/0x2f0
   blk_update_request+0x25c/0x1100
   blk_mq_end_request+0x54/0x4c0
   nvme_tcp_timeout+0x41f/0x590
   blk_mq_handle_expired+0x256/0x420
   bt_iter+0x24b/0x340
   blk_mq_queue_tag_busy_iter+0x63f/0x1560
   blk_mq_timeout_work+0x3e4/0x5c0
   process_one_work+0x8d2/0x1c40
   worker_thread+0x528/0xeb0
   kthread+0x300/0x400
   ret_from_fork+0x52e/0x780
   ret_from_fork_asm+0x1a/0x30

  The buggy address belongs to the object at ffff88800b782200
   which belongs to the cache biovec-max of size 4096
  The buggy address is located 2416 bytes inside of
   freed 4096-byte region [ffff88800b782200, ffff88800b783200)

  The buggy address belongs to the physical page:
  page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0xb780
  head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
  flags: 0x100000000000040(head|node=0|zone=1)
  page_type: f5(slab)
  raw: 0100000000000040 ffff8880088d0780 dead000000000100 dead000000000122
  raw: 0000000000000000 0000000000070007 00000000f5000000 0000000000000000
  head: 0100000000000040 ffff8880088d0780 dead000000000100 dead000000000122
  head: 0000000000000000 0000000000070007 00000000f5000000 0000000000000000
  head: 0100000000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
  head: 0000000000000000 0000000000000000 00000000ffffffff 0000000000000000
  page dumped because: kasan: bad access detected

  Memory state around the buggy address:
   ffff88800b782a00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff88800b782a80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  >ffff88800b782b00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                               ^
   ffff88800b782b80: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
   ffff88800b782c00: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
  ==================================================================

The queue still refers to the completed request, so the failed send ends
it a second time:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000031: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000188-0x000000000000018f]
  CPU: 1 UID: 0 PID: 25 Comm: kworker/1:0H Tainted: G    B   W           7.4.0-rc1 PREEMPT(lazy)
  Tainted: [B]=BAD_PAGE, [W]=WARN
  Workqueue: nvme_tcp_wq nvme_tcp_io_work
  RIP: 0010:blk_mq_complete_request_remote+0xce/0x800
  Code: c1 ea 03 80 3c 02 00 0f 85 05 06 00 00 48 b8 00 00 00 00 00 fc ff df 4c 8b 63 10 49 8d bc 24 8e 01 00 00 48 89 fa 48 c1 ea 03 <0f> b6 14 02 48 89 f8 83 e0 07 83 c0 01 38 d0 7c 08 84 d2 0f 85 61
  RSP: 0018:ffffc900001af9f0 EFLAGS: 00010203
  RAX: dffffc0000000000 RBX: ffff88800b7f7fc0 RCX: 0000000000000000
  RDX: 0000000000000031 RSI: 1ffff110016ff018 RDI: 000000000000018e
  RBP: 1ffff92000035f42 R08: 0000000004208060 R09: 1ffff110016921af
  R10: 0000000000000000 R11: 0000000000000028 R12: 0000000000000000
  R13: 00000000ffffffe0 R14: 1ffff92000035f5b R15: ffff88800888b92c
  FS:  0000000000000000(0000) GS:ffff88810b760000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 00007fd73b1ff000 CR3: 000000000c76e001 CR4: 0000000000770ef0
  PKRU: 55555554
  Call Trace:
   <TASK>
   ? __pfx_blk_mq_complete_request_remote+0x10/0x10
   ? nvme_tcp_io_work+0x121/0x730
   nvme_tcp_try_send+0x580/0xd10
   ? _mutex_trylock_nest_lock+0x172/0x310
   ? nvme_tcp_io_work+0x121/0x730
   ? __pfx_nvme_tcp_try_send+0x10/0x10
   ? reacquire_held_locks+0xdd/0x200
   nvme_tcp_io_work+0x12d/0x730
   ? lock_acquire+0x18d/0x300
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   ? lock_release+0xc6/0x280
   process_one_work+0x8d2/0x1c40
   ? __pfx_process_one_work+0x10/0x10
   ? lock_acquire+0x18d/0x300
   ? lock_is_held_type+0x8f/0x100
   ? __pfx_nvme_tcp_io_work+0x10/0x10
   worker_thread+0x528/0xeb0
   ? __pfx_worker_thread+0x10/0x10
   kthread+0x300/0x400
   ? __pfx_kthread+0x10/0x10
   ret_from_fork+0x52e/0x780
   ? __pfx_ret_from_fork+0x10/0x10
   ? __switch_to+0x572/0xdd0
   ? __pfx_kthread+0x10/0x10
   ret_from_fork_asm+0x1a/0x30
   </TASK>
  ---[ end trace 0000000000000000 ]---
  RIP: 0010:blk_mq_complete_request_remote+0xce/0x800
  Code: c1 ea 03 80 3c 02 00 0f 85 05 06 00 00 48 b8 00 00 00 00 00 fc ff df 4c 8b 63 10 49 8d bc 24 8e 01 00 00 48 89 fa 48 c1 ea 03 <0f> b6 14 02 48 89 f8 83 e0 07 83 c0 01 38 d0 7c 08 84 d2 0f 85 61
  RSP: 0018:ffffc900001af9f0 EFLAGS: 00010203
  RAX: dffffc0000000000 RBX: ffff88800b7f7fc0 RCX: 0000000000000000
  RDX: 0000000000000031 RSI: 1ffff110016ff018 RDI: 000000000000018e
  RBP: 1ffff92000035f42 R08: 0000000004208060 R09: 1ffff110016921af
  R10: 0000000000000000 R11: 0000000000000028 R12: 0000000000000000
  R13: 00000000ffffffe0 R14: 1ffff92000035f5b R15: ffff88800888b92c
  FS:  0000000000000000(0000) GS:ffff88810b760000(0000) knlGS:0000000000000000
  CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
  CR2: 00007fd73b1ff000 CR3: 000000000c76e001 CR4: 0000000000770ef0
  PKRU: 55555554
  Kernel panic - not syncing: Fatal exception
  Kernel Offset: disabled

Under queue_lock, send_mutex and the socket lock (the order
nvme_tcp_try_send() uses), retire the command id and drop the queue's
references before completing the request; the socket lock keeps the
receive path out, and a barrier where NVME_TCP_Q_ALLOCATED is set pairs
with the read of queue->sock.  Drop the references whatever state the
request is in, because the completion path redispatches a retry from
kblockd holding neither lock; for the same reason the send path tests a
freshly fetched request.  The drain consumes the io_work wakeup of
anything queued behind the request, so ask for another pass.

Retiring the id does not stop a transfer already under way:
nvme_tcp_recv_data() and nvme_tcp_recv_ddgst() resolve the command id
with nvme_cid_to_rq(), which ignores the generation.  Use nvme_find_rq()
there, as nvme_tcp_handle_c2h_data() already does.

The same problem in nvme-rdma's timeout handler, from commit
0475a8dcbcee ("nvme-rdma: fix timeout handler"), will be fixed separately.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Fixes: e4fdb2b167ed ("nvme: increment request genctr on completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v8:

- nvme_tcp_complete_timed_out() drops the queue's send references whatever
  state the request is in.  Only the generation of the command id is still
  advanced for a request that is started and not yet completed, so a
  command the completion path retries keeps its id.  Testing the state
  before releasing the references could observe the idle moment between
  the requeue and the redispatch and leave the queue pointing at the
  request.
- nvme_tcp_try_send() tests a freshly fetched request with
  nvme_tcp_request_in_flight() and goes on to the next one if the request
  is no longer in flight.  The fetch has already unlinked it.
- The handler asks for another io_work pass when a request was left queued
  behind the one it drained.

Earlier revisions:

v1: https://lore.kernel.org/linux-nvme/20261129031537.1993449-1-yhlee@isslab.korea.ac.kr/
v2: https://lore.kernel.org/linux-nvme/20261130104426.2140231-1-yhlee@isslab.korea.ac.kr/
v3: https://lore.kernel.org/linux-nvme/20261201113916.2322397-1-yhlee@isslab.korea.ac.kr/
v4: https://lore.kernel.org/linux-nvme/20261202131909.2556796-1-yhlee@isslab.korea.ac.kr/
v5: https://lore.kernel.org/linux-nvme/20261204135345.2994739-1-yhlee@isslab.korea.ac.kr/
v6: https://lore.kernel.org/linux-nvme/20261205114759.3239590-1-yhlee@isslab.korea.ac.kr/
v7: https://lore.kernel.org/linux-nvme/20261205230458.3354447-1-yhlee@isslab.korea.ac.kr/
v8: https://lore.kernel.org/linux-nvme/20261207135741.3649557-1-yhlee@isslab.korea.ac.kr/

 drivers/nvme/host/tcp.c | 104 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 92 insertions(+), 12 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac8..f11bbde3bc0cf3 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -341,6 +341,18 @@ static inline bool nvme_tcp_async_req(struct nvme_tcp_request *req)
 	return req == &req->queue->ctrl->async_req;
 }
 
+/* the send path can pick up a request the timeout handler has completed */
+static inline bool nvme_tcp_request_in_flight(struct nvme_tcp_request *req)
+{
+	struct request *rq;
+
+	if (nvme_tcp_async_req(req))
+		return true;
+
+	rq = blk_mq_rq_from_pdu(req);
+	return blk_mq_request_started(rq) && !blk_mq_request_completed(rq);
+}
+
 static inline bool nvme_tcp_has_inline_data(struct nvme_tcp_request *req)
 {
 	struct request *rq;
@@ -1001,8 +1013,14 @@ static int nvme_tcp_recv_data(struct nvme_tcp_queue *queue, struct sk_buff *skb,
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
@@ -1077,6 +1095,8 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 	char *ddgst = (char *)&queue->recv_ddgst;
 	size_t recv_len = min_t(size_t, *len, queue->ddgst_remaining);
 	off_t off = NVME_TCP_DIGEST_LENGTH - queue->ddgst_remaining;
+	struct nvme_tcp_request *req;
+	struct request *rq;
 	int ret;
 
 	ret = skb_copy_bits(skb, *offset, &ddgst[off], recv_len);
@@ -1089,11 +1109,14 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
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
@@ -1103,10 +1126,6 @@ static int nvme_tcp_recv_ddgst(struct nvme_tcp_queue *queue,
 	}
 
 	if (pdu->hdr.flags & NVME_TCP_F_DATA_SUCCESS) {
-		struct request *rq = nvme_cid_to_rq(nvme_tcp_tagset(queue),
-					pdu->command_id);
-		struct nvme_tcp_request *req = blk_mq_rq_to_pdu(rq);
-
 		if (unlikely(nvme_tcp_data_in_short(queue, rq)))
 			return -EPROTO;
 
@@ -1411,6 +1430,11 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 		queue->request = nvme_tcp_fetch_request(queue);
 		if (!queue->request)
 			return 0;
+		if (unlikely(!nvme_tcp_request_in_flight(queue->request))) {
+			/* already unlinked by the fetch; look for the next one */
+			queue->request = NULL;
+			return 1;
+		}
 	}
 	req = queue->request;
 
@@ -2254,6 +2278,8 @@ static int nvme_tcp_alloc_queue(struct nvme_ctrl *nctrl, int qid,
 	if (ret)
 		goto err_init_connect;
 
+	/* publish the socket before the flag that advertises it */
+	smp_wmb();
 	set_bit(NVME_TCP_Q_ALLOCATED, &queue->flags);
 
 	return 0;
@@ -3031,13 +3057,67 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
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
+	bool pending;
 
-	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(req->queue));
+	nvme_tcp_stop_queue(ctrl, nvme_tcp_queue_id(queue));
+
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
+	if (blk_mq_request_started(rq) && !blk_mq_request_completed(rq))
+		nvme_tcp_retire_command_id(rq);
+	/* unconditional: a retry is redispatched without either lock */
+	nvme_tcp_drop_queue_ref(req);
 	nvmf_complete_timed_out_request(rq);
+
+	if (sk)
+		release_sock(sk);
+	pending = nvme_tcp_queue_has_pending(queue);
+	mutex_unlock(&queue->send_mutex);
+	/* the drain consumed the wakeup of anything queued behind it */
+	if (pending)
+		queue_work_on(queue->io_cpu, nvme_tcp_wq, &queue->io_work);
+	mutex_unlock(&queue->queue_lock);
 }
 
 static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
-- 
2.43.0

