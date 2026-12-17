Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524442;
	b=xY3d31bBuj6MnQFV89hROrteCwLTnKysjkKy8F6mBxxI59N8XzKzDaf3sgStjPtYO3VV
	 5t2Xj+43yiZFGVf9KfHyhqGpLBn3334n745TTJSg7P1NuHTkLfeehU/g1vCh5Q8p9SDhA
	 NIQEkaBrW9C9u8Lhc4kxSSW6ZUmvj3birZFKwrqpCor81G49WwjXwmVVHPlChm4Cp0fHq
	 4/3Z3XCxMaNyH+r6jQSnICILPNOkAcvliXou4WMNURhMs/AcXovoLRio0aReIsdZNOS14
	 N73XN8ez3apF2vvu31CNgkc91Db7GJnSrMPyNyUjFYmHcbG8a9wavp/SUn2jeSRotBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524442;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=BrXTK9KibRLPZ89JkF7kRiEGvvMlUtXBbn+g773WpOY=;
	b=aPcFtY4HbIrbv3d7Kl6MI+19u4IzDEV5UmR0XHMu3CiebPYgNJTBTuPB14DpszVjvMOg
	 sW2VcCGpRfQwKFvxZe7MpAoIOQnfg1TFU8xLf5wLuTZWdUSWMJqx0Krvlm4FB8MayyJSa
	 zXp9/QK5O6Ih7dkMJQZ6wEGk10QfVJ/g8of7qO5490iu313QuPEis8QB7vSsREfIM2xEl
	 lcVXHNsaEFWJ3M9VsYB/paxTxXseSaXAQo8PjQD/oBZuUXnb3JjIyA1PVLP8vz0JnRcBb
	 5GYlvAjW2Ho7Bzy5ety95wwJkEZ3Pniq+W/I3sYHuOmR/k298E7EX6vA2idnV1kF4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.co.uk;
	spf=pass smtp.mailfrom=amazon.co.uk;
	dkim=pass header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=FsKyh68k;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBF606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DBF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.co.uk header.i=@amazon.co.uk header.a=rsa-sha256 header.s=amazoncorp2 header.b=FsKyh68k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.co.uk; i=@amazon.co.uk; q=dns/txt;
  s=amazoncorp2; t=1797524441; x=1829060441;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BrXTK9KibRLPZ89JkF7kRiEGvvMlUtXBbn+g773WpOY=;
  b=FsKyh68kRWXO0qaRjX3aUWRSs23MUg4VnVnIuaMlVswvqNufEq673zBd
   YtfwRMi2DU3/cQf39wrLYslA41UvmK0egKV7S7JY0yWrL/jQdE3mwTqE2
   7LzsQ698/qyvrNOZsxvLUQhoNvJMHbMyXsOGwMgNIai/HJliADyrebN+o
   Wl2D/lkrPJur5qi6B3gXVzM39hQBQMJhkFDg+d1PdhHJE03bl5TmkH/PT
   SOcpvLdw1UP2mqtBZjZ4flnLg/U58SRMrLKIDseNewbq5GtuW4X0GrUg/
   V6/MoPuQvOgT9l7/j0L8t5YS9gPf/3zv7MBttVO+6ZcBk0U5x5GUGIXJT
   w==;
X-CSE-ConnectionGUID: JoDCCXirS1O+A6LHOZpxbw==
X-CSE-MsgGUID: qZ/oTyNtR9OgTwRwMmi4Ow==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36804620"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:20:39 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:30246]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 26202a19-9e6a-45c1-801e-0a0a1aba410b; Thu, 17 Dec 2026 16:20:38 +0000 (UTC)
X-Farcaster-Flow-ID: 26202a19-9e6a-45c1-801e-0a0a1aba410b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:38 +0000
Received: from ip-10-13-227-24.amazon.com (10.13.227.24) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:36 +0000
From: Jasper Wise <jaspwise@amazon.co.uk>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>
CC: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>, "Alexander
 Graf" <graf@amazon.com>, <nh-open-source@amazon.com>, Stefan Hajnoczi
	<stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
	<linux-kernel@vger.kernel.org>, Rusty Russell <rusty@rustcorp.com.au>
Subject: [PATCH v3 01/14] virtio_pci: report the length actually mapped for a capability
Date: Thu, 17 Dec 2026 16:19:11 +0000
Message-ID: <20261217161924.1174113-2-jaspwise@amazon.co.uk>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

vp_modern_map_capability() stores the capability length in *len before
it checks the capability against the BAR, and that check covers only the
minimum length the caller asks for. pci_iomap_range() then maps no
further than the end of the BAR. A device that declares a capability
reaching past the end of its BAR therefore gets a mapping shorter than
the length recorded for it.

mdev->common_len, mdev->device_len and mdev->notify_len come from that
store, so a caller that checks one of them before it reads a field can
read outside the mapping.

Clamp the length to what remains of the BAR and store it after the range
check, so the length reported is the length mapped.

Fixes: 1fcf0512c9c8 ("virtio_pci: modern driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20260818214057.6E2801F000E9@smtp.kernel.org/
Assisted-by: ClaudeCode:claude-opus-5 checkpatch sparse
Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>
---
 drivers/virtio/virtio_pci_modern_dev.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/virtio/virtio_pci_modern_dev.c b/drivers/virtio/virtio_pci_modern_dev.c
index 413a8c353463..062053f516bd 100644
--- a/drivers/virtio/virtio_pci_modern_dev.c
+++ b/drivers/virtio/virtio_pci_modern_dev.c
@@ -24,6 +24,7 @@ vp_modern_map_capability(struct virtio_pci_modern_device *mdev, int off,
 			 size_t *len, resource_size_t *pa)
 {
 	struct pci_dev *dev = mdev->pci_dev;
+	resource_size_t remaining;
 	u8 bar;
 	u32 offset, length;
 	void __iomem *p;
@@ -78,9 +79,6 @@ vp_modern_map_capability(struct virtio_pci_modern_device *mdev, int off,
 	if (length > size)
 		length = size;
 
-	if (len)
-		*len = length;
-
 	if (minlen + offset < minlen ||
 	    minlen + offset > pci_resource_len(dev, bar)) {
 		dev_err(&dev->dev,
@@ -91,6 +89,14 @@ vp_modern_map_capability(struct virtio_pci_modern_device *mdev, int off,
 		return NULL;
 	}
 
+	/* pci_iomap_range() maps no further than the end of the BAR. */
+	remaining = pci_resource_len(dev, bar) - offset;
+	if (length > remaining)
+		length = remaining;
+
+	if (len)
+		*len = length;
+
 	p = pci_iomap_range(dev, bar, offset, length);
 	if (!p)
 		dev_err(&dev->dev,
-- 
2.50.1

