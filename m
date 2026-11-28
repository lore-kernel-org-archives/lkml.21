Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893455;
	b=X8zCkhq36B3Wd3amN3o7Rw48ESV4KVm9jxZLS4+6trnk7BVjPfLjhalkmtK4zg69VT7e
	 NeqeNSz4KSSGGMqy9ylx5v1qBNIn0zOHgz/aYa+tH9p7DljJv3a5uheEFQN3n1O82bX5A
	 Co4/8q3pIQQa6WRszpFu460gq3hI+Ek8U5ichJb7SuxxcyQHYnDY85vNDC7GpKZnU6uTU
	 tVueRmXBqgr4vBJc7yQfvL4dH20JjkdfE4a1t/Ke9qnXNaWvkd5sg4P/yzYyyE+4JW7rk
	 gpPX+H5fh0yv2iTcJvGnjBgQh0ZjpTDLU9SBNRsOpm9VLOBpLyibcykYg3PWQ/joGjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V1+noavSyW2LrMNWFmfzSnLzyvLlEqaFU8UyhWN46Cg=;
	b=kjh0jBHStqAGCTbTlCeMTp1tVeuO45mEUdtG+4tWotvnN+42PUz9/5Cq9cfcL5ydE/mM
	 nz70FtilcmAJTP1XMFxcwH8A47D2r8I7/EIe/hylLkay8zsG5FIsG/7wEMzfiXxaCYzcC
	 sK5kArci0WyX7G8N9cdDPquKbRglys+0U0h3ubKhkYN5lshS5K4RgsQGXVeblaF9yKI9h
	 wrPbxBQZDJEEd/lUa2nn/cTV0mjF5UzyiLM6iebsOPr2JUUH0XMop6vhfwNfbCbiP9X+N
	 kHMpHaR5gyKJrVxoGpgGfV0bIYS5J23hxWR5x0bqqtVdE78hblD5346ntRCseNg6vvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lAeA8V2c;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B137A606A325
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B137A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lAeA8V2c
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2b4a99d4so87427771cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 11:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893454; x=1796498254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1+noavSyW2LrMNWFmfzSnLzyvLlEqaFU8UyhWN46Cg=;
        b=lAeA8V2cW6Z8U/FTJCfSoi4MSthpCWEdj6gf6RsmCkr1GBrY+lhNUlVErTSu0QTwz5
         fRxZU5n/QoUTdgDQeOCpR5HCMyQC+Q8CLMZV+hTv/Pu5kKQQ6+c2+bmntWgteCgDbAe2
         RSPEyTJnOcJ/HPtmcGaICm2niP2uAISMg6pmcWNqjafN/kKCUDCLqRqyRHTpKTBL0rzw
         iYvVU1nZxRfCQxAJGydMQn9SK31JXcL0NxjaSoRKdXtYgiElOnGOZzT8mlydoz3LEnE8
         TtSJf3qxA9ZmbliRYnu5C1N6AIMyDEZximdfJlLJViy3DmJjCqhKqU2RG9RiOuh5oh/7
         qkFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893454; x=1796498254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1+noavSyW2LrMNWFmfzSnLzyvLlEqaFU8UyhWN46Cg=;
        b=NBDRuHk4a+QoSZMSbQK920izzthDQ9HhubxcIu/gu/Xry8JtOT2yxqrmYxpbpy+xfK
         QMWy8kMAdt3fM3DVTkA8CZ2nBgDKttH4I+RQAZ3NvVoxzASLDCdjN4IZ37Xyok/4LtHb
         Ot2GqafczzkVO6++O71VJry6mmkt3dJP693N7k1hd9HRaDQO/TyrkrwLa3f4OmoQf1n2
         YyFa0cgeBxoNxzx8+uQJcFpKT0y9B+CYhrXtdicunalfLjRwkxO2W5v+6RCiclwAFtgs
         le3uocz9MVb3Q/SJpNtRt+p8oXkooweUdO9WLAwlOulAKH8/KTO2U5KAsSJuzxlbNLBY
         IJ9Q==
X-Forwarded-Encrypted: i=1; AL+hErGkhBK/D+KCz4zWio4EuoalttOKgbbEQP4IxkRnuEcLbzv3JzTu3au5wZXudl3dTymC5z0yfxisod7HEt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ABQykSyvFZNeoE2kR+g2gYdqhTiLc7zLkAuuuPqLJ+hhBB+kf
	KfF2SA8GMDDPaFSc3GPoRKumbmI+UQlpdkPYUPoFgGgNdCA8r9Nxvfjc3IQhlVWMM3/KjQmz699
	ztc/DklyBaQ==
X-Gm-Gg: AZFdTZdar8BtJbeWUJF1In4BxSrbL6A2F+yISmbx71qCAK0aXbFXTl1nbHrP76eTKbU
	zxaLCNprPY/f8Fsoh+uybfnZ8dgNQQ3TqmhDBQa/aLAxnRAt8MJ+tjcyb7tI9IyasyMO6ttDySv
	0OOkh+yAtz6apH5jmxR6KYpp2Pti2XEgj5LYca1uqwShbfnZUo1em5l75NxurdQrIVZ+ZlivogZ
	OemGFd0GJC5THs5AEH30aWM1Fa9h5MyuF9XhIQjI2AMAV7KIx8a3wDhSoX9XO7O6mKJnUZXr6/+
	kvkZTibMN8v8ofjEZ76FD04ok2YK3XfBfdvWXTGaYKfvu/mp9fWRDIiTwMWuTO1wKBg9FZPPcD4
	UlC3t2rOhINSNDad4P/v2zq6rzlvGNi54NNTVqu1fJ3MzLhe3IHJC3lpAHfSDSx4lZ0/PhLjDNW
	jAOOP3O3W+QS5I+ffs7A0BGHS0tKMaHndoFAxq+Z00lPXCmMOOx87FMq62b2YIQ60Ap0008SfR0
	ApWpvcJPz4crJ3Qxay6VzQQllAAhZ9PYNAk4X6pR/WvCU8KVicQSJgy/9zGIbVxLEqBkgR8r+nd
	p9GfUVRKSRD05KadiphX2W1r8C9xiahf6LoFZhtNRjLOXjJHjEuw0fkT6wcFj7Vzso32JCpTKAt
	q
X-Received: by 2002:a05:622a:60c:b0:535:175c:523f with SMTP id d75a77b69052e-55d76a98f7dmr547976851cf.53.1795893453651;
        Sat, 28 Nov 2026 11:17:33 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c8ee:a73:9097:862f])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884c35dsm236235711cf.16.2026.11.28.11.17.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:33 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH rdma-next] RDMA/rxe: Release responder MR on receive CQ overflow
Date: Sat, 28 Nov 2026 14:17:32 -0500
Message-ID: <20261128191732.30232-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

When rxe_cq_post() fails in do_complete() because the receive CQ is
full, rxe_receiver() goes from RESPST_ERR_CQ_OVERFLOW straight to
RESPST_ERROR and skips cleanup(). For an RDMA WRITE with immediate
data, qp->resp.mr keeps its reference, so deregistering the MR while
the QP still exists waits for the pool timeout and then warns:

  rxe0: cq#4 rxe_cq_post: queue full
  ------------[ cut here ]------------
  WARNING: drivers/infiniband/sw/rxe/rxe_pool.c:212 at __rxe_cleanup+0x230/0x2bc, CPU#4: cq_overflow_rep/371
  Modules linked in:
  CPU: 4 UID: 1000 PID: 371 Comm: cq_overflow_rep Not tainted 7.4.0-rc4-g7cd8495c0f16 #18 PREEMPT(full) 
  Hardware name: linux,dummy-virt (DT)
  pstate: 61400005 (nZCv daif +PAN -UAO -TCO +DIT -SSBS BTYPE=--)
  pc : __rxe_cleanup+0x230/0x2bc
  lr : __rxe_cleanup+0x22c/0x2bc
  sp : ffff8000827f7680
  x29: ffff8000827f7680 x28: 0000000000000000 x27: 0000000000000000
  x26: ffff8000827f7a20 x25: 1ffff000104feeda x24: 0000000000000000
  x23: ffff0000c1898c10 x22: 0000000000000001 x21: ffff0000e0b8cf48
  x20: ffff0000c1898c28 x19: ffff0000c1898c00 x18: 0000000000000000
  x17: 0000000000000000 x16: 0000000000000000 x15: ffffb8805418cf00
  x14: ffff00029d6ba300 x13: 0000000000000006 x12: ffff600018313187
  x11: 1fffe00018313186 x10: ffff600018313186 x9 : dfff800000000000
  x8 : ffff0000c1898c30 x7 : 0000000000000001 x6 : ffff600018313186
  x5 : ffff0000c1898c30 x4 : ffff600018313187 x3 : 1ffff000104feeb2
  x2 : 0000000000000000 x1 : 0000000000000000 x0 : 0000000000000000
  Call trace:
   __rxe_cleanup+0x230/0x2bc (P)
   rxe_dereg_mr+0x6c/0x1d4
   ib_dereg_mr_user+0xdc/0x220
   uverbs_free_mr+0x38/0x60
   destroy_hw_idr_uobject+0x6c/0xc8
   uverbs_destroy_uobject+0xc4/0x5e0
   uobj_destroy+0x64/0x110
   ib_uverbs_cmd_verbs+0xa5c/0x31a0
   ib_uverbs_ioctl+0x184/0x2a4
   __arm64_sys_ioctl+0x128/0x1a8
   invoke_syscall+0x74/0x2c0
   el0_svc_common.constprop.0+0xac/0x230
   do_el0_svc+0x40/0x58
   el0_svc+0x38/0xa0
   el0t_64_sync_handler+0xa0/0xe4
   el0t_64_sync+0x198/0x19c
  ---[ end trace 0000000000000000 ]---
  rxe0: mr#4 rxe_dereg_mr:  cleanup failed, err = -110

Set goto_error and go to RESPST_CLEANUP instead, so cleanup() releases
the packet and the MR reference and RESPST_DONE then moves the QP to
ERROR.

As an unprivileged user, ibv_dereg_mr() after a receive CQ overflow
took 51.534 seconds before this change and 0.000 seconds after it. An
ordinary WRITE with immediate data completed normally on both builds.

The issue was found by Claude Fable 5.2 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: 8700e3e7c485 ("Soft RoCE driver")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested in QEMU (arm64, KASAN) on mainline 7cd8495c0f16; with the
change reverted, the deregistration took 50.531 seconds again. The
patch applies to rdma wip/leon-for-next 211a4cfd857d and for-next
94e81a1f3ffa (git apply --check only; not run on those trees).

A reproducer is available on request.

 drivers/infiniband/sw/rxe/rxe_resp.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw/rxe/rxe_resp.c
index 1b7f3173722599..687ae4d0ff801c 100644
--- a/drivers/infiniband/sw/rxe/rxe_resp.c
+++ b/drivers/infiniband/sw/rxe/rxe_resp.c
@@ -1740,7 +1740,8 @@ int rxe_receiver(struct rxe_qp *qp)
 
 		case RESPST_ERR_CQ_OVERFLOW:
 			/* All - Class G */
-			state = RESPST_ERROR;
+			qp->resp.goto_error = 1;
+			state = RESPST_CLEANUP;
 			break;
 
 		case RESPST_DONE:
-- 
2.53.0

