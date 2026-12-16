Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379432;
	b=BzPWpqafcvi3si4NXV8faLI7yEVy+hTAo8CkrWb1p2LItw024tt2Fib03/y3Y6eaISqz
	 AsOAPGf2T8z8xkwhxqtHzWq/WH3TtetnzlQhRwX8bT48fFH7/wRd1nmgGMpGlTJoRMjht
	 xlfudifS054KWXHW00KYjaiBVlY/MHSU0K59yL4wsYHV97BgjQwKgRhGIsQOx8B9lMB5S
	 zOVe0EcgFfmoYNG3SIM+h4TGOZtuGD7+CYpiEUzh6tShMUrzpDcfxL7r3OxJolzgD9fm6
	 ErialcsmwH/Nn1cAfoK/bdp+lzWU6pG1B5AWCXozfC5CVqKL2LKTh3STC0ha9d52Q4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
	b=Z5HBJIFtVoyJoI8B+a5qym8KRIJh1Px8t46JGnpuLsYCYr5/lJEgCeqbUnhfUYN02eIP
	 KO4loGMBDndCHW40/7A4HHjjKMmtgQEAp7W95G8Ur8n8MmLQWnGFRoVPBZszHIeMYQ624
	 ZcClxFqTR6nINRSxYwVHJfCqeQIwJYd2LYuPwYHV/EcxsAOKU15nfUujGVA9VIcs1E/s3
	 xZmXGNrt1u6LzHiJbMYr9/pZGr54tT9Tz4NbEJXsHoSrvWPetdkIWKqunMtvWuqAf2+4B
	 R9+ZB/sMC8y6l3O13jmxunCLcsOHdO5za/EpDiMEkuvm/stk5n8J2QITxqzRDUb92hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhSR+S5q;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8139F60A2603
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8139F60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhSR+S5q
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-84a248254f4so712504a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379431; x=1797984231; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=uhSR+S5q812tBpPN4KognJGbYPPWcpfTeZ4drVGRfhiljVtoNXHO4i1uaFoIntCrdn
         FODxGpbmpOKGViueIMFLOPI6kBGAg197znSmtslHcprXafDqOMuqRNNco0iyLkyaTEy6
         qmkKySgn5aco0c9AchXpWXQg5PI4UWka3aWV9YDuVIz7GT2YqypJ9xdAJ4dzbfMeoc4H
         l3a53qxIXbvBSBsPOjAFjaEvLsfNreRYHxRYsFZAOeoxowbj8koRlZ694AcmR0TRnIJ8
         nKK8f9Z0PDO8E3ebOaqTLRD/I7nj/xghWcn+lPaZypjMRgSNTGg/V2kJVmbSQPKS0Fy5
         4g7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379431; x=1797984231;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hAPItWLbNTc1vpqulqh3HN1gWqFnfBjywhYVxzcR8U=;
        b=D/EEBG81eM8wHYUHFE6zlt1Iha7gWJPIAlslVmFTbK0hCZuTyqV0XvqK0twDfd9S+A
         srPGFJEyIv7przxEidQ3lGwRlymcyWjkK14MD9YwDGi4ca36XFOj4Ks5cf5FKSjYSXUr
         opaNjdM9tXabY/XaiosXVUpGrK4+yx2rmAv7dAuszZDlW8ESHaFK74HmLV7cdYK69xju
         hhNy7kEwN+GlAUUwKVjIHtPm99tDqr6e27z9dZ/ibBWNZa6CFaeWJnhgufsiEfZzUdI/
         zK2asM0XohCc03oTjXyM5rYkhXtWP30MNKgF+OkegnbrYGx2X7Pnu5we5SmrcDsb4lPo
         b0KQ==
X-Forwarded-Encrypted: i=1; AL+hErFet20oecEmnxiB2cfjMzvTCdoOW0YIvl7A8VhlxDu6b2sH6usiPXSj4qqdrdglLogLPuSdPKBJNmzpCZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqSpIQKEmW1shy3W5NxkD2IYtm8n55zyIecggVVTKu/lb/q+/L
	h/9cE5Z6xUc9IcorlTL5U2XBhUmlF9FaC2AuvXh6x4JVe/YoOP8cNh1Y
X-Gm-Gg: AZFdTZdNuhYY8YGl5gir85WbtPnQivQhZBs1qMhO4gaNwfuWlD5RGwLfLuTnD1up2+K
	ZggoB95HhGZj7cRohiM69cq5lQX6oX2heinAQRDn49eGAXiC3RLFXo2oUsZE5mRVEHYVwn2CABH
	gwf4NYKDDFkbudEsHGZ7SnTrlhiETUGIp1/+9FQ2yKk/iRvQDWfDo1IgZT/eU3eB3jS+oL6N4f+
	CXZCMZ1OP63VmMzXZCZM3tGmbNKI+YwIJZRTXqAEx/d79lzMODevR5fFNbGQ4PHkJepwQfBAuEQ
	k37/GQKpAsQLUxwq/E+VCXE3Di9R5zx6efDMDuYwD1Tc94RHa4JkBvI17wUVx7FYcmtwFaWp4RS
	sDzLtOy5LUrcFKy1um06HsOQ9z33IP6b8Kc1pDOakLIqwGNk53wpAeLEO9en186ZUnJJQutyjhD
	xx+qvewGtTBpgWrLx7EU0+12T7IBRgJEQ7EV35lXx9yBQPH5C8GRp2iyBBVd0coGOTBi62YPE1Q
	nmsO93oZL4v+dlqJiujawVLkdVR5mGRskf6Fpn/JJRIAf7/v/vkOqGEVxdmhT/mst592/AgEnIs
	WthtkjabXTec+SwNK+BFSsqo8WUZTnpHXMInEYMBfU59fIfOuhyFxM5QzISlpGELWkgfHS8RrXx
	FYM2eIVeaab1hqg9ofpdYdQPTBTyJIaHeC3vdQ0W1kI1hxvSkTwEZW5b2gzyM2oEkuCTzj9NYAP
	WyXa89dbMfL37EWcYAcLFQZDBAA5sb296AFqe8afb+wPmWh09EnvXs1xvZofUXRvwlNqnH2hJK5
	Kw=
X-Received: by 2002:a05:6830:3488:b0:862:a48e:24c8 with SMTP id 46e09a7af769-866196e6738mr1195704a34.14.1797379431254;
        Tue, 15 Dec 2026 16:03:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:15 -0700
Subject: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com>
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

Polling a long scatterlist can delay interrupt handling and starts
on unrelated physical channels while the driver retries the register
snapshot or walks the link chain under the controller lock.

Assignment, completion and termination already take both the device
and virtual channel locks. Take the virtual channel lock when pausing
as well, in the same order as resume. Holding that lock alone then
keeps the physical channel and descriptor stable throughout a status
query and serializes the query with pause and resume.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 0f71bba0cc4a..bac82b2bc527 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -219,7 +219,9 @@ struct sun6i_dma_dev {
 	struct clk		*clk_mbus;
 	int			irq;
 	/*
-	 * Physical channels, pending list and registers; nests outside vc.lock.
+	 * Physical channel assignment, pending list and shared registers.
+	 * Nest outside vc.lock when changing ownership or pause state so
+	 * tx_status can sample its own channel under vc.lock alone.
 	 * virt-dma also takes vc.lock independently for its lists and cookies.
 	 */
 	spinlock_t		lock;
@@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc);
 
 	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 	vchan->paused = true;
 	pchan = vchan->phy;
 	if (pchan) {
@@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
 	} else {
 		list_del_init(&vchan->node);
 	}
+	spin_unlock(&vchan->vc.lock);
 	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
@@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   dma_cookie_t cookie,
 					   struct dma_tx_state *state)
 {
-	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	struct sun6i_pchan *pchan;
 	enum dma_status ret;
 	unsigned long flags;
 	size_t bytes;
 
-	spin_lock_irqsave(&sdev->lock, flags);
-	spin_lock(&vchan->vc.lock);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	ret = dma_cookie_status(chan, cookie, state);
 	if (ret == DMA_IN_PROGRESS && vchan->paused)
 		ret = DMA_PAUSED;
@@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	dma_set_residue(state, bytes);
 out:
-	spin_unlock(&vchan->vc.lock);
-	spin_unlock_irqrestore(&sdev->lock, flags);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return ret;
 }

-- 
2.53.0

