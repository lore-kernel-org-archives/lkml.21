Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730024;
	b=g/SSaxrZJ1zRsAl8S4Cre0p3CLiOA8tuc466ckDxSByMFqXKoJ6nT1FQDeE7pN28Mk5l
	 aWKNbWAsKG/dJHRtfTIrmK1RrJdxqMhu5B4XivuLZV7mSf9dJpiaUiHmX3Q2Fqv1esxaO
	 GMtWSMkRyoRwEs5nUTPi0fMhMTPafp2o4Rnkd/bVsGNh+n2xwJdKwvBBwmO3YILLXjMlo
	 EJUTWQ7JZMu10ZQ7o7ekRHOKZUxqwgB0TQn+im7fa2U5tERcAuM9jdRQXqZKm+PaF07yR
	 SlWk57Pqlje3tgZ1DCl3vPHAA3CAviNnT38G2UuJXxoaXWovgxiEbUE0Tteb2hcSTmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
	b=bGcB1b/4zotT9KLySssMPzx7haczC3uHbIdP2ZVUt2+/b8kzrBOrWCxuAoF698EhpBma
	 +LYqmyfM/0IATVqbDdA0e8OhZGcuWv43twnEa2V04Hkh4bD5aqPircbSZZ7wZTeKkD3B0
	 +xaXOcXGg074qeXvwQg3EcpyK/op/7DB4Ev4pFu8PH+5Cb62i6d5aXXpb1WqkfukxnhPB
	 qP6UR4b6yPTQxWh3CCfmThUHSzQdBpdek2BvcaHtX0HY+RGR2rgtrAllSQfYCkuGo/pbC
	 LPuFAhPrIE+qOUTgY0z3g3/8fUOtX/77e6VzrarMRUl4HZQ5iBoz0O0khlXRmnyByKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re4SCryI;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FA2606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FA2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re4SCryI
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-702fd86d674so2855858eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730022; x=1798334822; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=re4SCryINbU9XlbDeDeEwUiiMH94Ey9HK3/HFIWGhdUkgtxdEQufTqEOg6YV54eNMB
         w0rJ8zaUK/fgXKK1ooDeFeX7UuXs5vJbQIjtAGB9Nj8og88+fPQSU4t1BbBBXUJsLB+F
         tVwA8PGhWL3MQQGMaUaQrCn0mf2GTADPKRfJQlDpS3FZcUMZsQNM/YBk073eTFt+TtAG
         HW7UnFP21JRmRMcEHB53cFyzX54Kl9KfasJKxeEhmBX7yu1mojVSpFaMFld/uKpUVbln
         ksPcifvyb8aWD3y3Jq1wWKqmtdRa31l4AMnJmvgT7dYunYU+YmgkMLQCKgCp12iNMBUU
         +Vtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730022; x=1798334822;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwDIOg/lrwX5+jgLkk4YZTAOSSSrxUOf8Zy03InI434=;
        b=C3P/a/4tuV0yxWYUCLiLYRXFQFrvZ9x0SfaTk+1tqQo7Sg6fp0zU9dwQjqJwrnuPjU
         lfmSSDyGd4ei0db4IXTaj7kVtRpMnrIawVDXxPWzU6ToZe48cQ+RfO3eevPiMWaWVG2O
         qbQydss83Rdd6gfyuOsF00dAaVwXCuc3FJgsL4SzAiKevP0MmGcnsN6w/fPZQ8RT0BJ9
         bKvL2yvsUFFbffb1OTYAWMUuRUdW2MmpBbYsMGhedL/WTOwg5eVxdIJ4KmTYqCcgr9je
         z/3xyao2LrRGC6ZYHYF+sBGTxZssLXyHSyijdB99lq7QxxeHXL/1W5uNGGwiUROjL6w5
         XNYw==
X-Forwarded-Encrypted: i=1; AL+hErGnkGnsgZEZxJE7X1sQDyqvneyP8PP2Qr/AKZeGWke5peJEtTrF/G6Gc97ff2uhVD+7gbHUg3xcxc/tq8E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhdc6Nmazjl/I0SWjyfB3C9s7/Lr1YpK2DuZaLUanP0SqviKzV
	/PlqqYJHFvcjUywwiw7iFQATo6GU7yXlYwqfqX3lgEoC5blPObmt5QRJ
X-Gm-Gg: AZFdTZcbpsYjB9iu2Wh7wp/ttb7S+n/PtH2Qbeh0FAPjXq7T14aDwii8Jzlvi3DrYdq
	uecGHSFmuMHdAtfaDJoPj8u8ISD9+rfV9YfV1LmvV5guzVdQsZjqZmu92UQpt11FTtrrOb/q8gz
	PKJWHRB6j/coS/lk4b4GzQypOHyhX+K5xPHy39BtEnBC0ICpZr+niYvLdzfFbNL7K6GhiItLcSK
	G5GFRApw6Z6SslUX6+/jQfLDeobaMFhbPYBIWaV+YQWjzIJ5p7A0l1+tNnk7Vpr5OFzuh09nd6C
	cohzK8rtqkHj2rUq/B9r/f49WPV9FcqEYZvgCS45wD0jvMqwt1hIO/8Km7V+rfiOGFH/pdYvZwP
	rr7IdrRAvjnaU6gfLFspkO8cwOUGDg5bDUWS/wNy6weFE/O3gaNn2N3VfBvUQ7rkvx2R0gBQ/Fl
	2O3fR8cGdFNlZD+e16AwKUk6luGGbmn1gc1dq88rESsnfX+oKXyX5zsZaV+9idxroRbyaR9wwE/
	ewuYvHTVSLmk+mxv2R6ObI5bOW3UtVQct7MMp+f2RYda98TmAnKexPOO9pU3SEU4tayNCuxAscB
	lXYqxv28uf1Ptmk8KhggaviZ3RDsi83kj1jsLA4Xg7JH6/9LQT8jIYV/c4mnzSruAj6JuKbUKA/
	ZyYRrVrsTxzaG3/vCq7PC1jKjdoU8LK87ogllN9ad7NC9abWxStgKVJ/v3fWSPBFHf+wSMctj3X
	S8gAXM7sG966igm9Ap04hh+6YcniuIcne2a5O3i4ueq7zB76Ht6zN5IvMmqKW3q3eTITahggSEQ
	XOB
X-Received: by 2002:a05:6820:2d85:20b0:724:ade3:960d with SMTP id 006d021491bc7-72ec7f9bf87mr1674574eaf.46.1797730022300;
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:16 -0700
Subject: [PATCH v6 07/16] dmaengine: sun6i: serialize allocator shutdown
 with channel startup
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-7-46216713522a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Mask only banks covering configured channels,
keeping the existing upper bound. For example, the eight channels on
A64 need only the first interrupt enable register.

Check the flag under that lock both when queueing the allocator and
before it starts more work. Drop the lock before waiting for the IRQ
handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index cd5ab3524891..bb867ddc7175 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -223,7 +223,7 @@ struct sun6i_dma_dev {
 	spinlock_t		lock;
 	struct reset_control	*rstc;
 	struct tasklet_struct	task;
-	atomic_t		tasklet_shutdown;
+	bool			tasklet_shutdown;
 	struct list_head	pending;
 	struct dma_pool		*pool;
 	struct sun6i_pchan	*pchans;
@@ -526,6 +526,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
 	return 0;
 }
 
+static void sun6i_dma_schedule(struct sun6i_dma_dev *sdev)
+{
+	lockdep_assert_held(&sdev->lock);
+
+	if (!sdev->tasklet_shutdown)
+		tasklet_schedule(&sdev->task);
+}
+
 static void sun6i_dma_tasklet(struct tasklet_struct *t)
 {
 	struct sun6i_dma_dev *sdev = from_tasklet(sdev, t, task);
@@ -534,6 +542,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -622,8 +635,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1068,7 +1080,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1117,14 +1129,17 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	u32 max_banks = DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg;
+	u32 banks = min(sun6i_dma_irq_banks(sdev), max_banks);
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
-	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
+	for (i = 0; i < banks; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0

