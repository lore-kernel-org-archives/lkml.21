Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723637;
	b=j22Nmt7XkmrmoB9vth8C6w0BLya3wqUWI9Z9nS+35+GzD3ge4IlS18rgWJic/IOvWyC9
	 bliUeFMgkhu7GoHJ856kN+XA1590oVFP253D5E3y6eYc6VljThIWZLtklGWpXSXu7zh+T
	 n67VbwWNu0wnuDeQcPPv9vhutbuJWirmuzwFJefZA1XiDz+I9Ad3UzrMysZlYSVfwzGeY
	 H4FFQTeM22Tdh/umf0e5zTc1iQEiokQDjL9XPDQ2+rFGgJqevN6FXS+xm89w7M74ef9Ei
	 Bvh/pukggpLPkSpH4Se14K/IWfkEVwzwuADSQ2G5fWid1IpX5ocCnKue/XyTuWYjOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
	b=5QIn91PCV9ROL4d4qWBAQBxvi+LTGlI4Rdj4zcpcYxbdcNxFSfVTSIU4G7C89eyKF4xS
	 2nD2RrAil/85cjmVj+oVqyXmggSfGHEqVT5kpqGDSQceg+/zINWZxM6lZnEvoL1ozTO8u
	 5C/fbeWtk1Xa/lfGxc6lhCFnTR3c6pobpdu0WLdFD8IGL5xSBBEaHnDs79Z2/T2m73zgn
	 wd4Fxt/1HH39P9LNqtvlI+IKwR/aJ1oytc341p/q34svxukdrbXMg7QhdaJ2k4jfHUkcx
	 ayNpVFFZVLd4aoYQfNK+vZKWYomYVicchPqi5xqs3DFaHtQF1iV0Zb0Swnk7NtanUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVYyv3Xx;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF43606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF43606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVYyv3Xx
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-49412eb1474so2404561f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 01:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723635; x=1797328435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=ZVYyv3Xxd+CEIw23isyR/iTY+v/VJiAosN24yNjqCZaey1yfpSgcRPCiRfnAVo+cqp
         GOkrLAsZhy/gC3FTohyVeE1flckU5gtCcnaY4WPq64QU3AccndNBLrwTjMq9TSn8j36G
         0wF2qbplnPd+TyLzbQZ+YqJr7WG5+C9v6CqYG/T2g8SN+M/7WmHdpO9uMsDa9sQ3+sZu
         5Q2VpX7MjP0QB8TzfOgQWnRRQqjHLaxm+lRIL4sg3+rvfZz1YmKmNH0t9GQqK+xlepkj
         oiZwtTzGsP53XGhEzR+xiE0fX3o+3DBwzanX5oLHphPWD/1U+93Ql/LxDQYdHvwkoGPU
         Hl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723635; x=1797328435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=m8o8Z4YPbaAMYgnPr6IYqJlTVIhaFmUpOFhH9UOD+SFqAs1tiBKiICIPqp8zcR9uH2
         cok2Xi04qJZg/bMTLB25+GtXZYW/KQcQ4M7SlMQsl8uTVdm+ZTSnlv+8tfrJsQnCWFOO
         zFgy0DuPsvEMLVYaLli22MYxZg1Qx9zpreTZjEZuKOOMK2znUiHKT1cn4xWDsaRY/FQL
         jHVl6HfHK+LuLpCLSXGb/p1Wqz97TYTxdd4JDUdm0XhTzRc+rERxewzKE+9Yuj7H1Omj
         L4Las2f+uTfmmY+S/oZJ44oNINQyRAie0MT5ncBjH+zzBBWl/qETmGgHi0QJ9ZXefu9k
         FQOQ==
X-Forwarded-Encrypted: i=1; AL+hErGhgjJsG6SX8I40uPDtJMbNypgTmJ68SmhdK0IjfY7Vckh6RrtN8uKUSg1HxfROntunXwbfPk5DUTywFYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UY9jT7Cpq/TUFd+ZaO6LljpffcI3WkpYmZfchr3ETkySRTJa2
	H21u8cSSCLyM08v/K7kYW6jD7A7wcpSaf2/hORHtNTuPl+TE2Xa1VUs=
X-Gm-Gg: AZFdTZc3TYfPaXgeQ+VJPHQ9tSuCunwhi+e5EcVP1JLMjjgp7xWVnxPmjK+1Ig/BlhG
	gbE32R2BJD/dp/bAjHDUNylQSwzUobCrNP6CU9imonBWWDwS+NySENbEZwbQB1f2fBBr07qifN/
	Sf0MLvtMPi/qgSF0SM68FVPiQiUFEy8dJPWGwEllGx1H3V7XPIN6hj2zZExg06Pcfb8mclqegNC
	1XSRn9gFQBAOqxjBQWwhh09U/W63FMHOuGVznSVcxdeblc9bkW4YUrpgJk7Rw/uE6RWeFNAJyqf
	0uoGZAYqIFJd6OrR95ABJ8LHYSmI/TwmC2f1VxdfeXU1XfzzcuwVOLwAB9NKo5dd3DZA5OiiQOJ
	ou4jUTepcJIO9/iAxrBxoq78KpmNQmev69MA71gxlaE5R7yEmzboksDNshvDEkgc8w4Q2ObaTga
	BaUfhiWAGq002EMvONYyzaGoZe311Qxts6wDqvosjsCBkPlYl7dsnAy7MG3AWl7sKGn+uHK5WyY
	7UOyAHRBU+uEeLw3TToiHh9xTKfvbe6tojWgEnWKhkSwwQyTfLW/703FhOgGEPsEtDNR7gonoDR
	NGCluUfuCSqRvfqw1xFoAtguC7txe0f/ZdBLbvAufaYG5E57MF5pQ4wvx9mIPqx9c4EzrcpRo0T
	XUYLhaVLScWW8uCnu
X-Received: by 2002:a05:600c:a49:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bbeb8bd8b3mr269927195e9.9.1796723635311;
        Tue, 08 Dec 2026 01:53:55 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:54 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
Date: Tue,  8 Dec 2026 10:53:38 +0100
Message-ID: <20261208095342.67877-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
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

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, and release the m2m and V4L2 devices last. The PM calls stay as
they are.

Unregistering stops new ioctls on the video and media nodes, but not
on a request fd that is already open: MEDIA_REQUEST_IOC_QUEUE does not
check that the media device is registered, so a request that already
holds a buffer can still start a job. A job can also be running when
remove() starts, and remove() then frees the m2m device under it, which
has been the case since the driver was added.

So, after unregistering, call v4l2_m2m_suspend(), which stops new jobs
from running and waits for the current one. Nothing in the driver calls
v4l2_m2m_resume(). Once the run op is called, the job ends: the run
op either arms the watchdog, and then the IRQ or the watchdog finishes
the job, or it returns an error, and rkvdec_device_run() finishes the
job itself.

Cancel the watchdog only after that. remove() has cancelled it first
since commit 3228cec23b8b ("media: rkvdec: fix use after free bug in
rkvdec_remove"), and a job still running then was never finished,
because the IRQ handler finishes a job only if it cancels a pending
watchdog.

The finisher wakes the waiter before it returns, so also wait for the
watchdog with cancel_delayed_work_sync() and for the IRQ thread with
disable_irq(), which synchronizes with it. The IRQ number is now kept
in struct rkvdec_dev for that. The IRQ stays disabled for the rest of
remove(), so a late interrupt cannot run rkvdec_iommu_restore() on the
freed empty domain or touch the registers after the PM teardown.

v4l2_m2m_suspend() waits on the context of the running job without
holding a reference to it, and closing that file frees the context.
v4l2_release() calls the driver's release under req_queue_mutex, as
rkvdec supports requests, so hold that mutex across these waits.

This only covers remove() until it drops req_queue_mutex. A job_work
item that the m2m core queues while finishing the last job can still
be pending or running when the m2m device is freed. When the run op
fails, rkvdec_device_run() finishes the job from job_work or from the
caller of a buffer queue ioctl, and nothing waits for the rest of that
call after the wake-up. A file that is closed or still open after
remove() drops the mutex still uses freed memory.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec.c   | 24 +++++++++++++++++--
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..cf5e34f7d7793 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1853,6 +1857,7 @@ static int rkvdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	rkvdec->irq = irq;
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 					rkvdec_irq_handler, IRQF_ONESHOT,
@@ -1895,14 +1900,29 @@ static void rkvdec_remove(struct platform_device *pdev)
 {
 	struct rkvdec_dev *rkvdec = platform_get_drvdata(pdev);
 
+	rkvdec_v4l2_unregister(rkvdec);
+
+	/*
+	 * An open request fd can still queue a job. Stop the m2m scheduler
+	 * and wait for the running job, which the IRQ or the watchdog ends.
+	 * v4l2_release() frees a context under req_queue_mutex, so holding
+	 * it keeps the context being waited for allocated. The finisher
+	 * wakes the waiter before it returns, so also wait for the watchdog
+	 * and the IRQ thread, and keep the IRQ off for the rest of remove().
+	 */
+	mutex_lock(&rkvdec->mdev.req_queue_mutex);
+	v4l2_m2m_suspend(rkvdec->m2m_dev);
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
+	disable_irq(rkvdec->irq);
+	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	rkvdec_v4l2_cleanup(rkvdec);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 42f33b12c2301..7797ff1037a10 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -141,6 +141,7 @@ struct rkvdec_dev {
 	void __iomem *cache;
 	struct mutex vdev_lock; /* serializes ioctls */
 	struct delayed_work watchdog_work;
+	int irq;
 	struct gen_pool *sram_pool;
 	struct iommu_domain *iommu_domain;
 	struct iommu_domain *empty_domain;
-- 
2.54.0

