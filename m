Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622997;
	b=thLvbVwVgklNKPXUu57BqYcFNASTkW8mXiSbiI/Yo50Tmx+R2rRALAUX+0PAWSQaEwi8
	 bxfrgUdUm4E+jwoggFBlAc8l+IGFlFV9ezsdBLMTEVugwvBShcJgJOZZiWvHMCyfYHEBm
	 rM1/hjc7DtkztmHPd0HI2c1dyo+ilRiqPokDbO5G9bIFW8sh013LLUy3JasmrCgxoWiXN
	 QQ6Fvh5q8BICaqgFLyB9sMP3wy6IX30vKy5wkd3+jDwWwjnafCiQE+GqnOaikm3HTdqKq
	 RV8vgF6kqvS5U/BayJu3KTN20VcLHbSiC0QU0sgtO7DLtOTX9YfmjvO194JMAkcMcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=;
	b=5FT92CwO2c5Vrpq3pjbVJq6oQQvJ9TDsvQS0cnRfqriexroLwEwCi5oaoPdBqxcBDGdP
	 JhqQpYv0Yb+OuMvqfgOJPlQFzKfSfArrXtxbTHjhq31/yJr/HKyK+EBtakTdmqP6zr0FL
	 mOL2wg8gLSEQgTgJmFEj22hiNd2YvEQASoLi0RjD+FDJBoc5Pdls11PrnwtpV64C0GjN/
	 xb7MjMvG1Ewf6gxjgcM8JyCqMmX3CJ9suKunarvfuqkphWr4GiLewbu7HewP6GdHhUO1w
	 yLFmyH9gTcXU1Suok3JqMHly4/Om8AM3e+QTaPojmD83J2p5d+BSHCEZuXf66waxs4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7B3Aefc;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F1606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4F1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u7B3Aefc
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f776e574d7so68490565ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622995; x=1799227795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=;
        b=u7B3AefckGVC9j8wNwszRwmpu8BS5bIvbctkzwtnG6m984eJab1Agy8KpIIjutD3fO
         fgvxe2cKHYR6rKIhAcs96McBtKFtecoLAgVnpN5CU9P99o98JNq/kx30JyrLKbenxgCM
         OI85volQmQ8b9GatghWvZrutQZcEqXT9gZO1+p+v7AhGq64fhKtp+bANctvbNr9YVFyr
         OOqfz/8qTgPjNfUU7q26S8628x1tqrdz/nJ3BZ2rXwmIhByt1uyJvreHET+Gpd1gsxVd
         37GPbPass/E+4co9hfDCxhP6cJsojkNyjwjA9ICs+9reAnxH0ejTg1nefIEx3FblaJkR
         QzNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622995; x=1799227795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=;
        b=CKGAl/lHz33+bb4taG9KZUfZzc78W9QGcqMNPgVgHsH7yWEt6nQrZJcda3pMnWqJsD
         6OqqwCfGZ9kfRbwsiBxVROGq4hKrwqpu7WUehCfDABPRWTFqWULGPIOmpZCBDoxsneYj
         o0U6qfD+S+9uz+VVZRj0Dq6JQEDWPNLF/3uMTmdrOIL5WIB1cFu/zlL9gyRWpGTN/V/l
         uM3NR4IW6+3PygAg7Tx4FamG7QprmrXdyBo5lJpEbMefjuK3KdORmffNxIiniXfL428o
         yUMcGYw/FC5NeFdQSW+9y2W+NCfBylGybLsuzmvsGBiUriJfYGyg7pdqkqwIk0KV1hap
         vpEQ==
X-Forwarded-Encrypted: i=1; AL+hErFWq8R5uu/20P26RfflijuPk4PVCF+aryESGzGfNPih7GEx1pahtR5WegUuvFJS3GbCwG3rzNSjZqGg+no=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUYJp+oD8vmlQmYQ58DLBHh1ypZ4pxcQLXtv36mTA65+dqO/CQ
	u08IHQX/ydJj8qre0uMJuFa4Nk/8RjypSo+VjB4DgTH/DjKkm1FFTVOn
X-Gm-Gg: AZFdTZcYHAfoaLkZidOTCuu3rgZJQzOSHiLf+JMiW8cKy2WarJjSWZx7GcSIwhBWgQQ
	WlY6e1golD2MStQVuKcXcYIhEyy18fZWyTZZfu2tAOdYoXCDzMxQ9lrwfBbxbK9pLI2faC0W+hA
	Ywxw6B3NUx3HlRS/fh/aQh032eTaUj1lnpwQk7b5fBNV609Nx51k+TrswrWlHg3YOemCI63bPED
	KUsNKxVi84bsUq6g18jPuh1FTrcSh6KDT2EQk3epI/cznXJMwjDqn907fW0v22b2tPG1y1SipkA
	xgru7N04NtteIujpL8cXbjkjR2h+kJpkrSIqVhBVrdNFn3wDSQptymhMQTMmNNmipCWHZsdchPc
	fukLHQHIciA55f6kNjO/9uwpgMoCUddwemMp+ZNs0qpvdjDs2sPKWKRy5/0cabjPKopRN7IaYgz
	GD3xt3lAbgfxoKujH5cbIlQkvCBZX4itN3laQhF/MUqRm2oXY0Vvbn20vz6HYbsesj0idsxQO4A
	+MVeKFIQ1r+FK8arRETx/lmj5kr7/DJ2wGqo4RpUovCAwaYt3MGtBDaq684UWllS4hZbNekCTLF
	qYg9F3UJUcwn60m7wgNXsmIvZzUgiPJhBHA=
X-Received: by 2002:a17:903:191:b0:2f7:58be:d905 with SMTP id d9443c01a7336-2f7721483bamr236028375ad.39.1798622995365;
        Wed, 30 Dec 2026 01:29:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm210469695ad.50.2026.12.30.01.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:55 -0800 (PST)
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
Subject: [PATCH v3] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Wed, 30 Dec 2026 17:29:48 +0800
Message-ID: <20261230092948.1506875-1-0xbeac@gmail.com>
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

stop_streaming(), the start_streaming() error path, and
isi_camera_set_bus_param() drop the runtime PM reference with
pm_runtime_put(), which only schedules an asynchronous idle transition.
When stop_streaming() is invoked from vb2_video_unregister_device()
during unbind (or if a prior put is still pending when remove runs),
pm_runtime_disable() in atmel_isi_remove() cancels that pending
transition through __pm_runtime_barrier(), so
atmel_isi_runtime_suspend() never runs and isi->pclk is left enabled.
Use pm_runtime_put_sync() in those paths so the suspend callback
completes synchronously before returning. When CONFIG_PM is unset,
pm_runtime_put_sync() is a no-op like pm_runtime_put() and the runtime
PM callbacks are not compiled in, preserving existing behavior.

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. vb2_video_unregister_device() also wakes
threads blocked in a blocking VIDIOC_DQBUF, and such a thread
reacquires isi->lock (q->lock) after waking up, which is a
use-after-free if it runs after remove returns. Both are pre-existing
devm lifetime issues that require a reference-counted V4L2 device
lifetime, and are left for a separate patch.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Use pm_runtime_put_sync() instead of pm_runtime_put() in
  stop_streaming(), start_streaming()'s error path, and
  isi_camera_set_bus_param(), so the runtime suspend callback disabling
  isi->pclk runs synchronously before pm_runtime_disable() in
  atmel_isi_remove() can cancel a pending asynchronous suspend.
  Reported by Sashiko.
- Document in the commit message that threads woken from a blocking
  VIDIOC_DQBUF by vb2_video_unregister_device(), as well as
  isi_release() on a file descriptor closed after remove returns, can
  still access the devm-allocated isi (pre-existing devm lifetime
  issue left for a separate patch).
- v2: https://lore.kernel.org/r/20261230064455.1396130-1-0xbeac@gmail.com

Changes in v2:
- Use request_irq() and free_irq() instead of devm_request_irq() and
  devm_free_irq(), since every exit path now frees the IRQ explicitly
  before dma_free_coherent().
- v1: https://lore.kernel.org/r/20261229044947.2618850-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST under both
  CONFIG_PM=y and CONFIG_PM=n (0 warnings), and re-verified under KASAN
  in QEMU with a DT overlay and mock sensor (10/10 iterations, 0 KASAN
  errors). Not tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 25 +++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f6..c111522 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -458,7 +458,7 @@ err_reset:
 	v4l2_subdev_call(isi->entity.subdev, video, s_stream, 0);
 
 err_start_stream:
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 
 	spin_lock_irq(&isi->irqlock);
 	isi->active = NULL;
@@ -515,7 +515,7 @@ static void stop_streaming(struct vb2_queue *vq)
 	if (ret < 0)
 		dev_err(isi->dev, "Disable ISI timed out\n");
 
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 }
 
 static const struct vb2_ops isi_video_qops = {
@@ -815,7 +815,7 @@ static int isi_camera_set_bus_param(struct atmel_isi *isi)
 	isi_writel(isi, ISI_CTRL, ISI_CTRL_DIS);
 	isi_writel(isi, ISI_CFG1, cfg1);
 
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 
 	return 0;
 }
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

