Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743322;
	b=QSP7fF/bLcbGeKCY1l4RGY1nvrMd+dqUwVNOTvwTeS4CSawhzlpzFLK7DSPQfx6kx14J
	 xrjsUUF65VytkVjQXoQd34+XnIHShpTKtT7vbb3TseTAmAdUCahNkXC1iaB9XDYvM7wgp
	 yjRAmMRmBpBDQWkXMc++bGFBHuIB6sTorRymb/nEe7X2pgWmo2L2zP9SKX3q191BZbQpP
	 92IsVo6DtQC6aYjxSk634C9q20LSQ69T2REajm60GfToIGqpvn3EawHh7sgDnlA5crHm2
	 59BIx+LjkYij1SDsWHBsV/Z5CQ6s0vnzmerl8ivbIWxMp+seVTpBaYQwVu7r0db6ZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
	b=Hxg7ya3RJBTyxPwLl3uCidyFdD1j+NKuk0Z3uJnowXqrS+kY4DzWBXl4sJ3KI5kBtuSv
	 pZv+t6u0c/bdupuP+NOm6xIPXvTZVQnJJjRYnPU5sshGf0xNrUgdmwZiF6h/lE2ftwZQP
	 MYp2+uKd/fKofDnT1ftKe/5gZ0vuhGcJkP2pfRUp7zywrrX21SY97HgSKHE2//jGV1RpT
	 zVTaEBERg2lP5A0qmdOyviI7MN9wvmmesV6Vso1Fu86ozYqAVV0RK2kdZXsf/jGX1n71o
	 rIkPFOebIpy52pbYo9p2jpxeutW4+7qHXqJWflMYEkU7H5Xo2MewTpc3ubiYoGhSlKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="egCr1/2l";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF577606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF577606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egCr1/2l
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so2175609a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743321; x=1797348121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
        b=egCr1/2lUc6pWGLTIk/poFqOtgjxKCmULdljduGXQgxMN735Ulhm0u27bGLcM9gN7C
         ggUC008LV+SdCN6rdI4WaTfKzzsySRxY4/RtzYOkWtsaMUSCI82QokinBvcaN40jA74B
         X711eddGx1Z4S4oCPDjd22u6nzf3b50VhqI+6uR967OxjXmIWzTsxHlp5zuHhJZ156XN
         l/biG1DpX+JKmT1S2a0CJ1w+klSw3N0dQpJTg2LZqRm38cs9kNVjtGWuL9PHWEIJxJql
         3S4N1b3OoI2zg+efy9BlJS6a4XBNcwst82BZkCR/ihecY73xeAaqtLKWm8vQIo9nX3ZY
         VFyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743321; x=1797348121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
        b=QFoAC3qhkd/3Q5ZftYZ//PnDG+afBJyMUgBN7Uiqk/fl+0TdPYCchAYKYcWuFuvS/6
         QYvQHtoqFHVNo2vb6yxEXaTmM/xamjmFpn8FOx1eOXqNiuLk63u86TtLs22/4Aatoup7
         hebTZrPGY2ZiA2yMHkn+yCMaa1pGD1Pe0c+O47LWAxsVDj1XoiEpaFs72WdQd/vxe07S
         JazJ1O3iLMYAvE0C5s3SQ9H2VscZbrk1Pwl+h/rgwuQ72unWWmLxIYbqCepNCTTQSLGf
         cnkvx3mIxUEg5jrQN7Oj2mxkqefLtL9G+IKfo2k6wRbQyWgP91yKiX/u/iTYD5TCzj/D
         ksDg==
X-Forwarded-Encrypted: i=1; AL+hErEWk9NYPGQFTdINqyIDAvXWnzKsDycjFbknWpsYUAOwIPpZaPzT+kON8O54qs8Oz549U0rQYo3Td8+vMPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6bgpiClhdUfTl9JNgolh2frmY7w2IGLhd1/jgWZASnUshNu4G
	VML3EIC9u10bIeBoqNlNXNTImXhIeMr1xqG7+OaW7sHxHC/s0kvRtEX5
X-Gm-Gg: AZFdTZdCxgPKx9prnWMYokzCpYcVnPADdE/IXeClrKrW27jbgpSVpwGw2Ef1frxNTJd
	tjkWgpJVM5BEBV3cHeZxpkz6AbASwn7Kl4fsKr5LFyA0HWc+kn9Gvyg67QwFCvhg956YYTKA4K5
	utSvGfhMTSpUycSaDJ0sUAS6wshuejfhCc8VPTCIBNU9HSPjJaCUDK00SEDIf0yevUIJ/Xd+uLM
	1R1APDM8rFDLc85S2/z501KxLj4ljS0Hd0sMnzsu+CHZSUBtT3vvq/jcnM///W7esUGUpq5GD2x
	bUx92A8UWQF0DqVI1e0Co7E1m2jF4PLBAb0RbdO0tgfzZXMwk7M64oyXoV+r3SthHCgVS8G4RNd
	ivto8XYqbcJ+S6AwLWoJMbPflvytFwmngSfPGqYZHCgTPxSSNWHVFSnJRQ6E0mgMemQgJnJAy3P
	eTOYPJ9b8JXXi/j63hdItKT/G9/FQx286W0OESWJckcqiffZ7YTGlQq0f9Tsme59CXHBN9zbb7D
	ZW6zq7AEJGxdXzD3wuvUzkhuVSBZI85dbDDZYZ+dFhSzYJZ0gKKLqHgoNU+6YbknDduCWus5knz
	OzfvWAoSkK1efC5h3NLZqHF1Bc1zW+Y=
X-Received: by 2002:a17:90b:4c4f:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b5e054af0fmr12985530a91.6.1796743320992;
        Tue, 08 Dec 2026 07:22:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:00 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 11/30] dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
Date: Tue,  8 Dec 2026 07:19:28 -0800
Message-ID: <51f362a80d20063622790900d6679e6f4b754b4b.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mmp_pdma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 8abd24e2ffc74..a5fbe403dfb38 100644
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
+	struct mmp_pdma_chan *chan = container_of(c, struct mmp_pdma_chan, chan);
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

