Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751656;
	b=CV/xOUBw7GlwtK5aO5RF+8n+5DwIiyx4YX4xi4tY0I/HrfoZJSMCE1M3hp0WVmT1tt5u
	 L4N6ayB32h/8qToT/R55r/FBzLElyNx8qJ4nDYfF0T9uIBt0nJ85YSZD2cYlfUYypBI1l
	 G8J1ODHWv4M9Zt4x7Pz+I4noISGGx3sxB0cRev7owLMa7nP28QYJKLVoOggs5kbx9YCdK
	 ciY4z4OYG6BYHSncv8r0xenGcwlHoA5S7xx5cfgEg88zaUeb6/uR3rJbbZUfLUDz1KvqK
	 pqbxkYcc266EkID9TajkGQMkj93BB6/gp63hj+Z5wBkwb96iwAM7Jo+PwhZsTrqTGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
	b=iEQINbsN0rY70PQjyWy2KNp2hpTS5om10YEsTdwSCKkPH1ljlF8ixy0wL63pj8rTj9gu
	 4zSTWSHFkzQB1JuMhIYxXdhn+ik7nwhdFIIt9pRkxUqXAigX/omu730IhMh+NU7B6BHqG
	 mnTDBeOq+J4zsikNdkpfg+bLDZO4s0vKf91jxmfvM7Gf8o/0KGe6QgyvRJo9gDS2UeijV
	 v06Bsdvjhlcn2IHVCIUBvBcj+KypT++uknM9VgcfGMPTYAa2DmriRMSj9+TpLrm+MbOsU
	 uecFsNQQLemfd9fzlaceMsUei64aQ4P8YH2Q6bPPmVTkIq3CfXy3TECKh/X9A+0aO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC0606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DC0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylhOHs1H
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04bea9a93so881465ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751656; x=1797356456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=ylhOHs1HY1iOkGJV8IPniu3he+zJH2059RKPjKB4L1TxDuc6tVVR9Ob9hoU/0NrkmE
         EQJ2jkVJ3FecDla08++TWwOGxr6IDdD9rPx1k27DKQWWYScIDo35PlVHJZET2oRzMxyu
         efdsg49JI7+jT2szLKXtqDbzgqIXTAot7B6fDwSjzChm9u9H26nfHTICVVNTCX0Nvb4S
         e8iKJlEffDlf3lx4N/wRVYCSQHl4fEFlw4UwpEJ1/H247i2sW5MCoP1Uzadh1IE2pL9l
         35gs9E1LdML+vPTIZ+jQScGELPEWWdAsJZF165pKw5ES6BZqdwoYJ6RBUKVTHvc/ZJAk
         jftw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751656; x=1797356456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U+6eMo3y/GZoPEDAMwACA6lIedbFRC8n504HHMJscC8=;
        b=xOT6tSJGKMMDI61SqFAwtBrWKEjMNOgQ4jYYCFCCk8C5XnC4VTqq/PdwzoZYx3q8ww
         o4YoBnldrWAbEk6RxbEKP5sbkAoMhab9GpjPtrdkFmCCduBp5D3DXXdGnxgx1qXk+Tyk
         m8+20ZuQWJe+C+4GoEmE+Cu9AIChRdLfM1H9xbuoWtVygbnJcvBAQZZ1P7ccDhInpNV6
         8WZrvrgmDwD8zQQ7MMW9P3gyoNRLlvH0uhA874W5BQEwU+w4jBwnq9k41XPdnETxRgVn
         VGXtGD3N9kk4PQjAQCtsgssqVPBcRYkOth1LQ9qI+11iiT7Xw60fKt+cKz/EVo/2tOpf
         nl9g==
X-Forwarded-Encrypted: i=1; AL+hErEykZDH5/5Zm2rqfi+Crb0fHnu2H93z/W03CrcPv6lM/BtNdZ6ItNFIryTVvcx5G//bUtJt5eA4VwrUnyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUDpRXRc0er96QR7Ar8PMqWCJTwJPoiNFKB4WJeCJGsja3cUyW
	264wc2lYgXIAxzxZ4g0ZkvauBLAAEVIIXh0tfNqJ3+mAY0xEFd92IyE=
X-Gm-Gg: AZFdTZdpBYa/SHHULpei1mYU3Qw7f+Rwp/CcppPSwRFH8FtUq2z2iDncb85MMkk6fWh
	olHUe2lKMkPbkiMKiNu5hxMbj8L6FNoT6/6RZGxOA/itIh8XUSYP2J0srQxsQqyh1jzN2WW9S/S
	PfJrsP9C3rWk7meQtXVVQc+Z+npZfPVKAwAJwJoaR+YyQc/MJ+Cx7k1SHbomm2puUrXURFdyn2o
	zu32Py1ypNn0bewd12yU+0Dac2T40XtTUGUFI1V4mwaFNFmV7i8+HBvgvzDyXLQYzISXq7aoBhI
	ml7F2GF0hLawwvXgVtLb1uib17gwBYsq3QZrHvcI/RqtdH6tur1WkefoOxhJl/IAHQ2lPTvdCnS
	w2dA259OXds48+FAn/4NYmflA+NCtEfIbNEIS3Hm5TL4Q+WD/Zc+2oPhPRYD0W+NynYs0/KqJJR
	R0FwmvCI1MjZSTLMDFlt4UuVBV+tQ4Pr22ObBRRtgBw1rvPRAMWFBLdok9WobeQ+b3lbiwX2n4i
	ydLOmxgBy5ZVvu5Ya3IK1hcLYXl3Kcy/QDgM4f9Euo6Qg+SDgUCZE0aqafdFNNedMVyxs66+ujk
	npK4blRKjCOeP1fvxZPxzzF/4Avk6+90oq7WMFdShp9Z+0oDUOxHivkSMeBLClMQvx4K
X-Received: by 2002:a17:90b:3a48:b0:3b3:c930:35c7 with SMTP id 98e67ed59e1d1-3b86f38ca9emr309229a91.27.1796751655730;
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:55 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] dmaengine: ti: edma: Clean up channels after dma_async_device_unregister()
Date: Wed,  9 Dec 2026 01:40:46 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.2@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

edma_remove() calls edma_cleanupp_vchan(), which takes every slave
channel off ecc->dma_slave.channels, before it calls
dma_async_device_unregister(&ecc->dma_slave). The unregister finds the
channels only through that list, so none of the slave channel devices
is unregistered: the dma<N>chan<M> class devices stay in sysfs, their
chan_dev->chan still points into ecc->slave_chans, which devres frees
after remove, and their per-CPU counters leak. Once root unbinds the
driver, any local user who reads the in_use, memcpy_count or
bytes_transferred attribute of such a channel reads freed memory, and
a rebind fails because the new channel devices get the same names.

Call edma_cleanupp_vchan() after the DMA devices have been
unregistered, as commit c9c59da76ce9 ("dmaengine: fsl-edma: cleanup
chan after dma_async_device_unregister") did for fsl-edma.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: f4e0628ba37a ("dmaengine: edma: kill the tasklets upon exit")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_OF=y, CONFIG_DMADEVICES=y, CONFIG_DMA_ENGINE=y, CONFIG_DMA_VIRTUAL_CHANNELS=y, CONFIG_TI_EDMA=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds the edma device through sysfs (or removes the module); after that any local user can read the 0444 channel attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

 drivers/dma/ti/edma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/ti/edma.c b/drivers/dma/ti/edma.c
index b44af93f912c..cd457b33c965 100644
--- a/drivers/dma/ti/edma.c
+++ b/drivers/dma/ti/edma.c
@@ -2569,13 +2569,12 @@ static void edma_remove(struct platform_device *pdev)
 	devm_free_irq(dev, ecc->ccint, ecc);
 	devm_free_irq(dev, ecc->ccerrint, ecc);
 
-	edma_cleanupp_vchan(&ecc->dma_slave);
-
 	if (dev->of_node)
 		of_dma_controller_free(dev->of_node);
 	dma_async_device_unregister(&ecc->dma_slave);
 	if (ecc->dma_memcpy)
 		dma_async_device_unregister(ecc->dma_memcpy);
+	edma_cleanupp_vchan(&ecc->dma_slave);
 	edma_free_slot(ecc, ecc->dummy_slot);
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
