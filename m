Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358975;
	b=A8OF9viTKniLe5CqcJGZOnrFLq80zAEhZ5TmCL3jSEQSR8JvM2dcjA+xGrUGo9AJfdZg
	 dhUKzeYXYgCNPxJPo1KzMdAejBcXuufotXVaHiQAtCXnx0Ips7EFpmjJNVk9HTmP7haks
	 BCFZg1C1Xh1f9qEK+3U6Ir2kQ+qxK1XRehCKEAmFqB+bCYWFVo69qHjeMNpw/s4TL5hwG
	 DDTqyX9yUTIC2SwxHQD3HY0seFqvjep/7itM15Sp8dHmu6TJ/IbDOODV8onNBEpmnTuJ1
	 zh/cOxPk0ro5Dkh7S92EKjSccbZQfrUaLmy8/de7vlqJfdZmXhdsCWhF1zdq3K/CdzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
	b=16biBzlQv3asNFcdXlG9bqY39lthl7b0oj3UrxjBrjZEdlAj673ToU0+XBhjgh4gzINZ
	 jHyiWJhbEIVRDvFDP0tIcKM6CVg5SmA9uYaURB7029EkCMOFHsL9LdwzCJPNPQVr9HBkv
	 MaC5LMapVdvRf8wszFnvmSCQ1h0rNIeuve5TkQMhSLQeQxjRhFMaeNTJc/vit/2D1wCRn
	 lRrPcbrzAeqCqRTvTgdXIVILn/AmTavWB7NBEgNYThkPqHq0Pb05lahWIQpIZVgunk7Gt
	 SePH6wSM9sBEvQGY2udcWsnBBAl+3cwkOQSeh5y16HsxDAcrsSj5j+jG/Sb+hF1y7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pM/vA0aj";
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1DA606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pM/vA0aj
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-580417d2c44so667706b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358974; x=1797963774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=pM/vA0ajWCc/IkveeZX2R02Ex1MaE93rfmFqQCtilHAGQCR7Cyb3vjeGhTmOGwP20Z
         IsUP3KaWhUVFktQ0BZ5kRu/CQ9yo2/PlJljWotWc5Yv1fjtGHS2yBnXrCodQZWEc/2Yy
         hqOGBZA8Fq14t9KJH0sM4z0HXT1K+tUDH0Knz5jun5JiiReIE3mbikBEjz2qtF0CmncE
         3Gg6tgqIMTK0U/6cupIZo/vg9n7TDljwpx0pM8IfInNP6tOicbQ+mBwb2B9SwdQShhbK
         CcKhzpSNAK5gsDhQ3iJmkTtbZYrStxX9DnXaIf4PLxXcXsRqIlTPMrtJDc1eRv0vDEXg
         MUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358974; x=1797963774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AqaufpXnJs4Ij5OTbQ3H9OoXn3FLLlXtDAwgrozwMg=;
        b=QgwXdnIq+STDK/5f2NQ4AEzKMXBnYWvObeMYHkjcqT1uPjdx++Bq7h2haj1XDslZ9O
         1FDvfTE5Z669UcUAEVToDHpBic9IRtN+rZb0LFthFMvww4WsjTn0rKHXtgadrzLRXlPm
         GkgDPhalbsluK1s9ju1rLn/dhGWtzV9C+92qidEqeXpYODIRykR/hxdffAGeoVQk5KeX
         2fPgkImNB/fm7f8tdV7XGDi1ANiVeurS6Gh1tTDuaK2Lq84LmEt9YwXbjghpCQWnWgcC
         EnwozJMzKJZGaSSSV8USFQoAN/PxYc01C12QK/MUoCa8VC0RFNLcaUQeeAAObEMeEiaO
         ZsYA==
X-Forwarded-Encrypted: i=1; AL+hErFDJnHOL7UZ+8w3/YBeTqsiWQa7L5ola66oqbTJRjzBLXRz3RIiBMJf0gFupdZ9wLdIEzytFUuY1cz8tTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCNn3b2BoWXN42l+BAzaO1Exqp+4UeASJedkpcu4liHEka/sGK
	b3O/CIMAQozW3iKjxBNjZIQCiy8YOV3wLS4tq/D3JjH8/8aG3oiw1FYv
X-Gm-Gg: AZFdTZcyCbSokZ2X1XSjnvQGYwHrIQ0+Xi0cGba5BX61ZVbWCOJJxsS6a2YkEUs+z4H
	GSH3/ZVL1G8pZfmnBFBSMqqmCtxmGxaezroKMQrISMUb4IpbEI8JHBQPBYqiWeLm414msOE8PMH
	ofEOaZxaOv28FEiLuS87k7gqYHMx8PekFoxt9gmzyIRKzWasQXvOwo+U4PHIalKj9HaL6Xdty6C
	KehZNg54I4t46+Df4IovDQ8fxJQ/Ad9s3TOOGgicH/KvlPRGy0+JIQHV7sS1Sfa50gM+GvZ5vrH
	tN0qZwIGTjLgAx/LokTrCIvvOfAzZi3HfG+S2+txO3PcZbdl9AVntrvDhqYjUHhKTnWWrdLuKqL
	Ns+rN0V/QIBLVyusfIR2VJTdtdVeWj18gqHqprBVdCh47f7AjG6aS7TOTfmXCxoO80B2Af5H31M
	GkOf9arlW8PdbnwtTB8cnhmgNS9J7sOGNkXsZxTX87WhxVUz6OGNUNARRoSpI+k4/y1tOBh0HlT
	RjxkPf+G3aoWJ4m789/EehuA/aKQSuoppbsBOl97/Je136+bx1Y62DTDnJH2oXnjZ6Qojkr3m+Y
	QveP1XRi4HbFYQCxtlSuo7EIVyXHftk0iCUH2raJBauawz4vH3gl1jfrP5matQjiKKA9rIyBhT7
	Cuxx7Z1HiarFQoveVpl73yXKH18NmZDdWI+qiQiBjxq409HTyMi1oZUSS6IJrLv68EUzKKeFN+Y
	zGPCCwkfCt12HUfA==
X-Received: by 2002:a05:6808:15a2:b0:579:2ebf:822b with SMTP id 5614622812f47-581f1d554admr406838b6e.40.1797358974305;
        Tue, 15 Dec 2026 10:22:54 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a1193csm1903350b6e.2.2026.12.15.10.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:22:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] 9p/trans_virtio: set up the channel before finding the virtqueue
Date: Tue, 15 Dec 2026 18:21:51 +0000
Message-ID: <20261215182251.3099912-1-oss.patchbox@gmail.com>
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

p9_virtio_probe() sets vdev->priv and initializes chan->lock only after
virtio_find_single_vq() returns, but the virtqueue is live as soon as it
is found.  A device that sends a used notification that early (the spec
forbids it before DRIVER_OK) makes req_done() take a NULL channel from
vdev->priv, or take a lock that was never initialized.

Set both up before finding the virtqueue, and let req_done() use the
virtqueue it is given, since chan->vq is not set yet at that point.

Fixes: e2735b772032 ("9p: block-based virtio client")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with one
vCPU and virtio-9p-pci. A test-only QEMU change posts a used entry and
raises the queue interrupt as soon as the driver enables the queue.
Without this patch the guest crashes in probe (3/3):

  BUG: KASAN: null-ptr-deref in _raw_spin_lock_irqsave+0x82/0xf0
  Write of size 4 at addr 0000000000000004 by task swapper/0/1
   req_done+0xd0/0x2a0
   vring_interrupt+0x204/0x560
   ...
   vp_modern_find_vqs+0x7f/0xd0
   p9_virtio_probe+0x1c4/0xab0

With it, the driver logs "requests:id 0 is not a head!" and the guest
keeps running (3/3). Without the QEMU change, both kernels boot and mount
the share. This is independent of my "9p/trans_virtio: reset device
before deleting virtqueue on probe failure" from 2026-12-03; the two
apply in either order.

 net/9p/trans_virtio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/9p/trans_virtio.c b/net/9p/trans_virtio.c
index 9fa63e3ebf67..0a241722cd8e 100644
--- a/net/9p/trans_virtio.c
+++ b/net/9p/trans_virtio.c
@@ -136,7 +136,7 @@ static void req_done(struct virtqueue *vq)
 	p9_debug(P9_DEBUG_TRANS, ": request done\n");
 
 	spin_lock_irqsave(&chan->lock, flags);
-	while ((req = virtqueue_get_buf(chan->vq, &len)) != NULL) {
+	while ((req = virtqueue_get_buf(vq, &len)) != NULL) {
 		if (!chan->ring_bufs_avail) {
 			chan->ring_bufs_avail = 1;
 			need_wakeup = true;
@@ -614,6 +614,8 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 	}
 
 	chan->vdev = vdev;
+	vdev->priv = chan;
+	spin_lock_init(&chan->lock);
 
 	/* We expect one virtqueue, for requests. */
 	chan->vq = virtio_find_single_vq(vdev, req_done, "requests");
@@ -621,8 +623,6 @@ static int p9_virtio_probe(struct virtio_device *vdev)
 		err = PTR_ERR(chan->vq);
 		goto out_free_chan;
 	}
-	chan->vq->vdev->priv = chan;
-	spin_lock_init(&chan->lock);
 
 	sg_init_table(chan->sg, VIRTQUEUE_NUM);
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

