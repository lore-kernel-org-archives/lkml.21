Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556732;
	b=i9E87cLWT2hQQ+Fel5z0wp59yg3FZYpSimlto8Ga1z3aI5L0ZuT0TmN+crGxq9tSEP5F
	 Yo5QZk34/LSou5YuIkdjGqUdVvem1XBx8CNQ9yoEEzRk3O6DLQH2A3WTN2NLQ3SAIY7WS
	 Ez3w1XHDzeGW9OBK2yKWg1gMHqF+RIFmKdmXPYZjKBV6rr5PefsJnuci52ZoxDAlgBTYX
	 /K5fm+8B7+x0Z+TUoU3D3/ViRT5OumK7ymhwFlFeb/TdkR8YYRTrsDu+qqMKS8Fv3AgU5
	 oXY+eX8v2FFtmUpGiqM67SRq3bv7NgwdP9IoJVd4wz7FcIOzBx9EurFBKrrCMbbawrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
	b=AhheM6tx6ka7cx977vxPnS6jl8oYHF//PP+4xWBx0hDrIBXJOeeoYXwHEl078A2AJt1U
	 O0nkezUs3NZlt74yI6fj0XmYuvGfu4Jw/5DNtMImFelvmMXtjEPw579sDYyD80sdRmSex
	 eiKmFpnEKpuYoJKFzcDOFbpL2LNlWuqcDsvWqsmIwRwnFCHBC6Gu/bwCTmBMB6OvjLO2/
	 OLvCVPBdmKeZVpxbC8xpt/pzhC34p7KfxZrV2FoT0eLJRyK3zEmEktKtNwhju6gHwQYiv
	 C7Bbf4rhpuaiY4cgo+MkVKnzPEDCfSqDfhteJ1pcVXWm52z5vvCc3snQKYjmx/vzYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwweebiZ;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B74606A695
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B74606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwweebiZ
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e647b688a3so3429415b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556731; x=1799161531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=wwweebiZVq+9DeE5UlG+9d1E211VziYdGV3kSxS3F5pDFZSUj1ke8+Oh5SH5cTCFSN
         9jU1ks/++0KpNVDgVAqGP3veFBB/Q8/rQUCwGevDZtrB5AB2VeFZwNS7Js5DHTi+R4AY
         q4m/i6PAonYuuR/EzgfdGLqkgdS4MLmaT9fGndhH7iXCoHnpqMusfOyFwvK6+D8vlvbU
         7udgMxmk2fSG2MbGx6or+i2WFbgvCKIPN6fumJE9Q21jay3S4W/Zlcra6p6ngwuI1T1J
         eop/T6XlmsdtBGIC1AlnUgAWqTPF9gZEtMS7Uvh6slfiC6qadXdH0f9Fwp0McaDks6+Q
         kd6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556731; x=1799161531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KY5V4aGoT3XKWU9v6PWbEd3qINYhab6KWcWCHkLNqts=;
        b=wu0M3DJrviqx50UmYZTo0DUGpUjNhWHS5JMycKRXL61DDNaf23HG/j2aQVvhOna/Ps
         rFO6Anm+7KbSQWq/qOG0PwyxAV1XXt4Qyo0YpO/HztguEaLocniEhKRD9f/uhrf4uMly
         xr5lEgoqdbVjbXaJ1+tJB0W+wnCDHle2KiVgOPSn/uTmR/wH7oEJgFBk9V9hfZnEWMHB
         KS73fTp6f84KDGG8/OZhnHBiJHmWm3pbrmJi/ylQcYWTzE63Lk0X+LjEuqwvKEIoC8S5
         JhNscPHHfRBoMgfIlDS4GKkYbKqcx1V8dJJJNM2qtiH/PG+M0XUe0Z3n3xz0h4tP6NnI
         LO6Q==
X-Forwarded-Encrypted: i=1; AL+hErEPhagc7u8az3kSaIGu2rb7ofRVcw5AwfWovqseJdmRWqbIOYDDrBVXZ+ifpiaTbWSCcIj8QNX9elhaTh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdxXmsLbWpcFGetCdTKNB9+VdcMN8IBMZXBaWO6kuawY9TBxu5
	XsKvAp6it40qlWJfSKOt6MKy19p3a11UuC9HHhX0m2q4NRDhIW31H9Yr
X-Gm-Gg: AZFdTZdoClz4Wuz9lMs4ZLGY9ffCfO04F9wrLa89+e5QZpZXO7ZIlChzDwmTNf+eHRj
	HVOZBDSIX7C5kidK60u5OKzInwIPrNAjV5Mxh9j1tj09YzHelMisL8X+mH3km7ma4By4JV5K76j
	LwQ52QP00XuUroQG6hO9m9jc84F6oDnUSxH/nKj8NQcGN6ukvp3kQKU3Du5lpPX+MkqWU+ARoEa
	LFsH7WGQBeEi7W7MzX6PwvIYisQaSv55Y6JQhepGUAuxsbWFe09MX1LANLGMG2aA1ILhCXYQwoy
	Icdr55bILyzKTfa2lvvN5h1JsSRs9SlVcRg/nTegW3ndPy/Pns8YjFWuQMcRZWZ3Gg8fOR/I/6h
	Hnm3hi61XdvB3dTJYOuZUuiL2W+UKl+p5+9U6CfFFLkLcoaBg6ubwM0cdkyvCREEi670uHFyf/1
	B11IO5kCzAZ+/MYsoAzoyZJyfjHT7JuUiWNXdfIakoPNf1uc57aBEXSlh4mVpX+erkvbeMWREDk
	94+ENnhKp8XuaPmtxzSXowFVLDJ62GrA31xEV33wMziRpQrLbKbrSzm8R+g0TK0gjzhNTSGQ06N
	eHZTnRrdnefuVIqOjSzFUtnfpvDeF16yThokooZs88otPTCwlzs=
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr11047995a91.7.1798556730544;
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:30 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ludovic Desroches <ludovic.desroches@microchip.com>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 05/29] dmaengine: at_xdmac: move irq bottom half to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:37 -0800
Message-ID: <c6268e796f7f9db36318c964adec623d9084b4f2.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/at_xdmac.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/at_xdmac.c b/drivers/dma/at_xdmac.c
index 3e83883cc17de..8d742101586f9 100644
--- a/drivers/dma/at_xdmac.c
+++ b/drivers/dma/at_xdmac.c
@@ -228,7 +228,6 @@ struct at_xdmac_chan {
 	u32				save_cndc;
 	u32				irq_status;
 	unsigned long			status;
-	struct tasklet_struct		tasklet;
 	struct dma_slave_config		sconfig;
 
 	spinlock_t			lock;
@@ -1754,9 +1753,9 @@ static void at_xdmac_handle_error(struct at_xdmac_chan *atchan)
 	/* Then continue with usual descriptor management */
 }
 
-static void at_xdmac_tasklet(struct tasklet_struct *t)
+static void at_xdmac_tasklet(struct dma_chan *chan)
 {
-	struct at_xdmac_chan	*atchan = from_tasklet(atchan, t, tasklet);
+	struct at_xdmac_chan	*atchan = to_at_xdmac_chan(chan);
 	struct at_xdmac		*atxdmac = to_at_xdmac(atchan->chan.device);
 	struct at_xdmac_desc	*desc;
 	struct dma_async_tx_descriptor *txd;
@@ -1860,7 +1859,7 @@ static irqreturn_t at_xdmac_interrupt(int irq, void *dev_id)
 			if (atchan->irq_status & (AT_XDMAC_CIS_RBEIS | AT_XDMAC_CIS_WBEIS))
 				at_xdmac_write(atxdmac, AT_XDMAC_GD, atchan->mask);
 
-			tasklet_schedule(&atchan->tasklet);
+			dmaengine_schedule_bh(&atchan->chan);
 			ret = IRQ_HANDLED;
 		}
 
@@ -2312,7 +2311,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		return PTR_ERR(atxdmac->clk);
 	}
 
-	/* Do not use dev res to prevent races with tasklet */
+	/* Do not use devm resources to prevent races with the BH worker */
 	ret = request_irq(atxdmac->irq, at_xdmac_interrupt, 0, "at_xdmac", atxdmac);
 	if (ret) {
 		dev_err(&pdev->dev, "can't request irq\n");
@@ -2392,7 +2391,7 @@ static int at_xdmac_probe(struct platform_device *pdev)
 		spin_lock_init(&atchan->lock);
 		INIT_LIST_HEAD(&atchan->xfers_list);
 		INIT_LIST_HEAD(&atchan->free_descs_list);
-		tasklet_setup(&atchan->tasklet, at_xdmac_tasklet);
+		dmaengine_init_bh(&atchan->chan, at_xdmac_tasklet);
 
 		/* Clear pending interrupts. */
 		while (at_xdmac_chan_read(atchan, AT_XDMAC_CIS))
@@ -2453,7 +2452,7 @@ static void at_xdmac_remove(struct platform_device *pdev)
 	for (i = 0; i < atxdmac->dma.chancnt; i++) {
 		struct at_xdmac_chan *atchan = &atxdmac->chan[i];
 
-		tasklet_kill(&atchan->tasklet);
+		dmaengine_kill_bh(&atchan->chan);
 		at_xdmac_free_chan_resources(&atchan->chan);
 	}
 }
-- 
2.43.0

