Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143908;
	b=z6tEaidMka+lCNFp+L5hmxHnVrCNSf6l05NvQuIpo8HujUiQWF75tNZJsUuCRwhpgNB4
	 HQ5qvMNx9l+Vivnd+rTxBR5XgQSt/fizOsRD41esPOVh7dC0tlzPBnn7zjtI++j+1EWK6
	 SOAswKu6nfg9UuDW8Esh90C/s1QFVe2XerEFost5LHFXkk2M2TsMUomfkv//xr6QlqZzc
	 VzV+3yxpp2pagd72y+isTXWotjnWiQ+7ygoPOOCwX7dEkEICmhry1L5jkTnNddvoBsoYQ
	 BkNKWDSn7Lxed0nUXztTor3yxdj1Mf4fA2c0r2nCL3d/onxW+MPVOXgMmPtiKclL/tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
	b=UVt34De9GcXIi72nNOiaR4zSJLnV5O9hw+gx3kP5/a21kXW9YkH4OM+xOFVwFAvXdDPL
	 ladF0SVWfCKQbN1WC857ZvDPoBhQD8WSjonRBU7CijNE4kgWVruOG/1b3BN06XX/6gAi6
	 UkG+BYh2A7zTy/8P3SnAxWoF16Da0D+TZ96E3N5LXihXfZ7MWpK3OMFnZiP3wlFJ4loIH
	 Pwi4+YJz2h3rMaebxz2xiwlZy401z8bAUK71ukT6f5hIMtcbofvwMrolv/kfsjV4XMZl1
	 TK3RAoDD8ds6iMAE/as6ly8G4DpVVPF3FNb7Oxl2sJ5n+j4ug5E91rkE0GffAwu+EVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGb+UG9p;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDC4606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGb+UG9p
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71bb0f27587so1552401eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143907; x=1797748707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=GGb+UG9p3WKBAAtOBC92K2EExW8YkauieWVfIcVhmBt7eOPH2x2j55cRzjRD1V31A2
         647caWS1O8bT5z/CG2o6buCOZXfdkKw5CvLGVqYlFojdR0ENvEgtNJlWVl0S5n+45NT2
         sN/zhAmn4p8IGPFiYgeXK3bYZn8J7jfWggzE70Y8xmbz4mmmLEXgjpRzrxnW7hRyskRm
         L2p/ilBBjuMJCYc7O2qf4A1C90wa1C/CWwmZNiQO07IzBoI0Dppd/ZWbcM1L5utmD9Xx
         CmDs5K237cWdydy527yiCOKCV0e1js4LB/Rdps8LCod73bcU4iGnkBgs9ekzAhwdjT9p
         kf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143907; x=1797748707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMJdhkon3cVSCXLxwQztfFzJosVFrzRf12RJCchMWQg=;
        b=F93wm3iqTQKoPTTbBlTG+N3az/9Mi18NRQzVDO1KIDf+Qnjw0vxrjHXLETQSg/F1di
         /5VyLkU58bmYhPQFg6zOu8ay0d9Vw9zxfypkjBSZ+aXosx/U0Azaxhr5HbFxREBBXeQQ
         AFiAVaFDEMOofpfM1Pcma79ZI54gTptnwNq88/cFAfbMod9FpM4Tuv2wyQ6DO3xscutc
         /CE5NWQ+V5MYw69holEQpb1JQoYfXByqJmoS94jKOnCH33bX+2ji8wQDNqlncv4jsyu+
         VJfuUMqdVJrLvqxVd+iy1Y+32PtPyMm/Cpwzr/EFvZTjL5bRrzgfmB5/38n0p7+y1gfu
         gwfA==
X-Forwarded-Encrypted: i=1; AL+hErGoBVOC43iILFoq3b5aeusCzVVLqFwkFXVNiQxm2WVnnou0WjGeAHIt05tGIm0avfFlTHGXc+T2eUE4e8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Cjkar9ZSxoQYI0+bAP8QhbIqCeR3Ashbnfzr1Jo+nIDMOpDw3
	wbmp28adYh9i5tA4AtOyQYyIhGrZvFIrtsiIM6JhBUXOW+436kSGKudC
X-Gm-Gg: AZFdTZd+kwGuG78XssU74hO8uVE9fAm1hJwEMZbErsyOuhIIQUfSc6toykrNzIhjIMy
	+8cMT4+Fn2PcXdSu9nwH0V0XrW07GvkJfdaF2IZb2J+DLbW+REcWcoxklNr7ZPqCiygdFc6pVPa
	R3praJU15DA5qbtJwkO5x7wAUKKl7R0hClX4RWZVO2z/byjJMRMsD73jBo2fOk8E4hDN126i7D2
	8XHV+RJIhZuiCoHKJfB1WeBeBmGxn1gc5NUu5j01Ogd1U7myYZpMkZTNgtSla80LAeFoGJ5K8m8
	2OWC+3nAn3TrBrZ1wy7bee7QEHlqnE9xYnp38tGV4sZA/WgrRzl9Pw0C1BDFnRqStMj2EfkkxWH
	AlMV7OLBjquaKEAKOZY0pOQAeusPzmBHUEDfCIj1mzOlI27L2pZAx/hW6afbRXtYbfsQtnQ+Bq5
	kkFGzoUHiHRVB8XMFmeEShnghsMaB+TDQ1J9t0JIhe72yGg+xEcaGuPtzmXyPzzhgbe88mjw07O
	JMFl57tYH81GKMcNE/vhsUQQUlNjdDxX3Ghugc9r0+E7jpf6Kgzq8qoxgcLKQQZGwEwt4Ar3LSX
	8OkoX0DP7cz28dPYE+ai6SK9g31ZZVzs7b3DlHkrx80ZFU6LgBFdcR23bMSIYkaXbUHKJa83RT4
	3J4Zlq8eK4ds2LKNNplgrxhe56AUHRaODdUn9nDOCCW6o0ty9JKK5OUTQAJsL0A2f+pE=
X-Received: by 2002:a05:6820:1505:b0:71b:3f6d:6149 with SMTP id 006d021491bc7-71c623d1914mr2614435eaf.62.1797143906847;
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3963301eaf.3.2026.12.12.22.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:38:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jean-Philippe Brucker <jpb@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	virtualization@lists.linux.dev,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] iommu/virtio: Set vdev->priv before filling the event queue
Date: Sun, 13 Dec 2026 06:38:22 +0000
Message-ID: <20261213063823.1524567-2-oss.patchbox@gmail.com>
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

viommu_probe() posts the event buffers after DRIVER_OK, but sets
vdev->priv only after iommu_device_sysfs_add().  If the device reports a
fault in between, viommu_event_handler() gets a NULL viommu from
vdev->priv and dereferences it.

Set vdev->priv before the device is made ready.

Fixes: edcd69ab9a32 ("iommu: Add virtio-iommu driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM q35 guest
with virtio-iommu-pci. A test-only QEMU change reports one fault as soon
as event buffers are available, and a test-only 100 ms delay right after
viommu_fill_evtq() widens the window. Without this patch (3/3):

  KASAN: null-ptr-deref in range [0x0000000000000038-0x000000000000003f]
  RIP: 0010:viommu_event_handler+0x2bc/0x440
   vring_interrupt+0x204/0x560
   vp_vring_interrupt+0x83/0xf0

With it, the guest logs "unknown fault from EP 0" and boots (3/3).
Without the delay, the fault came after vdev->priv was set in 3 of 3
runs, so the real window is narrow.

 drivers/iommu/virtio-iommu.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iommu/virtio-iommu.c b/drivers/iommu/virtio-iommu.c
index 7fde3ddf231a..d8883316cc51 100644
--- a/drivers/iommu/virtio-iommu.c
+++ b/drivers/iommu/virtio-iommu.c
@@ -1221,6 +1221,7 @@ static int viommu_probe(struct virtio_device *vdev)
 		viommu->first_domain++;
 	}
 
+	vdev->priv = viommu;
 	virtio_device_ready(vdev);
 
 	/* Populate the event queue with buffers */
@@ -1233,8 +1234,6 @@ static int viommu_probe(struct virtio_device *vdev)
 	if (ret)
 		goto err_reset_vdev;
 
-	vdev->priv = viommu;
-
 	iommu_device_register(&viommu->iommu, &viommu_ops, parent_dev);
 
 	dev_info(dev, "input address: %u bits\n",

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
prerequisite-patch-id: 065a07a3e95732911c550f9ab6c82c5311d70c59
-- 
2.56.1

