Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613103;
	b=b562Miwg/cmH1UCz4Oh+waDOiwMLSPOacBjNQ5RANeXX6kMQDMhohYggKpBKcrL7UTlA
	 l3JoAEATtwS4qD38PjBFNjRjoFYMZSUJf2mwL3uE5P1VFvj1UpfzOb8qeCxc5yK5Zq1pn
	 sTib8Om08nGtkS7D2TFrd0isFpl88UcPEvL09fq2hsbBDK130hkQqHJS+SWGzZBPJiwsT
	 YAT966d/MVUNc01MDMidxfWWCXMN/wiVUbqz/cZOPEauk79axZeWkQdJzVOMwgVEDBrLp
	 3eLSZoPuV90LVdSrUSVvF4UEZrU7nbXy+uGKd12jc9zvI0LswL7hklVRXdNztZXY3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
	b=tRcK4vRuKrsNmWy2OnRozmEbXxKpcNASDyVOYR56SxtO7/LWa+TbA0g3xZEwVwx2LUDx
	 3cwVyxkpRIABNDue/blBQFrOlBJ0jN6cCD9JogwwGvvxx2dTktgIqxCcuzwLeZlYSGCAW
	 qd0FOQ6FBhEvXqoJ3GiPE75A3K050Wi58+0TvBfP5+p4D+9/InrTMwgnlOcX1urUDz5QW
	 0RIsLwkKgbOKL6gnROEdPl89rCnY6TkTr6d4HCDXNOpgf+cx7aE2J1oLu1nWUFohuvmB0
	 05W2FvCsZ1X0oiLta/oxyc9k7x/s87s6Bko4Y7GGjtRNjeuRlTdtLFsrs0q6QAm0L8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zljPjXhk;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8B2606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8B2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zljPjXhk
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f79ad9e321so43278525ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613102; x=1799217902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=zljPjXhkaCLu4xaDJQ3ZXZoLCg1GH84IKWRSOowunz0rRlH7AzsjZ3jEkgGljQJIQr
         llf9MaHHKowVIUxHKW42ChELXyTZI+kKaHFEnZLyq/qN727hOxMjpwlVrLMKi0AYhcMW
         zoQuWRJOGqqxzhp21JHVxDYmMHBWL3QNzF4Xu8RsylC6R+1N52pI5trkCoMQTepszG7V
         DKwLJ3G7jY0HAqwe33Y6WklFWHdALnq44m1weIZpTXoIyBg1QW7IUnse3pkL60QI/PP9
         9axdoUH8g3mdzMFRvGa4IHtmKD9m/lk/7d1A8A4whGU4UWivFLJ6YCTB/vU/tmG3jotO
         jetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613102; x=1799217902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=PX4okR5em9It1qN6Ll4LjmHr5QPfjMkwyZR0UiFrTo1zcGEMJS3W4+gZIC8W8wf96W
         PdZvTibHjFDzJc/W9q5bP4mXG4Fya/g6ACgMlO7KpR5ikFPlJ+0USK7cTC534yS0Raty
         rkEwnLxZeosAgPR/xEOJ4js+FJUELe9Ae+HxEvGT1RaxbvsT87N6USXLSgGnuLKmiZq4
         0tvtKFzoUYXpy7JQuyBmLlnn6HmptjTPJ/P8NOnQerHOhz5YQzjh/oldQTpTA5PcP3re
         VDgi/U0ppDjEFaZyXrAW/yYW8mym0GUTcpN6rgXsEfaTlMidR+hcO9zMbvWR9nGtGDzm
         GReg==
X-Forwarded-Encrypted: i=1; AL+hErG2e4v75bvhBZOUe3Blg3Z1klPAzfjdYVn5mxlUuOaU9mtbmcLpmqROhUziOzzPIsQKrChozl/o8PLH2n4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxFxtfNjavfR6M/5+q35ls5ojO2iUP3J4kE+k6jqpQ41pOzJjG
	N4pYFtlFZhP2HmNk35cDlnMqkadzsz+VsnbegKmxy3XxQFytH5rJXlV3
X-Gm-Gg: AZFdTZehMq2aarS8hIV0a9plVS5wn4Oovh6nKawsEPsSxNUFOL/0tP9IuM/gqckt/Nv
	emLPhYOrMqEQUnvtncia3+AXaoVE1Jxz7Ql11kcOF9oEl2azaJkJJZ1+2RZ8F+iV3C6zJlExdSu
	jmMh4edO5/R1rrGIVitjmJ43LQGl5mv+JReKH8+PgldpbyzwQ9PU7QTk3B65MtOQSO9hXY70QR4
	Xa9kDOH3N05P1aeBWbR+xjd7Bzm1C73Xu2MHYVa5NO4LRqQKw7X5qi+BHDFKhiuyiCWXJqJbZzS
	7T0hWtt8X3ZoOiapBHdutoHUzF8Ob0CgfmD1IxJiBG11gvs5oUopvlXbtHFLnKN7b9onyyFYcNg
	2tINDerqYL9PPXWLScSKkFoXe+JBLt6A41aPPc44HCB0pl/qfKlPCLd7zNNpcnorVhBE5+cCh2P
	oKCZtNZFjUdHg1+nXZL1gYCsySDaj9YiwnyY89WOMDqjYHpfanlZW2EtQE+rZVbuFwt/+/UugPz
	VQKCzhgC0iKP3b6WP3wPQamchMMEDwFclVZrMnz3pKiQIj2NSX0iDlx06pdIJOEYPkwYUs6Ka0l
	OVV2ybVuYBacsjOL4K3zeflg+UT2ceMaYrI=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id 98e67ed59e1d1-3bbbb44e530mr23271553a91.11.1798613101686;
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm53088514a91.13.2026.12.29.22.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Wed, 30 Dec 2026 14:44:55 +0800
Message-ID: <20261230064455.1396130-1-0xbeac@gmail.com>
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

atmel_isi_remove() frees isi->p_fb_descriptors via dma_free_coherent()
before unregistering the V4L2 async notifier and while the devm-managed
IRQ handler is still active. Moreover, isi_graph_notify_unbind() calls
video_unregister_device(), which does not stop active VB2 streaming, so
hardware capture and callbacks can continue accessing the freed
descriptors:

  BUG: KASAN: use-after-free in buffer_prepare
  __buf_prepare
  vb2_core_qbuf
  vb2_qbuf
  vb2_ioctl_qbuf

Use vb2_video_unregister_device() in isi_graph_notify_unbind() so active
streaming is stopped via vb2_queue_release() before the device is torn
down. Switch the IRQ from devm_request_irq() to request_irq() and
explicitly free_irq() before dma_free_coherent() in both
atmel_isi_remove() (after unregistering V4L2 devices and disabling
runtime PM) and the isi_graph_init() error path in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Use request_irq() and free_irq() instead of devm_request_irq() and
  devm_free_irq(), since every exit path now frees the IRQ explicitly
  before dma_free_coherent().
- v1: https://lore.kernel.org/r/20261229044947.2618850-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f6..47cae6c 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
@@ -1284,7 +1284,7 @@ static int atmel_isi_probe(struct platform_device *pdev)
 		goto err_req_irq;
 	}
 
-	ret = devm_request_irq(&pdev->dev, irq, isi_interrupt, 0, "isi", isi);
+	ret = request_irq(irq, isi_interrupt, 0, "isi", isi);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request irq %d\n", irq);
 		goto err_req_irq;
@@ -1293,13 +1293,15 @@ static int atmel_isi_probe(struct platform_device *pdev)
 
 	ret = isi_graph_init(isi);
 	if (ret < 0)
-		goto err_req_irq;
+		goto err_graph_init;
 
 	pm_suspend_ignore_children(&pdev->dev, true);
 	pm_runtime_enable(&pdev->dev);
 	platform_set_drvdata(pdev, isi);
 	return 0;
 
+err_graph_init:
+	free_irq(isi->irq, isi);
 err_req_irq:
 err_ioremap:
 	dma_free_coherent(&pdev->dev,
@@ -1319,16 +1321,17 @@ static void atmel_isi_remove(struct platform_device *pdev)
 {
 	struct atmel_isi *isi = platform_get_drvdata(pdev);
 
-	dma_free_coherent(&pdev->dev,
-			sizeof(struct fbd) * VIDEO_MAX_FRAME,
-			isi->p_fb_descriptors,
-			isi->fb_descriptors_phys);
-	pm_runtime_disable(&pdev->dev);
 	v4l2_async_nf_unregister(&isi->notifier);
 	v4l2_async_nf_cleanup(&isi->notifier);
 	if (isi->vdev)
 		video_device_release(isi->vdev);
 	v4l2_device_unregister(&isi->v4l2_dev);
+	pm_runtime_disable(&pdev->dev);
+	free_irq(isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

