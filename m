Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524702;
	b=my/H1nB8sUl4GIH0W/d72p/WXt/Yg2DY+Prl6RQUIxredWHHS7fnaQey8OXVShRqO7t7
	 4xZpSF/NTPPmvN8TlMva9qxO05rCcIoXCyqpyti3qM7bVOnfjnuVHoKjEL8GK+sR7+Zye
	 PhBy53f2rk/frIMb9Nk9aayhTwnynjwQsIp3PdyAnfpTZJVL1K7eb3p3yx30VZfzsYyqv
	 Xv27L8vj9NjoUM90wo4tyINM1jWo0ugkCciBnuI5cTMHZHNZset+aUMFqLP68ISI+No29
	 GcoqT05scsS/d8t4IszgSU9purX59ktDIx4TtS3TYo8+h5RNW/EewTL2Lt7NOqaRLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=bxn2RtVVe2nQrHElaV7ACqhuqEgN7euqYoBfJk8naLI=;
	b=zy1XW5opxdWq8/LEm4A8qxL2Qkn9CX8fqjFpLei0TiVwwYrZqZL7J0HTCFu0m4yQWGGt
	 aOJco6YicpfmJ8DCKETgxpwkxHo3Vq+/m/IZ1xH2rkisba2bts4hNAldNrL08k4DRkJ6d
	 8Av/MrtFn6tdFjQk4H3x1ggz5eA0SY6HrzXNw8+w1xuoVZNHwSpcZzLNLypVwi28OmH/B
	 eIEgkE1XMAXviss16f/KqqqZRc4mUgvZ4xweiJZwfLYVS8iS+sWWxCsFRrfDpOqBFjMTS
	 HEL0or7jnnXApid4CqwI3VMPmi16edrns1Kh4ol9AoiQ+YBvfEwTyuA51GeD7MZlpfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b="DxJ2eoc/";
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AADB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AADB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=DxJ2eoc/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524702; x=1829060702;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bxn2RtVVe2nQrHElaV7ACqhuqEgN7euqYoBfJk8naLI=;
  b=DxJ2eoc/el2Xv5YBL9NJJBt4MYLvoqviW+SV7hpECO+ISP9ViNnCiJaC
   mvWBE7NHMqk812tHyuMXMVPipCGmytgFlM61gCbDWBx/L32N030/RQxhJ
   5OfG/oCIv28GYqabZAycbbCMF9zGxMCws4Pgiex+uFlK+MUosEEn7wuVk
   kdCoVa61x/5Iyo6hY1xxRtdtom8mXFFDDdU4CSjzj+ds/3S2jRGziu/rd
   53RLASiwmpOAuqVgWRrICfUL6SkKev0jbuBCV2LaekpFBUlCpTH13ClZ9
   hqHEeGnvwker3Dym1IVMayJ4VWKxptxsbifRMwh0N+axESEYNHyXVP8LT
   w==;
X-CSE-ConnectionGUID: GRJdMPF5QL+b+bVhfTff0w==
X-CSE-MsgGUID: 97YQvObDRzakucmMq+/yYQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37123763"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:25:02 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:9331]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 50ec46b7-6cc4-4a53-83d1-3ced28f9350b; Thu, 17 Dec 2026 16:25:01 +0000 (UTC)
X-Farcaster-Flow-ID: 50ec46b7-6cc4-4a53-83d1-3ced28f9350b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:25:01 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:24:59 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH v3 08/14] virtio_pci: create virtqueues with the device's mapping token
Date: Thu, 17 Dec 2026 16:19:18 +0000
Message-ID: <20261217161924.1174113-9-jaspwise@amazon.co.uk>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Alexander Graf <graf@amazon.com>

In preparation to support VIRTIO_F_DMB, create the modern PCI
transport's virtqueues with the mapping token held on the
virtio_device. Every mapping call for a virtqueue is handed a union
virtio_map token, and vring_create_virtqueue() derives that token as
{.dma_dev = vdev->dev.parent} without letting its callers choose.

Set vdev->vmap.dma_dev in virtio_pci_modern_probe() and create the
virtqueues through vring_create_virtqueue_map() instead. That covers
both the virtqueues from vp_modern_find_vqs() and the admin virtqueue,
which go through the same setup_vq(). virtio_pci_probe() assigns
vdev->dev.parent first, so the token holds the pointer
vring_create_virtqueue() would have derived.

The legacy transport keeps its own vring_create_virtqueue() call:
vp_legacy_get_features() reads 32 feature bits, so VIRTIO_F_DMB cannot
reach it.

Assisted-by: Kiro:claude-opus-5 checkpatch sparse
Signed-off-by: Alexander Graf <graf@amazon.com>
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/virtio/virtio_pci_modern.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 28ccb2130e27..b9a19f504feb 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -716,10 +716,11 @@ static struct virtqueue *setup_vq(struct virtio_pci_device *vp_dev,
 	info->msix_vector = msix_vec;
 
 	/* create the vring */
-	vq = vring_create_virtqueue(index, num,
-				    SMP_CACHE_BYTES, &vp_dev->vdev,
-				    true, true, ctx,
-				    notify, callback, name);
+	vq = vring_create_virtqueue_map(index, num,
+					SMP_CACHE_BYTES, &vp_dev->vdev,
+					true, true, ctx,
+					notify, callback, name,
+					vp_dev->vdev.vmap);
 	if (IS_ERR(vq))
 		return vq;
 
@@ -1290,6 +1291,14 @@ int virtio_pci_modern_probe(struct virtio_pci_device *vp_dev)
 	vp_dev->isr = mdev->isr;
 	vp_dev->vdev.id = mdev->id;
 
+	/*
+	 * The mapping token every virtqueue of this device is created with.
+	 * This is the same value vring_create_virtqueue() would derive from
+	 * vdev->dev.parent, kept here so that a transport feature can replace
+	 * it in one place.
+	 */
+	vp_dev->vdev.vmap.dma_dev = &pci_dev->dev;
+
 	spin_lock_init(&vp_dev->admin_vq.lock);
 	return 0;
 }
-- 
2.50.1

