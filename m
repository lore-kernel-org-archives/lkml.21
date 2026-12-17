Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498209;
	b=WBnhdmbkL9vRHWFDhnycRPEq2FlOquOunJd7Vv1LoycOGf0LGCynaTZ6ID+n8TgttV1q
	 49wCDqUqLUN5GEr1f4tCSK4GspY4vrCV+X10h07uhZeaWYF1oZuYz7Bt9t4gabg3fwEQ0
	 hFfGMvEIncxhEGbYQuKZ8vJTrsGAQVgON5sXuk6+sdVTdD0fjan6IJA40C1rb4NeVR0/+
	 SrraXgGmUrIspebolMTdKuNhl50Z9yf03LSt4Zm1qtnmGfPFM7GTLywtfct34dnJ29ZDH
	 MdWMPaqt2WIrCaq5W4sO0hPNzuKRts+En8diVZoS1uWZnqXJdWXK/Pb986SvmtLlPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
	b=3kyUgk19oad5inWIFLV/luSRPTWyT9qMIizlnvM6ROdo1fE0kPC6fsLVtrioDN5qkN87
	 uRk8z6GFXqVxke1d3GZbptM0hqLRFxgTuRhwT/j1zD0XWUIGIbfzVXUbewtBnipphHAVC
	 1kBs9X3LYxJj7LPUZdjhYO8824BxPmNWj20MWCvsswvglVd0e/dFCL+ebZZvITNorCD34
	 kh1hIb4QpVQxP4FEms25t3LpoMCf5QBpUEYYI/4Uh8yVPOmVWj5WGsTaRn9oTkfDBb/9c
	 TkqxMg8GxX7fofQ9nXpsqSIF019mBZllZodfDACG3oxkdWERJE63yhZV0fnEgxT1Fiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFpp2kAS;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464D7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFpp2kAS
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso204057f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498207; x=1798103007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=OFpp2kAS/FkJyLUExIVyeWoAw+m/YwWrHrfqt675k4Vrrpfgr4ahOk3ZL9qTw8lJqE
         ZUuNP82WzQ8EWZMtRUBJXeDjvEExzOYH4idARnm0asVL5rl+/ZG6gITjoXlHraj/WhG0
         9JbgsuS6gT+uOA8v5KXZU93jn/NjYO/vOIENVPf29wBUhvPZUX9PKjsyjEr5bL40Ej/m
         xFeHjr6lqTxamXy23zowpgXp4ttgI8jB4lFOVpcixZzMV1e4dvpfrHkfnIDXiU5J4Tj9
         vPhGJKFoBLuaeGwAxJ18e1W1cRIo/onckO+qH329+sISxSC1HlhOy4sqNX2rhRPrw3UO
         Z/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498208; x=1798103008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlBfk3Iq4AJaTHiC0DB0x2SagxcG13CtehE+yPPCKhU=;
        b=15mYip/WfXV4rO/aSPqru6ipmhUZl74OShT6LEqlHgwXU2v7EZgNIuTbY+1x18EMt0
         d24H7NpQKZd8Fj/LAVIUzKwPURYNU2QrdeBVu9iuEFnsQ7DJnHEQJcudCxc9rE8rMKs6
         MLcMEo04QLVrSQC5GhbqtT1k0dKOa8iMtiRQPYvmmPUl0uUv3LuqAj8XjQcPM6uCv64p
         +of5Ajr0LP669d4K583DJiA5Qv+fMKgQQHfrXJaf6dn6MU57SVW4Lp7+aiFBIC0KQevP
         PcwCoIrERSKzDGalS4OdDEuDme7BncLXmY413eUMMnfGyHPxS76Z42bKZ/Z3wFaM//Vz
         GywQ==
X-Forwarded-Encrypted: i=1; AL+hErE8CQ5gGh1hrIE85gtlQ7tAaYKjsrvj6uKSYvv0lLu7bFhqBk4p8Ka/LlUNrtfoCYAAwkKDkdQoGfkRRlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFredeKDslU/9odRFNn93LE98hAxrJZ/Lj4JuEb8Z/4YGgoGMYe
	tsJB5jp2mgIZ4YAZmhnwdakkfxAowdo97qdujMErRMcMPv8gK6stpAAa
X-Gm-Gg: AZFdTZc7KX35kU6qMED654JqomUWq/8Aq+JhRE7NO6uUcTxf2kq9alwJIhW+96QiAYd
	y1oVxV7BQQOM2ctzDPahjFuH3F57BHHWQOrUuLXGZ93ECdHivv5mxArlk8Y+qdcG1JtDQHYm8+8
	Ho43gveCoBazA3E49WtuATZdB1vl/5yQcECssJ6OU3MQTHw0KYrDboNJby3OwwyNbszGkwngE3p
	yNJS8njv/PjHpfk+LQtWfD02e0IEUbcKCM1TABybLMT7LwzRl9zmHaY6BpNOn/MGEqQWkFosAie
	UTV/TfqzH+VB0PiJpmNfo0a8IJr9iaHwYih+04eUeeKSZU1ACLppsumkKLh0zUqAPbbT0Px3HSI
	PpoBdxcjnQX4FTWyDa6ikrXEL0xtnYZSs97vEQE8shsH3oSeXdNOhTcg9gu/5KNdMxJroAzNkV2
	xNAUdlt80liqfrsNKcIw9fY7OYdwDuMzt6/3XRf+y8+bg6SdVvJTXlGFAkpqNWNC7m7nQp3y06W
	BVH0CfiDph7qm4qw/tsEM62MaBfzQdl+/IHQE0S6R/qT8MAJsQCcaSjDRQv3PG8lxnepttqtizJ
	3D6yzXDuGCB7/9Zy8gh2uhMuG1oPi11Hz0PpHQnJ/JjxztrZT2Yk/am58r113+4=
X-Received: by 2002:a05:6000:430d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4ec1de58259mr2141705f8f.24.1797498207459;
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm6809304f8f.47.2026.12.17.01.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:03:27 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: bigeasy@linutronix.de,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:03:18 +0800
Message-ID: <20261217090319.409380-1-shanshanzhang711@gmail.com>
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

The primary handler reads ICTL and ISTA through regmap. Since the
driver requests the IRQ with IRQF_ONESHOT, the primary handler still
runs in hard IRQ context on PREEMPT_RT. The MMIO regmap takes a
spinlock_t, which can sleep on PREEMPT_RT.

The IRQ is not shared and the primary handler does not need to mask
the interrupt source. Move the status check and error handling into
the IRQ thread and provide only a threaded handler. Keep IRQF_ONESHOT
so the interrupt line stays masked while the thread runs.

I found this by static analysis and have no runtime trace.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Keep the initialization of cmd at the declaration.
- Put the handler on the first line of devm_request_threaded_irq().
- Fix the IRQ context description and shorten the commit message.

Changes in v3:
- Drop the use_raw_spinlock change from v2.

Changes in v2:
- Merge the two handlers and provide only a threaded handler.

Previous version:
https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..424b8e51ca6c 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -538,7 +538,7 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 {
 	struct meson_mx_sdhc_host *host = data;
 	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,9 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +568,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +823,8 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL, meson_mx_sdhc_irq,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 

base-commit: 7cc687aec9c3ea7a341d9e3f691266c67ac5c2f3
-- 
2.43.0

