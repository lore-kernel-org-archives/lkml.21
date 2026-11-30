Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014324;
	b=FRTVfrjVucUVzE3fAIkJHbUDUyDOv+dKZF4KVD1MoExt9bjCi+mmhU+8cVR2aZz2qnHd
	 sCgaWzKRmJwiDVJtIRCzbp5IgnP97wRwtF+BthtJ9ktYNeO48N+Nv3yy/dXGBGxiGnIYz
	 D5TGVAVJLXhrPth4L4b/fTtgLVjdeHaiRFepoU7EwQecb5b1B2lssR/eTfLsCNkCVHsCr
	 xNCaCkGNhlSfCgp36cSHDM4OS/uHILeIVMxfCLfaEv8Zf2olmvDHjKxAuRFpuNnb9NcnC
	 4wAMzovzqq2ht3y9Mx3ixGDIdcnp1h6PMgrzT66OV+MwKOPlzehbbul4nIntT+19F8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
	b=tdMOOQM9/agGN7Wz5l30WygT9GuMULCEytWeRWNO5ppagpbev/SXZRtd1TevOY6PXrn1
	 t8Mxw/6aIXafUrJfOKbnJersAHWnmv8Jqd/8bRDN1aipisY0GB5nltqh25d8aiu4IFYFT
	 qElwCHz2ioIwO+vFRh4ZzcPNd2viBFlU4xgMzEZkVS9Yl03khZJZITPZwGlhdj/Fz+oUD
	 iVaJyFUxqcb+Ompn4TdWpmczlGDYB9f0gusdDbFecJcEQWtph9yxC9hwBzgU59Dts4rgL
	 2ep5S7izh2Vvf50abaBSWQOuUv8aMA1k27remrjfKh9NKQdGR4VfvOZ/imd8N7Ofmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z7I5Bi/t";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A7B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A7B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7I5Bi/t
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1164366c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014324; x=1796619124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=Z7I5Bi/twji5dUeXSlilmHzvAHMcgGaNCJ9VTDl3C9y7HFRNok6cANtcdHXNAFSmdC
         /urGCGVmT1VstbwRvLPaTiBcvZf+EsNJVhQybBNRxCrdMEP899KynYRF1XdNzwr96x91
         H60Th8BAGu0kr0CCa1MMmcSwPyX7T8HjBTZ/sYBhu52wZlOFZqtd0Tsuw0BXuWQsz+QT
         Fpv1tn4FVfoOKSmvjoIXisfE9sozWwgYLWYNUIsEvkPwRHZcPHdFlBbXOFlqdkv+V+Q3
         4vUofQ+7v0YC847MpnBd71WHEDpOT9TBo7IN0nmY6Dq9OOvNcPmjPxvmFrrES+/FDzoZ
         rl4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014324; x=1796619124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3JChGl5xnAVZME4/J1n4J0gG2o/MI76noz3vEM7JeM=;
        b=XNs8Xq4xcnWR6+vTWzoisWTFIbabwgAb2C7xQWLv5uyXGow0V25CFmDhuPgKG+xArt
         8Me+PXtU/yyhKrq27nChcRJHmIhkrsdCTha5ao3IC++J7rD69a3xul5hVS9HwQkRjXBO
         890tiSngj1I7Z8jqWbAym+O0IrAJOymmdHzdpB9fUPr1qpUI+pZSfndYHfOPDINqgun2
         8EGHlLF+78eHOSMB7U4ZDXDjxcrkztIGtNzKGwBp5ZsncaWS8nzJoHZW9y55XwwTuANi
         kZYJpCyaLl9RXjXY/a9kcNhCHu5fAEl6iu887/hb020VppuqGRcSoS8oSaksZCl4X96s
         pTwA==
X-Forwarded-Encrypted: i=1; AL+hErFn4um0kRFl4aTjJl2KI+qQcvRnhyw3IZyT0or1mIpHOf1iex564Fc+HYmo4y2iJGbaPkVURzE1N+JZTDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFvJ/Vb/0XC5FNK6KZXXvozm7jHRPPdbUeLjyADeMY6oAi5ZC
	nTSwctkdvLjzxhrsDhAQe9hN/9o9tvUnoIRhjnZl81We2bT/xzBbYFxeqgrRVQ==
X-Gm-Gg: AZFdTZfxIlKnBayTjEuhaHzHjH8pqdDBm/TGXHi/iobybYiao4Yt9eftl/ABwWfn9r3
	X8AFB0OqSxBd9I5nsY7bA4QVZ+9hqEDQJfGVLbUkMJB6mgH6mOlszzs2ZqYuWDWfeRh9d8WDL43
	S40waFOOGCOgkA79RKRh6VsOHIWQak2v4NA/17hu3UI0gaDrHH7OCWu4jM9uiM7cbZHk6PG9guL
	gWPCkhHX//XpP7zm9KAqS0+Lfl7yHQPRI/nGL2qJ8GM23jfy+HBepwI/KqX5YErh7/sgOtuSSlb
	45a9BS1e8Bdjv5fpD4ujBuC6fGTE0MWK4Twb5It3zhqkgoyJJn8cd4RBNw4K8wWKqnRxcn0+wk2
	XxERlzFrRmqJ5rFOIF60IfO8xTrm806hBxreNDdH7RebQdFZdW+fl5cxBaGluZBZHVctc9GC0MX
	YbId9eseR42TSrEXNphNLmscUzjB6FYDsmgXllyQOtF6CTfg+aS7SrFulERnPTPcm4zuHKCUIt9
	vl/YNfJ9Rvv+gHjdfRimYmpYmxOZGFm37KwKirIGfP1dauEmkBlkuipWMAmXxyWQXW1zxCsQ4PX
	jGBMbPn+Up7NZZ1LiNffH7070WlSbUX+BvJAg8565+TYRK8=
X-Received: by 2002:a05:701b:42d1:20b0:1af:d88f:fc51 with SMTP id a92af1059eb24-1b5568edb1dmr34604897c88.30.1796014323569;
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm83020074c88.13.2026.11.29.20.52.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:52:03 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: loongson: unmap the DMA resource on probe error and remove
Date: Mon, 30 Nov 2026 11:51:57 +0700
Message-Id: <20261130045157.642174-1-congnt264@gmail.com>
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

loongson_nand_probe() maps the "nand-dma" resource with
dma_map_resource(), but nothing ever unmaps it. Both the probe error
path and loongson_nand_remove() go through
loongson_nand_controller_cleanup(), which only releases the DMA
channel.

Keep the mapped size in the host structure and unmap in
loongson_nand_controller_cleanup().

Fixes: d2d10ede04b1 ("mtd: rawnand: Add Loongson-1 NAND Controller Driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/mtd/nand/raw/loongson-nand-controller.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/mtd/nand/raw/loongson-nand-controller.c b/drivers/mtd/nand/raw/loongson-nand-controller.c
index 320d009ebf8c..74a3bd384e2f 100644
--- a/drivers/mtd/nand/raw/loongson-nand-controller.c
+++ b/drivers/mtd/nand/raw/loongson-nand-controller.c
@@ -125,6 +125,7 @@ struct loongson_nand_host {
 	struct regmap *regmap;
 	/* DMA Engine stuff */
 	dma_addr_t dma_base;
+	size_t dma_size;
 	struct dma_chan *dma_chan;
 	dma_cookie_t dma_cookie;
 	struct completion dma_complete;
@@ -766,6 +767,9 @@ static void loongson_nand_controller_cleanup(struct loongson_nand_host *host)
 {
 	if (host->dma_chan)
 		dma_release_channel(host->dma_chan);
+
+	dma_unmap_resource(host->dev, host->dma_base, host->dma_size,
+			   DMA_BIDIRECTIONAL, 0);
 }
 
 static int ls2k1000_nand_apbdma_config(struct device *dev)
@@ -907,6 +911,7 @@ static int loongson_nand_probe(struct platform_device *pdev)
 	if (dma_mapping_error(dev, host->dma_base))
 		return -ENXIO;
 
+	host->dma_size = resource_size(res);
 	host->dev = dev;
 	host->data = data;
 	host->controller.ops = &loongson_nand_controller_ops;
-- 
2.25.1

