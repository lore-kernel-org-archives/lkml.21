Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357903;
	b=Jhl0CaW1RXOUGE/67ExvgjsYIrp8/M4AwayOTOIvMzU14S3SLWrkDKjpLXZVRQOrS5y0
	 HHsKazNZrjkQtYU3T+/UbOEn+TPdit0Y13E0DQlnG2CCr3BBBrV/jnbpNGEFbuq+j9diw
	 sAnSarFSQmjL2REumTuzZlSUnS4XThC1dRevJBL/FToA8PrQr5IIAUb3xkvoRsGhx2vO7
	 GpK633v0KJptinV+PNUImJzFuaV/6ysl4JAJ2cyyYrKJD5w8syKsUMe/YOsNt7SCNBnrT
	 oMzF1rMM0Z/eKIhq8UdTA6IkPW2xRkRstTVIxj4PF0bSjyrad1KMfYvRVXmAvIEFpwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
	b=pqsGqajll/SiqCItgrotlRKUZq7iCaeBXzgmfE2vlsY030UP/pQi916lotmd4cO3+D0F
	 Br07cDYS3V21F+EvQlhCE5ShYQCXnn7r5JLLyb3XgHBIs5vyizdsJFygP92Clq3qSelTk
	 FUWZdMEsJ8/7jaF+bSFShg8uNE6aPD7c2CLGBovr5WHdjk/jU04HS9FMaetL3wzYak2ef
	 99bSOTotdlKed8LuB7E76IzJ2dpmEHPn9EXs9P5Ve5WBaqobee0/RvwRDj4wsJtBKXQwU
	 ip7+z87HmaWQE/FU8vuhOR8s5upOL//K0OR0lbUE9jQes9Abo3ZCtzKuu4Z88xs6BFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk+V2qWQ;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E91606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11E91606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk+V2qWQ
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso417130fac.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797357902; x=1797962702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=yk+V2qWQ2bQmLn+c8nGF1CYM/gcotx6dfO/NV2CQJyZG8OVio1C2++thirX8LvzeMJ
         ZOAMAjQkZfUi4RRfxUN4CsbvF/PsOfaupyjYn3gyKawz/Zv386KFtE0Ry3/v49jqHUym
         cLCTL/NSQCLmAEgYg/XZxoMIklkEPeFt2TVT6ZDD2akR/LJPnypzTfNle55P3iTXe3XU
         tCm0b1wffVrgMItpBrP2Zv2/INugb34onKWi7JWPpZNiSHv7qIkdYOTPlUdosZjCsXMD
         dEtZQTkilxXbbrBlHjKFepPT6XqG4/iA/b1NUWHc7557OyzOcA8yz7/xBXzhNrKXH/XP
         njNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357902; x=1797962702;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pcjatc9Vtz+SrKxrnkk8SqJicLdqHyMG+o45js5f1A8=;
        b=hRvFbF7YzJYT9+9kKBfSNN5V5FV1HSBqGhQjveZexsUDtRmveUZYV5Yvb8np/G0c6T
         6JNpag2IPFj1cMy325toOxq8yE6Hd8sP/Av4r1lK7NrpMgHxPkHLTwW9oYFDoBk9+h/p
         Bhhp2sHcSQ4R91QihhEcYPGIqCmtlyX57Ri8i9MMRVRLTxst7Kyw8ASyk50MhFMqsseG
         eKHhLo9bPp7JTwnwrycjd44Bnp+et8nRKWWvEirzUE19bJ7jrdHLAchjTVNfWi5Nsnko
         URaz5m2qFsY6iFkzC4mMqrr8n4TJiAmf5uVGn93BqIPfxwvC0UjzgkoTpvacORVuS0fi
         5PuQ==
X-Forwarded-Encrypted: i=1; AL+hErE8OTKEYLAMOTQek4VV8FFogiv5z2A1O5dulEB+VX6Y1+sBqN9DRGxwGHopDb4GKQiukTDVgUMKk+uf0x0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNHl3Yiy95ywuxMpcUKXRjFGyiounoYWrcDUtC+RiCkxbOKeBO
	NnMikKz0JBTGRvtLwAAmQSHghjxIOuGjNnAeOaebhgld/xaOE6yAGpfn
X-Gm-Gg: AZFdTZcyg8Q05LG7ZKirt2ceOS+tHX4oo/4UORN0efKf5CZUeABEBsF18Hy6YeKB0eY
	7NTGDM1x1p/YG0/Gt8c+dCHufuIdjNIN/2OOSTxwyYG4MmXgCyLhjyjHcMuMyU8HS56f9N73xqz
	JwBdVdbxgjeGuyR0AmYCBcY2LOcKhJMdYj9ibboli7gGdPxVFWeX+yVe7iRvsy84XSCs6GYNztB
	pSZqCpQgWiIO3wfEH0DhrSY5z2dDLjyWynAp+Rg4BZLnhpoi035MeB8zrBB9gOOAbPCPqZKg+yN
	7RQXsnz2irBK4v2mWhmpEAeGBm8wtW+Jpac4LQkfqRrHTnF29gBhRaSMuPwCk2lQpoMtrH3uOFL
	C3GL9fmVfCY5TG9cJHtv94Exr3ip68Wh1mx4m6EnmyeojxNGoTuQoGnDV+onNsIlj/J+LvKiMAp
	eXw6B98Lk6GZ3DfvmJvGvaehIuqg5JBTSQG0MNmFzbEiVSYVqBdV7mEPNIy9XTGRH24Wvl3NUC4
	ZIOT2SqmWrF6eaDhAHnOy2s8mgMAnydWc5rbPiZgWN6iC2I4E8HHPcz+6np0AQAsb+Kq2Tuq2/c
	NCaTEqq82IxJYvfs2JwbJVhVtRkl3XjmRoJAygAu8AD+MjQLxx23p+uS/W0or8OlU2qVy0l2AgF
	dYIe8NNEPU1lM9Qzstz/hhQXY7dwzCyaKr1miLbj6/GjfX8D4Rbp2Q1Yn8nk5sK8/H5Cq5T326z
	d+qv2pagyXwGUUwu8Tk/a8QQ+xyAPacv1i/w==
X-Received: by 2002:a05:6871:d216:b0:4b9:7bfe:14b6 with SMTP id 586e51a60fabf-508c2a54ff7mr353709fac.17.1797357901878;
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm2066959fac.5.2026.12.15.10.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:05:01 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jens Axboe <axboe@kernel.dk>,
	virtualization@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtio_blk: set up the queue locks before finding the virtqueues
Date: Tue, 15 Dec 2026 18:03:59 +0000
Message-ID: <20261215180458.3089298-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

init_vq() initializes each queue's lock and records its virtqueue only
after virtio_find_vqs() returns, but the virtqueues are live inside it,
and vblk->vqs comes from kmalloc. A device that sends a used
notification that early (the spec forbids it before DRIVER_OK) makes
virtblk_done() take an uninitialized spinlock and pass a garbage
pointer to virtqueue_get_buf().

Initialize the locks before finding the virtqueues, and let
virtblk_done() use the virtqueue it is given.

Fixes: 6a27b656fc02 ("block: virtio-blk: support multi virt queues per virtio-blk device")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6, same virtio_blk.c as this base) with
KASAN, in a QEMU/KVM q35 guest with virtio-blk-pci. A test-only QEMU
change posts a used entry and raises the queue interrupt as soon as the
driver enables the queue. Without this patch the guest crashes in probe
(3/3 with one vCPU, and once more with two):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtblk_done+0x199/0x2f0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   init_vq+0x425/0x8b0
   virtblk_probe+0x464/0x1eb0

Here the stale vq pointer happened to be NULL. With the patch, the
driver logs "req.0:id 0 is not a head!", the disk returns I/O errors and
the guest keeps running (3/3, and with two vCPUs). Without the QEMU
change, both kernels read the disk normally. A W=1 build of the file
shows no warnings.

 drivers/block/virtio_blk.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
index 2b462005cdb6..449aadbf854f 100644
--- a/drivers/block/virtio_blk.c
+++ b/drivers/block/virtio_blk.c
@@ -366,7 +366,7 @@ static void virtblk_done(struct virtqueue *vq)
 	spin_lock_irqsave(&vblk->vqs[qid].lock, flags);
 	do {
 		virtqueue_disable_cb(vq);
-		while ((vbr = virtqueue_get_buf(vblk->vqs[qid].vq, &len)) != NULL) {
+		while ((vbr = virtqueue_get_buf(vq, &len)) != NULL) {
 			struct request *req = blk_mq_rq_from_pdu(vbr);
 
 			if (likely(!blk_should_fake_timeout(req->q)))
@@ -1025,12 +1025,14 @@ static int init_vq(struct virtio_blk *vblk)
 	}
 
 	for (i = 0; i < num_vqs - num_poll_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		vqs_info[i].callback = virtblk_done;
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
 
 	for (; i < num_vqs; i++) {
+		spin_lock_init(&vblk->vqs[i].lock);
 		snprintf(vblk->vqs[i].name, VQ_NAME_LEN, "req_poll.%u", i);
 		vqs_info[i].name = vblk->vqs[i].name;
 	}
@@ -1065,7 +1067,6 @@ static int init_vq(struct virtio_blk *vblk)
 			goto out;
 		}
 
-		spin_lock_init(&vblk->vqs[i].lock);
 		vblk->vqs[i].vq = vqs[i];
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.56.1

