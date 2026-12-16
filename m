Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379413;
	b=5QeKRDtZBogpoMVs5lMUoUVNz+6DiTd+Vp/3RxDCbnIBxnA42Qjw8IMmQpo9dCNhaSwt
	 dWoMLrOc7FdPgpGBjkNvMCMjNsEdQ6nVfBeZF08rJgrmOYvOFJxNJq0nHfUPU/Aa4V2l6
	 WvxMg/w47lpRDqIQljyGei9W4ikFxtvMnrjHgy4PyR1khnr/j0pjalsn5gpFkBu8bOuy+
	 cdkKFx8bmI6W8j4CE1SIVgOvfJRXx9lWEVGXhnw8Vn6HHXMB0qy39SOsHL4x9M5MTlhWg
	 GMfKmZT0SCyyM/QPDa+XitKE6+JE7TJsNYqG/tNgj0+62n7TLMFY53VLwyKMISAZ8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=KS/4nYmaYRj+qJtrFuxeVtUgAwbiU/B6UnEzMvxrq5PCI9fIG4EQK2TkBOcrQFr/Vk7V
	 otnXc2p1POmx2zManPMIoVQV3YEpKXKfbGVknEekBFs+rBckTlyjc1OvVJXhPiKnXmw/t
	 jsh+5xmF/j7tjkPi+OimXmn2CZcuYfMOOMoqIp06mrLGX+yte+/xHckgQDTtBJYBUaHOJ
	 /yzN6Ynjnat7jNGGj7FyHsYa3evx22gEWWcrz9IBWVzD6vSQyN/vDDzEboMaU5KGUg9wG
	 86iy43Isvu98JonbUAjMH8m3+qfiEtLmPDb2GuBf1XdbRS9wErFjiaOQPkX+oS7PgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FB5606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FB5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qKN8EqSM
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b45386310so920084eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379411; x=1797984211; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=qKN8EqSMdE6KebqNeedNo838aOJdcRsnGPRUnCbC/BddIBKAEooit9wFU1y7AN5kRm
         rIL7ftvof6qNIyMYQ2HIc9wPYJkqLC/2x+lt9g8isHgf9dtNMaaps28zii/YSZfNB7yo
         4co5XjcvYcTdx1vk7PqtiXE1+tObuT51A8gWZuDxKC8Kc+USjYPXrzE9f31j7bxR+sye
         7mbRb9XMlI6lI3B/tba9x9+qRZe8/G835edrl2Bzwx2lSblQqylWPK7ffBa/5kEPvH9O
         H/rss/YIt69V8Azcoa+skzIZMTYogHnWUdVWoy5bDRtaDVJ4YODjUl1UKk10UYCwPCua
         SgMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379411; x=1797984211;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=Drh6NgBJdvM0LpITJG0sSRA+HHvX1RWSncB9T4Zn67rmmPkQsSM247ycgW0+IMY1qD
         qRr5JAly2nNayIdFLSesBhoO8XX21RciVcpBYBnn8akLTnHDBPU3zCAfuTykJ/D2ThaA
         HWfkd0rzfCkNIDRNJyToEwKSlx2OCLNskeP58RQTngzl0SfDiVr+o6P0Ef67T+8/dHcq
         fmmT1yIhC1ip0KM8gr9O8U0TCXF7mU4eazQeVNb1dpQPmzxF3KpBJ5psx6Uxw0NWxEuv
         S4K+1Hcl/kP2xQ1BupIf0o6Szlg3+u656UZDcF2oXOQJpouOGZ3ZsqRposbRJ0NXoyur
         UQMA==
X-Forwarded-Encrypted: i=1; AL+hErGw7QqpDAGmF/kr3xjSev2UoP2ymIqZRtlJiamkditNUGptvbcVz8wD8nkRaIGv6SSYhlgTiQzPDcSPpPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmeqT77XUEK2WbkydvqGpgrY9+Cv2SBp6bZL3/e9KjiwLIscsI
	Ul8hoTeZ0bZDlmoguPbgPtLK+OqBYPEZq1nyt2pzgBwbPxDq02q7DEJl
X-Gm-Gg: AZFdTZcQ2KS0pmi3HJdElvv9hEczqAAmQlmzWvNNSy/lAAvRpsy2bTSWbMk2tzL/df6
	4aLwK4c4ijUliSLS6ODc0pWa/XI8jSyR2AlNSnEiI3f4dhAxdqSdHdOQgriOgNFDDpEkMVzo7Qa
	iOXRKks45Mhev9OHVcebgJZXApFoShgmczdiNUTIvH96R80rHzl45RMaXchrvcVPEuYv+tFCJ+Q
	6zHOmx1/KPv+F36qy6A7Th8cwCDXVHcFL+yjQnlCWT3xd/+v2AfyoRCp2BJEb/3TFsy+eOn65rb
	bZiTjc5tExz+O1+KAw7k7N3KbELfpw+ntSSj8v/caeceAPj6T1NwbXeVLngLushFAkOcChBvT4y
	r/WkWAf6Dvgg45ePjnxrB5Qokll9fsTirTyV+E5PTzShdsWtBAFynsQOtVF/8q8mUHHVT7yrymI
	+nUpgjiCSJvmZNYJyix7yev6ZSvn0XuGDbDRzs654//ORXmEqrFTo03winnfhsIDcubz0svqT5P
	5iTKJaOgeIkt6n1XZSglmIlT1tiO3R5duLgf60wbpITJLZNey0KKQdZz/xVBc0g6iqPAJB+trQt
	6L1m283WQh9VQ3RdVHkiqZQRwldR9hKNNZwu1tp7pA5QJckleRga9aI1eGoPBLe7IfuG4kIx1gM
	Jp4402BIcKvKGbLtr3t7NFiEVP5VVqkE+5ztlOMaH01pojdzknP6rQVPmuOXk2S0zRmJMqjS8/G
	okW4wZiksET8ie+Qj3WQeOXUfv0vo0j/MiGYKWPs4MyaKBF4gQM1x1XzG6R/sh6glxPi4MyRG7l
	ts=
X-Received: by 2002:a05:6820:c748:b0:71a:f2a0:a9c5 with SMTP id 006d021491bc7-71ff0dcf466mr284770eaf.23.1797379410772;
        Tue, 15 Dec 2026 16:03:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:00 -0700
Subject: [PATCH v5 01/16] dmaengine: sun6i: Fix potential deadlock on
 &sdev->lock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-1-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Chengfeng Ye <dg573847474@gmail.com>

As &sdev->lock is taken by the tasklet sun6i_dma_tasklet() in softirq
context, other users of the lock in process context should disable
interrupts, otherwise the tasklet can preempt a holder of the lock on
the same CPU and deadlock. sun6i_dma_terminate_all() and
sun6i_dma_pause() take it without disabling interrupts.

This was found by an experimental static analysis tool for irq-related
deadlocks. Lockdep reports it too on an Allwinner T113, where the lock
is also taken inside the HARDIRQ-safe vc->lock:

  [  299.389380] WARNING: possible irq lock inversion dependency detected
  [  299.411196] c7109568 (&sdc->lock){+.-.}-{3:3}, at: sun6i_dma_terminate_all+0x40/0x2c4
  [  299.419137] but this lock was taken by another, HARDIRQ-safe lock in the past:
  [  299.426398]  (&vc->lock){-.-.}-{3:3}

Use spin_lock_irqsave() in both places, as
sun6i_dma_free_chan_resources() already does.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <dg573847474@gmail.com>
[tien: rebased, added the lockdep report from a T113, Fixes and Cc stable]
Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Nguyen Minh Tien's notes from v3:

I ran into this on a MangoPi MQ-Dual (Allwinner T113-S3): with lockdep
on, stopping dmatest set off the report above in
sun6i_dma_terminate_all(), and a small test module set it off in
sun6i_dma_pause(). While looking for a fix I found Chengfeng's v2 from
2023. It never got a review and no longer applies, so I rebased it on
dmaengine next and added the lockdep report, a Fixes tag and Cc stable.
Chengfeng, I hope you don't mind me picking it up.

With it, lockdep stays quiet on both paths on 7.3-rc4, and dmatest on
four channels passes while another channel is paused, resumed and
terminated in a loop.

v2: https://lore.kernel.org/20230726051727.64088-1-dg573847474@gmail.com
---
 drivers/dma/sun6i-dma.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cf06cd9bb385..495bf2e239de 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -932,6 +932,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan = vchan->phy;
+	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
@@ -939,9 +940,9 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 		writel(DMA_CHAN_PAUSE_PAUSE,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else {
-		spin_lock(&sdev->lock);
+		spin_lock_irqsave(&sdev->lock, flags);
 		list_del_init(&vchan->node);
-		spin_unlock(&sdev->lock);
+		spin_unlock_irqrestore(&sdev->lock, flags);
 	}
 
 	return 0;
@@ -980,9 +981,9 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 	unsigned long flags;
 	LIST_HEAD(head);
 
-	spin_lock(&sdev->lock);
+	spin_lock_irqsave(&sdev->lock, flags);
 	list_del_init(&vchan->node);
-	spin_unlock(&sdev->lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 

-- 
2.53.0

