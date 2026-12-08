Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743332;
	b=m/PEk2dhIzHxe34LM51H80bTgC1tdqmfjGCfUQx5dg+bOKjjojSTRcDYupgJzCM9UUnm
	 svvhVwkMMRbAn2bEJ1cfLXTeBYbN0jBWC7+MW0qEmS+/m+tRgnx5/YFNtiFOJfQm+8AAC
	 S3k38yo59MybVSIEE9JuI93KzyNozDgA0Erl6QWeJvtKvDCR08H2j+KFYyqcyQ4ejiB+A
	 IlSIxcMGFU47yqBi5mCIRM9P8+xZWU6eSpmU4NzeJzRCOYZQ6xfCMAV2n76sk9qYoG3M1
	 N3KfvDgEge4kC+BPEoDQrU5oIlog7V1aZ/wc/FPG5thFMaDF/xoeUp5icNvMXK85xiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
	b=s8/dp8G5vQo2AUKm+MDxxU/6BLVgik4okT09A4QkWlhWM6OB7WC3z0x16xgwYCcHGrMO
	 0ISlEjISUHim4gMwnHPBJQnmmoyR/XKZiSE0q3MvUnYi8O3cmgh0XC5j7EwC8DGnO+QF6
	 xbKBO1fEfT24RS8cTDfpFJm/y6mfnUxLnBTZaKPmiCeu+JwiMqq0bRjEFWj0nchSORjjS
	 nud6iuFeYfRuELbNG5oYebO6PebbMZL8wruwuj4mlfp+O9Fn2X0jb8w8P8j1QEWnxhNxM
	 rNxPM8uMRoOvtUbwPJWl2sjxG1L9diB1q2zJpB64bZOG9rklqgvF2dp+pEmWNHhuc5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yfNyXa2/";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251AE606A682
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251AE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfNyXa2/
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso2488831a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743331; x=1797348131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
        b=yfNyXa2/dilCvYe45PLzMLnfVY5vsHGu4Nyzt7U+Gj1qGN98SFjU1rMJ6F9YSIZEdR
         +3rQz0je9WqD0Jw0/MY5wnxYgEeTuZhYXLwOEYva5eRnNsGKSX2rN5W9viou/JFPkGFl
         7E5tiWZ7kHalHdV69IqAAG7TLE+vAqdnEQiwv6ZTxfpdIOVbu/ewtHzN8S+dZpKUJEn/
         /XHZSQCSGK1X97kNR+wWkMRye5x+T4o21v2nDXtrWnb7CZQCb/1bXJFb7UyayL3BGXOX
         LptuQFkfKWcOzxwWTLisYfTBfytf0uJqnJCNOOqYZ0vM8dApFfn0m4Wv2rdTcauMT3c4
         Xl5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743331; x=1797348131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1hXwrC7e55JXVm5yPLy1YzDefe44lsz37k9l1MW6c8=;
        b=UlB1U03uv7VWHzubrXbpy9uQwSm47Djlmq0AtbqgqS3sy0JeWWYe/v7/8bAx9/D64q
         q6I7NXnWZcZ29G30O3p1J89rpHCeQGGXCnb/HWz+qcW6BaC6PM9QoSFVB4Bq/0t/ft+6
         3OWILep64qpK87+S2mtkayIgTAl/pfZ8T+FSswE6RTO4CS7Ot5P7oxXnUTchevYPeziX
         MJvKBAkKYPO5+ywpmxpM5dfTnSZOCUJMTRz/2J2Jvji+/EbRCk3AEQcpivGVNM6CC17F
         Ih4CUjYY2cgzCa9cRGqgu3lhdeVKUHeMDuNTgPGIXelOCeeQ+jL0NwxwCYrKzw7czPz4
         uCSQ==
X-Forwarded-Encrypted: i=1; AL+hErHyzaNv80yogxHJ/4tOAtYfkjAatG2Oy5M5lOZe65DGqrl7mKT3ck7wW+FptoiuB2xIhbztPIziZ5n/O28=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+o2FJzobXF8ZiYvmhsXJvZpiZYgqtXiGySXyt7w7jV2n+uOVd
	erZtYbul1f5JiE+MFcgc9cZ3Ec+1XGpiqPf+YAG5Do0PednmmeLhm/2X
X-Gm-Gg: AZFdTZens5s/y+aLzXfmpXIl4dvFYjlR/LVvor3q2tzt+YXOaJTSSPJimKYd5cptyhT
	p32uSyoOOfEPLidyfrkqL9CqcKZ3sXDNyH/9laGK6oyOCHYFLeytSz7aJRoqeY51BUA9Kcfb0ON
	OZhGqO4TGc6eMGvDbIxU3dFOXsNqYPiR5j7sRyPjwYT6jsaPzjTRSOpWi4CwftWeduXRMk4c+RC
	RruQ61AgA+VfVxvfirdUJ9QqLnoJ2nKZ1xHcxmbghgX1Cl0dSZJr50TnVWHS5MstouzqyvXU7Vu
	SoM2q6/vcndDCeALqjr/oMBvmNF2is6RwAOqs/WfNpZIUmiH5MklAzxdf+QhM1WCBa4ulLNti1l
	L5hBQaH1qYE2h89WAcKQ1yUgyA/gHpGVUeO95t2pOGN2p4IFDY9CeObgmniYMDM2dEjMXI2MT8i
	WSoOHI1WkMogzlAjGnaGJENx46FzTx7gofqNf+9rit4K/pUEMIXnqtw6bxz5tonKSzBElRH8Y8F
	poHm/talvBX6IE7ytKYde7MUePpvD3n4/kAMgTJC2Gemv5q6A4ozEB5vOfNM3UAg5rJ6nqIOqae
	XiQtZCqkGGAtONnxOMOBKY4PAypV+Nk=
X-Received: by 2002:a17:90b:3ccf:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3b5e0697bf8mr12771382a91.40.1796743331407;
        Tue, 08 Dec 2026 07:22:11 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:11 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 15/30] dmaengine: nbpfaxi: switch callbacks to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:32 -0800
Message-ID: <13fd5d30eac01d1877091a413623b78abf5875e2.1796741956.git.allen.lkml@gmail.com>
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

