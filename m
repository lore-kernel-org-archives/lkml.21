Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796218165;
	b=s7MVVkTvjQ6YTtcmPuBxC61NqL/sCimXKu++eme/CXsb49s6bOIe5rS7QkCXe4i8FwB0
	 z/43qNcIzzZOyKs4anFPHg95zyenfGBvd0UEhDInHZvD1eiNfjtcqNR0FF+hH20Ow13xA
	 xy8GGPUa89nc4Db9nMFmF4gNRrj4IWoJFM7hAiy4JixYvPRVSY4ABZXraXbL1ITpUwZoX
	 AIXbgNO8aaLvaX4szLT1ANJt0KRE3M/A/F9+DkTxpbr95/DUMS+bLXgVB/ysZU/PiESvv
	 K1Gg6OipXNYXMwedeCnkAvqnvFUR+WZ7pjCsEzx76rPGt+oP5c0+kS3A09iDJ0R3tQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218165;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=7FWI/QM8O1+I7D6dAMPZAUfk/wMrpEEk5xgKKD9I+44=;
	b=WTNoEPULtU7kZqD9we+xQ+eQ30vhCSo+7Oz281pP3P2oOsRwpJC47GsHaJgRlyLoc5bY
	 1ALdy9eycTEamn1IWm1vFg1L8Z+dwEc/6F2awRtk5pROAPHLWXcyy7G+Ej4y+mt9HlZZw
	 DFel7HDrQVrhchq9JmpY7vzmGVkPvHYzJ3dqXw7y92oaEv4SZDRXfoiRoSrExif4jFdjI
	 KU7Xjux2h6tJyyht/brtB4jPq0Msc1ayE1Lc/5dUGcNGdA1AInj/q6Mq1m0RAbOdKwP7/
	 0Zv9IhNUfEoBW3rmeBMchT8puePjOUp7oCVqg7GojwQmICKPHHB8zKDGtoQNgIeckDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yldfgkcf;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFFC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BFFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Yldfgkcf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=7F
	WI/QM8O1+I7D6dAMPZAUfk/wMrpEEk5xgKKD9I+44=; b=YldfgkcfCFoPo51es1
	gTflW5+hDEvJzFLKcuKxGFggEDHdb69xniARK2fX8jPiBIvScXmikmI15AEDKFqf
	yqS+ahqGzUIVsGgY4LigePPvVSbEuU02msZkz0bKhx2cd0QovGFxKE3dddxyz0a3
	P/lI0faVzkVf9H/WceXSAzQFc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXd0cZHRBrzSlcJg--.36587S2;
	Wed, 02 Dec 2026 21:28:59 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: mporter@kernel.crashing.org,
	alex.bou9@gmail.com,
	error27@gmail.com,
	akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] rapidio: tsi721: Disable MSI/MSI-X on master port setup failure
Date: Wed,  2 Dec 2026 21:28:57 +0800
Message-Id: <20261202132857.158019-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PigvCgDXd0cZHRBrzSlcJg--.36587S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF13ur47XF48AryxGr4Durg_yoW8GrWxpr
	4UCFy8KrW8Xr17K347Jryqvan5t39xC34SkrW8G3yS93yYkrWDZrZ7tFySvFykGFW8J3W3
	Xr9xtF1UJF1UGaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEK9awUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hssmmsQHRsY9QAA3T

tsi721_setup_mport() enables MSI-X or MSI before tsi721_request_irq().
If any subsequent operation fails, the allocated interrupt vectors
are not released. This leaks interrupt resources and leaves MSI-X or
MSI enabled, which can prevent subsequent probe attempts from enabling
either interrupt mode. Disable MSI-X or MSI on error path.

Fixes: 9eaa3d9bb2c4 ("rapidio/tsi721: add DMA engine support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/rapidio/devices/tsi721.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/rapidio/devices/tsi721.c b/drivers/rapidio/devices/tsi721.c
index 71b87bf8c31d..1f257bc878a2 100644
--- a/drivers/rapidio/devices/tsi721.c
+++ b/drivers/rapidio/devices/tsi721.c
@@ -2736,7 +2736,7 @@ static int tsi721_setup_mport(struct tsi721_device *priv)
 	if (err) {
 		tsi_err(&pdev->dev, "Unable to get PCI IRQ %02X (err=0x%x)",
 			pdev->irq, err);
-		return err;
+		goto err_disable_msi;
 	}
 
 #ifdef CONFIG_RAPIDIO_DMA_ENGINE
@@ -2766,6 +2766,11 @@ static int tsi721_setup_mport(struct tsi721_device *priv)
 
 err_exit:
 	tsi721_free_irq(priv);
+err_disable_msi:
+	if (priv->flags & TSI721_USING_MSIX)
+		pci_disable_msix(pdev);
+	else if (priv->flags & TSI721_USING_MSI)
+		pci_disable_msi(pdev);
 	return err;
 }
 
-- 
2.25.1

