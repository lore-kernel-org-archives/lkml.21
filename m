Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622982;
	b=X4T0vZWYfuMw0lVNWpHIUQ85yuh/6DqYBd4J09b5nPTFNXfIefb8GK1MhOdtOEgsW2Rb
	 VS3U25PHM+QPbEQ949I3Dc36P8f66XJt0PXDTFXJJPJVCHO3X4SZQpmZGlunrGgm0cT/D
	 kggnwctA+jVTroUcx1UX8kTVD7IaUbbmSRtca1rCPRn/SIFK1YGMxYCEQHgUJyvQ9Gch/
	 4aILbQHlXM1kKRTOkRz6p09g1DxfBcCIbLOu20Y5KZ0CDHwBJgXNvFY7CXWglNOxaKyum
	 cwqoACLYFOilYFMARZfgtdctL4tEDzmJcq8+8kNnHzHEZOEgqS9Mv6TxQGk/Q059Oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
	b=JUAqEXxqRtf35I/guPzSmcH2/6PUVUbsqlYDQtF6NmoAyiDMgSQEX/s3c6oxhvWpBfbM
	 QSJpOW6dgIj/7C1J65E9YxvuzurlWzQ0zBBwhvb9AMVgRNvT1fTiWfiMPW80iONLbNZbU
	 oI2bwaiYU9mbJpI0aC0JKCxzeFhhderby1CY3O5qkoNXf8jJtBYiyCItUproX8Nw+v6TO
	 QmRu6jO5mGMdLN5dBkC9ygr1REYLEiX8YWsd5FiWFHy4IlZVCzrwzKvwXM1zcuhf/MgYh
	 BRhzL8SpokoX8JzlbVZWG7BQo66Xsur2iAISbeGD4ZWr5dR5aRxmx/7153FdKPKrw3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wIdQa/cb";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D40606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIdQa/cb
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so3733064a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622981; x=1799227781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
        b=wIdQa/cb8fGPA2QbDUBJOlUBphiQEe8M7Yvhm8IpYIAACJMgMkYlOHTIWRwiMX5pnD
         ypWRLFlrAX1tnZaHgAmrcxXgNCf4pN5RwA7UwiNutHXuehY/qLRKw284kSngmNW1byyw
         s3njyrjCKHemYpzA9QLWvEPg+xWyvdvkCDucEkRtlC2US4Ehi7ryd59yK62KpTpIS3Az
         SQyib2VKFsDYD9rMK31bTtUJ/b1A5Mim2eTaOAHo+qKSGEiwh4tVsDe4UqAWRCF3H5ec
         8Re5tPmcspb2U6C6IWjORrykzOSkbZfttNQHI1HsyUW4v6oRIlOdEyA3+Lc0NagPV4nh
         hRug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622981; x=1799227781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+g/hNpaV14PvrqCZ8iMhfHRDSH9zuzFzRyw2p5gwSc=;
        b=Mj28H762IWKGTpmM5mZtA4/Fxl1rv0CxpXbcuxas0gWIOOGygr8Z/VA+gdbDYNeuua
         b0u7hEk3w/wzBpHCjEelftip8Z8RflkNIMOb9k5DIgr6h4fifhCowX5SwlZIvHKPNEdf
         iZd1+nZJWIg8ZlzXy73IrU8OAqo8U4Xr8L8pxRtCg+6seN0f+h4iooPPgm2OqINjmzmO
         QRRWt+YglJCJk4Ae+5v077WPqmM8Sz3Aajo8C1jkZOfFcFr5v9hCrPMUvBDjKZCdXNdI
         JZdt7zt0rL5CyPlRGovdtuMNLPhqj8tPshjz7vbQrF5v7OD6ycEJnxy1ixwbA17EMj52
         6dpA==
X-Forwarded-Encrypted: i=1; AL+hErHeeW0fqS/efOVX3mY6OeKCvn70TgnSh3HEhPExga8SmwOFUVFRjxwcOdwwM1JkE8oBXSnEHHM4ph8+DS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUJ0WQ1ZoVCNywXIoxCtMnC8fu1jmac1E8j+DpYfm0s41gBTzp
	NoYzXstoPIi8SUXbrhU9WlR+4ssmkUSmZYTTv2CMge6KVID4ypF5k9iW
X-Gm-Gg: AZFdTZd1FZsR51pKH7y9pfWK+bOkJ4tl+i6IYmRHgKWeYUdf82vrnwU/KKw7tjrY7FT
	iOqb+He+D4KFjF0EGajQiHSuXIM7RKrzAfmOlqUpgZge8PtIbuwxiv2q67bKGFloVM7aEZVWcr1
	h7lb/qFw2Lg1TpjBqWb0JOvoFAqenPBA5nC1jnVqUuJg036M8QxLC60ao2BOwhv+zZJBNeEUpXq
	rQrARFjoOE5lDTM/1sbS747eYst4C3ll02xmT1nJWKxU75HNedhiLyDl90mahelc2fbNqVEff6l
	FoYnOnKrqPn7KxvfFOPz0AigetooXlDefe7XPepAxyaW9176Pw1DyN8XlwAbNoITJERd8jUxqSq
	G5qRkcWKBrJwFia/yYi1IF+7MGyJkLGMtX31HRfzQxJ0leSfMJtXyqxpw/+W/ZCad1eWsVJkDxh
	M76Fkfatl0hwxOWPoAuMdjkLUYuhGFQ5kPE7aZnJEwWn+jMesr7f4wGGHFugevrQZW3bJx+nxCh
	B7XAmbzJv+x57cuDmY/VCPIFcwOOvwabgDNPisXYjR75iSCw1Evh3JGGFne6Y9c8Xt+2XwIew2z
	qzrKzLfxTEW3jYP6W7STZPxZtSrHwteVaCM=
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr16246552a91.20.1798622981181;
        Wed, 30 Dec 2026 01:29:41 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm34921689a91.2.2026.12.30.01.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:40 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jean-Christophe Trotin <jean-christophe.trotin@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: sti: hva: unregister video device before releasing m2m_dev
Date: Wed, 30 Dec 2026 17:29:35 +0800
Message-ID: <20261230092935.1506587-1-0xbeac@gmail.com>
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

hva_unregister_device() calls v4l2_m2m_release(hva->m2m_dev) before
video_unregister_device(hva->vdev), and hva_open() initializes its m2m
context without serializing against teardown. A concurrent open() can
enter hva_open() and pass the freed m2m_dev to v4l2_m2m_ctx_init(),
causing a use-after-free when subsequent m2m operations (such as
v4l2_m2m_ctx_release() on close) access m2m_dev:

  BUG: KASAN: slab-use-after-free in do_raw_spin_lock
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  hva_release

Unregister the video device before tearing down hva->m2m_dev, detach and
clear hva->m2m_dev under hva->lock, and hold hva->lock across
v4l2_m2m_ctx_init() in hva_open() while checking video_is_registered()
and hva->m2m_dev so in-flight open() calls past v4l2_open() cannot bind
to a released m2m_dev.

In addition, hva_remove() destroyed hva->work_queue only after
hva_unregister_device() had released hva->m2m_dev. hva_device_run()
queues ctx->run_work on hva->work_queue, and hva_run_work() finishes with
v4l2_m2m_job_finish(ctx->hva_dev->m2m_dev, ...), reading hva->m2m_dev
without hva->lock. A job that is still queued or running when the device
is removed could therefore see the NULL hva->m2m_dev or use the freed
m2m_dev. Pause m2m scheduling with v4l2_m2m_suspend() and destroy
hva->work_queue after unregistering the video device and before releasing
m2m_dev, so no new run_work can be queued and any in-flight
hva_run_work() completes while m2m_dev is still valid.

Note that file descriptors already opened before unregistration (or an
open() thread delayed until after remove frees the devm-allocated
hva_dev) still require converting driver state to a reference-counted
V4L2 release callback, which is left for a separate patch.

Fixes: 57b2c0628b60 ("[media] st-hva: multi-format video encoder V4L2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Suspend m2m scheduling via v4l2_m2m_suspend() and destroy
  hva->work_queue in hva_unregister_device() after
  video_unregister_device() and before hva->m2m_dev is cleared and
  released, instead of destroying the workqueue in hva_remove() after
  hva_unregister_device(), so no new run_work can be queued and an
  in-flight hva_run_work() cannot pass a NULL or freed m2m_dev to
  v4l2_m2m_job_finish(). Reported by Sashiko.
- v2: https://lore.kernel.org/r/20261230064437.1395899-1-0xbeac@gmail.com

Changes in v2:
- Detach and clear hva->m2m_dev under hva->lock in
  hva_unregister_device(), and check video_is_registered() and
  hva->m2m_dev under hva->lock across v4l2_m2m_ctx_init() in hva_open()
  to close the race with in-flight v4l2_open() calls.
- Clarify the remaining devm lifetime limitation in the commit message.
- v1: https://lore.kernel.org/r/20261229044919.2618443-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST (0 warnings) and
  re-verified under KASAN in QEMU with mocked registers (10/10
  iterations, 0 KASAN errors). Not tested on physical STi hardware.

 drivers/media/platform/st/sti/hva/hva-v4l2.c | 34 +++++++++++++++++---
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/st/sti/hva/hva-v4l2.c b/drivers/media/platform/st/sti/hva/hva-v4l2.c
index 47d84b0..41f2eac 100644
--- a/drivers/media/platform/st/sti/hva/hva-v4l2.c
+++ b/drivers/media/platform/st/sti/hva/hva-v4l2.c
@@ -1186,9 +1186,17 @@ static int hva_open(struct file *file)
 
 	mutex_init(&ctx->lock);
 
+	mutex_lock(&hva->lock);
+	if (!video_is_registered(video_devdata(file)) || !hva->m2m_dev) {
+		mutex_unlock(&hva->lock);
+		ret = -ENODEV;
+		goto err_ctrls;
+	}
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(hva->m2m_dev, ctx,
 					    &hva_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
+		mutex_unlock(&hva->lock);
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
 		dev_err(dev, "%s failed to initialize m2m context (%d)\n",
 			HVA_PREFIX, ret);
@@ -1197,7 +1205,6 @@ static int hva_open(struct file *file)
 	}
 
 	/* set the instance name */
-	mutex_lock(&hva->lock);
 	hva->instance_id++;
 	snprintf(ctx->name, sizeof(ctx->name), "[%3d:----]",
 		 hva->instance_id);
@@ -1333,13 +1340,32 @@ err:
 
 static void hva_unregister_device(struct hva_dev *hva)
 {
+	struct v4l2_m2m_dev *m2m_dev;
+
 	if (!hva)
 		return;
 
+	video_unregister_device(hva->vdev);
+
+	/*
+	 * Pause m2m scheduling and wait for any running job to finish before
+	 * destroying the workqueue and releasing m2m_dev, so no new run_work
+	 * can be queued and no in-flight hva_run_work() can pass a NULL or
+	 * freed m2m_dev to v4l2_m2m_job_finish().
+	 */
 	if (hva->m2m_dev)
-		v4l2_m2m_release(hva->m2m_dev);
+		v4l2_m2m_suspend(hva->m2m_dev);
 
-	video_unregister_device(hva->vdev);
+	destroy_workqueue(hva->work_queue);
+	hva->work_queue = NULL;
+
+	mutex_lock(&hva->lock);
+	m2m_dev = hva->m2m_dev;
+	hva->m2m_dev = NULL;
+	mutex_unlock(&hva->lock);
+
+	if (m2m_dev)
+		v4l2_m2m_release(m2m_dev);
 }
 
 static int hva_probe(struct platform_device *pdev)
@@ -1425,8 +1451,6 @@ static void hva_remove(struct platform_device *pdev)
 
 	hva_unregister_device(hva);
 
-	destroy_workqueue(hva->work_queue);
-
 	hva_hw_remove(hva);
 
 #ifdef CONFIG_VIDEO_STI_HVA_DEBUGFS

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

