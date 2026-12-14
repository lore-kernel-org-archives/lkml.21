Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268028;
	b=l1263Wv2LltLuNVDDCInm4HliBXzkyg84scUdsECe80J9BypFhl1eaINJLi/Kfkaaer8
	 zVupia83iJaHGc9xE0WPB/pDfsFQIzfPstJbvuzorT/zElkd/UMr08eBIkENI7XbhS1u9
	 01X58mjcY/zJ7H6UFen3xUIlXhqQUyRbVg18ZxGYYC6vTYgZkUomgis2ExSltiBZLwOmU
	 YEw9hG4OUz/akGZjM48lg3UEhqAG2YGZhZKTzKV2ev7hqdabDljL5CB3XuKu2r2UuMu2R
	 XqBumAZCsS4DkbqpqdN2EYIeRZ3uOQEzRDBvm4C0FskBPneUxcPwGE4g8knKqBWJnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
	b=4NRuWKNP+3u3b5OtYmFww+8l0jImhOL6JQs+r4IX8DWb70F+ETZLwyuFirD7GhgklssF
	 OS7I3zfg4GVcIsFFHq1nYKdYm6jrciRz9OwXvVEgBU9F5++8PH/zrGEcKuv1rrZZt8F/D
	 BcCNXvwWpTFX1sTewSkx3Tg4M39Mf9Bep1VqAlxt+1iKqfdBx4XNjzufvFFYQ6NKW6cvT
	 quqmbdODHJ4P0cJdOWOhVgm9eyg6edYFgyX7Sl6sKMOdS9D6mBTQQ0CxasaJQ951CME4R
	 YRzygxylFCjyHdUPUcPOmbXC6Kdx7qKgHjwFuaxKMmH2CgcOXAxPLfC1ZDxkITlkDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuoW54j1;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDF1606A685
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDF1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JuoW54j1
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so1899327eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268027; x=1797872827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
        b=JuoW54j1tpnKO5brlb1sgE+l8Pn8BGz2Aqp0cE1NBgMDbPz1M6q8zPJiBDCumAj2H8
         R8Nt6tz9XIbQrCxJvFU4Q9zFZwm8BYuRL/b33eWX5XuwnxSIVq5MYz/OeXHpni8S85o7
         ffyVdaZOqQsto8zqzYcJDOtQndruC/KNRgeBi6bYwndH0wu3GzVkylmj9w11mNOE3j1a
         oLmOYKJppfS9SeKVvNQMWVt+vwRsL50RSgeY18HDQX4stE6pmQPjRB4hSjV/wPA9o13b
         Q35xlBxH+Xi6HG5gh2g89uND2mtcw1xKGZ5aSmcxfohuMybAkgHvFHtjV5KRAUiv4ffY
         8isw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268027; x=1797872827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKIR0ffoXji+E7x3LOV9Y6J7uehjfpImSXs9QFKHi/Q=;
        b=P4eC/67Thd/Ege4LHQ4Fe886CifdTQTpW1j9ikOK9GLI2pRvJOLekBf86oJsYwJ5bx
         f2wkkU/kZr41RgB0duFbbotZDCc47brUKi75u0XLHJtmpqGhckoTYgmI6MZJU8ei9zkP
         MiJ2nL+QtxUHK40CL2FB3N78gz+Vt3QH6f7IU+gsSkzW1Wws0yDZG9u4wME2YfYZUr8c
         AfmtBmGNTSeRBT7+g/3zcqvzma+jiTctNXgyeJW5b/9CzsYMVnQlAplourwE9gx55RWe
         W1S7YokBUUY72B4APKSr6yhzraO8NyEyOW1kBPVN8gisxo4G5PBZAydxnBwnkAIbve56
         hCMQ==
X-Forwarded-Encrypted: i=1; AL+hErHMxWKr9DTXBWCJufupHFsfr/50gDzHJa3QV0X+hdWEyg66zCrFy4sBCL2zDVRvX/29nQbi9xoeCHOQGe4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SOGY9HiGeltV1U5vRlTJTGegYkNXFMybs65SUx8X2SUt5QXpP
	i6gWqoKt8/uuueORLKEBniY1mZrCoq7ssrUK4+/PfASaIcNlSs+RZE6V
X-Gm-Gg: AZFdTZcJNbf+kUUDEhGUWR7ZywvEbHNOagFTDNBIik69FinpYa1sX2pXuNzIG4qvb80
	FyDFGZ1/2gPWoczlQZQnoHAfTgj3iqY+Fa3SegJzmhUQQ6fdhf2A7EVLUWSu9/obgf8dnz1FhYx
	wvK4Op2YzmLbeWQQCfrAinlWUFm+dIyWPWSxYEZQG5ii/2wQjmmaGOYg5dh4BQLasfYN4Q5mjkk
	cDq+2dAO/6HJD+8/5J3Rp4nwRPzs05rgOhPMgWaLAfOfgmrerVG7CVCT1sKw1xY8U/94Z4bEtXa
	xHqpncVbG+xcEK58ttgyQTGaArs5NIIXpIf+q1jO03M4C28Mbb7B3QvX7wQjtz7hHhwoEmqfb8n
	2A16iBrbvc90KfeJqP9ZE5N+wclhjS2AT2vPsu7kwIRcwIxXsYfnp2z/d3pMj/MxLsahw75x/Ns
	FPEoLg4MGL9o2Xdc1Q73WpmmVbwIfXjHmh6oQcmgMo7+v0pci+CJpwBfEkej3KixlH+vcfD6ng5
	juJT17PExoYsTPheDO7CDKwpr7iGLBX0BaHOCsRTVWfP8YIfYuSlfCopAj4GBn2ABdPJxW6UNxv
	JK/3hfJCJNZjJP0PZgF7COVWJtOSW9QFRAkB/dXozwtTd1p/wpGWnEZn
X-Received: by 2002:a05:7300:2392:b0:389:9e26:4c7e with SMTP id 5a478bee46e88-389fc909031mr9720728eec.11.1797268026509;
        Mon, 14 Dec 2026 09:07:06 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm26441970eec.5.2026.12.14.09.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:07:06 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+011761c424a36ac49794@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] RDMA/mad: Wait for the CQ work before destroying the MAD QPs
Date: Mon, 14 Dec 2026 17:06:57 +0000
Message-ID: <20261214170657.977974-1-zhangjiayi1014@gmail.com>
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

When an RDMA device is removed, ib_mad_port_close() destroys the MAD
QPs before it frees the CQ. The CQ work is only stopped in ib_free_cq(),
so a receive completion can still be handled in ib_mad_recv_done() at
that point. That function ends by posting the receive buffer again on
the QP, which has just been destroyed. On rxe this triggers the
WARN_ON_ONCE(!qp->valid) in rxe_post_recv():

  WARNING: drivers/infiniband/sw/rxe/rxe_verbs.c:1021 at rxe_post_recv+0x1fd/0x4d0
  Call Trace:
   ib_post_recv include/rdma/ib_verbs.h:4161 [inline]
   ib_mad_post_receive_mads+0x6ab/0xdb0 drivers/infiniband/core/mad.c:3013
   ib_mad_recv_done+0x2c90/0x3e60 drivers/infiniband/core/mad.c:2433
   __ib_process_cq+0x21d/0x5a0 drivers/infiniband/core/cq.c:110
   ib_cq_poll_work+0x51/0x150 drivers/infiniband/core/cq.c:183
   process_one_work kernel/workqueue.c:3507 [inline]

If the QP has already been freed, the post is a use-after-free. KASAN
reports it on rxe when a delay is added in ib_mad_recv_done().

The race comes from commit d53e11fdf053 ("IB/mad: use CQ abstraction").
Before it, completions were handled on port_priv->wq, which is
destroyed before the QPs. That change also added a port_list check at
the start of the completion handlers, but the check only stops
handlers that start after the port is removed from the list. A handler
that has already passed it is not waited for.

After the port is removed from the list and before the QPs are
destroyed, cancel the CQ work with cancel_work_sync(). It waits for a
handler that is still running, and later runs of the work return at
the port_list check. Do the same on the error path of
ib_mad_port_open(), where receive buffers may already be posted.

Fixes: d53e11fdf053 ("IB/mad: use CQ abstraction")
Reported-by: syzbot+011761c424a36ac49794@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=011761c424a36ac49794
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
The syzbot report has no reproducer. Tested in QEMU with the KASAN
config from the report (MODVERSIONS and GENDWARFKSYMS turned off for
the local build) and a program that creates an rxe device on a dummy
interface through RDMA netlink, creates a listening ucma ID and 16
client IDs, resolves their addresses and routes, and then sends CONNECT
on all clients (each CM REQ is received on QP1 and handled in
ib_mad_recv_done()) while another thread deletes the rxe device after
0 to 3 ms, in a loop. A test-only mdelay(20) in ib_mad_recv_done()
right before the receive buffer is posted again widens the window:
  without this patch: in both runs, the first round hit a
    slab-use-after-free in ib_mad_post_receive_mads()
  with this patch:    40 rounds in 300 s (640 CONNECTs, an rxe device
    created and deleted in each round), no reports. A test-only message
    showed that in all 40 device removals the port was closed while a
    receive handler was running.

AI tools assisted with the analysis, the code and the changelog.

 drivers/infiniband/core/mad.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b..79478b2 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -3306,6 +3306,8 @@ error9:
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 error8:
 	destroy_mad_qp(&port_priv->qp_info[1]);
@@ -3343,6 +3345,8 @@ static int ib_mad_port_close(struct ib_device *device, u32 port_num)
 	list_del_init(&port_priv->port_list);
 	spin_unlock_irqrestore(&ib_mad_port_list_lock, flags);
 
+	cancel_work_sync(&port_priv->cq->work);
+
 	destroy_workqueue(port_priv->wq);
 	destroy_mad_qp(&port_priv->qp_info[1]);
 	destroy_mad_qp(&port_priv->qp_info[0]);
-- 
2.53.0

