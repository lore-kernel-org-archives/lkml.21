Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868316;
	b=zdyY+X6lW8SohzqhVvRNtDhuo0na5CJDlmrrf84n7gs88Jk99fCgqBG75R7zHiD/mB6J
	 e0SrrD+pWWw2KUWZyIvNEPl/bm8vIjNSJ40hO6pgg9Y+L0guzt7EQT02gJiyFt41XXjSy
	 1vcfhA5bGXm05t7nbAODWoxgkCMwceVXgpcrVrunRw93raZ1SijqowBHOE4aKuvIm1ZL1
	 IUdEtzcSEqbj5HBTgsbb/iZI5N5qOzX5DgtfGPD2OVgAq2M0ik3dOk+jY99qPGPtCUoEo
	 +U/ypWYEHawY6eQAq8rdrOcwitDfQsH374g7bZ7nMbFSr+TE1q6fhHWomy+KAMB289g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
	b=B/tpDxmg146sT+3g98RKNeMT7nq5lXaWr+QWGTjJgb7e1fmthLg2w33PWxFQQcBmZ7tC
	 kRbg+1/T4+j++QapeLxbGlSp5tGTqD0nQjbPRANYETk80FIgNJASvh+Lw7igESx+vAqOa
	 B/2Q2XDBZV9ui/CpidNbiW6q8elwRolJI+eMF8IkmN/1olnGV9AjTpIhOY4Id0X8gUbiu
	 gdhKyVxOzd2DyV8H1YuNXYY6LWd504bYIYS0n0d9RFS/a4+De7318A5HIQEHKy5UvLDGz
	 5k+Vp09lFV53EcwAdBtLIzMMbbWPqEc+3G+omAi7im/TAYiVPqXWG2imTW2QiuCiYTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDjLPmxa;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ABA606A685
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18ABA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDjLPmxa
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-732d3364b75so724179eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868315; x=1798473115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=pDjLPmxaXxGj60vQ+1VY3fiaLYg/RNKJRarsVTfvGrfAL7bukM1boQRFdnl9qmwNK4
         L1sq41Pl9B5dX2hMkxhZ0iUrzQFKHpKmRIdNs7T0nnObJl9WMZol34rgGM3mmeOmGzPC
         fUeI5/5otmV6hSXevAJ97DJsIKqI7TDjErxgkb2juI1ePle71fXtLWuJuBCKX1Hauk4j
         3PoMFYcUUlS2dn6iX+O+V21XNHXE/EARL2N/skMjN1fqb5w+NmXYtyasv5MlIU42rE28
         4rtGIF1B24XlZ+N1gescVUKHyvnyQXmycSIJ7fxmFMEQa22ncQ1uISOYDHdFxdW8pGQT
         urAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868315; x=1798473115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=nnQ3TUXhgO44iyjUBOhPAsNy7NSSmEiEPeYvSS36BXzGSAFLrUaFNdf9GiYGynToRZ
         AAaJZwudx+suQKx84cWwecx93FRE/UgjfasmpaCOV2pt0D0QcBHdW4UCj+K54ib4NOYQ
         ++Tw8LlLu/xDk4lXmETt4SUZ3l600OsacwSSiqVPEJwBjsUBudhD2oUeAWdmtKeiopua
         Gmxur+7nAKiWSSo7yGK3NddN0+H9cWRlYgV63zFJNdeC4r68zFIHyWcgLeYC+2kK0Ku3
         iW5gMYGqmrj+7FvrubRS6XSH7lQkEhr/hoKDK3vOFa6kA5rw/IY5hnzwXtlueBl+uUcV
         dIPA==
X-Forwarded-Encrypted: i=1; AL+hErHMZmxPrbVY+x+spVFrAHmne0deCL1HhpZcqUEFeM7FnxBsLY5EVhzYvZdMV1YC20hoWYQer4uIIJAT7vA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCeWSXb+ijmxGwjb3kWcuQpl/feMS8tUEcqnUmXvBx23mZiglC
	Q4dtV+hO79drwiJPDzl9CtvLG/FYnCQ1sicljwn+iAR3QEcUMh3lmJnM
X-Gm-Gg: AZFdTZfIGT0qYTa494zXKLHqvkCEkL/d8BlXVmjKcVMHqKxqvWKsbQ6Frgj+mTM2y6g
	rxJOjA0gR85Ldxfzr+S2HIk5bnkQh/0sYQyWvWH1UPL6ZJvDfORzco+RuWEVz++zgnMily8rfBk
	nGfuPa0HR9q4bCecKAmcpyG7DGhRiqxL7+lpnI0Xf+d5hzPXNv4wu4TD6YSbjDKeZC7fV1mkEbr
	PFDZlMboCkWoU/Uqp3EmK9lu41SXCgEvGBoGX7tzSkXn+kb66uvtQ4EI4pLO2J+Zf7bvWMg8jZo
	OcYumiLdOanPMQPHt/BiMEKKWG7ID1SLvUmlkbPhZDU5pC2T7uRwoQxyCHa+BEO4FxNx+azSrh4
	tqPg7OcdePg47ePkln3pX2pd9ZdbgZTrgplaglPeYXIFggHUxiOd124GZxUU+eD9xYQGkJJT+QB
	r4bIhFIgpiH29bUEgc9nysHn6HYy733VrMDu0nqhFQ1KrvA1bpJETuPGVr+hG0i1gkHDxuBLufS
	8MUc+qB9R8EsSnD0TeHUz7Z1UtCGy6BLx0GXYh0rZpSKEjCCAzMbEa845gtWJ+hS2MbmbRTxEV4
	ZE7OJxF7G3/eX11Vd+XIXAf00v+lHbBS4osSUlmpOtiFdHYPMRyuRusa/LIA8oLVkzUG0qTSF5v
	7ZEbu3AmV8k74zbiijCjzk2Jle0PkjRtyN7g288lieEBXKhxyxLEEEejVj6RBIEQ1IaRRV7AehU
	Z1zy0FKHm0bGRV
X-Received: by 2002:a05:6820:209:b0:72f:5928:e2f5 with SMTP id 006d021491bc7-72f59291bffmr5168410eaf.11.1797868315019;
        Mon, 21 Dec 2026 07:51:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:54 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] crypto: virtio - Disable the data queue done work on remove
Date: Mon, 21 Dec 2026 15:48:42 +0000
Message-ID: <20261221155142.705582-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155142.705582-4-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_remove() cancels each data queue's done_work before it resets
the device. A data queue interrupt that comes in between queues the work
again, and the work then runs on the queues that virtcrypto_del_vqs() has
freed.

Use disable_work_sync() so that the callback cannot queue it again.

Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, unbinding
the driver gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff888004b44000 by task swapper/1/0
  Freed by task 168:
   kfree+0x129/0x3c0
   virtcrypto_remove+0x2e2/0x470
   virtio_dev_remove+0xb1/0x1e0
   device_release_driver_internal+0x32d/0x520
   unbind_store+0xdb/0xf0

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and binding the device again works.

 drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index ee83bf6568f0..65a941eef956 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
 	if (virtcrypto_dev_started(vcrypto))
 		virtcrypto_dev_stop(vcrypto);
 	for (i = 0; i < vcrypto->max_data_queues; i++)
-		cancel_work_sync(&vcrypto->data_vq[i].done_work);
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	virtcrypto_clear_crypto_engines(vcrypto);
-- 
2.56.1

