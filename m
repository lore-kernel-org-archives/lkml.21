Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966103;
	b=GHaPhehxLN5XiVY7MQDr50YgargmOwc3grtErGAbWaUXF4TK60mWAM59t8M6J14gJWWp
	 bHpSISjXBf3bhyvtR1h9gR9p/OR657VG2YclVllN49WeUJLmOV+rolj28PZCh0qihBVvY
	 S8zWOzK8nojc96vC2oenZzHtbtjlNqMPDACng4lQVGH7ECS4UsqgoTG4oGeMsi3L+Xx5R
	 aBhqQHSBnnOowTHpn4dhWvX8WjM5PtXh9kI9wSGQfaE3tv7RFHWV5+hlBeg6CpMbamLSX
	 XvVmgtggY3oDxxt1kO12H9GZ4SOQ+M/dMRcGJXPpmdGS2wFYyT/P2BkuLJfpROOWs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
	b=OaXU1GkjHV4rMhQ/p+xm8JwLfw8pW4CHkpRTt/LbF4V0Ll0rc+ym+Kbs39jqqsMYHX6g
	 Zy435Nf7O3R0DPL+zqgckBQSJqwr59FxriFwRo5+MuikLBjgj+UdmtXgrE/TajHA+mCXV
	 /iV6jI3eFrkjQoZkpsLk2Q7J0QbZnhUdKPTRduMOANxbgGqwXHH8eSEu57OoVTbLVfHeC
	 64ZOQWSPDdktRFrDFMiJZEKsESqVgHGTQ4Zp8mbuapHBvDohFkS9WlcA1oSI5xO8ayn1E
	 LS6bYKgMM7RIxeJLeNFuVPo3Vjw/MvIwV4i4+ZY8w0FphBDLZ+axbldc5MGpFhAizLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpER6tEK;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFB6606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpER6tEK
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4345626b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966102; x=1796570902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
        b=WpER6tEKuhjBjuPl95Wp1wd6J2cktDGwDw9AEkEPMsCP1yV6pd2lVYmm4eID+JRIFc
         RAY0rnxDdH4/ycTfFlh6MrDBYiYxntpkLs69soqktgCbQrcOmsMJu3Svg08iLpfq020Q
         Qu/m5He5lj4Krf8fq3OaNkXmOD5uCWbLUxXR9RdSGv0Bcu7meRxgZ7No78AlUYDwJA23
         G/6o3YkKM8AGLlsV3Bwb6GMG4eRVkwRgspNAChzxShJdycJXyaPhGIqzzr+odlPrUZ4l
         n75uzJ8Eg1A9NZqTfubuebAl14HBJdkUrJQkJf1oSkGAthx2uEP41RLX6pfVojnNuoMW
         nKnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966102; x=1796570902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QpG113PbeGjvt1heoyxHNa+OtcN1VYMsdQNdResjdM=;
        b=jXZ+qeQZizpwEtNmxIpfrtbnt9jEd814gEzOKpUwg9xsEcRyksaTF4/0i2yIugjDli
         XIQou3lwGAjvL9IG4323g0JmhG2brSttNPx+pY0VAsi4G7lX+5Ba+5+EPIpghMGSB/7l
         0/yKSVbZnS8jwC//lH4jYGwLmFJRh4F6X3wMhakLn4X98/dMEgevI/H95ODXKZzxk48f
         +lfFiK75GcZJO3V8PYNuMglDsNdqi2DQzqMpVLO4yEM5vIKfFHhy+R5tJSHyYn0Gq4f5
         SzZweQtdCAxGqMfdHmfAfjBea5TK90OX8K1pwcwiDYUIMZT3R3vAnNN/VpvH4QoJOXcv
         OSyw==
X-Forwarded-Encrypted: i=1; AL+hErH8uJvVGlybU3syfSJR4/fN/XrrVctteRJSn6koP6RzWKOOG4ETW+VLT3wdgA6XMgVLSDpQitA4MfqRdG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QzikFl+n8WKUmQamoUmaNvlNTULvgz4uDMv5ZcWWzmJGULNBf
	cTC2BRisjfZib2FSBdqzokgGOo6bg/N/OEWsGDhtmRFOWr6G1pZG8EjR
X-Gm-Gg: AZFdTZeIexGkG39H7YNLXubazXS1H9AeyOnfp7ljeEMleTIUtN2/UAVsPKAJhj/wU4D
	3Ls6kf4ICwv9iRZILEM7eopzQJrOS7botT4iaLe8XoMfjRubKLOUXQOAAcJZeTK409FdNS1kYOY
	8IDPPVs1iD4R+JvU8eyj5jiEgU9IhPOY/v6TIwgu14zLuLbP+gj8ygNP8ThB5DBfnVS0iZA7RlF
	zlE8tUqgo1eRyMl6X55w22K6kwSHL4IS8oMFay+W8soqjFJwKFzchzJlX6owOGT+Xa7NVFBuzFJ
	bj8mIDXUN1qomRs6ED1vTi7IPCs89EhhA8Na+xXXcmRm3dngDzEowTG77xG0eoaVSL1T7S+U8Ku
	Nwqc9WMq10JrzUSgwyYgH5KfUvaKj+Q8FEf9udSYPSZZuBWcOvDp4TIwVj9KKiNumeDhgnYDMCd
	zOYxy16H9dLd/jAxr4L2o/GN//HmOLuxNw9uVj2N60ZDNs6t8F9nZ2FIZHu2GuhUDnzpUqbufhM
	e6QrCgbMMvxIOW4HAygG34mAmTyYKlOsS7/hwLiYuTBYmUogw8WJEOaBreU7Zw/W1y+QjHJ5NCC
	Z+gpeYx6kQsE/pb+D5WCbbdL5NpTqYnR2YVsz1eBALzhtITckw==
X-Received: by 2002:a05:6a00:ab87:b0:8b9:227b:bfc with SMTP id d2e1a72fcca58-8c7db1eec91mr23132672b3a.1.1795966102132;
        Sun, 29 Nov 2026 07:28:22 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm3261056b3a.46.2026.11.29.07.28.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 07:28:21 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ruoyu Wang <ruoyuw560@gmail.com>
Subject: [PATCH v2] dmaengine: mmp_pdma: Check virtual channel before scheduling tasklet
Date: Sun, 29 Nov 2026 23:28:17 +0800
Message-Id: <20261129152817.27494-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

mmp_pdma_chan_handler() clears a physical-channel interrupt and then
unconditionally schedules phy->vchan->tasklet. The physical channel can
be detached from its virtual channel when the channel is terminated or
when no pending work remains, so a late or shared interrupt can reach the
handler with phy->vchan already NULL. If the physical channel has been
reassigned in the meantime, the interrupt can also schedule the tasklet
of the new virtual channel.

Handle the interrupt and read phy->vchan under phy_lock, which protects
the attach/detach stores, and skip tasklet scheduling when there is no
virtual channel. Call clear_chan_irq() in mmp_pdma_free_phy() before
detaching, so that a pending interrupt is not handled for the next
virtual channel.

This issue was found by a static analysis checker and confirmed by
manual source review.

Fixes: c8acd6aa6bed ("dmaengine: mmp-pdma support")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
---
Changes in v2:
- Take phy_lock in the interrupt handler and call clear_chan_irq() before
  detaching the physical channel, to address the phy->vchan race pointed
  out by Frank Li.

v1: https://lore.kernel.org/r/20260707150356.2257833-1-ruoyuw560@gmail.com/

 drivers/dma/mmp_pdma.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 6045d6d1c..38c187299 100644
--- a/drivers/dma/mmp_pdma.c
+++ b/drivers/dma/mmp_pdma.c
@@ -134,6 +134,7 @@ struct mmp_pdma_phy {
 	int idx;
 	void __iomem *base;
 	struct mmp_pdma_chan *vchan;
+	struct mmp_pdma_device *pdev;
 };
 
 /**
@@ -369,12 +370,17 @@ static int clear_chan_irq(struct mmp_pdma_phy *phy)
 static irqreturn_t mmp_pdma_chan_handler(int irq, void *dev_id)
 {
 	struct mmp_pdma_phy *phy = dev_id;
+	irqreturn_t ret = IRQ_NONE;
 
-	if (clear_chan_irq(phy) != 0)
-		return IRQ_NONE;
+	spin_lock(&phy->pdev->phy_lock);
+	if (clear_chan_irq(phy) == 0) {
+		if (phy->vchan)
+			tasklet_schedule(&phy->vchan->tasklet);
+		ret = IRQ_HANDLED;
+	}
+	spin_unlock(&phy->pdev->phy_lock);
 
-	tasklet_schedule(&phy->vchan->tasklet);
-	return IRQ_HANDLED;
+	return ret;
 }
 
 static irqreturn_t mmp_pdma_int_handler(int irq, void *dev_id)
@@ -452,6 +458,7 @@ static void mmp_pdma_free_phy(struct mmp_pdma_chan *pchan)
 	writel(0, pchan->phy->base + reg);
 
 	spin_lock_irqsave(&pdev->phy_lock, flags);
+	clear_chan_irq(pchan->phy);
 	pchan->phy->vchan = NULL;
 	pchan->phy = NULL;
 	spin_unlock_irqrestore(&pdev->phy_lock, flags);
@@ -1155,6 +1162,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_device *pdev, int idx, int irq)
 
 	phy->idx = idx;
 	phy->base = pdev->base;
+	phy->pdev = pdev;
 
 	if (irq) {
 		ret = devm_request_irq(pdev->dev, irq, mmp_pdma_chan_handler,

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
-- 
2.43.0

