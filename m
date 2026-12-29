Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519798;
	b=xzLolG9hDeMCuSnCDbj/ZQ0Fr93oinluOBvIw8FbMY58OV7oKAPvXBaa7lFT7nLnOpBL
	 pmp4dQvqiErjviI11lBntVxwwnqQkjzf5On+C7y1J9eqUoaijs2xS5QEO5PQ8YfBOwh4A
	 GJTVi15DJn3rHsgxUSIuY8/aAmpiwVqkx8cd8HOWdovMom+dC432WhpvD2v0P4mZR9W8z
	 j0uh97y+JrveJcZfTxwvlHfRJmEJA8TdnZp5qZAz31f8D9HgTdsWIsYZI03945OlZLi9w
	 qAUnWpl+NwYN+8L44FoL6MTGCHJ/3t3xJKyQVLpbX6UfuOWWz5VoRpfyewbgpoV4gwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
	b=qgFfa355WR/e/9DOIUMUWj7cEHWrsl2uj8qVHgsy6n6Jh7Q8niG/l11qvugLzaSuCqGA
	 EPAyMNxPw3IPb00QcRTLgyRjB13wQpMVUgKWQ/ZQBGknQNLcy3GVMLGueZSEi1aD59qGL
	 XXhJ53laKGJK9xWzemN+K0WMtHXVlXpYdPJmZRMBZGMQtcTduZwZuck4wxr5m5CpAVUdB
	 8Ft0oHf+0RnhOhQosf3m69mdgCQsRXghFyZB2QY8CKghfZriCzlp/B6VdaUK/lxr90uZ4
	 L9Nu0U3jo00cGfzoS7t99UdcBVfndiQf6v9mSHYlQQRhivo1nA+CXwxv939YSh8MaPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACriKvKd;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE668606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE668606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACriKvKd
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce46f965939so883778a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519797; x=1799124597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=ACriKvKd35eyOsrK9aDfIExMAlrMtmkUKuh4VSWshAJ9Q8J6AoxumWyrf3yMb2Of6Y
         FX9HnPP0zokGzjErOC8Ab5V9haqNSYeoBQdZea5thoIHVfYrLWNQw9wH44Ej0Qp5w3yK
         FFWbfQeV5yJqo1pxzEtQ9vvmWWJ9gF7Hnxmu1l3p2/mo1dU3Ek+0BlOAoK9bATjf/+q2
         1vm9G5eirtoYZfXHfanrK7s4/c5yiXbiCFIGfJxEsqLySYvcFaBclrlTWc8nrCalVqSp
         UzyRPw1aMTDSog700Rv3xIvoWjNuFGDGS3D5j6y1Nfs9l1F4jtk79OY4rVepEQGGOAAY
         xq/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519797; x=1799124597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=oSwJWbhaYEzuguKdK65KtBwvwq/woYCWFDV0hoq+ThKtQrq81h+uOj4/auXCTc/B2t
         /NDuFKfLNMx2HLjkRku5ZMJVdnjbYWUcH2oQeeHe85vLwplHLubfpgrZXnRcHhFgZ8Ge
         YSSnHfb5y/zSIBSlczead34vTGKhBF5prH249cs0Agu0EqU6cPTVO53+TL7ZlUDK0p6d
         UIYgqQdlcIFoeemqioYAlwH90AqUCEdQBWs0AoidbSHE96yDXITefiWpEcclPtZGBvva
         XnmDts6XodUoRvTNSkQdwZuGkHyQAsUSvI43R34ZTTWuyhnFsCuv+9uvmGAVNKq4HAax
         sEEw==
X-Forwarded-Encrypted: i=1; AL+hErFp6zwpaVqINhsk8OUxVGN6ItaBSyg/k8Un+9huFrDFaaPh50LKCuKORUqGu/HGplBH6VDvPWRtv275pgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpF3L+8ZK82TKq1+dUBq81lWCLqh3NE0j5ZcmRS/So5w/jTHy6
	atnS7goyiAG0TdTxfhCktdhAK8cJDp5tfDIHaZkONao5HJkgbZBG20bU
X-Gm-Gg: AZFdTZfy+Tm1ZN0Odi2FL8Xn6zb8MNfmMcsgNSyp5UnG1aXXx6Ceo71ZRmIPMcKtkBr
	J+AcX24lD9HqB6ZJOtWx+U2nIkNQoivJeL0/Nb92dg2HcOkic0WyIr9GqrlvFlhU8GEa2njwZ8K
	JXjWpDKO42vToQu32BNMJubexwKmdv2RjPRqtM8tZ1RmQORncfELqrRj8cHBCafo3O6e0QrGDJ1
	brt8L1nQCg4Vd46vJixgtz+87UFO7HyeFjJadcTQBfB2pivVB/czW9H9ZrnvAWBA0Z/tF8vIbrR
	VXj76YqCuehkJKXe7RRbKVECRe0LdLqIjfaYgBM9W8nOVF38WdVRKUReyqvcM26j/k3kvy7s6ss
	FtAuzZbRqL/ER5F483MkBWE5RV3Vb5GG1B0vpCeaEeFZe7pkTunRhLtoeVKmYKxR2cz4kc84mpB
	bt/mYr2D1PjI2QlQG5T0LrBgkFjO0da2C0x+AYsKEIIQK7onlyVLopdvPGw3p/tf56ZmmV/VuiS
	uSV3iz5a3FUYwBZENAhNnlJ4j1o7xhZczzBADSOaagAoQDOVndqRxjDu+PrQ91yua2NrSOngAXq
	/EsSXyJrrHyw4a6xl42MVRqx5/CgicUMZ/W5QX6M311ZbphUF+vdxEyEDCAtT+srLlObhs4mtg=
	=
X-Received: by 2002:a05:6a21:e082:b0:424:5f63:c634 with SMTP id adf61e73a8af0-430dce39937mr19981654637.34.1798519797081;
        Mon, 28 Dec 2026 20:49:57 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm1033250a12.16.2026.12.28.20.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:56 -0800 (PST)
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
Subject: [PATCH] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Tue, 29 Dec 2026 12:49:47 +0800
Message-ID: <20261229044947.2618850-1-0xbeac@gmail.com>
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
down. In atmel_isi_remove(), unregister the V4L2 async notifier and
video/v4l2 devices, disable runtime PM, and free the IRQ before calling
dma_free_coherent(). Also free the requested IRQ before
dma_free_coherent() if isi_graph_init() fails in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f68c..1be0139b4 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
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
+	devm_free_irq(&pdev->dev, isi->irq, isi);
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
+	devm_free_irq(&pdev->dev, isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

