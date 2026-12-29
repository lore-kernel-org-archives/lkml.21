Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556754;
	b=YJb172xG67V3LVMKCadhxzv62ykOQLLJTKe21k6vW9xI90qt7qJExzoiRemR1QIFMwgs
	 UbC+lMTTn4s32cZa7ZbJwCPul+YFW3n4/Jf5ckPnaJzFHfPxPS7aUl8yLKywTguNye0B2
	 Y7POQTHSEti96eao921l1fEkF3olQuoRpNRedhA0yoeGCxjT+OfgO7p8Fw6kC02iUpO/2
	 Eg9NNuPS+GxkfaxYIMf0pzpLfyWFyvrGO8MfDFeUoAcE+4a0kPlDAa7C3anx2lomR7/BH
	 KfjjDux/8amw4B2KVQton5UPEJNjb9BDU+EloG5Qk/rUnI2uyWIm6S4WkctenRb+Xlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
	b=ivsX2CKQTGGfOp8cLTU19PFBE08KGifREloO5RN7iUvJSx+MorDdfdb9Xx1C4as+oip1
	 ttXsfRksx/AsTFqCfWt6epTSPxQ6UC9f1qoo31L3hHJaVYKiiNxmWgBGH8njlgIxkIPOT
	 EJLqTczW3nHcIxkMUZAfUjJtAijVFj1hQw0ZdfCivtaKDkl0ZerVUI78mg65ROWQ38arP
	 3NqryJZ5+hwem5P/548WRiT3cdy9kCdKGSYOqLCmKAvKrKGsPYasfwv9/XDHdN6JQUwG6
	 zDf87Y3vIj7badwXa+crRrQ0845U4GP5cgZwo+EqmiDXWlS9i9vNbDK+uAnON2i50cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SVURmt7/";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE951606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE951606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVURmt7/
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so766515a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556753; x=1799161553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
        b=SVURmt7/vCpYO8Xz4L2G8ppKWe2nUwCarWq+XTdmhiSy/40dSj76lMgjXZDpy+UnHe
         z9qjwqrSkmoPPnu7x0lnBRQb3QZCvzsBSp/FOLtKkfy2l6XzmP3vbe58vJuVVKw9Ehkk
         GKJhNcUUICpu2N1cw8DONDrir30gJSq7FRmHXCjqYESPYhPspdyi/G35FQ3OqWeH9GdH
         Ug/pqOim4TcXL6zciz1+SNhymxHNFFKzA4TvukpB1VW5VtthkEcklvcN+yUWoRL+90dR
         2HNYzrljaQCj7FQ4cUfDi7tkANts70EX6kURux0dPY+DeFPxkXdCJmuMYdbYLDBmMzDp
         tPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556753; x=1799161553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
        b=bUoNmE2Q3IrMmCUL6eetHAS3A2hv4QGf57q0e2hE72P8LT8qT54Kc3jTlkAk15F8Ct
         9GgGir739JjGiwiygxF/fSp/fsoZPK38u2biXEgilqb3MTDItina2oQySbh7GGstC8D8
         ojMxa7WQlo6qdiaB6jRsXUA69ZazGgoSq2l5mhFQ1P4qqrHildQSm6ClYs3bVVUG0fuz
         m4Aes5GHwyDg+U9G6PgQ9bSRDuZhGub9HF4whgPWpXoK7Y7rO6stAx/7Lo8m+UsJ+ZYk
         QWgKe0BfvLKvix2oymgbMJxe09Kceh/K5C+tIRQLU+TTMqgGkOVTEtEtyqLbemuj1r2B
         AGTA==
X-Forwarded-Encrypted: i=1; AL+hErE+F4sy/NI8FbmYlKprAnT07TrhBdk64+ffzL6mXSpqeL3Ba/LpmGZZYXq5teONkR0xP5IPid8QMvx7hF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0lWhU0+SumkkEMGb3473xDISAYUUa1Q+6G8uujp6HI4Oz14ef
	A2miztdJec6UVj4UpKi+N9FkEdcDm8GZybuDVWaHpbKfA7/Xv1gfieyp
X-Gm-Gg: AZFdTZdFIvhBD/upQ5ePfn9+YgFttETu/gcK6j+4NAzwhgo16hHtXqXtz4akW2nHLLZ
	4nyE+fJy9YLFhN8NorqdMji2+FKzxOjCWn1ksArMkb+1VeHSsVWuOlDi5agyO/r8W5mXXNass1M
	ImstiWjSsjfjGaJKKI7e8qCPW6hwb4D2N6ysLgfOJsHjMgM3w5J6qAThrD7c/MpVCrVLEnhcC0G
	CpGe22TWdyadlUOjo0HOQCZbcFfUOpWhnhfeWIIET7IAezmLdW3xETmfHIs7+3xiAiBRhGyQpvT
	zjYEcScw5ThXjkEBvI7qyRXHV8j4LDT4r9vFwni14hlhqMGkg4VRf0IZGiFu4vE1uOSzEdnxAC2
	izYTOxp/zvjFbI2/MNTrrCNYjKkaPcUYhZHG9acoa/C9lXiIQpT7MCVtRT5nDgMwwJI9abiGEMH
	N8nmoLSpDWEIOZLv8WdV4IdLOvvXWT4hpZTzT/kDJpPhws39UfVno+tJDxqm56Clir4CTslvC+Q
	dArUK0xl3WFRV0jA1FTxmQh7NwpQIhu7wiYXu0HoYLxen+PDtCTZwmuHrOhd3RhkiUq013LYRpF
	Zv+wZSmQAjQaBDikIn2fyrmJRhyZalX/0XdVVeu74yoyU06lMhg=
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr18468233a91.30.1798556753096;
        Tue, 29 Dec 2026 07:05:53 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:52 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 11/29] dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
Date: Tue, 29 Dec 2026 07:03:43 -0800
Message-ID: <dc45d7bcfedb66c827c0cea3515379b603c831e2.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/mmp_pdma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 8abd24e2ffc74..1ffe9d2ea8979 100644
--- a/drivers/dma/mmp_pdma.c
+++ b/drivers/dma/mmp_pdma.c
@@ -115,7 +115,6 @@ struct mmp_pdma_chan {
 						 * is in cyclic mode */
 
 	/* channel's basic info */
-	struct tasklet_struct tasklet;
 	u32 dcmd;
 	u32 drcmr;
 	u32 dev_addr;
@@ -373,7 +372,7 @@ static irqreturn_t mmp_pdma_chan_handler(int irq, void *dev_id)
 	if (clear_chan_irq(phy) != 0)
 		return IRQ_NONE;
 
-	tasklet_schedule(&phy->vchan->tasklet);
+	dmaengine_schedule_bh(&phy->vchan->chan);
 	return IRQ_HANDLED;
 }
 
@@ -1045,13 +1044,11 @@ static void mmp_pdma_issue_pending(struct dma_chan *dchan)
 }
 
 /*
- * dma_do_tasklet
- * Do call back
- * Start pending list
+ * dma_do_tasklet - BH worker to process completions and kick pending work
  */
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_pdma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct mmp_pdma_chan *chan = to_mmp_pdma_chan(c);
 	struct mmp_pdma_desc_sw *desc, *_desc;
 	LIST_HEAD(chain_cleanup);
 	unsigned long flags;
@@ -1168,7 +1165,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_device *pdev, int idx, int irq)
 	spin_lock_init(&chan->desc_lock);
 	chan->dev = pdev->dev;
 	chan->chan.device = &pdev->device;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->chan, dma_do_tasklet);
 	INIT_LIST_HEAD(&chan->chain_pending);
 	INIT_LIST_HEAD(&chan->chain_running);
 
-- 
2.43.0

