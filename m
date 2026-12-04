Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375819;
	b=FK4px8hQHA6w7696jPnxVbrbc7jNeHsvlnWx2NlKvnBFoyH7SoyUP/3rPSHMIQeXbsUZ
	 18vrHBfXFTAfK/vFKdg1zqbQGGJ4s4ITVilz+E5SnXzpZztLkvvfCP31nJlos6kbrsHoI
	 t8Yi9smlgmTZPDFzNZYK522HNPSBtvN1UCVB45aGFBvgSWVX7SGGgx20ETVLagBr46P9g
	 TqA3r30HgJ+O67Pyd6nsIOtLFIFzhroHedXft1M0xNNm1JVN76ITCXQbEFva2xFrOJRhK
	 3bHWJM/LYJbNeyyA9kS1wHpW4m0AV2rXqg/15wWXOK5kQAnVov+MxumJjdEfq53scJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
	b=eFJZDJ+WJrzb9cLu7qo8q5ph0lvK+X5T+hUlzEP3XISU/h0hgE6sGQ5PrB2zccjPCtFn
	 USY5qjknGT8PV2DrhtQsHRSjBB7hHdIhBqNSPea031CyCv9KjLIDCNBBlXEvufC0iMJrv
	 loGlyq6a6QTbFjYaeEt+PMDG+5V63buf0cyMLOUjAHzEDlXdj76hKrb9Zk9T1PFJLHkad
	 50QySn0H2e5+C2PzOefgkvNHSF7VpnX9H64P9aVIKiA9L6E9nH9eLALfnZLNyHUkBeChb
	 LjRXuxN3YLn17aNTsscamCaPFMWEhc+GnB1OZW4YNQ5r36olGpV/GRAFLQHfENRpPTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzDJDdKn;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8896606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8896606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzDJDdKn
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a06e79e152so382048b3a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375818; x=1796980618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=xzDJDdKnyasNsLWfmy2Ue9pHzu8UsyrNMTbvMVJDdII3KXPDoJ29fF039EBH6NwS6s
         K7ahRo1uWixaVhDSjsAiuufU0J0uZsjJbHRPevaQoB9NHifTIh5ypJ8xFeMYULurOMLT
         zhLpOoUzNI5nAB1ZMXhPMuYCv5sUZ2Z1azbPGjQsYnYdF8QnfQ7gzUMnFfZ0xYNo6fKv
         /Q3sdztg/RyWm4YWfWXXeZjRsIzQQHB1820TCi/AYJV2QLMrKw4Bhev4VbJkxxcot+is
         h+x85bNTAhTarmlwD8ZbNF16Aol16GuK+GHmHDQ1OxVrNhf7m0aMlt+i4CHSGGPPI2Tg
         HJ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375818; x=1796980618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=470tX+wix8EMyZZqgB8zqJ7rAotZxf2+dgu5yMMH7XY=;
        b=dPthfabo3znoZfLs1N/e3KxfO6ShCFDs1HRnp9pcq6oHhcRFS7wAjTAyJWddDA4tY4
         x58yHtpm+PEaJF5Jgnm52YL8Xua2pHoxQAL895XAPA5jbwKYg6L1XjlIsZOeATulAj7D
         g//rld6x5pBX6cmdNHjWgLLh4Lb/xf1nYcUjaU6ElXqjhUe8U4tvDo387VOF7gDzHnyg
         5ypSPymZSygruping2ZTFKr3zLKiyyH6uLLLr0ouOeDsvPgcVwzsN7nMSxBCm7iTCkOQ
         uLfuVV4Y5D3qBX0rDZfMvaiwzhLpztC2iP1S/Tau9IuSBBxO0MM59L5HRnl2WT37GmGi
         HrmQ==
X-Forwarded-Encrypted: i=1; AL+hErGMeZlivcBNnLeHU0Cww+fqH4yuJ2KNzYjO6cO33gPVLyeeV+AQeFkCmnrC8GrXfgT87QCSGOw95ixK6sA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RXUiRk4rDheG+BaJLL82sQviQiaGEGsbmloxGsZZ5KCakyxZa
	/IaRKV5kIgpJdrPfP2NkRzj+jhGnTQX2A4n6poGRi0nc7KIOUpQjJFKn
X-Gm-Gg: AZFdTZfMGihwBp16u7qARDdpaHdYOryfluv+AImJcf83MOjxxIz+i0a/riLe6viQABW
	1Wm2cQWObMPwXG8Nokw2KE0RXZ3XLnoQG7uhvrG94d7wS5C20skpsUEr80PsuK0wcy52BZxX7W8
	vBELCVgzSlfd2NlwaM53uVJxXnwzDnidxSU5ayzawLQIwImTlyT3/jzu2eb4nqIvjKr0/wl4GLP
	7a3/cmP/zoq6u6BGADHkDQBZdtNj6KIwG9aU35uI2Dmu2uHAfKjbwzc3HvduF6OIOqLEP45bACT
	rkmp/dUuhg7NBzgeQJBP2JfDrEcuANtsiSc7BQWIWt7YrnGzy68vv1W/Uf65mrMD1BvXBw1lk6Z
	ErlQqnrPutMywr6uCTBj/1RaIUB585Bd0moay8jJNcAmEzrIVVy3fe5f5FWnOW9X6wRIDaVyuGQ
	6zdaiYmCEotrj22GzHKB3riPLJkPV0//rpW5nPnbYw3Oy2o8UBoIaJXdDXp/flXUOf4SYcvfjhy
	hIXwaZI7TGdQl16HkeExsjkdIhriWmPMRoBR+Xdt0EniNe4HBv9KbqWWMDhxTWoZESV0f6qmr1S
	P8YwsmCh87W7dvOMQIroLTX64ATaUXidDC4=
X-Received: by 2002:a17:90b:3886:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b5e0622c70mr1012784a91.29.1796375817809;
        Fri, 04 Dec 2026 01:16:57 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm2885970a91.11.2026.12.04.01.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:16:57 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com
Cc: tudor.ambarus@linaro.org,
	kyungmin.park@samsung.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v4 4/4] mtd: hyperbus: rpc-if: accept vmalloc'd bounce buffers
Date: Fri,  4 Dec 2026 17:16:40 +0800
Message-Id: <20261204091640.444442-5-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204091640.444442-1-leeonion.muyu@gmail.com>
References: <20261204091640.444442-1-leeonion.muyu@gmail.com>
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

rpc-if copies data with the CPU only: bulk reads end up in
memcpy_fromio() (rpcif_dirmap_read()), and writes go through
write16()/manual transfers, so vmalloc'd bounce buffers are
safe to hand over.  Opt in to keep large read()/write()
transfers in one piece under fragmentation.

Only rpc-if opts in; am654-hbmc has a DMA fast path which a
vmalloc'd buffer would bypass, so it keeps the default behaviour.

The flag is set on the hyperbus device before registration and
copied to the mtd_info before mtd_device_register(): partitions
are parsed inside that call and inherit the flag from their
master at allocation time, so setting it on the registered
master would come too late for them.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/mtd/hyperbus/hyperbus-core.c | 1 +
 drivers/mtd/hyperbus/rpc-if.c        | 1 +
 include/linux/mtd/hyperbus.h         | 2 ++
 3 files changed, 4 insertions(+)

diff --git a/drivers/mtd/hyperbus/hyperbus-core.c b/drivers/mtd/hyperbus/hyperbus-core.c
index 4d8047d43e48e..be6dbed113385 100644
--- a/drivers/mtd/hyperbus/hyperbus-core.c
+++ b/drivers/mtd/hyperbus/hyperbus-core.c
@@ -114,6 +114,7 @@ int hyperbus_register_device(struct hyperbus_device *hbdev)
 
 	hbdev->mtd->dev.parent = dev;
 	mtd_set_of_node(hbdev->mtd, np);
+	hbdev->mtd->allows_vmalloc_bufs = hbdev->allows_vmalloc_bufs;
 
 	ret = mtd_device_register(hbdev->mtd, NULL, 0);
 	if (ret) {
diff --git a/drivers/mtd/hyperbus/rpc-if.c b/drivers/mtd/hyperbus/rpc-if.c
index 9eacc9ec7382d..dc172709d1267 100644
--- a/drivers/mtd/hyperbus/rpc-if.c
+++ b/drivers/mtd/hyperbus/rpc-if.c
@@ -142,6 +142,7 @@ static int rpcif_hb_probe(struct platform_device *pdev)
 	hyperbus->ctlr.dev = dev;
 	hyperbus->ctlr.ops = &rpcif_hb_ops;
 	hyperbus->hbdev.ctlr = &hyperbus->ctlr;
+	hyperbus->hbdev.allows_vmalloc_bufs = true;
 	hyperbus->hbdev.np = of_get_next_child(pdev->dev.parent->of_node, NULL);
 	error = hyperbus_register_device(&hyperbus->hbdev);
 	if (error)
diff --git a/include/linux/mtd/hyperbus.h b/include/linux/mtd/hyperbus.h
index bb6b7121a5427..c753cade9d82f 100644
--- a/include/linux/mtd/hyperbus.h
+++ b/include/linux/mtd/hyperbus.h
@@ -32,6 +32,7 @@ enum hyperbus_memtype {
  * @ctlr: pointer to HyperBus controller struct
  * @memtype: type of memory device: HyperFlash or HyperRAM
  * @priv: pointer to controller specific per device private data
+ * @allows_vmalloc_bufs: whether the device may receive vmalloc'd buffers
  */
 
 struct hyperbus_device {
@@ -41,6 +42,7 @@ struct hyperbus_device {
 	struct hyperbus_ctlr *ctlr;
 	enum hyperbus_memtype memtype;
 	void *priv;
+	bool allows_vmalloc_bufs;
 };
 
 /**
-- 
2.34.1

