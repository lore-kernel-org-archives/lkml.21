Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730020;
	b=17Vqnsg59Xgi9X7gPm9DkdG8yUqVOHoqSWVOhvGTdIcpphnqsITRrvy/6mf/KReq4KNj
	 M3l8ar7SiEWjUwjFLsNi9x4ghUBwe5GvAsJDMOTUwzZOZokHhIBsII3YHnpbvXMmV1Ah9
	 EpauVSrJPq5QHQOTpL9FJzGIH6Os74424fTDhotbAliq7JcemBNmnY7GxupWEc5kEE2QK
	 ueO7/lAkI3YxazD2a0zawog6k4HcdESIalV/hLIATw9v9PfZ6Bv0ANUChrdcHh0OurRbf
	 9uUhb6cgj5f0BXEUVT0raJ0YL3VxCaxVfhFTSroXVopkjy77R3bzXYcX1Mcyk40sb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
	b=YUhtttM3nZAB3fEa8I5dUK9LvGpfOWPZalID+JUk6/uYP1NLbjf0svqAAic6JQSTRZqq
	 nIz5y02HfGYyGJByvqBkAX2CxwHfza+hUABH6klXF1ri3RoUssrchO+qWvnGRzC5ytlvB
	 HZEeBHl6doPjCgm3YJNLSq3LqEfeGQXnh4NdcCISC+Xe+RefuAwJZ07WZxzy1XvfA2sb5
	 e/eb8YykfPJS93E2eKeO4WkG7eo6KFKR6WwJUm2Q8eYexWt7rQUJH0QyOkOorQM7FS7iT
	 RBuvzNke3ZcutrARdhgiH3isOfKk1zNcI5B6rhefg1vNapAkIOGibiPrehEyHQX01/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKdc0neh;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0AA606A68D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 01:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0AA606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKdc0neh
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86658ca4d68so153126a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730019; x=1798334819; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=yKdc0nehA2s/mFIkc6IJWuzUL+lToyj/cg1nNJNWnKz8bEqZoBH9evmQ3qvs+Ajo0F
         eZKZOK8doohc1dHryOwxXoC9TsmG0gozk4VRt8PWK2P31EmxOCsidEh8MJANTt6ETxPu
         2IcLEAhKk5SK/5cqUVZyklJZ60WvKyRLLHl/NCqg2ne9p7q9OWVRXzmPW8kPFgw4tl5g
         Qblhg2dMbYoXGrObQ3ZUNC6TChoHNBW51EpJ6p1ABiT/hcVSv61UkLxUOTFpnbIXvR0x
         HTeOuD5D/DCQaiIFF1gTpN4AOybogL+HZi79OyXTIWVvD3JI3WBrRATfnvXmJobEL+sY
         PumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730019; x=1798334819;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vIMKVDKpIesves6Ez1nNmy7Kf9MOBAxqiMY6f4diAMc=;
        b=HMKZJmKUxzhjxKyUc+AM2sHO5hCD0qLDzD6i2HRK08jDRQsHNnfV3KI4nmdCoPEvB1
         Vfm9U4Ax4jO7IaftEfr57nNrEP6n+GW/OLZCT3A4YmOPmIPJktqiXvJAkhX8gQPquxTL
         WWyLxv02hE0ByJb4MMrzequ86kbqfvyHJiIvhh+k0KEaXtkbMLM3nfPrAEhJWFEVSwXu
         X9TZcVa5s8D2Sy79Txws+i6mg6TL9m6jWLselYssooSBXivVrSbQY2Wc6ECsteZ4CFVB
         E0VmTUnwhKlmAbbEypQzAjv7IWVfCGluqQvrgn9w4CueY16MTqLsevEaMPZe1eb6a2NW
         GkTw==
X-Forwarded-Encrypted: i=1; AL+hErGktS5n4u3bO4kvbstbfZULP2OXGvhQG44TbQ0smyWMC1/MdhlnmI39O8edxT/7GYAXA+2B5BoUfXCtZFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGijas95WisTeV5u8n/gjAIXKgYB+PvJDzYOCpECKjgf+ziX3Re
	ddNxyDOvZVH/m5X0Lxng4uQ+FqnBUTWxKTR3x6bD6kV0jOg5SkAV+kwm
X-Gm-Gg: AZFdTZdJ0P7tDXM785JvRvbJ/Za/zzirbh2Sa7hhreaH3hxLBPFvFUiax1WWJOWPM9b
	YaSnbfJiPZLq16ffPWwM7qnaunF66XneuL+D5bEPQFPcgMWUbqcLdQfa2N0uxgsX9Nxclyh1ke3
	TJ6FQMHyDWUJFbTr4hyhAF+l2Fn4ebtKaXiMuJ00/7CXiW9Bl4XOtW3PH3eRIKkhxL3EDOX+X4s
	HTlt1r9ZiOKBLOGALUKmEvw5viXsNUhltjooVfapM1yQEEnDY9vwCOGq0lOL/qTiNGeTOwgOIZl
	0sfBZJEZtocGt/ME88h51levpSlLUJewCPB+Ma1S6sMaRNu92uVUXNsA5n3AcZsPPxuGL3O1I+T
	IkfBFFB6br+hUiy2/hv/l9CCayOQzouKzE6Tz6t34jBSrD2tbmNJo9CQMoNo4tSs2aYM1l4+D0I
	dynGQ84ab+t4raaj/kEfhaQxs9FvqwLLa6C/pFB22duy+82R863dAFIpqBybXvSBzmdLmPSlfVT
	6C01uyDe0XYB2zE23FKKNAWK7IUa/u4hFZdO+OatYC8nJ7uYihhds3P/OVS/W9bXsn3Ir/2S9kd
	OH0T7CozfjMN69+zQbDp3cYbTGonMGDB5nrVMNef8dFL7SKebdGU4mE/HduX4zo2U4Hz1EPhT42
	HhGsbY21/ZfavGBWbFZNuVdFjMbbNSyaaJ0N6S1Sy3lQGtMmqmlj6zzinQisCzvPtg6yGKNeEdZ
	D/Lo1HGbKY3ZigP7E4Y9iJRngm6isYK/NajsTw/wOon53llHXsA5X2wqVaya35ACEzuBgpM78hg
	i/j
X-Received: by 2002:a4a:e913:0:b0:727:f320:2101 with SMTP id 006d021491bc7-72ec9ab28bdmr2167600eaf.29.1797730018980;
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:13 -0700
Subject: [PATCH v6 04/16] dmaengine: sun6i: take the device lock before the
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-4-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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
index 14daf3662aab..b7f2fc6c7060 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -961,23 +961,24 @@ static int sun6i_dma_resume(struct dma_chan *chan)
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
@@ -1065,25 +1066,23 @@ static void sun6i_dma_issue_pending(struct dma_chan *chan)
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

