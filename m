Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332895;
	b=jWZAwPrBLtLk23Y8XZxtyxGKaRkseItO6tV0wlrIo1VBm78mbvrPOe/Fqsj8/QwPUFvK
	 vyiKSl5rWhzHjI6QfXB9cFL1TktwCmRS3+KhFgatuZ54LeUbKjbqx6dXV2BHxl8c582x3
	 l3F2iQxfING4RTIOSLilhr+LfQ7Goy5HoEWAS0ckBul0rnlHLKe5ugorW2aZ/4C7UgyZd
	 JGaekr18e/0FI00lb7lrO+L5GuvDIzxLyQelZTnRcqAJpN50VOgAWxFHdW5NnglmYP7GF
	 sN8ZPB0jcq4EKC37DjWvkN6ZOlwpe0afo6RLk+INasMmhgOl/AltfNf1z6gSlfm87vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E7hlqVJk1RADpe4Qdsn2CxbEKlL0rKQ8KKfHU/NxgbY=;
	b=NcHbOeGm8Sq31NGwM3tKH0kJLn6Ao2CIy0WWDzGRGFod6E6SuaPF+feVbCq+2yfl6i2G
	 Ws1EONxnhmSkVPxeTZvOvgvloZLhrrbJ+A15sXAcTx6CorSGcGia+XUCQMErNRLhDd8K7
	 l6ksk1zya2yOV2GLeu1O7WPvrkoDzpw72FgEWJtTcc3tgBhJQfH5A+A2BcSFHDc0PqiK7
	 nePPFTIiaOiWHO38T3e6rqlt01ITJNHGHFSdstv277KpyCj+P43nu9sAzCDbLuSJqFQSJ
	 Y9mQtChDfVZkJUuQ94/AR+Ok8NtDyX/vtlLb8MkHd5VK5fRdUkU01CydgTiA7NAHaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvi9Zrtd;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7FA606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C7FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qvi9Zrtd
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-843cf077f10so454534a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796332893; x=1796937693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E7hlqVJk1RADpe4Qdsn2CxbEKlL0rKQ8KKfHU/NxgbY=;
        b=qvi9Zrtdb3pSiHQaseYkuLkG7ChXgE6qJG2+PvxT21rUkFzvP6BlloX+QtV339igSt
         cVDQa2kcClTH8LWZ8nB1shjXcV0Mw6DsHCRBTjYyl2sju0wR6R7R13/SkRI+lEh7gpcf
         80UuaE5yqmRNNPevQZR0wETq8HAXWA4Ysmb5c9AxXgKECWzgyRbfudShf9NhvaHMTVCO
         m+py9ABI3Bb9c5c/j1k3L4H4MZqe7iyw9EhWyTHE5qZ+8H9djQOQY7nL54kJG8mOIzZs
         H+rGzpwvNVSC8O2z1Jy0LcYW9wtAN+s2HZiUuXPTPanrG8WJ0bBSGcE/aJQF2aqiuI2e
         qBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796332893; x=1796937693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7hlqVJk1RADpe4Qdsn2CxbEKlL0rKQ8KKfHU/NxgbY=;
        b=JUS9EBFxb6cmYfXgFRfkyejKS5aKPezY10z6M6Hb6Ls4HCEP7mg9I/ptYKDQqFF0Qu
         ktkINHdgypkyT7w9D1kX/kOC1DrSZPFO9S9gUbUeVL9jK8Y0/UOQW/YkN+zFwKBvIKqu
         UH/LG3Fqc4pfNTWibDlusRG/E3j5T+r++eaDFmS2vNb0QOWev/KIeA4iUqAuCdYk1hBd
         RHLwHHHTB3Y3YVU5mLD2atKFXDbDxz37dKlFJGdrZWIyjj0o3Ayty9MuPi6gEJ0N9pJ+
         0dtqSyobSVSvqDl3XBK5UIyaUurj6zutj7BwIpSlPaWsLolb758dzerapUQg7HlhgYTb
         i5rg==
X-Forwarded-Encrypted: i=1; AL+hErE9ME2cm9iNwjcs5ZvwMp2KI+qOV36ia6m6xq7KvLLM0N35ENElD0P/IlibVXgffnayhPSzI36c47uazAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nfeQHLqrRRnjjIUKogHi6q7bFHGiOU7LNuIYnNLSw24/IFjiO
	3IPWCgcGEQycmi35xijP4DxaspuaKJpAOB5p2GZEAgBR9FTfDFDyae9g
X-Gm-Gg: AZFdTZe2cQEHMT4+p6aNF8+miYroGH3RMSccOto/1iprdtTHy8TB/M0EEd1lOQiz4p3
	tSSmsMk40GpRmXMZmDHqpnGvyY/vXCBx7oFrwwaF9pcAdxYaxMkNaDtWjDmcSH/36Si7HmuLYmf
	PJtqeWN+apUFtb2K7ApWv39BC0sQ0qqKg/wV4079jgSDhaIDc2S1GdKw2ePEaralMYrUkG8D+cv
	at/Q2yqfpAyOxLmA990yrnyFpJXZiJHygkC2u4bE/RAhVuqlgBCmgBVhmpicREfvrqeASshHJgd
	uZBQRiYUNdEu7O5CQYekO3ozsc7VHBjwfn41L4kSh+swqZhkTQfreSeRrFY07mQWke92yPkLjRf
	d/XetyHmEUR3UVcVmegrSISLcgyZH0qPeh5EY9h/7DK9lZZV1m64JkTaJ/p60uO1qMsPyyvIrbx
	uZZXOn93CnGcmUa0vl61UfdbYS7CIEdkIS9rEoMqEr+lY3JdsJaPHQbNtXUVSS5TjGWfyYzeft+
	7K5ghTtyARfJuPjsQveFYROf8XmfNXaOljaVMFlxAo/JbSxRl8hP9EzFkH2nbRshbn4y8gYo7g1
	T66NR0YIpcz49wmXFM3Q8JgamzeOTkBKOBA2yg4AoxY3OfNm571HecDcaELmWTN7g1dOiSg5ptd
	vEuqysov11JKoOBN1wuNOZ//iObIF/ZG08Rqu/vFBWyhsSCmO6w0GiMMXgEMkCtzE8HY=
X-Received: by 2002:a05:6830:4388:b0:862:a0ce:f557 with SMTP id 46e09a7af769-863f8914f29mr105169a34.4.1796332893181;
        Thu, 03 Dec 2026 13:21:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm149221a34.11.2026.12.03.13.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 13:21:32 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] drm/virtio: Reset device before deleting virtqueues on init failure
Date: Thu,  3 Dec 2026 21:21:18 +0000
Message-ID: <20261203212127.2147347-2-oss.patchbox@gmail.com>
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

When virtio_gpu_alloc_vbufs() or virtio_gpu_modeset_init() fails,
virtio_gpu_init() deletes the virtqueues without resetting the device,
and the virtio core does not reset it after a failed probe either. On
virtio-pci modern the queues then stay enabled, so the next probe of the
device fails in setup_vq() with -ENOENT. Reset the device before
deleting the virtqueues, as virtio_gpu_deinit() does.

Fixes: dc5698e80cf7 ("Add virtio gpu driver.")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on drm-misc-fixes 502ea48d0d8f in a QEMU/KVM guest with
virtio-gpu-pci. A test-only module parameter made virtio_gpu_init()
fail once, before virtio_gpu_alloc_vbufs() or before
virtio_gpu_modeset_init(), and the device was then bound again
through sysfs. Without this patch every bind failed (3 of 3 runs for
each failure point):

  [drm:virtio_gpu_init] *ERROR* failed to find virt queues
  virtio_gpu virtio0: probe with driver virtio_gpu failed with error -2

With this patch the first bind succeeded each time and card0 appeared.
A failure after virtio_device_ready(), where the device is now reset
twice, was tested the same way and the next bind succeeded.

 drivers/gpu/drm/virtio/virtgpu_kms.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a20..c729545e41f5 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -326,6 +326,7 @@ int virtio_gpu_init(struct virtio_device *vdev, struct drm_device *dev)
 err_scanouts:
 	virtio_gpu_free_vbufs(vgdev);
 err_vbufs:
+	virtio_reset_device(vgdev->vdev);
 	vgdev->vdev->config->del_vqs(vgdev->vdev);
 err_vqs:
 	dev->dev_private = NULL;

base-commit: 502ea48d0d8fa5dd0c31dc449efb3d82deef8efe
-- 
2.56.1

