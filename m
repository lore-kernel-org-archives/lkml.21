Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379418;
	b=hp1GNw5AGLPVO1Wogl9VhyVe0BjLYja5IYcFziLpxgpn+LyWai1RBS3/enA5yNfjjk7P
	 Ubpy6v4ae7WSZjXOThBN4XEQGA47rOWavnGOi89Rz7JxEJpbNl6UIHXfuhe52KKY4pGXs
	 5HnUYpQ9nzmQ3mLVdIc9goWosgrfSUdoPv1skQ/6950MWblaB/Y/PnxN0XdNe7yep1CIq
	 jOXcs1By4AHVREhZLFWAVtyRaiZfj1+V+Zp0OCHTuFC0NWjMvDIRpsKxKRTAi3q9u02Cl
	 /Bl+MMewmAQ/JhSqrOZOf9kDlPwip5ji7bt6WOL7lk03nRd2DFposZAIheqcRGs0ucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
	b=VPRbWeGkNU2l6+w+7Z4GyG5oyQQomDkz388BiOlh0xFF7mDRXbEiNt2kl1vAS/RNiQ+y
	 J6vI+BzkTCjFTNWTwrXUhlponFPbfRJIkp9aKu3Mp47lDhrzQYiJ8WKgUTVn+HLR7mYKH
	 9KXW3nFSgT/nNAxdjNg1a7izTu8Fvg0BSZP6+G3CnQbiRsTznMT5b5yacFHkj+SbzsEcf
	 tZ7iEE1UN5383+3yZRWCHKmy1wj073ZG3bDZ4yEhKTMdLfATYG9lhvuf4fmD+gCvF8v+6
	 TjiAKWB5/HXIzLEhcljQtfqr/FFJ8pOetxpgATOsD+jxeqlKVSHxYfRNjjdFd9VsqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y9N1QH;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3028D606A6B7
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3028D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y9N1QH
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8643e92736eso856509a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379416; x=1797984216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=p8y9N1QHjUZnO8qFq/h+gfEyxB/W1ABGcd0Icg04/Rs99tmGo8LPxEG39Xfdk5ZnTU
         Q/lYOC7+kHZIVW5Y4VjY45SO5GL2pPAuXdf/qvglx6Lx+1vJn4uqgNHQmDNTYS9qLBAK
         pPS+l31qjyYZ/w1AbSmiEUpIhcF/UuKaR/Y9mmxzMcTfyBPiTms+a7ZgBaXo1ZcL1EtD
         YLl+kedpASpgY/IlZahMliLc9uYxVscXwr7ZaXuJKBTLvitSyGteSQeaHPj4aHw41qym
         6iOrQfWTwUXA/6vvZSeG9VBxG5iew/zZvldYZWfwyaOSC152/8Ke5DJbyRzqHEeNUXqb
         sV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379416; x=1797984216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IG+wsXjpHxL/Hz2+YZcvthXwHMJKs5yqS3DRVOWe/iE=;
        b=n2Oreosl4KFyFXXYq9hKbAptDiT3hOmni/lQVp4TnZQK8+52/IGjJJqeQxU88sBmth
         Bv4y6IOBsRVs/kwOlDJ4R7JreWirBNy1exXNwWHrQBeLWAYEAQ2QFReLYqW8eW6rEIcS
         ub3FJgPCtiR4jKt1PAhxU9Gd7FKgunEBw2KLb++acoB2w91xMnx+Ezk28CBSIlbeYyfj
         bbCAsOs740tKUagBkA52dcXRe61E7lCfkCnfX1w2M5oKQLgb9Hd7ukm3/H6CUqudkeTX
         D/bC+sF83ew5/C97JJlYlL3pHgzrUMfN3Ahvba0BE6tUbbPl3OCyKSIGk3G49QPGk5t9
         beCQ==
X-Forwarded-Encrypted: i=1; AL+hErEHIC04pfZmfWtJJ/QmGbcCSajAT78jHWlCspApUdZ2w+qwUZ8FeD6+0vf3gdFEmqT4cG6GOoGj181Vh/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuOz0yMm/YPLht5husIB4vjbY0WcGq0+HlpdsYydYlqEobYpDt
	vm1LuEFKRDEXRYjsFFDnMmmKPRQpe9aelyTSp9oNShZt27pePcsbOIi0
X-Gm-Gg: AZFdTZcIXEUk/ij7v4sMZjCSSjBnB5bnBgYu7iwFhMYSZMMFauIZ6/soksWpsI9fjbj
	xXzwtVTClbZkD4+cfYHhWV00EaHr2kmmQrGG7Nh439MQJDEYoZ+ItbcWMMTCW3vaRNT41QLuFpK
	rUHVxyfOweGp5KCNKDiWcMwxvRVrOG6afyM+GY/ZW69Um6lRI5rQUvpFpgc4xKp0t07rBJ99hS9
	zWR5m/8/t6z5kchXeIAqlzBOmrB2ZBWL/ywZVY/xEFX4apGkV+/8TJEldcFMllmnEZtO/dHyfu3
	0eodh4TefzprYYp6obh3Qr01W+zrgYVV1cISmlFDPdi728ti5v+d4WnCzpmZ4u0KoOsFWHYxStn
	k3gZauejORRJGOyLmXe1Ajps4DOpVByiHVW237sUStsMKq/gYXC3No2D6PjVCc8ZfTaxi/JCCDJ
	13wFRaBsb1fgmHsAnl9NcbKywUsKy4u6+0FmWgFl9+9jTEgY7fYj1eVKp6Ua4OPflsFRDGhdlq5
	BmQTzZNk0l42e4ZYAIyzsTVUkohI5CKUUrVZrY5s895vnTuoxDasJfVDwALLgTS3A6HzWzTGdAj
	CMx/iybghOdPRigBmn80U7Dv0iJUHjyVrL3/HGAYYufI10B7Mx1fVGYIWS4WkRJiz2OVsqbHwcF
	Kr9CJn/SUXJT8h9r6nSyvBxgYxfmXlSoZGT+xK265UdluSfeWakoM0nU0Ewp791k+8uVB5Rzab3
	OsUF37W/zyMGkk4BcAfzyUu4vAgW49nw6+TAvDXPRNfg4ZJunZhxOY9MjfxHGOvGfpkr2DLm4S2
	lKDLR5ThzDSUnYMV9U0mN95Xg==
X-Received: by 2002:a05:6830:448b:b0:862:a901:21fe with SMTP id 46e09a7af769-86619745d74mr1010234a34.29.1797379416026;
        Tue, 15 Dec 2026 16:03:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:04 -0700
Subject: [PATCH v5 05/16] dmaengine: sun6i: take the device lock before the
 virtual channel lock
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-5-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The pending queue is protected by sdev->lock, while virt-dma uses vc.lock
for descriptor lists and cookies. issue_pending() and resume() currently
take the device lock inside the virtual-channel lock when queueing work.

Take sdev->lock first in both paths, and inspect the physical-channel
assignment after acquiring the locks. This establishes the nesting order
needed to keep allocation and descriptor startup in one critical section.
virt-dma preparation, submission and callback processing continue to use
vc.lock independently.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 9533f3bdb949..0b8e5deb2252 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -954,23 +954,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 
 	dev_dbg(dmaengine_chan_dev(chan), "vchan %p: resume\n", &vchan->vc);
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
+	pchan = vchan->phy;
 
 	if (pchan) {
 		writel(DMA_CHAN_PAUSE_RESUME,
 		       pchan->base + DMA_CHAN_PAUSE);
 	} else if (!list_empty(&vchan->vc.desc_issued)) {
-		spin_lock(&sdev->lock);
 		list_add_tail(&vchan->node, &sdev->pending);
-		spin_unlock(&sdev->lock);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 
 	return 0;
 }
@@ -1058,25 +1059,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
 	unsigned long flags;
 
-	spin_lock_irqsave(&vchan->vc.lock, flags);
+	spin_lock_irqsave(&sdev->lock, flags);
+	spin_lock(&vchan->vc.lock);
 
 	if (vchan_issue_pending(&vchan->vc)) {
-		spin_lock(&sdev->lock);
-
 		if (!vchan->phy && list_empty(&vchan->node)) {
 			list_add_tail(&vchan->node, &sdev->pending);
 			tasklet_schedule(&sdev->task);
 			dev_dbg(dmaengine_chan_dev(chan), "vchan %p: issued\n",
 				&vchan->vc);
 		}
-
-		spin_unlock(&sdev->lock);
 	} else {
 		dev_dbg(dmaengine_chan_dev(chan), "vchan %p: nothing to issue\n",
 			&vchan->vc);
 	}
 
-	spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	spin_unlock(&vchan->vc.lock);
+	spin_unlock_irqrestore(&sdev->lock, flags);
 }
 
 static void sun6i_dma_free_chan_resources(struct dma_chan *chan)

-- 
2.53.0

