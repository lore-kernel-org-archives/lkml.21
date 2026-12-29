Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519755;
	b=jOqBrKIGIPYVrZmIRrjPYJ4oOLBgAn/1gKt2qgVeHfxvROE+Fm7Yspbczvs7KeE/nudX
	 NK8Ad1TOwRTxqNSoyKrK0gTxlwNFF8uxYL9O0GQFKubjGlsGBj9zpw+AJGcF3MXAzpmNg
	 zejxq0i+nXO4sEvhnbbsp2nXPMGHLS2VSYsHjFUL70VqZvABhuWPGaFr6kLDCncav/xqI
	 QDrgv26v/7lxC39cpn9oKpMTfhj/aCflMXMHfPfpgajR+OqpXXR0ppUDgBxlNXdSGsIAB
	 qTHWFMNSqltWJbgMfFgCOay2fMh+XZ0y28NxfOdPaIVERM4POx/9r+ViCOGB1JoL/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
	b=ZcwGiwecRR74oVeVLsCPwsqk9pNb83g+1Wjj4EIF/9y5LTHP9UMZNpFNapkx9OTVHrGT
	 rfMNGhvGxFOkjhKqoHfewnGUwyc5UkSA13Z7sM68ebx/jeuffYt6E0u8R4o2G4cc0/ulx
	 sgesyVRgz6KD6X+0ihaUlau86n1IruUNUXv9G5I5nHXUB8kWQEJU9D86Qq9lvN9caytxB
	 4GDCGb61zONRrfjSdVeWHAKz2nZ5SpphsyOFPirguWR2Z9G+64VT6bvwFoY5SEXSm+74W
	 C7zy9QuV+6ik5pB4KpVUH5pMTj3jd+LGjIIfYFuu2jf5xFj4qNwwW0OlT1uFkv/HP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gepr8PPM;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE476606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE476606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gepr8PPM
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso3762741b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519754; x=1799124554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
        b=gepr8PPMnRbtnirFslU2kTi/iL5uWPf7vvqkZnGIICh3+NCBwFGG5TSkKZRaO0G1wm
         vnLJl5Bks9Ixe0CJ8ZLg/mR3sB8OdPMk2VUMtpMk0b+ajHBDgZyr7H9E8PqLBWYKW7bx
         ylx7C0VcMci7385RTQuLJMGwHWdoCdbQagUIbEP0T7srF8ZswFui0OB9TFXYzgr17XaE
         JXZPfxK2tqk45m1kMMXaN8UKgzxV8+hTS2XDwtGYbFsiZMr4FdRSCZKbOjkJaIQKvGzP
         F5vbhhxNa0jW5joOVXP4nFCrE3FINekQ3m9JBoRAMjjN951bRiEIREd2GR9WLF3MtPMT
         Wvaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519754; x=1799124554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SipRjhwWX1m53KA8CaARFedbCFXbBe3jOUs7x8YsnE=;
        b=c6aLdBsoB4JnfFayOGL3ZmTB2LT11BI3emlAymQxBHiXT5MhKlAVLvAvfImAnAU/kx
         jnYnC0GcL1q28JsNrRi7cbGYIBCF6s821cU/ihqd1zny2WlHjEfECKlXWi3EytHAn0Qu
         D18jxsIm2wdgvX1Wlfsyf4FqUUQSYtZMVQVIrnZfUZbqd/lHz26KHx/vgPxY0CtS8tBm
         OFoe/9fr4dpmL4PC/O6rBJqXaqN0RH+OfQFDqcLOs6tEOAp5yaqrSUtP1+18kMO8vIk5
         NICGiWX6Z2UuFympvinmoTJdFbhj6bRvQUFZAMCWu672soG0MMcEeqxwTrNwkl4zLsX0
         vK5A==
X-Forwarded-Encrypted: i=1; AL+hErGZFbCqtjzfJTLs1Px+mvhUAY0q2y1tZ9D6RymmZrKTeYly29/730H/5zLLkMei1rCDNsHoAgg+3u8R9iM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMLHxbmWlKFsfTfRd7t6A/BUPZAZqfa2IgPrmkW5SR69WJcSTC
	rsSROgTE6ArHwNpKRGpnrZpWiBBYkbn/TgowFczZbiC4tERJnoryOagz
X-Gm-Gg: AZFdTZdE9eGxFKCxWbVzbA9R2ei1WHFcy2KEc2xcwuoAotsUKrE/Jux/ZkAswxQo+Fp
	o3Slv74atrNrSQc9f6g7kl8KQVg1TrC+0m8Mwu+Cxm7VNUBvbx2RFAXm+dw33ZMB8oOdksvLIiV
	c3LRfTHe5fbNtJT9aB9kIVwvmE4ZlbbzCmR9srs9aLcNO/iWzLCfnRX65uXAFdKjRfTGpDOrOh4
	bIJ4g4zNHz9Rs+Rahm0jMmvH2C8RKCHv6M3CCC2AIXDz5iyJbODQvArncIlKZtnH0l34uzXY+eL
	MveyzsikKyf7sdKgqo9KqkRPDkv/iwq2uDUL1PWV5CzBWiz6Bv8nB3OJsudrtu/NbjPRbsFMYj9
	iLkH3rwm/esadorPLQTf1ElavMtHIjBvOrKQoPGXkfnWjfnzB+hKFtCCbO3R5TAgvOhEoDGkkAY
	/datbizOffiifx8oGqzCEJB6KkRyPxsZxEi+vigZWvwIsYvDIJWvTzjp6siYuvyj4JR63GGbov+
	GmQGSb8Xn+qpA5K5j6odyDdppF3E0iRt+wgbo39vc2D0V/4QeK1gHMuiG5t5c5BeKBnlJZuo14A
	aykQ7Z7Eka4BipnHLQpkh2lquUBpFpSrmaPXhsJT7wLNyzGLFl+jCLzXpUU6zzxq8JiCUsG+mQ=
	=
X-Received: by 2002:a05:6a00:2e15:b0:8c8:f3d0:f85e with SMTP id d2e1a72fcca58-8f274c04facmr12921485b3a.4.1798519754042;
        Mon, 28 Dec 2026 20:49:14 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm21726600b3a.25.2026.12.28.20.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:13 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/etnaviv: disable IRQ before destroying workqueue in etnaviv_gpu_unbind()
Date: Tue, 29 Dec 2026 12:49:06 +0800
Message-ID: <20261229044906.2618216-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

etnaviv_gpu_platform_probe() registers irq_handler() via
devm_request_irq(), and irq_handler() queues gpu->sync_point_work on
gpu->wq. Because gpu->wq is only allocated in etnaviv_gpu_bind() and
destroyed in etnaviv_gpu_unbind() while the devm IRQ stays active until
platform remove returns, an interrupt arriving before bind or during
unbind can queue work on a NULL or already-destroyed workqueue.

In addition, etnaviv_gpu_unbind() destroys gpu->wq as its very first
step, before stopping the DRM scheduler (etnaviv_sched_fini()) and
disabling the IRQ:

  BUG: KASAN: slab-use-after-free in __queue_work
  queue_work_on
  irq_handler
  handle_irq_event

Request the IRQ with IRQF_NO_AUTOEN in etnaviv_gpu_platform_probe(),
enable it in etnaviv_gpu_bind() once gpu->wq is ready, and in
etnaviv_gpu_unbind() stop the scheduler, disable the IRQ, and destroy
gpu->wq before suspending the GPU hardware so any pending
sync_point_worker() finishes before unbind suspends the hardware and
cannot touch GPU registers or restart the FE afterwards.

Fixes: a7790d78092e ("drm/etnaviv: move workqueue to be per GPU")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
This conflicts textually with patch 4/9 of Christian Gmeiner's
"Report GPU clock changes to userspace" v3 series. I can rebase on top
of it if preferred.

Notes:
  Compile-tested with `make W=1 drivers/gpu/drm/etnaviv/etnaviv_gpu.o`
  (0 warnings). Reproduced the slab-use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree test module with mocked GPU registers, and
  verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Vivante GPU hardware.

 drivers/gpu/drm/etnaviv/etnaviv_gpu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
index 9faf52889..9182ffc89 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_gpu.c
@@ -1834,6 +1834,7 @@ static int etnaviv_gpu_bind(struct device *dev, struct device *master,
 	init_waitqueue_head(&gpu->fence_event);
 
 	priv->gpu[priv->num_gpus++] = gpu;
+	enable_irq(gpu->irq);
 
 	return 0;
 
@@ -1857,10 +1858,11 @@ static void etnaviv_gpu_unbind(struct device *dev, struct device *master,
 
 	DBG("%s", dev_name(gpu->dev));
 
-	destroy_workqueue(gpu->wq);
-
 	etnaviv_sched_fini(gpu);
 
+	disable_irq(gpu->irq);
+	destroy_workqueue(gpu->wq);
+
 	if (IS_ENABLED(CONFIG_PM)) {
 		pm_runtime_get_sync(gpu->dev);
 		pm_runtime_put_sync_suspend(gpu->dev);
@@ -1931,7 +1933,7 @@ static int etnaviv_gpu_platform_probe(struct platform_device *pdev)
 	if (gpu->irq < 0)
 		return gpu->irq;
 
-	err = devm_request_irq(dev, gpu->irq, irq_handler, 0,
+	err = devm_request_irq(dev, gpu->irq, irq_handler, IRQF_NO_AUTOEN,
 			       dev_name(dev), gpu);
 	if (err) {
 		dev_err(dev, "failed to request IRQ%u: %d\n", gpu->irq, err);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

