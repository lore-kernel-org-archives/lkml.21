Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773454;
	b=UX5kV37uc4r8APqtfI7s0kxVnz9sTAkK/0nRoDg4aONvk/kaBoeA9+5tX71hOSg7FFTJ
	 kcu0CG7vYmQRwEiufaWAK3blOSILe0QDRYZQhVPOtnguJz8HdplwtIEBeG7lpZeHGdCjM
	 wnV7zd54Tv7xXqJDwO53QyGnSxa9dIohZ2/hcwgXUNUOZZ7PVgUwC1BcRW8VSsOxkw/9J
	 5cyHdrlYhaY/ByPC9rCCD3hJD8e8wJ/5dl03LGnTlfvZ7mYzh7vdiNpjoVN4tK2MuQCwV
	 /oUrf42si2ET1C8vs+nzsAoiFRQwSUjgC1MNqkWYSe5Rqy1Y7sBFq/5ETGQb48TRsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
	b=J9eJhO7GbtmD5TlLCnPheyUO7/pEnqQiwa//37hikSrKPUUr8y/sL+RfeZLp9tMLp9SU
	 DR/5hY6Qr+xxhVY7fJ5+SNQEVIZV+MoqFtNlgWn/QdwalNwIUAUSK+ydpOcKHeJ3Pyd+B
	 Dx2Sus//HvBBgW8kl80fi8cmxNaDpwlfba5BonFIhnnpHXmGSAEeef5NbCTG3/zpqpKzh
	 dO5vufOxK9cucjfadPa4eugrGgUdW6gzUmQhrBhXMc4UtBsiILpKcPe0TOYzR7k1QRSDV
	 6O37sUT5+nHrz02biM0S36Jzxj1cRJ++nmhfoDuz8PMByxzKJbrVEFDrAIQ1aYI7WgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fq+1cYKF;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DD0606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DD0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fq+1cYKF
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38751f8cc15so855802eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773452; x=1797378252; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
        b=Fq+1cYKFBDf5O24JSEewkw0JsUY15TAx+l2j67R6Z3F0Q6ztqynU3+Oa4/caHi9DPV
         WTn3h48uL3KT9pXwnSMVENZqmLwlNNaeX0slsbHTvLocLeph652DJk8t3edXODoMAOWJ
         w4/klvaVUBVGW1LZ9sB36IhDnno9UBWNHhWVv4b9cLoJjXYnJAd87RmXOwePshhgj9UQ
         XahZu1dPktfhAuqulQD1o7vl8tHdthC+00JuVypDSUqahA/liTNgOghmFDdyzmIvhTVA
         EYAdDwgSCezEm85dexnUuYnFs6owShYvq/u1oQHtd17bjiMkG8G6hLa3+z3Ob8lE1pMc
         ae6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773452; x=1797378252;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMx5CHpkJEDhGqh0XoAaP7jCT8qaNjXPWDtCOpp1XcM=;
        b=NrvDg8ZcC5/F+JQbdTI5lA7Hwl0vHt5Nqo3gKYQp99Lx7eHTMkV5QKfqqJ2cWP1cHh
         2/XGuEROfPpKyUIG7cj8Pm/S2bntoS05krrQtpnvlwDDp0Lce9i661/NuhnDW6kQ56Vf
         wPDkTUSE7ZD93TRNcZRVT/xIBQlkYfofLxuHQVocx/rtpu6RCPm46EqCM00VMCtycjp9
         TTmx7b73+sSLvPND/rdYKBxjpPjCJvv0f8yfyFnPjBHuaDv1vLrjvwtQvgwq32KDyFBK
         JT0dFMMhjBFXYiL1JWRPoJKIjg3TwQmlANs8jVzMN+cxMLENMSs9m3p2zAEc+sTxus/P
         CL0w==
X-Forwarded-Encrypted: i=1; AL+hErF2nCApjY3RAwGZQLBjgRo6mTC1xM6Z5OyrIRmRrrNSXpLFWtRUGpPJLVt8mfaOzq7ZlrsB389gguTnXXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp+7PvXqXfcSlYrUJ2ltwK0r9gLdPgppdRNYXLkK4YhQxwmTe5
	yUkKO/rgP2rPLtSZjUg6B7HDsrsro6HSOw+e0hlpMmc7seoUwM/Gt02YU8wnKsiWR+pUshNCHIH
	K8Q==
X-Received: from dybgx3.prod.google.com ([2002:a05:7301:2403:b0:386:a9a2:8073])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6191:10b0:385:774:fb23
 with SMTP id 5a478bee46e88-389bc4fc55bmr799732eec.6.1796773452089; Tue, 08
 Dec 2026 15:44:12 -0800 (PST)
Date: Tue,  8 Dec 2026 23:44:08 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234408.1910503-1-elkin@google.com>
Subject: [PATCH] virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()
From: Elkin Cruz <elkin@google.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?q?Eugenio=20P=C3=A9rez?=" <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
	llvm@lists.linux.dev, irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vp_find_vqs_msix() and vp_find_vqs_intx() write the return value of
vp_find_one_vq_msix() and vp_setup_vq() directly into caller-supplied
vqs[i], and on failure call vp_del_vqs(vdev) without clearing either the
ERR_PTR() stored in vqs[i] or the freed struct virtqueue pointers in
vqs[0..i-1].

Virtio drivers that tear down virtqueues across freeze/restore (such as
virtio_can in drivers/net/can/virtio_can.c, or virtio_transport prior
to commit 2a24ba1694f1 ("vsock/virtio: clear vqs[] to avoid a UAF on a
failed PM restore")) clear their vqs[] array on freeze and re-populate
it via virtio_find_vqs() on restore. If vp_find_vqs() fails during
virtio_can_restore() while the device remains bound, a subsequent
virtio_can_remove() or freeze calls virtio_can_del_vq(), which bypasses
if (!vq) return and passes the ERR_PTR() or dangling virtqueue pointers
into virtqueue_detach_unused_buf().

Stage each virtqueue pointer in a local variable before storing it into
vqs[i], and clear all populated vqs[0..i-1] slots to NULL after
vp_del_vqs() on the error unwind paths.

Fixes: d2a7ddda9ffb ("virtio: find_vqs/del_vqs virtio operations")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/virtio/virtio_pci_common.c | 33 ++++++++++++++++++------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_pci_common.c
index 79d3395f3705..fb68c7cb7477 100644
--- a/drivers/virtio/virtio_pci_common.c
+++ b/drivers/virtio/virtio_pci_common.c
@@ -387,7 +387,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
 	struct virtqueue_info *vqi;
-	int i, err, nvectors, allocated_vectors, queue_idx = 0;
+	int i = 0, err, nvectors, allocated_vectors, queue_idx = 0;
 	struct virtqueue *vq;
 	bool per_vq_vectors;
 	u16 avq_num = 0;
@@ -419,6 +419,7 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 		nvectors = 2;
 	}
 
+	i = 0;
 	err = vp_request_msix_vectors(vdev, nvectors, per_vq_vectors, desc);
 	if (err)
 		goto error_find;
@@ -431,15 +432,16 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 			vqs[i] = NULL;
 			continue;
 		}
-		vqs[i] = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
-					     vqi->name, vqi->ctx, false,
-					     &allocated_vectors, vector_policy,
-					     &vp_dev->vqs[queue_idx]);
+		vq = vp_find_one_vq_msix(vdev, queue_idx, vqi->callback,
+					 vqi->name, vqi->ctx, false,
+					 &allocated_vectors, vector_policy,
+					 &vp_dev->vqs[queue_idx]);
 		queue_idx++;
-		if (IS_ERR(vqs[i])) {
-			err = PTR_ERR(vqs[i]);
+		if (IS_ERR(vq)) {
+			err = PTR_ERR(vq);
 			goto error_find;
 		}
+		vqs[i] = vq;
 	}
 
 	if (!avq_num)
@@ -457,6 +459,8 @@ static int vp_find_vqs_msix(struct virtio_device *vdev, unsigned int nvqs,
 
 error_find:
 	vp_del_vqs(vdev);
+	while (--i >= 0)
+		vqs[i] = NULL;
 	return err;
 }
 
@@ -466,7 +470,7 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 {
 	struct virtio_pci_device *vp_dev = to_vp_device(vdev);
 	struct virtio_pci_admin_vq *avq = &vp_dev->admin_vq;
-	int i, err, queue_idx = 0;
+	int i = 0, err, queue_idx = 0;
 	struct virtqueue *vq;
 	u16 avq_num = 0;
 
@@ -494,14 +498,15 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 			vqs[i] = NULL;
 			continue;
 		}
-		vqs[i] = vp_setup_vq(vdev, queue_idx, vqi->callback,
-				     vqi->name, vqi->ctx,
-				     VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
+		vq = vp_setup_vq(vdev, queue_idx, vqi->callback,
+				 vqi->name, vqi->ctx,
+				 VIRTIO_MSI_NO_VECTOR, &vp_dev->vqs[queue_idx]);
 		queue_idx++;
-		if (IS_ERR(vqs[i])) {
-			err = PTR_ERR(vqs[i]);
+		if (IS_ERR(vq)) {
+			err = PTR_ERR(vq);
 			goto out_del_vqs;
 		}
+		vqs[i] = vq;
 	}
 
 	if (!avq_num)
@@ -518,6 +523,8 @@ static int vp_find_vqs_intx(struct virtio_device *vdev, unsigned int nvqs,
 	return 0;
 out_del_vqs:
 	vp_del_vqs(vdev);
+	while (--i >= 0)
+		vqs[i] = NULL;
 	return err;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

