Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828505;
	b=XHITRIcY8iWSQtK7TJaFzhRDjTN1pCZlo3/elyFFpQe14ZSUOz6EE1oiZj6rV3eJnqsF
	 3rL6C/3jFk4JGU1TqbpkMGfa0MGRtX/C3D7BEO0lqk26S2/DgI+vV580V5hmgJq0BwKAD
	 BuV8o7mw7ja9AvcyHqvmF/LqP2dmI3LqBHmlGdKOf04MwRwdfb2yJXmh7hTJdelcW7vu7
	 NIj4am9ImJOis1RS7ajSpljlC9yezxbbPqotApgZw9+5MjLLhH7Ybwjr8cfpmL108rK1H
	 Qzu6a8jFvhDOFOFjnvX7tVqvhBNZg7zcPcg4zRSwMbhjOlXijjSIVYNF+xs/n4sCO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
	b=AKIhNonePXN3VwJEq0TsOhCPftoclqrbi6y9IbvmzlocaU47GTmFgn9lTnGjsAEVBbK/
	 FVb3y/UkiqbVxorHz7CzVZOP11vafkYHXFfXPZuV5OcmZpaOTnnVkSuedNPfy+kF6wtgw
	 3s6vQuheBc1DTOOlvnrrJvyy/yHaUqiw53RPKDOZZGa4LjERctpVi9nfz9Obv6PW+hE4Q
	 +hWYDTWbFt/JnyUtyZ/6QJzEeCujRh45xhwBoWCfcYNHzcKUa1PmtoabYKGsdFvt4LpAT
	 a4p5JdI3hpUWVyvXV2J8uFWZddBNUaVpAW2ShE+tn5IsXQKe5qDIlPhBF+a628DAVsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTBSusLb;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD96606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AD96606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTBSusLb
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e62bd929acso92583b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796828503; x=1797433303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
        b=BTBSusLbkZj8f/72Bz4RWYnhpu0c+7nz30RCdzZNvgLthPBmXhmZ31kTXXoolxCeg1
         g5qrzBfW3u5IBRD5uc9me7RdD3Z/a2lHdAAK3YqyTTnsRHNmUEvsn/HMN0UZNOfWLdAd
         SjD1aLSQFPgXD8La5bgLMzy8xFYOyUzBSzu3s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828503; x=1797433303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
        b=rdxQNiZU/4CdMByFglSizkJRXv8FCUaELi2mRu34lfRpaUBLD/Fs6cTUwepC4gc9+L
         db9wMp1SETJA6apntl/1SaLXmAgRRc92vxEi5BexyUPhQy+wpsfi9YCXKN4WsuJQt0el
         JDBi6wNYrs5RIq1fFPbxj3DtjTENkolotZkPiRAuD6x1nKHJfFa9rFaeJSN5iio7ftQn
         xpgrlQ32+dQKY6twHMiqbusVFcMYSFH8oiKbiTfC1SrQDi1JRapNBXlrSEuMM8tndTvM
         pFSiOACoVxl8zjGu4a3QTkIKwLNd2sUNoA+JkoQf5TQDhtTzyeh945qos2NxrYKQOwpT
         hs2Q==
X-Forwarded-Encrypted: i=1; AL+hErExTxDYMAuJboaD8mXx3p5Nh1dcZLyDsnKRvlQnY4zvTdT8mXbnETcKwd+QbceWXiXjNt015Jibq2De5Fs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+h416M7srrBvQRcNUl/YY2Sx5cILFbPhSYbjefaQc6VS7ZQbU
	+mTbCap5P1/TBIarauQcERuOTz8nFGCC8v5Eb18jo1/fR/6/vfk1jfWz3O7L9GL/woQ=
X-Gm-Gg: AZFdTZfAJShQnsGv6MNGTUXv9NwLNoWCEzgDn44Z8+oI5/796rGhoGI3dLzlIFkGzng
	8RQuuraIjXSSI6asLtlzfZevLDE6qtd0Rz04ZZHX3Qm7Q8hG0fW2/uoFQJ9m+brlbFupMb8U1Bi
	PgIOFpfrpoaKohiK59iut2Hz0Y6DI3rI7HG5SouIiNHlV4B4IqLnnPxEwcZLzl25U7+11JpLsXH
	zLtakNoLOH5k9RGR2g+5JHEIyxQHghKdEGClzBS2b5YJ4gsJMpjKdZlD/q0571QmaXmUPnbnYJ/
	Liqp2tbC7YDk1cubxAsiMrRESKhg9qHzoCOSxO1jOSssixop03+3r10Qd1uLdKld8D0bnbHYV8R
	NB2SNWPX6L7d+WFwxQvGlLYWYMOUFdM+MsS24xfesG7SKAWkaWvoDRbTtF/Wdc79t4jpW5U8u5M
	xsVWUJiK0qZAKIH1CjUHVwav38vKxodXssWBXsZQAnr5rSJzvi9aZMGC/v0awBuaX3nRCuKOGdO
	sw4cxKhfkE/XfDRlL3pxVVfxCtBGEX244t9wdraZVRjgD6otoSgtFhEVBZ4/zE5DLC8xBP88aV7
	SEnA7LlFsoqXApEaiYks04Yf8YBc7zL6zvimVW4PqpfAb8OpGNPfROW0lmxxpj2HXqpDjD++Rim
	VfqNXA9buU3ddID3M+21aNLijorUGXC2xVESGds+RVdTnoCjESXJtpSbncObvs555
X-Received: by 2002:a17:90b:2d8a:b0:3b3:b0f4:1bf7 with SMTP id 98e67ed59e1d1-3b86f3076c0mr3341898a91.23.1796828503164;
        Wed, 09 Dec 2026 07:01:43 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0d29bsm2446919a91.6.2026.12.09.07.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:01:42 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] usbip: vhci_hcd: fix use-after-free in vhci_urb_dequeue()
Date: Wed,  9 Dec 2026 20:31:37 +0530
Message-Id: <20261209150137.1451519-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When a URB is unlinked, vhci_urb_dequeue() takes vhci->lock, reads the
URB's vhci_priv from urb->hcpriv and then uses it.

At the same time the receive thread can get the server's answer to
that URB.  It frees the vhci_priv in pickup_urb_and_free_priv(), but
it holds only vdev->priv_lock there, not vhci->lock.  So the vhci_priv
can be freed while vhci_urb_dequeue() is still using it:

  BUG: KASAN: slab-use-after-free in vhci_urb_dequeue+0x95/0x480
  Read of size 8 at addr ffff888047819198 by task hunt/9509
   vhci_urb_dequeue (drivers/usb/usbip/vhci_hcd.c:924)
   usb_kill_urb (drivers/usb/core/urb.c:724)
   proc_unlinkurb (drivers/usb/core/devio.c:2024)
  Freed by task 9511:
   kfree (mm/slub.c:6930)
   pickup_urb_and_free_priv (drivers/usb/usbip/vhci_rx.c:46)
   vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:65)

A usbip server can trigger this by answering a URB just as the client
unlinks it; we unlinked with the usbfs DISCARDURB ioctl as root.  If
the freed memory is reused, vhci_urb_dequeue() takes a lock and adds
to a list through a pointer it reads from the new object.

Fix it by also holding vhci->lock when the receive thread frees the
vhci_priv, for both RET_SUBMIT and RET_UNLINK.
vhci_cleanup_unlink_list() already does it this way.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and lockdep.  A test program attaches
a usbip server over a socketpair and discards bulk IN URBs with usbfs
while the server answers them.  KASAN reported in 15 of 38 runs before
the fix and 0 of 49 after, with no lockdep report.  With a debug-only
mdelay() after the urb->hcpriv read, it reported in every run before
and none of 12 after.  Under this test both kernels sometimes hang in
usb_kill_urb(); that looks like a separate problem.
Reproducer available on request.

 drivers/usb/usbip/vhci_rx.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a96466..629e75d64d9d 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -61,9 +61,11 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	struct urb *urb;
 	unsigned long flags;
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
+	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 	urb = pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	spin_unlock(&vdev->priv_lock);
+	spin_unlock_irqrestore(&vhci->lock, flags);
 
 	if (!urb) {
 		pr_err("cannot find a urb of seqnum %u max seqnum %u\n",
@@ -153,9 +155,11 @@ static void vhci_recv_ret_unlink(struct vhci_device *vdev,
 		return;
 	}
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
+	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 	urb = pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	spin_unlock(&vdev->priv_lock);
+	spin_unlock_irqrestore(&vhci->lock, flags);
 
 	if (!urb) {
 		/*
-- 
2.34.1

