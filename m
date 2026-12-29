Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556763;
	b=XEEcoCD8+qWpOp5qayzCCisnRc6m77QxMiuAehlMOHqQjx/91VVI1EqSfRIWX24ibCSu
	 WtlBnPMCssV1KI2CdNk39g33E6pa1DzZ2hLHxFV6sBhheDRENgFfpGRkspx5DHEvqrkyo
	 jRoprl2PERlKNYuZzatdXsp4PqOFTxSvYPvhp5fKoHrin9/DA3xSurhY6HRXmzRvCjabr
	 l3UFnVk/WcjJ0qn0Hlodm3NNQ5MdOEJRx5yxsUeHIZuzP2fuInTp2pCkUPWthdDLLlTjL
	 8S/boJTbIYb5mXSbPsdpWssz3m+CClQ5dsRs2jkTf1h9+jqtsRZx05KvAZbFqiyFe/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
	b=Pnc1NCHh53K3Rhl6B2trB/FRn032X79KcU8hR65ilpnjihRFBLEnnieG6kFvhVpfPdec
	 xkUtPM1lAL+CtHaWFBGKXYhiZHowHEvMg1nkPO0sZJ0Mv6TwSMYrNSdkDbEtcMze+KdQ1
	 hBI0nsOxqQJg99gCQe/J+0bLgZIUJBXxifyXpYfl8vH0kyJZcPLJ/hRc2kroNcTdU4qLm
	 t9Z+arVTbewFPNptsHIIo1Vcw2yYE0CwJ4WNM2lSPPPKcUF8XDS2M6CImkY26CgdVAkqp
	 +CWX8tom3yWMoLbxn4OGJiqLamuzYEPlot7sYDuv+gbjGKFKPgeAVAC0/AhzfLJMRWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDtPY76;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC0D606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC0D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdDtPY76
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bca87acdd7so864282a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556763; x=1799161563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
        b=xdDtPY76KN4tme/urQ6/XtrU+e8kMeUezcjfbTkMNM4ALB8x4z7giqR9PiCzwTeoP1
         WITAhbDDQNrGdrAILliDHaQTRntGhLLFwxPTnw+00q6IEhZOb96ahSCbFhbKAO4T/pqA
         AI3LSXsTqoNCyhlfXU6ogUYvBf8WY4xj8C4z7rb9d9HVx9OseEeLhrKV/76gy1pDQf23
         3rGnWNQub7fYHs4XlF7xg6v9b/YBlpuLE/s3+RaOFeiqV98zZA1OecRWrTBZOCmmu/jd
         lMrjVAsN3SpLskvnCa/pSLN0VgzDY1fiuWZ1RoQIa+lA3ZlNa/KRf/SkA+tU+l4F7noU
         uk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556763; x=1799161563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BO2r/i6achQN5XrWTBVKZms30iwbFHRNKCR7Nnx8pVE=;
        b=u8musLRZARkA3MQaimulM9Sm1HkRoHaLfPr6FSzBxr62Ef12aNqosExn4mr00COJKM
         hT9hODV9eOsrDvXMMMkUITaVRk4XJYisjP63atY06LwFgY3NPN78bVbKUKlWi6UITUPd
         uD87dRBtSxMhd2q4rWoVtBW2kOKDh5fehhxOWkJl9/8UZsVgsxenA1pT/2YJUTHVppBF
         UkMl3G+PYQQnHSyI7LdzGD5hQ/eWFB+b44jEfjfPIdjus0VEiiEGxlzL/5D2ZTP8KAyo
         YvYzhYg3mi4E8uVJfGQWSbne66m7xTwpiNSJtMFcK8jq/fANKHX+27REw5AGvlzxlwOf
         BMBg==
X-Forwarded-Encrypted: i=1; AL+hErFbub+tqPRBIY+EY81iV9NHr7Mkz6JTCrxSZgMEbxtsXuOk0il9KpUflCdcfKN/547S4GWArA4y9p+e4rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnE/LiPpQn/pCwH4kaddzb1nq0HqjzyQzaYtuZfdcX65R/Bqpe
	U+NfNWAAC4SNg3U3sDbJ1FTfkMJBRFQE/i6xy5k6mUldekP89kMOyx/6H1Ss4Q==
X-Gm-Gg: AZFdTZeWrnPPs40lj0Jsr8XrvDw9BvnZCNn1NBy6xfn9+t1RvSmxYZqf3IGNavwzLQk
	DDuMnk0BHcfZl0RWFrZzUqimR+OgUfV53FPBSTbqU3R9ziBTh68dx/z473FY3ZVf6wfvfgOvPfU
	6HC3A2ByJIZbmbRPLuL1kD07fiNWbkA9PEH1/f0eogwuROnG1gRCPrAwD1rUE4WGngAWCoIpZXZ
	MWeYpSi10FRbybqKiGxTzhpJXq6jx2D2icSjCOy8VUtYQmp+OH9L59vL68jyQYXU5Jz30sfJFhp
	79PYOtqKTSf90WNS0NWEKNKg64lLBonqhqve/sAdHYwv+QTsODkFEpbH4uRzkQXoDROrySrkdW4
	ZatCx04XmlHH5dzP83ZxHlGr695GaSdT+N60xzSZjhkKXv9oRlHTvd+o4Ior8748mlG5XTt9Zm4
	HgUZt8wybuhzayaSMveMj6DKiqyblWLqE9D3zaHn5MdrIYw54yrlMm4yNdheeE7moUprlGcUuWP
	t4hN0KBIsm6KQAaZEWyx8gbxpwgJV26cl2FfKiAHiYLJnEIJ9RgGdZ9Ll+BHfIt3MTdeYF3r5zN
	5Bbq8B0js+uxLdabw2IZaEoLkQa9MoyIRyjHS3N2yneINf8LdiE=
X-Received: by 2002:a17:90b:39a5:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3bbbb7b4640mr12525801a91.30.1798556762708;
        Tue, 29 Dec 2026 07:06:02 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:02 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 15/29] dmaengine: nbpfaxi: switch callbacks to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:47 -0800
Message-ID: <b04b5c7add88b51df07320d18dff6e17d4980362.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/nbpfaxi.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/nbpfaxi.c b/drivers/dma/nbpfaxi.c
index 744cd14d78725..cba397360f0f7 100644
--- a/drivers/dma/nbpfaxi.c
+++ b/drivers/dma/nbpfaxi.c
@@ -174,7 +174,6 @@ struct nbpf_desc_page {
 /**
  * struct nbpf_channel - one DMAC channel
  * @dma_chan:	standard dmaengine channel object
- * @tasklet:	channel specific tasklet used for callbacks
  * @base:	register address base
  * @nbpf:	DMAC
  * @name:	IRQ name
@@ -200,7 +199,6 @@ struct nbpf_desc_page {
  */
 struct nbpf_channel {
 	struct dma_chan dma_chan;
-	struct tasklet_struct tasklet;
 	void __iomem *base;
 	struct nbpf_device *nbpf;
 	char name[16];
@@ -1125,9 +1123,10 @@ static struct dma_chan *nbpf_of_xlate(struct of_phandle_args *dma_spec,
 	return dchan;
 }
 
-static void nbpf_chan_tasklet(struct tasklet_struct *t)
+static void nbpf_chan_tasklet(struct dma_chan *c)
 {
-	struct nbpf_channel *chan = from_tasklet(chan, t, tasklet);
+	struct nbpf_channel *chan = container_of(c, struct nbpf_channel,
+						 dma_chan);
 	struct nbpf_desc *desc, *tmp;
 	struct dmaengine_desc_callback cb;
 
@@ -1228,7 +1227,7 @@ static irqreturn_t nbpf_chan_irq(int irq, void *dev)
 	spin_unlock(&chan->lock);
 
 	if (bh)
-		tasklet_schedule(&chan->tasklet);
+		dmaengine_schedule_bh(&chan->dma_chan);
 
 	return ret;
 }
@@ -1272,7 +1271,7 @@ static int nbpf_chan_probe(struct nbpf_device *nbpf, int n)
 
 	snprintf(chan->name, sizeof(chan->name), "nbpf %d", n);
 
-	tasklet_setup(&chan->tasklet, nbpf_chan_tasklet);
+	dmaengine_init_bh(&chan->dma_chan, nbpf_chan_tasklet);
 	ret = devm_request_irq(dma_dev->dev, chan->irq,
 			nbpf_chan_irq, IRQF_SHARED,
 			chan->name, chan);
@@ -1478,7 +1477,7 @@ static void nbpf_remove(struct platform_device *pdev)
 
 		devm_free_irq(&pdev->dev, chan->irq, chan);
 
-		tasklet_kill(&chan->tasklet);
+		dmaengine_kill_bh(&chan->dma_chan);
 	}
 
 	of_dma_controller_free(pdev->dev.of_node);
-- 
2.43.0

