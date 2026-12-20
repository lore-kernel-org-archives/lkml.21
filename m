Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730016;
	b=0cHsRa5PI9/tJ+mRRARzRqb/afNPyIfcbUL3k/yl7VOJU4m7shAaJAIxEcZgtrtJBw1h
	 JoXfn1Vif8lBfqXVnA38baLvyAUXtoAUVo19Q5Z29Wk5wET0lk9Pxr/mzQk7rpOIs0dAP
	 Tp++cz4jvl0Dvx67TW3aOiOi3XOZIZRPECtV42LYwqFNq9LOB0MHuLZ8VXTRe2VboDcyM
	 3S3mH7J7O0wwzj4wslS+3tQ0hznbG3HfaedWtgcelhviFWqsQBlZW1OTPzqullIceELjy
	 Tx1ZNTBJIRhCGKQJtqAxm7QXzx6aAeZ3WpQ3J/v7VCaxEne3ktRE8dI1vDIe1VB3EBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
	b=lBbFQx7DcDguIvWS6bdxZGUV4/6iWGJea1VG7pueAayn8UHFeKWMu22Rlq8TpI9zgksm
	 Dv6ZVLE2/8Bf7OTdv9jRaipW3Awzbdk+KnTNwe6kMw5w9/D4drnro/34ZebK19GLD7gMb
	 64ZuI7SEWzUq/ANaKZN9K4ETFyo1E6a7fV7FoSfNGnKi+vhDNyMLP/cSWI3tOooZ98avt
	 W8CpbT7Px8kzyRNe3/y7HkWEFPGOndUG8GbV0ePG9j4N536qSfWc4rA2LaBj7ngp+QruG
	 sIyXCmB3e2koqD3UG0zSeiR/wvFp78hJ5t3RshfeBCGFBGcWDOiGF91gHkxZAD0lcWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Femxqwhn;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAB1606A682
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AAB1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Femxqwhn
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-7215fde316dso1988508eaf.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730015; x=1798334815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=Femxqwhni/Wd32QUarlEHjIZ9A2g79qjErSmnkihbejHGCnrmYxhOplsTGpKNjS8j1
         sEoINZqP8Ts0KrGh2RcROwy7Tg8RFIVCS47VRudWdPY7WkeIwFWwJnnp/sB/8VOmeFhe
         lOLtPPgTP6j4opxgNZmM6Pwnlf13NdoQY+L4afL5NPI27mdkhEwW5G7sorgLQvVxDpO6
         uz1drwbA5AifKrks/Z03VDgn2S3kJkoWCR/u+/ZjlyPaJfCCAyYeUabJtSFwf2JB9OPg
         LHXZGu+oKiEHkpNTv3tqyRRaQLs7Rb4bmaEGdhl+3FaG/8LOBOIWMT2lrOyZadB5oLkq
         CNbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730015; x=1798334815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19LAdVnURtGnDoZGDXVP9FhZsAXKPjZrEANK8kg/p8=;
        b=wEuVoZ4a0eRBliJd+Cq3NTlMC6UGUkIHBDnT40vkf/W/exYvciPuh3aagW0rDhYly5
         EvGKIJOdN1rFkYfJTe15Nu8DFK1KPPETkvOElPVhWJK2J/fbwegCORk+rWfzNkpMguvq
         KPIeB/fJYyTNy/+ArrV6bozkqygxnjs1t0GA7nUHrWS5PtNsvidQTf6jweJxJt4iwFI2
         gYZm06S2Rrut22EG2aLmHimapMrV2aY+c1XDDPhlsjnFthH/EqZ35LfFOBtYzYyjjfMX
         aI1dlIXSm4/YxLfo+t1i578kuVadukupA/ia78TbDfaGALlJcRujrC3mxO8W8eOrygr8
         FH2Q==
X-Forwarded-Encrypted: i=1; AL+hErHjIDxa8HAaztJ5O+0HoBvbeoNpjU2TsLBU4pgXTid/xmE4g6/h0qdVxqG+xx1HFBn+B7nEKMqE4GoyRC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB1uX9sKl0ms1k1bME2xL/zeunXZkyq2Nngp/US9seI5e69+JH
	2wukP5pxgzVxwFuVMNrTkbjcpWhc9kCOyQjekRPcWZp+Aw/ipWmhJ6Pn
X-Gm-Gg: AZFdTZe6Ajzvc7x1fSF4q71sD2WKLOlI8HgKNLeUApjSJZcX1056yQKAWVi5rCUGw5S
	lJJvGzavckfkrfPq64O9eWkfnmIRnuUgJjMr4V0Q6qDxVN2fOiprZxmm+YPFNJdvdwozq3BC7R4
	P1jlxYXRDNrpWnuSCmOL6UgHoDwrP+jm4yzbcQ6wM7GADy5TonkJozAUp4nXu35stW+BKKMdQdm
	ZbDwTmxt8oIrxfQ4174rHwJWv0okxNh8h0dB455K6KVMJAeNzSrndeJjquEnuqnvWpCvgI9fT6o
	BRqEHj0tHx6X18byEAn0+PbuvHuRm3U8C9WccJCbMPTVqBZV/sbk+0tYtK7uGDsApaiS7vqoybR
	mG4Eo4jCapq9RBWzAvXnbzjVfWgc61OQ2ybgd+IrpoP5jBNGA29A+8s/FPlbhwJPE9pAwtJ6zxa
	FZanChnyTFRYwTLraKuxZQa0ei8jVlGuJmaaELdn9eOOAnd0zTqiU/AG1yiVjx2NG48UhkXBWxQ
	nvaxHYuTn795qvTa4YhL4zUDLtsuFGYD7rnYQX/aKCn83W4j1M7ZjoixL/44/eAuZKj89VwAqHd
	n5yLPF5U1WHfoAIqpo8yZ0ZQC+7lyjm7j07LJKHg1bURiZ49Jzq0maJ0Yq9QScxAYmskyYTSQxu
	E3hcEZo78Sp8wDnn3gQyAPidRB95glHsIDCgMOjN3ayjjzHVRv8/8SxzZGVMZgezEjmBesFavP+
	EBZYzf4p4Rat4EXokRWce2lk/cyjNgOszp4ly3tAXRMGs6wxVwyzQF6HxczNrPtafeKgPTerFNy
	Ohb
X-Received: by 2002:a05:6820:a1a6:b0:71d:d780:c58c with SMTP id 006d021491bc7-72ee231aeccmr1570635eaf.85.1797730015346;
        Sat, 19 Dec 2026 17:26:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:10 -0700
Subject: [PATCH v6 01/16] dmaengine: sun6i: Fix potential deadlock on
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-1-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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

