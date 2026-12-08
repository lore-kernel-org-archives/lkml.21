Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748921;
	b=0s970/wll+zKKjbPORVEoPIaPi2pBQKP4TEBHtMfPqfrq9kQV4miGXw6b2J0aFHZJC1l
	 sMJw/WtPX2+ljJHwCRcXARfy5una93USZOP/XGtZpb8xacGPvIE28mAorZuyWh1tD1O4v
	 f4k0lkM3QLxXEpu3NkRjntmkw1zJhbpX4uQZFS1DdvIanLkXMueaj038gbzUYkuoEZpj0
	 W8PcSX/+kcipmhq6EoXyPE6jXHSyiHPccrVbMiMq/LPmLxcGHARL+uXvLGzJSEbKEr5OK
	 ErhNM4mCQ7lDCAp53Z+8705Y4EENkpXDiaLJAdqUg7DSH9b/gx7CGRs+NPJI3zdkXvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
	b=4HvNjWCw+t8P59PKyrXHa6TR4tg701YtYnNKHAo1rCe9AfpuT8SLqk6ezM10cSmCbIZ9
	 G19TUuB6FU4sN5AEHRRsjOF16wY2ODym+bVR6sTiF1Zju4bmUBexwdneBQdzSmyLGfR05
	 1CwByI1ZEzaT9z7fcKO7Y/ACpYH9sLSLMZsPJtV4aoWHegYXiOKWVFb7zqDjd/n5Vfuhu
	 aUI4D7sghPj0vTz1VTU3NfXGxkZpvtb0GL4uoFYgAdEimefHqiEUS3tJ+WVII1SnRC03c
	 0yXHLXsllakATlhv3M9kUoHXSn8YkqK5XMNndPU7wHZqNbPir0h1boWoxeHzltihSiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeIY6x1P;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB8F606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeIY6x1P
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb684859cbso2790536a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796748921; x=1797353721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
        b=GeIY6x1P0otUmMxO6ciwjdVVWmj4ecfzwlbFYsB31P76Y8Wd2N7RBYh7PXT0lVapeZ
         pqBgIte/5kXbEz6LXB5d4G4rOp7t8Nijp/cqplUrRiP06r+HPkXoRub8KSAQLarubLP7
         ytzUqQlEEg4z5Up4XR5MfgCNvdCoWE/vm68cMAfyv/MHEZZu7SZwMbV3uJjVBG1PO5qm
         9rcKeTDg1Mv37ugXiBOXT1qAyF6Vk02S2Jg9ttIXEHoe0uDoUEoyHmTLmb6OsqZG8Ww5
         0AdEqVFTZdtavqT55Xy2rsTz4HK95sPtlNEDHvRd1VE46SJ18iAV4O+h7VdYbkWpP5z6
         rSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748921; x=1797353721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hZ35KP3VAk4RDEEAZgecF6d3k1EsPU57Shd8LX2Ulo=;
        b=u51KhkiBeREdjBpQKo1CzPaIDxpZPuqPKu6HAuO36IT7t/WoN8+MW7iAiLw9ZzDoC/
         tierQugJCef8ZbxXPtLYtD9XrAWHksmoLDGucVZzTyv5n9d55mrhQ1BJsMXzUmVXEGuL
         UeG+zax1gCbRHL923aK4TZeo5mSdbvHpnU8tA0c5QDwfumtdWpP6RkZP41Q7MKHffHR3
         R+0yorhbKIfCRadslVRvUlc+C58OE6+ZhpQD/5umRl1OFCjmJJxipoQ+my1doSiIYYeY
         pp6TxqTMp0Xj9uJ39jnv94qrAbDSIPFYqtNqzwlUcc6f9SE2+5gQ5onf4FVYu9Flwidf
         mbtw==
X-Forwarded-Encrypted: i=1; AL+hErFK0AuAsgf8Ki9RHDw1r3YiMYo1xdtZ1898Hr0L3iIGpB+7w5iMA4SVAjkLxu4LttiCnueEGwqGKIrIXh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhNkL7HhSGg/90gWntyWWsXsOYHoWaxpycl+rRhuaDCwuZl532
	W2RRwIINC8OyBelX0WQdRAtR4VnwfVHBH1ru3CUhqLs22G0tUtYSakwl
X-Gm-Gg: AZFdTZeDRmCt2YbQ+cCSTjCMuWjLXq+0t0rVJt110vgRNyrNh2reaohzD+Wvjs38XJe
	43JcuE+qfko17FANefrMgJNGrHb/VwPz/71kySaelA9DcB4pzWJi1uUvk82K36wGJPF4UWQadoB
	UI3GFJlhdGuRm1+BdsXpMz5J8mzJsiKFIPirsi/pQArnvIaJDS0oRf904zKENnWNdtg7xhwKNeu
	MNKKoq4xCMj6fjUS+msroiKi5+AvT2x8T7d9NpO/cxpHGTwDWY0rRESWcK25zQJT07QdUyl2MhX
	K8vEtPr573wRxO0P/R4WroaiE0Q1VCVtqkUDTdzni/wvaIbKxEFn4bSb+Qk91E5hY82DnRSoMNT
	mswaawCRrCxKahLzaJTdROFpxm42/8eVxgFFcaDiNJuYMal1y8Sc0++1I9d4HciFgbVAMHyExqs
	KWtTGPKuWxAW35jmVAsfCOBEfkWOMOunVRCnv+S1YoB7qCGPzDdktR3nMh7W2jrnJHlYvRT45mo
	kvvPliPs6EaSVnby0pmSRCOSVNPbsPuE/NY21JMqF4JEngKWsjdHdTz/RE07MCEMp3ek2HEcZth
	FjKWMN+/20gg8JqZREPJXvuRdg+KLZ6gIm7SPL+QMHhPpC6MlkiKrp8=
X-Received: by 2002:a17:90b:3a05:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b86f35a6f1mr162732a91.12.1796748920594;
        Tue, 08 Dec 2026 08:55:20 -0800 (PST)
Received: from localhost.localdomain ([58.230.132.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm7373712a12.26.2026.12.08.08.55.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:55:19 -0800 (PST)
From: annie <pulpannie@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Jiri Pirko <jiri@resnulli.us>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hyokyung Kim <pulpannie@gmail.com>
Subject: [PATCH] virtio-pci: validate admin virtqueue range
Date: Wed,  9 Dec 2026 01:55:11 +0900
Message-ID: <20261208165511.16525-1-pulpannie@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: Hyokyung Kim <pulpannie@gmail.com>

When VIRTIO_F_ADMIN_VQ is negotiated, admin_queue_index and
admin_queue_num come from device config. The virtio specification
requires the admin queue range to start at or beyond num_queues and to
fit in the 16-bit virtqueue index space.

Without validation, a malicious device can alias the admin virtqueue
onto a regular virtqueue. vp_is_avq() then misidentifies both queue
nodes during teardown and vp_del_vqs() can free admin_vq.info twice.

Validate the device-provided range in vp_avq_index() before any
virtqueues are created. Also reject an admin queue that aliases a
regular queue after the regular queue setup loop, so a changing
device-provided num_queues value cannot reintroduce the overlap.

Fixes: af22bbe1f4a5 ("virtio: create admin queues alongside other virtqueues")
Signed-off-by: Hyokyung Kim <pulpannie@gmail.com>
---
 drivers/virtio/virtio_pci_common.c | 14 ++++++++++++++
 drivers/virtio/virtio_pci_modern.c |  9 +++++++++
 2 files changed, 23 insertions(+)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3..11f4f9ee9 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -444,6 +444,13 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 
 	if (!avq_num)
 		return 0;
+	if (avq->vq_index < queue_idx) {
+		dev_err(&vdev->dev,
+			"admin virtqueue %u aliases regular virtqueue\n",
+			avq->vq_index);
+		err = -EINVAL;
+		goto error_find;
+	}
 	sprintf(avq->name, "avq.%u", avq->vq_index);
 	vq = vp_find_one_vq_msix(vdev, avq->vq_index, vp_modern_avq_done,
 				 avq->name, false, true, &allocated_vectors,
@@ -506,6 +513,13 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 
 	if (!avq_num)
 		return 0;
+	if (avq->vq_index < queue_idx) {
+		dev_err(&vdev->dev,
+			"admin virtqueue %u aliases regular virtqueue\n",
+			avq->vq_index);
+		err = -EINVAL;
+		goto out_del_vqs;
+	}
 	sprintf(avq->name, "avq.%u", avq->vq_index);
 	vq = vp_setup_vq(vdev, avq->vq_index, vp_modern_avq_done, avq->name,
 			 false, VIRTIO_MSI_NO_VECTOR,
diff --git a/drivers/virtio/virtio_pci_modern.c b/drivers/virtio/virtio_pci_modern.c
index 922e2df02..0cfe8c281 100644
--- a/drivers/virtio/virtio_pci_modern.c
+++ b/drivers/virtio/virtio_pci_modern.c
@@ -32,6 +32,7 @@ static void vp_get_features(struct virtio_device *vdev, u64 *features)
 static int vp_avq_index(struct virtio_device *vdev, u16 *index, u16 *num)
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
+	u16 num_queues;
 
 	*num = 0;
 	if (!virtio_has_feature(vdev, VIRTIO_F_ADMIN_VQ))
@@ -41,6 +42,14 @@ static int vp_avq_index(struct virtio_device *vdev, u16 *index, u16 *num)
 	if (!(*num))
 		return -EINVAL;
 	*index = vp_modern_avq_index(&vp_dev->mdev);
+	num_queues = vp_modern_get_num_queues(&vp_dev->mdev);
+	if (*index < num_queues || (u32)*index + *num > 0x10000) {
+		dev_err(&vdev->dev,
+			"invalid admin virtqueue range [%u, %u)\n",
+			*index, (u32)*index + *num);
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

