Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743334;
	b=ETdth6NoKTAOKaeiKvcjmq4jsGqaxIpK1K38IaT/5LluqDcJFjvtBpX31/rTB4nCATLe
	 nNQcc1NWLTt/LIsS68e1yanaWe6ctlbH6WemNLzg3ELv4n1x1Fwwek4lVT7xjaJR88Y/A
	 ZWx7b/dZshQK7nTUuLKmlZm5TUhxJ18oP10K/BCCrb+BBwcgsNx+sJbUHr1FmsbYBl8qA
	 Gm0wIIH/gqmHNzLsMEvJ0WSE4VBvEbqnr2JUmYEw/jW3ifSGDwFgLvKx59hjM4PTnhvv7
	 u5xwNKJn4erOJ97Y9Jpo4yvtdLZe8/I9l892akj4EG0/xWHAWtC/SSFRg3xakYC70Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
	b=EGF8nQ4FVEpMToMQh8aFBhkeXE1In/p2iLcPNu+2N9HGmy0k281l2cZGUk4yqwoojm83
	 i41LucrmsDf5ww30bJC8cOeP1o3/2aZkUSwRdKRCrE65JhCr4C74RUMKrX2og1hSB5LZZ
	 JZnkmf4h6Om7x9RLv8y9eDBplDDuAowusQsrEfoyz/jtggiL4ixXgbE7g7muDmctY8GL+
	 yVamkC3UArsY/bR+wLU0CZU2EuoeYXhXA3Fyf5//6DR5t4VttDlvbzfub2mp2GGEGf+UZ
	 1UmPCB24RnM0fPRech1fK321RhUD7X9h0paDwDVtcwrtUhCbR3Md3oJXs3CLJYI4tsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxYrQPVD;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E6D606A681
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E6D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxYrQPVD
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso535504b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743334; x=1797348134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
        b=nxYrQPVD/ttb1daevnEn/lw1mxEXQXNMPdxzWDBvI0302Wc+jR9s6cqXyCLxz/KZkI
         y5SZ08bK87BAeFZHHkAiTLQYBqyOnMmzcDs93V3y3JBtgDTsSZUn0Y7PoEwO+RGxMJB4
         ZmgHJepvUBl2W4ZO1cSKWqD00fCcgkdU4Dbie/klr9F1a5nNb7mJlledxgbHufs0TQa/
         f31ep9COfV3Y5k8HZNTcUg5xwkPXfj+fgDTRvVUba4AqLaDtWgdFopweFFOhmnRNDWOQ
         4X/fj0QbbR+hnTrY97qVaBP13fDbDqYd+1BzY1WZiOMh3Eb5JnvAMUwqY1AsF20oVLq/
         WTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743334; x=1797348134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uNSPCKG+sTSm3O+11tmnMi4I7ju6o/ZURGmAul+Eez0=;
        b=cMnB71x2wgx/SJX+vfkYu7Wzxcn1IOS5uBNknLOkXCb/ujwRfUMnudjUWgkL5VJLdB
         EKmaKCH8PPoDZP2hJNhjVuItRhb9nUrUMU4CJ3R7GW2QDpO/vfmOOanv9/Lxaqq41Oa1
         90tAys/piOsYDz0RjtRU4jZJd+6SrQMlc9egs6RWvK7CnH9Q5O+M/bHB3t5ox31oPGuG
         qHV21RJ9KispA5apfv/OMoEeNXWRup4F0puUb5JdqhoTDOXpEdS0KsYrh4QBHwmG1co7
         1j1AtWhicdxxglX/YC3kuKj0MStX+SU36rrJzEPJwxpdONY1v97QAoYpqI1CcBRHQAO5
         jtAw==
X-Forwarded-Encrypted: i=1; AL+hErGTpKuQWhZOiE0cEnWQ1pdWv/y0eQRCRlasVnfN6kn2FXLg9zn7uZH/K6D+FafGDi+FVQNfboCt47GiF0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGulHlwXLmTpUxKTqIP5XBR25K7eIptj3OmTH4X4jro94F4RCF9
	uX/Pj33XgZ8ME8FAG4usKoqSYHzhTuelqITKG49UPZc40hdVsBskmWVx8tJLwA==
X-Gm-Gg: AZFdTZcA5d9Ycw72Sqak39vpr5tYYvdt/Xt7aXuU/9BMzSwoKU8Lqo/5CheskRPAjaS
	XyjHOiykB6+PQOLG6jBGtUEoltn7qYult9wNFsVr1tQo3Trft7GjCzg+QIHtZgYBJ9vT7AD6E8E
	3Se7oUefZTSOsAqzRBgyNca59eNtM679V1wdOBeHuj5X3M9+N+jNj0wZIda5GObbJaVj3be2Zsr
	3BBWRKWpuHm5V1kCBshcV6IE9770j4VmPSxVMiBdVD3XL5JH9fEs6MA11GTE9R4xvCEr9pMaF28
	URE3gCJJ626I1mpffgK46tKSR0o5qmyHRo9/oyW4VR0XQkHfEEC5qFekna/iM41lybzwX2m/xMc
	7qSDUCeyM3mXgeY2l+a0HE/0IpgAQN8EnRv4pXiK8HwwmyG1bn5EHuUXX/2zkhvW823HuaQEti0
	tuwaL2WcUFV0wYQHNqttbhxW14PE5mMlwO2vBEen/EbZ2/dlbrbjmUdTU5QTLYllwAhPG6qE+sh
	bI4gnKJ4bVcW8JfKX+bBC0fzCYvfX+ccioG/W2R58+gb3V0pTR/lOLTq1HElhgfrlyRZ+mjFyUz
	cI5wjCekzdnqiiM5CQmge0ctlxQuJvc=
X-Received: by 2002:a17:90b:4c50:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b5e06d58c2mr12542976a91.48.1796743333671;
        Tue, 08 Dec 2026 07:22:13 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:13 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 16/30] dmaengine: pch_dma: convert tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:33 -0800
Message-ID: <5b54600354d5358cbe3cfbcb0e26737eaab38916.1796741956.git.allen.lkml@gmail.com>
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
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/pch_dma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
index 88baf7ffec375..28d5e25d904ba 100644
--- a/drivers/dma/pch_dma.c
+++ b/drivers/dma/pch_dma.c
@@ -91,7 +91,6 @@ struct pch_dma_chan {
 	struct dma_chan		chan;
 	void __iomem *membase;
 	enum dma_transfer_direction dir;
-	struct tasklet_struct	tasklet;
 	unsigned long		err_status;
 
 	spinlock_t		lock;
@@ -660,9 +659,10 @@ static int pd_device_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
-static void pdc_tasklet(struct tasklet_struct *t)
+static void pdc_tasklet(struct dma_chan *c)
 {
-	struct pch_dma_chan *pd_chan = from_tasklet(pd_chan, t, tasklet);
+	struct pch_dma_chan *pd_chan = container_of(c, struct pch_dma_chan,
+						    chan);
 	unsigned long flags;
 
 	if (!pdc_is_idle(pd_chan)) {
@@ -702,7 +702,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts0 & DMA_STATUS0_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				dmaengine_schedule_bh(&pd_chan->chan);
 				ret0 = IRQ_HANDLED;
 			}
 		} else {
@@ -710,7 +710,7 @@ static irqreturn_t pd_irq(int irq, void *devid)
 				if (sts2 & DMA_STATUS2_ERR(i))
 					set_bit(0, &pd_chan->err_status);
 
-				tasklet_schedule(&pd_chan->tasklet);
+				dmaengine_schedule_bh(&pd_chan->chan);
 				ret2 = IRQ_HANDLED;
 			}
 		}
@@ -872,7 +872,7 @@ static int pch_dma_probe(struct pci_dev *pdev,
 		INIT_LIST_HEAD(&pd_chan->queue);
 		INIT_LIST_HEAD(&pd_chan->free_list);
 
-		tasklet_setup(&pd_chan->tasklet, pdc_tasklet);
+		dmaengine_init_bh(&pd_chan->chan, pdc_tasklet);
 		list_add_tail(&pd_chan->chan.device_node, &pd->dma.channels);
 	}
 
@@ -925,7 +925,7 @@ static void pch_dma_remove(struct pci_dev *pdev)
 					 device_node) {
 			pd_chan = to_pd_chan(chan);
 
-			tasklet_kill(&pd_chan->tasklet);
+			dmaengine_kill_bh(&pd_chan->chan);
 		}
 
 		dma_pool_destroy(pd->pool);
-- 
2.43.0

