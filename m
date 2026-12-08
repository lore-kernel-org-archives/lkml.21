Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743369;
	b=txKzlKtA/s9Dqo2VRoF+tkXz4RZY/VSG3Cg1ADutLXOSMZ1qZ3d5NNj35rSU4ZjLZp9R
	 Uneb2Q7ae/B8tc0eNJ9qgMviP7D3BKSoaLVJhP41FoDQfiGj53vSo7tjgvx18uD0TILCZ
	 LjMZcuSRkG4oUpjTqRKsmRzuIc6Ey+JHi2+m0S0KSB/L7eKBLxtlIc4UTGW0LfGyimGrX
	 03HkPRm5+lp9wDI73dWdn3Vxu7VAnMASfdc09gLd9w9LYMrZZQ+Mm0+DB6mytM9yTIWhi
	 OnRhh7nkTHhbEqIy3CcV7weLXkvnPzLZ0D/JYe8MNA33ArCbjybZr3ygnc5xSNPpX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
	b=vsBBClOYOJe/9ODF1OD1JFTsXXQC2l49ecac+zkemMgM7GLsluCvtweBQkylJbf6HjHw
	 65FqzV76FKIsTdYStLFCtsExFG53smumy3N9uWJF6WJEUvU9E7gqba1kUP8XpyY6bDdWA
	 XaYskpU4HdHxmZC3saK0O31gkJKDjZD3tRxkMoRagHpanNY2m3irHAyUka4P3Rob2cW5l
	 D1lFYlQlnm8ARRxp3i6D5XXeYRBedqnaqer1qcgEU464lCSvxCOi5iVs7+r9l06n8X9e6
	 ze1l7eoIndrAsnAsvxmB7/hwkWMMCgTN3WcP6VYTaPjBdyh5zmy1kFlNZwWpDblK6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdi5Ot7U;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32C6606A68A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C32C6606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdi5Ot7U
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso536126b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743368; x=1797348168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=Pdi5Ot7Uxzl29JAuP/KWQvNkdOylV9SDRGtv27cLYxuhB/P5HFSpLNOdtPWbR6zuOv
         5xfaIKLCNkz1y9MONiKgZdqMBZvkYX7QjG7J6bPu+645u+cKcpRIWrBK6KKFibBrHAaV
         R1svuds8M3MRIQaL2IOdfOmJH9a4DnwOSiOWhCZlJGeD5FtBWh6tqdHNfmle7mJR7XBG
         b5Y/T7bQDAqmbg/xqp4l28s/yZqcQXFHKPjBD73f2iL29YwcFRJZerH6fb3pzNdoYSdt
         I8mKj9/5N5pEe8+KOo/3+/wXTWrGFN16vNJwj2AhbJgp7/MofnCDjhmY7xUpF6XByURs
         HgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743368; x=1797348168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=nEQ6BDqnDvmw3GuSaJRt5pRUume0r25G7s7zwoTJWiVt1ZLli2ER4+3ltazL76Dd4O
         OPCHdN/4EBmjywtLvpVbxoxIgGA67sSLNaIkwv/hDiARsDmiKfCBLW7d925HkCIqw/xO
         OfiCyGtjIUW/1oZ65DXjVnp9EckKB3cmYY1JTBBhSV1lziRyP/Cy2Ga8j2kAGEAhAK+l
         AOuKh2+pWA93HCR9Eczu75mY8fOcakNwiOrKw2U24Jz8QNuHYPsrpaA0ZxqHLCMKV6oT
         pSj8y2MNqqoAjl7nO4z6mDycezTlNFxT5uNBhlmuwGFo/HYlVY6snD7B9bWifha+gjMF
         288Q==
X-Forwarded-Encrypted: i=1; AL+hErH6pz3nVMN0hqrv9S4hAsRdn3GEaqrqRkXHNxy87pxsbrCcCkH1eGoGgJ+fldf72aWQ3W3L/nOLvhc6H6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0tNahn+06NhOAzLrmwAGJtKjQ3SyH+fl0b4etYevKULDKWbxJ
	z3HyeICF7kuZGlgkCvo0lqgHlFxCYp0MAHpCabJ+H0aZyJnlG4ZnAebO
X-Gm-Gg: AZFdTZftapDDfOSMCZRty8JhfC1Lr0W/DJmRt4mZClMWNJZT0z3Qjf2zhGwCGDlO3m0
	/pRrov7ZWx2eSdTj8j2VJGuua+EBkx/DnW0JWzoBJ3chtoJgbXuf1K+YSSos4BM7DlfGI0LAaMx
	iaCEpw3CTlGd8DtTjI7TrsdLPuKNSBp9vcNK0XDpuPhw07GTPNq7kFD28SvXDFa2HUVR2SzLwuB
	NocES2S8VvCxiFAHH1cQ7vEVP771vTAAhoQyFiInaLyI1ygTrNwEyppD5duHAXAkszZC9AwN+qv
	SRw8xIWWbHCKr9LCgHTAsQGwK4LwJYtEzSKerpA23TknY+6i94Bjmja7fmXiIGRS6tF7dvEVi06
	vHV1cW1lzAyLWl9EzH08eVyOSwiDvDLPvhRG8sA77yEeSX3GViF8nv2ltZYCfSkBJ9P3OXZUXrD
	22tFbn+csQjC4+LyzYNG/vHLBOZRLdR8FU4m4rf7n4CjTzT+s3e7fjZ9O+D2LZ5iX/pdlZbs3FP
	dp0vyneAuSWHzfF4tjyN4UP31JKXV8n0b2qyPe2rX6Mn2SJJBImmT/ZKErAltVTKEeNLZNJUDzW
	iuxsrgDyK4NARAE9VRB/y1rrx10xqd8=
X-Received: by 2002:a17:90b:3806:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b5e06dd68dmr13397956a91.52.1796743367907;
        Tue, 08 Dec 2026 07:22:47 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:47 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 27/30] dmaengine: pl330: route callbacks via channel BH
Date: Tue,  8 Dec 2026 07:19:44 -0800
Message-ID: <7d972cfda969b7255c9b4cf7e9b1b6b5c3e84535.1796741956.git.allen.lkml@gmail.com>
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

Convert the per-channel tasklet to dmaengine_*_bh while keeping the
controller tasklet for non-callback events.

Initialize the channel BH once at probe time, alongside the other
per-channel state, rather than in pl330_alloc_chan_resources(). Unlike
tasklet_setup(), dmaengine_init_bh() must not be called again on an
already initialized channel, and a channel can be released and
re-requested many times. pl330_free_chan_resources() still drains the BH
when the channel is released.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/pl330.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/pl330.c b/drivers/dma/pl330.c
index c2d0b473b8f48..65aadb5428ecc 100644
--- a/drivers/dma/pl330.c
+++ b/drivers/dma/pl330.c
@@ -417,9 +417,6 @@ enum desc_status {
 };
 
 struct dma_pl330_chan {
-	/* Schedule desc completion */
-	struct tasklet_struct task;
-
 	/* DMA-Engine Channel */
 	struct dma_chan chan;
 
@@ -1575,7 +1572,7 @@ static void dma_pl330_rqcb(struct dma_pl330_desc *desc, enum pl330_op_err err)
 
 	spin_unlock_irqrestore(&pch->lock, flags);
 
-	tasklet_schedule(&pch->task);
+	dmaengine_schedule_bh(&pch->chan);
 }
 
 static void pl330_dotask(struct tasklet_struct *t)
@@ -2061,14 +2058,15 @@ static inline void fill_queue(struct dma_pl330_chan *pch)
 			desc->status = DONE;
 			dev_err(pch->dmac->ddma.dev, "%s:%d Bad Desc(%d)\n",
 					__func__, __LINE__, desc->txd.cookie);
-			tasklet_schedule(&pch->task);
+			dmaengine_schedule_bh(&pch->chan);
 		}
 	}
 }
 
-static void pl330_tasklet(struct tasklet_struct *t)
+static void pl330_tasklet(struct dma_chan *chan)
 {
-	struct dma_pl330_chan *pch = from_tasklet(pch, t, task);
+	struct dma_pl330_chan *pch = container_of(chan, struct dma_pl330_chan,
+						  chan);
 	struct dma_pl330_desc *desc, *_dt;
 	unsigned long flags;
 	bool power_down = false;
@@ -2174,8 +2172,6 @@ static int pl330_alloc_chan_resources(struct dma_chan *chan)
 		return -ENOMEM;
 	}
 
-	tasklet_setup(&pch->task, pl330_tasklet);
-
 	spin_unlock_irqrestore(&pl330->lock, flags);
 
 	return 1;
@@ -2355,7 +2351,7 @@ static void pl330_free_chan_resources(struct dma_chan *chan)
 	struct pl330_dmac *pl330 = pch->dmac;
 	unsigned long flags;
 
-	tasklet_kill(&pch->task);
+	dmaengine_kill_bh(&pch->chan);
 
 	pm_runtime_get_sync(pch->dmac->ddma.dev);
 	spin_lock_irqsave(&pl330->lock, flags);
@@ -2491,7 +2487,7 @@ static void pl330_issue_pending(struct dma_chan *chan)
 	list_splice_tail_init(&pch->submitted_list, &pch->work_list);
 	spin_unlock_irqrestore(&pch->lock, flags);
 
-	pl330_tasklet(&pch->task);
+	pl330_tasklet(&pch->chan);
 }
 
 /*
@@ -3121,6 +3117,7 @@ pl330_probe(struct amba_device *adev, const struct amba_id *id)
 		pch->chan.device = pd;
 		pch->dmac = pl330;
 		pch->dir = DMA_NONE;
+		dmaengine_init_bh(&pch->chan, pl330_tasklet);
 
 		/* Add the channel to the DMAC list */
 		list_add_tail(&pch->chan.device_node, &pd->channels);
-- 
2.43.0

