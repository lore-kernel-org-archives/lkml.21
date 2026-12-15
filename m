Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375357;
	b=XXlJWFznuUK3ppRI/XSKcRp+9zJDN0RnEqmsZOhyqWfUou29LhwerVqrESk6OnptcSBC
	 YDGwIqpGiQpNdCKs4086JqFxwiowuVtZEae32dIM2xk+Al7ZZ7sWSJcoNy0hwR3XEeK9s
	 /Q+crGKX4XOw8tmeIrJQfB34EajtsANxfGYYu1O7u8UBBV0uquR8tqb/VV5cN359OlnzF
	 jdN/29Bt471trnSfL/9fqQGClXtGPfOOU2Anyr/ej2v9J4cBDoNL4a8R6gnpAqvOHyiRl
	 HTSjr6/HaijP2wkc/jOvFV7cJidmxuIdOdNLwXxgeMXiQgJPfCfuvjYzsI9jjJNoWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
	b=bbgC7KCPnkrfJxt37r5N4/LKykTGWxywe9GHn+xnNj5xVDnXHCExFrzQhGYE0F9LRMAq
	 6lH7E0SD5jkZgVuzRR4iyp2f16y0m2oFq+Stf7R1E5lasmwwelrwcRtrIS71Cv8rCvfw5
	 b0ZLFRgqzxPsvkJ2l3blVf1N5+dGrSztTGA1TCWBv6ud04DiwMSwd+CGgfdcXfdnwZzcl
	 Kb1J6niD5Mar0QfX26tJytoodEfkx1V4UzwAWbOcn+uDjUNZTdkUfeVjBWoIxl6+y+RC/
	 +Fb4//xi+/rB4Zg8BFZbbFqcqTOUk2gd4KhYA3STSdsH3LtK+frOpRwhtRLGxvVta2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk6Kd7rt;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10859606A69E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10859606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jk6Kd7rt
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4f14642adb4so785752b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375356; x=1797980156; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=jk6Kd7rtoJ07qlqCZp2wKVTxLGyte5fEMSqa024BNqdVUvKcRzCpDaVEcYilM9cCAL
         xgYKT/QpTjUDAe+RuKa9NWBYEOS5EBhgJOepWnTCT7V3lOJlPqHmugjxINtibfz95KpN
         tmlVbFhx6stKdhEtrYGy5d4oWC2QYeh3peytMQfbsG2B/XZnNQv5Arqh0tnXoUDQ9fjS
         RDtZhSCrxbGdNgyUaV61UN2Aq+kibTove0gmzdlBbCXD+E7LewKlecbZ2RZWptSNi5L7
         nxzLHQlsBJ+qVgjHVNU+LAow0behXQOgYxo2RmcfUXwgmO6kFxnR2NdjNDTCXP2rA3vS
         Y2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375356; x=1797980156;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEe7lEJGLbt8svv3dmKV8i8y0xx59CMAK/Rvgx5BxhM=;
        b=JqOb4+HLd2Np+s4B1+hB4l+vVl5aXS33IzCF4b/TpK9s1l7Bd7g0TUWEisTjg2e8ak
         DH+NtGWkRjv0D01V/8xp8jHEQOtFOnA0LqZwz5K7Jq1CVP4rDn/Ay5vI41oTvzvUG/5a
         4eUbIOcw9OCJTBL1SUh2pR9foszN72wgMMnJ0Kr3CDj/tnb32yM6l/N3hEcCa8Uh6rU2
         m1E65JkQOY6wa/MTrkSbpinnapSMKX+0aeBBDNpZAnwLwsRE40ssOoZYi/n8Apbnn16F
         mNs8Wcik+3DFG3DB3VmtjiRLzKxAh9Lc4OxsmQ33kFRdSXFWk2frssgk9r24TCUoGwtF
         0OxA==
X-Forwarded-Encrypted: i=1; AL+hErHa5DyeBboEjokfUOPMxZT38XYlp0BW+KQ4OcPPtqm2nQKI5p6OTlB8paf47UTK589V8WnDm0a1csPwgmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaJoNBrzfuv/erTqZT8qpPnFHyp3yaqRKlZqFmk+idUrv3V3X/
	xgVYXNkWYsRXyvw3dBgVF9F2zVCNTHi094NSupdY+b0S7fkXMiwJgLDS
X-Gm-Gg: AZFdTZexQOzlH0DkUmUW019l+EMGDsDNbm+V3obEKd3GHvTwsLK/EUEv828jWrJUliW
	UUtFwZ7air8ACE1+M/JjOJRnlrP/nWE+rq9MtPuI52yf/Gs+PnrbqMCciz3+iGJUC5i3pq19O14
	Bv+Yt5c5maH7MrByjIDCcT+92Z9e1CRrQLVRSAZEKbeATthbXtRHAlqFqWOkKq58+TM9UMT54aQ
	p0XJwyayIC50Xi6wiV/4Jaqz6PwVd4FoBJxVrpRf+YgqX3K7Zyv9MZ6Ziier3tsNug6qu8yDuVQ
	oIkHk+mDIOnIKqdIVF7he2ER1/y/KEYnH6Upn/cGwhHCVyRK45qxkUFxzKyKLoZ1+5dBcQkdxLW
	Z1u6OjrvXQByt0Wkb/6HG28b+bXKeRpI4C9Gt7VyFmFsVbLBra8zGhy60DsN9TtDKyG/SunDS87
	ni4B7mE4fwAfET/+WCVQjOBB7lWZtjf146iE9dS6rBblk2Sz7DE2kaLq0iswndFvxXur0hbFiP4
	Ksxg59fKX9Kdp4cgPlUOT6867syIGo3yq1jSvaFASGMpSJXD/Jx6IMkbpuWHvGyKV7BTCpXodnB
	wO54z5+fOHZEpfxnw0K0cuIK06PkpVcnRUP9H0yNRd29Q9oKkFthLInWUf3A1gqmk/vRFTloa9j
	++LqYe6ozhCov8z9h0SOYZPSEMoQiCoNk3qZlyssmFD9c+6/oHTJe29dvLtByOb2czmwAyty+LU
	m4tmqI9ZwLS2uLd+Xlm6wSi37tDAR5jekU3H2Js6WjGPF6mXEEuA98yj8Jt5y/rSWi2R6iqITNO
	ik0qLvvDHTl9szaNFxwa5J++w==
X-Received: by 2002:a05:6808:3198:b0:573:8745:a983 with SMTP id 5614622812f47-581f1e3c289mr1267852b6e.27.1797375356042;
        Tue, 15 Dec 2026 14:55:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:44 -0700
Subject: [PATCH v4 5/8] dmaengine: sun4i: serialize IRQ handling with
 channel termination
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-5-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

An interrupt racing with termination can access a detached transfer.
The half-transfer path reads the contract without locking, and the
end-transfer path looks it up before taking the virtual channel lock.
Termination also samples the physical channel before taking that lock
and drops it between collecting descriptors and stopping the channel.

Hold the virtual channel lock while stopping the physical channel and
detaching the transfer. Take the same lock for both interrupt sources
and check that the virtual channel still owns the physical channel
and has work in progress before accessing the contract.

For cyclic audio transfers that pair two periods, the IRQ handler now
takes the lock twice per pair instead of once. A half-transfer callback
can therefore be delayed by a concurrent PCM position query. Caching
the cyclic residue avoids the list walk, but the query still reads the
hardware byte count under the lock. Taking the lock prevents
termination from detaching the transfer between the ownership check
and callback publication.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 390d9943434c..d811feb5dd39 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -973,13 +973,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	LIST_HEAD(head);
 	unsigned long flags;
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
-	vchan_get_all_descriptors(&vchan->vc, &head);
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	pchan = vchan->pchan;
 
 	/*
 	 * Clearing the configuration register will halt the pchan. Interrupts
@@ -994,10 +993,12 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 		release_pchan(priv, pchan);
 	}
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
 	/* Clear these so the vchan is usable again */
 	vchan->processing = NULL;
 	vchan->pchan = NULL;
+	vchan->contract = NULL;
+
+	vchan_get_all_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	vchan_dma_desc_free_list(&vchan->vc, &head);
@@ -1138,6 +1139,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
+
+		spin_lock(&vchan->vc.lock);
+		if (vchan->pchan != pchan || !vchan->processing) {
+			spin_unlock(&vchan->vc.lock);
+			continue;
+		}
 		contract = vchan->contract;
 
 		/*
@@ -1145,8 +1152,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 		 * interrupt (odd bit)
 		 */
 		if (bit & 1) {
-			spin_lock(&vchan->vc.lock);
-
 			/*
 			 * Move the promise into the completed list now that
 			 * we're done with it
@@ -1180,8 +1185,6 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				disableirqs |= BIT(bit);
 				release_pchan(priv, pchan);
 			}
-
-			spin_unlock(&vchan->vc.lock);
 		} else {
 			/* Half done interrupt */
 			if (contract->is_cyclic)
@@ -1189,6 +1192,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 			else
 				disableirqs |= BIT(bit);
 		}
+		spin_unlock(&vchan->vc.lock);
 	}
 
 	/* Disable the IRQs for events we handled */

-- 
2.53.0

