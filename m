Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743307;
	b=N4EJphoN1bZCsVzQbNQbwt0YFKzPKyKNF/lB4q/hL2x9sgEAzhDuzLSYY2hTlQxAEIub
	 7Fya+afVqIGgkNODijtIQEHnYt3sgYNi+7FI0cplJVfQyO69V+s2K92j0PcSoalr3Gk/g
	 jjCPGFdJF0YxynZ3+EpBEOW7DPs66YTtGq9HpYG2v6IrtUmr0o2VD5YypCr6ZJ3VuBLus
	 gvn0ZBLvPY7CwIbgdE1TyePmmAeHp9d5ojqj0IRDxH1yX6XatIn/vzEX1TMXP0b1xwrUW
	 QntKtCPMfznd/hQzs5OuAwABUyDBNuJkM0ZHYORU0kKLNlbJrvhOhty240Qiraju0/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
	b=5pkOT0qZadw2anKJuCzymRkbqQsrTqH61opkDoMSrbVxlicXpbnA5uWQQryP6t98oTVP
	 4+gJhnnUbDDZ9nLaTEcdF4dQCPhnowIkcSl64sFXkeGkVxPebMggVK/IEMdDrYAyUCBWQ
	 LmisjrEp/9zmq5nfSPVCazSMuRIiWEWvQw2vorMrjwTee2Th8ukFsbG5C4HZhSvGyXnhR
	 ZbtYnUmGtbp95tXpT+coNnmvxxV0f1OprxydpcSKlwVjHITvPpZaVbtBKytxe9s1iE3xp
	 PPvPS2bCxU5rRBtJzViZI+J/qPtv61UfGXxny61oc4YnEmV09Zf+2UO8x0Z7MaYAdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRmbI47A;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BC9606A698
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BC9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRmbI47A
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso2902322a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743307; x=1797348107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
        b=aRmbI47AeBan+jJxeOHO/I7A7/FFXLbGBvt3qbni1JkrDw46ABBiWeAVdut7JE8av0
         ycXLDzPiTvGRPZsX8UxCQwpbFiHPw1nRNOmdAYX/57VVmWlipz21hHn6P9uUfObVFu9r
         G+wiQ3Eeoi7wPvTUkMehdWqkfSDVeKQl5KvLReS6e3A8zqHQ0qLIkhFE3b6+hgVNWyXn
         6eAAlMR1boZaqhWQU/mH98mes24LT9GYINGL7cfJtbhrMFvaR87RhFsCtcdA92bawC4C
         lmTV1oQSMU9GxezjyR+QHwSTNIZ2w7vUJpwmy9pAAuVyFi8wPpR3Hue3ACmJ5ifIy6qV
         yG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743307; x=1797348107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/PQq03KrhRTrnndqgw8mhmpA9iP3gbVts9Ezj8yhckI=;
        b=NRLaaDC440ysD8sXxwVTTb6/IpUkL/uAoOZfqkyLa5LIzN6Bjt2Qxa3fwp2wUmNzbI
         2C0blq9bB5H7FPxCbnOWHojvaXm92ACPHG9apaUWh8ydRSeeXb04fBhYZo1Lj5wUQ3jW
         AuBz0qmLpPOza4f7TLC3Wck3Us9jBUAyVObvKuvxE9GXhnzLxj3lNWgQLs1e4mUoSMto
         AnUbm8ZLtLjqBNUViVhE3JXCgf+UbJkJh2ld966pryas3bhD7lb9sH9lW/dOWfWVV95X
         bDBpYGVaQ2KUz5NNnexJUIQDXNa296dYEq7eUq8hYUnugu9AQmZQqpW+EKRicE0sircN
         VehQ==
X-Forwarded-Encrypted: i=1; AL+hErE7uyuqd5KZPOxNYHx2MU869uRsE3CTTf7a2nmFFHA/axjyBvng+Kg3O9gnxM3gLJ5hkqJZSoYYMCrLoYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYg+hm1FoyRVIpRtJ4/VOkDsY+wiVnoYzuQgFjmvYpzWzwbQFe
	ZbnXcNo4a81cpvKKXzslU5lvFmLgV0HPWj42IKcnsVKSmjvQAfTeqcjN
X-Gm-Gg: AZFdTZeLV4F1uL4A4nGsTXsG6DlHJa0kUDpVVrqJP7DPlTXgY3rhUeN9/Sv/Pv8M89V
	anGN4jd8mXaH+Me88kizXLOFO2DGdOrZT8IkkLYh5kEdum1n9n/hKr5IHD4RqdsmG47LQvyvQNH
	Qzgiaa1A0rNlWQ3kdVexz4RTms0MCDNlI98YB8kUWiab0SyrP08W6BFnpUuYcAhgjQQss4+CyqQ
	7MtDPasTEnmnbNA1BMiQoiyoBKsc7sNpyg9buse3L8G/N46y4l8Iix1XX89NmdP95itsfBh1aB8
	Zevd3zKuILlwEmEaD+V5BbP7lXmvckFMkvUDHNJwqV7jdXDmAial6+UxaZpvU80RQNfRvx23KIW
	QqWISaG1DvG3YbpIyfqidzYzUiVa0qhhnFZcwQ6HLAySul2ANXIRDUCkL7oa2uOkFGDVO4Gd+Rf
	Nbs1FkmGoppcjTC6As1TZ9x3obFnAHSVg4mZy5woFkk3MrXZKsFgrevDie2NVdZkQlpcFjs/pYe
	Sl5rmSB5yJdxGEtD1Tce7eeIwaRXVuU819bkQCsmrz5EO0I2GYNdx366JwPdniSFTyrxrOY2U7o
	T+aAbd+/6f3NYf5SuGuPzxCoFTfJ51A=
X-Received: by 2002:a17:90b:4a06:b0:3b4:d22:8601 with SMTP id 98e67ed59e1d1-3b5e063ed41mr13340596a91.23.1796743306740;
        Tue, 08 Dec 2026 07:21:46 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:46 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 08/30] dmaengine: fsl_raid: run completions via dmaengine BH
Date: Tue,  8 Dec 2026 07:19:25 -0800
Message-ID: <be05167a9c9e3c10a5f87964ad394cffd53ef413.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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
---
 drivers/dma/fsl_raid.c | 11 ++++++-----
 drivers/dma/fsl_raid.h |  1 -
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/fsl_raid.c b/drivers/dma/fsl_raid.c
index 9cc289f7129ed..e843f029ad054 100644
--- a/drivers/dma/fsl_raid.c
+++ b/drivers/dma/fsl_raid.c
@@ -155,9 +155,10 @@ static void fsl_re_cleanup_descs(struct fsl_re_chan *re_chan)
 	fsl_re_issue_pending(&re_chan->chan);
 }
 
-static void fsl_re_dequeue(struct tasklet_struct *t)
+static void fsl_re_dequeue(struct dma_chan *chan)
 {
-	struct fsl_re_chan *re_chan = from_tasklet(re_chan, t, irqtask);
+	struct fsl_re_chan *re_chan = container_of(chan, struct fsl_re_chan,
+						   chan);
 	struct fsl_re_desc *desc, *_desc;
 	struct fsl_re_hw_desc *hwdesc;
 	unsigned long flags;
@@ -235,7 +236,7 @@ static irqreturn_t fsl_re_isr(int irq, void *data)
 	/* Clear interrupt */
 	out_be32(&re_chan->jrregs->jr_interrupt_status, FSL_RE_CLR_INTR);
 
-	tasklet_schedule(&re_chan->irqtask);
+	dmaengine_schedule_bh(&re_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -678,7 +679,7 @@ static int fsl_re_chan_probe(struct platform_device *ofdev,
 	snprintf(chan->name, sizeof(chan->name), "re_jr%02d", q);
 
 	chandev = &chan_ofdev->dev;
-	tasklet_setup(&chan->irqtask, fsl_re_dequeue);
+	dmaengine_init_bh(&chan->chan, fsl_re_dequeue);
 
 	ret = request_irq(chan->irq, fsl_re_isr, 0, chan->name, chandev);
 	if (ret) {
@@ -852,7 +853,7 @@ static int fsl_re_probe(struct platform_device *ofdev)
 
 static void fsl_re_remove_chan(struct fsl_re_chan *chan)
 {
-	tasklet_kill(&chan->irqtask);
+	dmaengine_kill_bh(&chan->chan);
 
 	dma_pool_free(chan->re_dev->hw_desc_pool, chan->inb_ring_virt_addr,
 		      chan->inb_phys_addr);
diff --git a/drivers/dma/fsl_raid.h b/drivers/dma/fsl_raid.h
index adbfede330a77..3bc11b12fa37a 100644
--- a/drivers/dma/fsl_raid.h
+++ b/drivers/dma/fsl_raid.h
@@ -275,7 +275,6 @@ struct fsl_re_chan {
 	struct dma_chan chan;
 	struct fsl_re_chan_cfg __iomem *jrregs;
 	int irq;
-	struct tasklet_struct irqtask;
 	u32 alloc_count;
 
 	/* hw descriptor ring for inbound queue*/
-- 
2.43.0

