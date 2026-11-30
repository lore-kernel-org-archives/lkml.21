Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035478;
	b=rZpGtMbyxq7KxZqof8+j8YhvAHUPoFjNVgj+6O46zc889p0GVRc9LXiV/bzcvqTFw7na
	 MJ9odn97VukYnhizcgHHOBlUzkVJsNdZemsehhXnczwUKn0LkgMoj48HxMusbcXMqhT5+
	 p5PI5xVGWXZpH8FED7M7QxAgTO2XwkaGtvBb/6wypRxvqqE0KezhYRGMNCqG1kA8r0Aou
	 dKb3peCP9czh1Js2AYtQibtJGmlEeCLr1/5iwBd/vsg6Zqc1grs2NhPszOkCLnrilTuPk
	 ovr9+FjGzpPXrMKqHPJZ04lBRXH354hRMcaypEKa6dcy2YDyCqrDkoQeoLmjFRCxWEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hx1mlQhUJEhCimRdoqP9msU+yOiXYp+O58C3yPJGnCY=;
	b=Fxdknb1ciF9TW/P/TzLlpWbaKkhD25sw8DA6r2gmcU5AVnUSTUK++ULk2UctwtvUNdem
	 /OdQCPnry1bzxqvAP13sWbW4ZVy9BoqPQZ6JOqNQy3sIlkY8zKlTkZjE51q5MaxzEIL9g
	 Xce2f7kpik/xnujaDiISeaPYlgkshxIGPo26Y3hrAV2CT45IqXmjTLgxiCX+t3nIbN3DQ
	 twrZWG1WlAVd+rpfDITsPL4idTsnyQcQ1qOOWJgc3iBEho86b8nNtqvwQpIa46V30P8JT
	 A00K76JIsfzC1uRnyA94naCwoNhhjpUqfv4IHpJP7+/21o28qUftGGdZsir/nnHHLGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=isslab.korea.ac.kr;
	spf=none smtp.mailfrom=isslab.korea.ac.kr;
	dkim=pass header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cUOtvo76;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE69606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE69606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=isslab.korea.ac.kr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=isslab-korea-ac-kr.20260707.gappssmtp.com header.i=@isslab-korea-ac-kr.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cUOtvo76
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1950382a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=isslab-korea-ac-kr.20260707.gappssmtp.com; s=20260707; t=1796035476; x=1796640276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hx1mlQhUJEhCimRdoqP9msU+yOiXYp+O58C3yPJGnCY=;
        b=cUOtvo76HER39zcN36Xmi3hAsNm9VY6gSNEz/MfjQ+wZcOKc6G696AN8BbuBjNw2x/
         WIX/sBwl3fRZybR98tJwQGb1z9SNutfOeO5+5UvkF/r7bF8ZxWiAZpOvTTEZg3jXOHzD
         +uQkMqnYoa5DV/CgxNUaTjjutFgw8W+h9SwdREjVEvdkQnFFo1fn4VciyCjzw/rY9z96
         i4GhoGLvEyq35poXvYKTKos1YrYIYC5VKBxEK3ays5UvpbXAMsjh0Zr00gUEe7YUzySA
         xdFiCzNwKEMai5aR6UBXdUGr92oiRy444+HRn5XZW99MffYP6ZR/F4mRip07LenonaaF
         ZL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035476; x=1796640276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hx1mlQhUJEhCimRdoqP9msU+yOiXYp+O58C3yPJGnCY=;
        b=ZvbvQRbsLw71UX0jgebdTGErWgUQ48/NI985co6+v+GJgZcs+F8904tXzyiGB7phLm
         44S+FDHSQJZn/nGgg/6Fyy2ZCkJxuPxg+PxM8avMs27ChTd312zjCOgeAfYbRmkBJGcR
         OZ+4Wtk93nu3+eF5oMyePtGf85Dpp31/rgLcAEoWopTSM8I1wJaI4hV+Vu1nkjm3fGgf
         dHve33JkuSSwognYZ+oDH01WyqR6b4DLvhe2bfyTvTmIwnartGwYFlhMfyG95FWXw4kO
         uCwX8eUICuutaXaVUxxqzgrmreux3oIrL3mx+IrNVCnJCn5qw852aohSL/3tI1TEdVFo
         mIJA==
X-Forwarded-Encrypted: i=1; AL+hErEFx0URT7VH/bmrnDgBDv9YL3MMVSTk+Ll1Bxpt9QnPaa+k6OlSrbev4omv55W0fxUObwg/13Vg3gVA40Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LcorL3CNPmYfHQQdtJQmPtgH8yNW/VRl4yEeFJwKlD/cCwW8b
	kqjJiHQfvQoip3gDQtohNrUplrj2AotxLoapSKLP4RHyv9BeTFzoji3yW6sp07Yizw7Eu5r6V14
	hiw47HHo=
X-Gm-Gg: AZFdTZd8pqJU31mZxCMlxrUBpAnF3Le1CeAH1nhiQySUBnVxIjxucP1NH1M+uDzWjaA
	nHehn6GXYr/T6wOVajdhhBGyaHy3VR7/9ptcUl0FgKpiKoNHXn2kVYjhZeHz/4+lffRPTVaI/Nz
	XeMBeV21hq6yg8+R7uEqqR7zEhj5Vu5py4p8cORlTP2++ZeWFguees9DGnBKNls1me1Jfkgvm26
	4smfAMs44S2q9/2TzmWFdOFS+5DuUnWjU9TiOmdyCSwudjidHUCQBEFjn/8enKLUvJsC8j3NYgE
	AsH5Rr+7C2vb/UsjJ6xn5MI/iC+5gdhuhkVoZDhXTf6zRCfNW8X8zJrk4PIJQ3htBkfHv1bXCjn
	od4IJhXwq08DPsjy4JJ5JTVJVgyomrvwChiNi1Vq1Vu84meiakGBidPPyYzXddwX9kU1UBA+7li
	yYic5Pe40XztMmFGT4A5r4F2XKtC9GW7aKBDZ9Nu9g/xSG/VzdoQ/oGjKevctLlbKnim5gWd7Nh
	QCgqy3jU/GYYpiCoqEzg8T+i0DpR0e0Y0kxS7WLQ5N1kznNnV4GaxIDCoUldNOSkc6ZjqlGge7k
	EJWyVoiTZ8eNBhWNncVSlx685g26eE4bTtIHypY4x2itWHl66QyIGc7lK/0Rcd/mbDkMfexYxzI
	hJEDXMILT+bVTpLk4z8iTfAnsbs0+s/8JaUKH1A==
X-Received: by 2002:a17:90b:4d0a:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3b41c8fe203mr34751923a91.11.1796035475742;
        Mon, 30 Nov 2026 02:44:35 -0800 (PST)
Received: from yhlee-960QFG.Davolink ([2406:5900:1044:110c:3b46:24c1:3b59:eeb6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51855597a91.4.2026.11.30.02.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:44:34 -0800 (PST)
From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
To: hch@lst.de,
	kbusch@kernel.org,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvme-tcp: do not refer to a timed-out request after completing it
Date: Mon, 30 Nov 2026 19:44:26 +0900
Message-ID: <20261130104426.2140231-1-yhlee@isslab.korea.ac.kr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
References: <20261129031537.1993449-1-yhlee@isslab.korea.ac.kr>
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

The queue's send references are not the only way back to the request.
nvmf_complete_timed_out_request() ends it with
blk_mq_complete_request(), which does not go through
nvme_try_complete_req() - the only place the host advances
nvme_req(rq)->genctr - so the command id of the completed request is
still live in the tagset and still resolves.  nvme_find_rq() accepts
it on the generation alone and nvme_cid_to_rq() checks nothing at all,
and the receive side is still open: SHUT_RD does not discard what the
socket has already received, the read_sock() path does not look at the
shutdown state, and nvme_tcp_io_work() calls nvme_tcp_try_recv()
without testing whether the queue is live, unlike nvme_tcp_poll().  The
dispatch above arms can therefore hand bytes that arrived before the
stop to nvme_tcp_recv_skb(), which resolves them back onto the request
that was just completed - a second completion from
nvme_tcp_process_nvme_cqe(), or a write into the freed bio from
nvme_tcp_recv_data().  That route has not been reproduced as a crash:
holding bytes unread past the stop also makes the reconnect's freeze
wait expire, so the controller never reaches LIVE and nothing is
dispatched to the stopped queue.  That the command id still resolves to
the completed request was measured directly, through both lookups.

Drop the queue's send references to the request before completing it.
The nvme_tcp_stop_queue() call right above has already shut the socket
down and cancel_work_sync()ed io_work under the queue lock, so the only
thing left that can be in the send path is a direct send from
.queue_rq; take send_mutex against that.  send_mutex is initialized in
nvme_tcp_init_queue() and destroyed in nvme_tcp_exit_queue(), so it is
valid for as long as the controller is.

And stop receiving on a queue that is being stopped, by clearing
rd_enabled in nvme_tcp_stop_queue_nowait() - the flag
nvme_tcp_recv_skb() already tests - so that no command id is resolved
on a queue the host has given up on.  It is cleared whether or not the
queue ever reached NVME_TCP_Q_LIVE, because a Connect command can time
out on a queue that never got there; __nvme_tcp_stop_queue() is then
not called at all, and that queue's socket is the one holding the
response.  nvme_tcp_start_queue() sets the flag again, next to
nvme_tcp_init_recv_ctx(), on the next connect, so the two are paired
and a live queue is untouched.

Fixes: 236187c4ed19 ("nvme-tcp: fix timeout handler")
Cc: stable@vger.kernel.org
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
---
Changes since v1:
 - v1 claimed the second completion could only reach the request
   through the same two send references.  That is wrong, and the
   sentence is gone: nvmf_complete_timed_out_request() does not
   advance genctr, so the command id is still live in the tagset and
   the receive side still resolves it onto the completed request.  The
   changelog now describes that route, and says plainly that it was
   confirmed by reaching the state and not by a crash.
 - Also stop receiving on a queue that is being stopped, by clearing
   rd_enabled in nvme_tcp_stop_queue_nowait().  Gating io_work's
   receive on NVME_TCP_Q_LIVE, the way nvme_tcp_poll() does, was tried
   first and is wrong: nvme_tcp_start_queue() sets that bit only after
   nvmf_connect_{admin,io}_queue() returns, so the Connect response is
   dropped and no controller connects at all.
 - The send-reference drop itself is unchanged from v1, including the
   blocking send_mutex acquisition in the timeout path.

 drivers/nvme/host/tcp.c | 49 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 62a594b8ab9bfa..e0a2fa1d8d3553 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2303,6 +2303,21 @@ static void nvme_tcp_stop_queue_nowait(struct nvme_ctrl *nctrl, int qid)
 	}
 
 	mutex_lock(&queue->queue_lock);
+
+	/*
+	 * Stop receiving, whether or not this queue got as far as LIVE.
+	 * SHUT_RD below does not discard what the socket has already
+	 * received, and the receive path nvme-tcp uses - read_sock() -
+	 * does not look at the shutdown state, so residual bytes stay
+	 * readable; rd_enabled is what keeps nvme_tcp_recv_skb() from
+	 * consuming them.  Clearing it here, before anything else, means
+	 * neither an io_work that is running now nor one armed after the
+	 * cancel_work_sync() below can resolve a command id on a queue
+	 * that is being stopped.  nvme_tcp_start_queue() sets it again,
+	 * next to the receive context, on the next connect.
+	 */
+	queue->rd_enabled = false;
+
 	if (test_and_clear_bit(NVME_TCP_Q_LIVE, &queue->flags))
 		__nvme_tcp_stop_queue(queue);
 	/* Stopping the queue will disable TLS */
@@ -3031,12 +3046,46 @@ static void nvme_tcp_submit_async_event(struct nvme_ctrl *arg)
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

