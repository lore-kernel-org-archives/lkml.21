Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556761;
	b=s09djO0OS2FAtszZMCawRjocE4XS35/d2MZDDQ7m9lOOZj/OP79OnC7hZcodY9ndEWtF
	 5LktkbPCZy24OAP08yLbB4zTLRHMfrkrBrM3Ww+V5J6JXScLzoV02fNW2LyAYOT6o6y3a
	 eNdoGzSaj1Yoc4Mb/987sNA0mguV46vH9oLxvE7xJIjEaKPiwe7FDYdypf/+aXVUlLke2
	 IjXT4kn29QJMchZ4EJiBwAfsFMHyosurCi5y9ORVrTgUa/80O0ANZEOQnfmWZhVDavpw9
	 fT0Vdv3zEsKedd2O7x4SROv28HBPPLfN4wjMhnedVt/5uKLdXu3yy4SkCCuCrIL1T3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=xHxHlPcIbib5xmZ1SxoQ0EL0W4QNdA6xZg8E42xHGFcz8OoReA6Ru6om2vzhdDQGIc6p
	 kNxQCMYDhKMmC1X6KfSknKONzdK8qk3G+U9GhD7drbEfFlvFQ7mzgG341kIikCsqZMPRb
	 9Lu8Jay7E7zgLUjED2z4X7HSx7RyQgFhrxcEs/3MOPm/M4UUFIaOGQMe05NjlhkkrIHkY
	 mQIbj7czqZ02cgE1UngIiMvhxeMLZ7kiq10xbL/L7JxXwZ6YfiXhlizTonnzyR3Y6h2i3
	 A8Jmyt3Vo9rF2vvEotEFfsnkNUl32V9B4VXl68a6AmvVomfeig+GYQJzcmErp9du2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpGbecMl;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCA7606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBCA7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpGbecMl
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bc45398fbdso2068712a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556760; x=1799161560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=SpGbecMlSEpgyLtcj45no5taS7oolcFUs4AtnvdIovhIJl/QKnzmKccwU4qOJXHQsg
         ilct7k0Va81mQZK8/NMBpGWCvMMJa27AtHAXUmJF010lhIiDU6I3273LjZANw3cbL2xq
         yECkHlYsWgXhrVklAegbK2pGF8HuazN9eZmoxW/Bcj4GkKJhCKcWreqcmCkfMtRXgLN6
         khF+u6SuUZ3UAOc2bWXXjGJElmX2fU2D3VHTNFe2UtL67fEJbBCbyrDo/xjeIaip5rTD
         y3qWPlWOBZ3P4DppT0ixdtYTtl+MME2cNGDiC92p/kmVHdme/NqJbas28WzZlRaX9CMg
         r0hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556760; x=1799161560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=OPzuW0QYRKv8TmCGk2/CM7rBlCEt5u3FnOz9aiSGz8o5poNRjZDxQm1eK6Z90TfBDp
         LMvW5lRjjfIFGcfE4LHqxnPcaYSaw0rzCQ+FsnexxiAULsxdRBIUrNsTPn6brgmORl5V
         PzLqjEek5ULlj914PVSI5B+qMXJ8/ba2gK+VOv+uyBtfMZTqyo0qf2nCpW90GuElh/ff
         AC45vTQrK7aoJUJTBTqrJlmbBdTMNEE1pqvmU+9cX0jTnGsteclA3iDm0evLr1H0FthM
         /j8s4h9CZjbaPlYLMc+L05lpO3yioUoI4wwcmoNSUB+oLriuYhJ+VI+HUy9wBMjTORGP
         Sbew==
X-Forwarded-Encrypted: i=1; AL+hErFiXXe8+rowKmy6cmjlGjGpYPVfQLpVtZwax4xwhmHrUMDUST1HyUNteDWzkSERov5rrPfiPi6ji4rduHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe/AhE4eNtLEDWRdzU+P5W+v58VVgBFoXqzU+GJnSSdAw5IotL
	mzc199gggzAG/JcoZlfitUxTgJgiGfp8sJiqsPTujEitxlA+ykxXhgBs
X-Gm-Gg: AZFdTZeXn5x7iPEHfuY7DWLq9czSLt4TNHTOMROJFtVlgmLngybugHMl0xsKEA0yj3y
	V6QVmkbYQ20TrzBPiWfsKq7TFmIzQUWAJBDKpt/n2/BCaDwderaCjIR7PMGokrTsbcsk0qEPhZK
	fDNZTEK6dw6A50p4/YaU66j7N+WTlQ2hbzyyT6mAd38ugMLYlNtjDgkXwrPpKuh6cIwXMN/kA6O
	+JNaom9mntUCv8ZEtiKcSdrz0kT3OwBj9m5mf68bgacbjpQHZzVe9nVWc3WjYDmcp0j32mFBTC0
	rtGfn8xWeOReFZwfj76IvdQEJG6lDGLI/uOsSOgfcgIlpn+Ad6ztPTYC6Q95y2IqR5FmjqrzHSd
	o5OC/RyJ18UfZgKM04E9osySOnxVlEOVPML5YVYOqhWAAShFkf2k+iM37czMNvdGiL+0v3uNnV8
	2cTmHTW3YJLX1C71s6d2eY1UkicmIXQXTOFECEGv4vorxVIFWNzW6mkduvMjazOVjRfoEfpAG9/
	RgGwQabglgSIX0V1d0RSmv8rSy14pbbtgSXqQh4zpMRI1NkJcTGlTsdb95dSAwN93AUt/9NuhIo
	gfu+0rNs32Qd/SgQ1vSHSHYuzbFACmQmnMgqR5phc/QRaGTZCY8=
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr19033414a91.62.1798556760295;
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 14/29] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue, 29 Dec 2026 07:03:46 -0800
Message-ID: <ecf7ea38ea5f2129da858fa19b5ecef7984c918a.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0

