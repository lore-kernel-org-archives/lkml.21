Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379421;
	b=BP1odIwyFvUo4W+TF1m4Gx5jlwMn6aYZqGmze8u6ZBhF2OXo4ySbwQcFPzqi6JmCjodS
	 I8CfMzH5QAV0zzQFaRINeyZ/u+ow2Etuw2qQz1MX4LVYTzCy4jU7pGZTPbArXc4onXqO+
	 VMP0M9ikG/Wg/aSPExCZVLC3We8Oxo13+HQDceINkfftj1gZsq52vgw9UFAUz8UNKjSvP
	 dVgtqre4mU0x2rYQAFRMeZwR0Z1zKwu/CfBpPtLOlrl7YbwFtxkV9DhRYpq/F9BcX1fk+
	 +JDC/8yt5paqO4n3XyTmFytMLwFOVev7JWjHSwHGH3S687Qgnzur34fO7VHxCRz0hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
	b=R8ASBQxS0abyGwWpIu1ay/Fn+evhOMDvXl0X5jjR5Up7Jb7A7kjuW9bUBIDF7QSJIOFi
	 Hwa/n+0C31emZlrYX6xxnQPh1KVSNoy4BJcqcs9/AayPUu2nmZeRXVt1J3XNzFsFNVVyl
	 5GEFp7l2QN/s6BNwi71dW9L8K+F25P9wbVqkuG6xOxeelduZq1F7zdU6biFtynFV0xOXi
	 Y7l2mGQ5Mueh2xGI6FjCXkecyfD9EEPYaWb999pg/VmtpxwproUay9GL21m7tvvwpmTfG
	 Khe2qphVj1Mb7+JN6x4o4LMaFtmRoqk0hXqei2wlRi3aJSP+cdHWQgbAQ3Skta4m6Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0clpslz;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EBE60A2614
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EBE60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0clpslz
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86473d9d91eso677880a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379420; x=1797984220; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=v0clpslzrkfVgSPTKo5PY79qcEeGcW7mn5KFWOusS6M+LHzYHAnHOrfNHK1TZX7Hbr
         wIrD5b9lr9CAMZ592UGCQfBNVpSeE9VlcxeEDhgvLvPlJ4JZBbFu6O0P5tX+yuIEiQxY
         zsTgi0FspuKwu5hbH0fh/FboiDS0HUVcLrGWk3Ia8BSVcK8V/V4LKYe8UhETci6QDSxS
         dpcJEqXWGu0pORmriNumAdVUV24PH4Cpx+zlXfiszAj2FYp4vWNApYnsTwEzvs11ulZz
         rodPlXwvwim9rBsTl5zjo6EiTWyKw56JfJfBOIvgau5SjiMo+/ixTq+XtO+/PTECzXzz
         O8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379420; x=1797984220;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IsgOQhYElJGqa7tAd6HuuvuSQEKoNRpR2G7q7FFNTM8=;
        b=fsQmKT/6il23dgBk1+97QARLyMXObC9fttf2kIWq8OlTI8LlqCKz5gp8MMvuwArN4D
         ul+Q8PIWOc1FAPFS1CZ6EH/27Q4VedWb6j33QG9bss4s/Ag16JrTFxV6Gt99nZNRRWAo
         lZjZRLBqj3j2LbM91siJ/GX2WUtmW2RSfJkwUou219Bd6xoQKrhSp+R4f6tngvhOICIj
         tEJME/rZA+jM95LNcb4ay6iQVZXq3R+HdESCiovZtd2bs4GhQ/gBeYyKvzZ7NP2nEv9U
         Br0wh1gCeX4ux/W/tVOnkUYZCsvKieM3QPC4PYeIRkPUaGnNB7FpbXmAuCFSU5wIS/qA
         x1ZA==
X-Forwarded-Encrypted: i=1; AL+hErGkLcMuu3YwrZSrZkGzr9EIV9YABE2tpAkWTBbh2LVydGnGjO1q5r83o6PZs9atvgoTY/cIj6gs6SpTjso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHldeir3C+bAgKW4PqQ6bNnw5x95hhVXEly89ppEQDIHHYpjpbT
	68jzOny1XJrXeszY9j7yLZPoB/ZTpQigbuDCU3Fmwzw0cKZ7V+NNVKS0
X-Gm-Gg: AZFdTZfCBq7BLSp/AYa3WhaYh9fP4dKHwEjcEb0kqsB5jLY2QmaPjqe7hLXq2hvYDUP
	e3jwcyKF12YB/+3N99DpeJZ7PF2JthuncUJOmAKEaKoVwT6TLi7QpWmaGZh2JqTvg/EjFjpbHWI
	CBd2jvi0o8QgBACPPJMMHeF/NnKgHpvjE813FRSzVup87ywgCihSStH4hYsKhsH5CZULMSm5jgF
	p7ZITNscwi4rIfDJrpRTn5kMs8S5THtZy+i/k890jnwdvj0zFHxixHzK8Dr3vBexjFOdzA4oRsi
	t1c/oNoBo5nsxzKn+puFFiuokaE8hFtYzHoWIWfCAx9XXJs0yKkXyDELJucToAnR1mqTnon4C/Q
	f0e70TSonz+unxLzzQ7iEoeL8zfLyz/rBtJ60AjjVPpD8yRn0GoPchlJ4+DjRvf13AKxxfvG8G3
	I/0G0BI6ojsPHHNGL0O2teQ5KisqHK7unJEW9CA5/R2gEhjlKGGUaMdGTjvyQK4r5D6YsnfsF1Y
	uS4HsFfmXvoHW6Ljp+jafQentqNSpVW1ubbWnzyneqS9T2WJFm5TAqoYdhG2qXKfnNwGCrG8Wa8
	IakirFv7IKtxjRYI7cpNI971f9K+zXhCEh0etsk8L46+P1ypud87g5850fH31L7QFP9SXLlyDX+
	oxbtS48igVlCi18i9NUl0nRnaWG8mssJQibtxAvT0Do3NlwozX3dcLlgJ81TW6xWO7TgHLOC00B
	XyGJNsNhW1nSJxzfbrFUzlgO/xPPgDj01w2epNlpcF8Z2BuWIKP6gQZ2hjMYK0iZqeG0gswuQBH
	SCX8oPKqzsFHJN/XunRY4b7
X-Received: by 2002:a05:6820:569b:b0:71d:a6cf:9db9 with SMTP id 006d021491bc7-71ff41eed1emr316139eaf.43.1797379419852;
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:07 -0700
Subject: [PATCH v5 08/16] dmaengine: sun6i: serialize allocator shutdown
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-8-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If removal races with pending DMA work, the allocator can start a
transfer and re-enable interrupts after shutdown has masked them.
A client can also queue the allocator again after tasklet_kill().

Only the interrupt handler checks tasklet_shutdown. Making that check
atomic does not serialize an enqueue with shutdown, and a tasklet
already queued can still program the controller.

Set the shutdown flag and mask interrupts under the device lock used
for channel startup. Check the flag under that lock both when queueing
the allocator and before it starts more work. Drop the lock before
waiting for the IRQ handler and tasklet to finish.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index c30e244e50ea..18a256972a67 100644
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
@@ -520,6 +520,14 @@ static int sun6i_dma_start_desc(struct sun6i_vchan *vchan)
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
@@ -528,6 +536,11 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 	unsigned int pchan_idx;
 
 	spin_lock_irq(&sdev->lock);
+	if (sdev->tasklet_shutdown) {
+		spin_unlock_irq(&sdev->lock);
+		return;
+	}
+
 	list_for_each_entry(vchan, &sdev->slave.channels, vc.chan.device_node) {
 		spin_lock(&vchan->vc.lock);
 
@@ -615,8 +628,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			status = status >> DMA_IRQ_CHAN_WIDTH;
 		}
 
-		if (!atomic_read(&sdev->tasklet_shutdown))
-			tasklet_schedule(&sdev->task);
+		sun6i_dma_schedule(sdev);
 		ret = IRQ_HANDLED;
 	}
 	spin_unlock_irqrestore(&sdev->lock, flags);
@@ -1061,7 +1073,7 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	if (vchan_issue_pending(&vchan->vc)) {
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
-			tasklet_schedule(&sdev->task);
+			sun6i_dma_schedule(sdev);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
@@ -1110,14 +1122,15 @@ static struct dma_chan *sun6i_dma_of_xlate(struct of_phandle_args *dma_spec,
 
 static inline void sun6i_kill_tasklet(struct sun6i_dma_dev *sdev)
 {
+	unsigned long flags;
 	int i;
 
-	/* Disable all interrupts from DMA */
+	/* Exclude new starts and allocator scheduling before draining either. */
+	spin_lock_irqsave(&sdev->lock, flags);
+	sdev->tasklet_shutdown = true;
 	for (i = 0; i < DMA_MAX_CHANNELS / sdev->cfg->num_channels_per_reg; i++)
 		sun6i_write_irq_en(sdev, i, 0);
-
-	/* Prevent spurious interrupts from scheduling the tasklet */
-	atomic_inc(&sdev->tasklet_shutdown);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	/* Make sure we won't have any further interrupts */
 	devm_free_irq(sdev->slave.dev, sdev->irq, sdev);

-- 
2.53.0

