Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642407;
	b=A4IgTLrC1zb3iT8wKlJNEwb+I/R/cI+z2JnFFR1Ubr80nLuxLr9X7v0jxNDuQOLd5lBX
	 HmqBvljYWgydWwXCsIvwp7qYQ72V6DgA78lwiIJi9g2qjO06zyf7yThbHxdHuSw8tFGoS
	 gkqSb75q5SZivX9SNfjSpmqGP/1rlwxbnnb1Z3T9xTeDYNzGAmM0RziD7iU8PbTc9rmBr
	 dPR7dIk2HsIfsgLTMpLPWwCeG8V9sDQU+rH+8eFdsc43SHxaDC2m9jV2xCwBUakiF8Aur
	 bs4IffMqDIZXfU4G/ixKfrfXmtYm6DrhDwkOV9jAGbgvrXnshjegWJibpHreGGa5lMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642407;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=lqN+l/jy0gKFU7xK9FBv6T02bW1y3ADL0Vd6fmjeu4c=;
	b=Il2b+3LqpSyQh3U24sDTyYu4/ajuBrzJbkYQV5JB9L6GOWf0FSnxnFON6umGFiTsWtHT
	 RkoooWVJ0s1SkGhOvgp3AQBhbDUvdzlw77NLz0bl7Bic+UfGgTygQm7w8fyYXfVBUXLuL
	 jxYlUn95+gogDgVAbi7LfxUPGRY0/jk7UUeRrivZyT0vwPl4jxGtX1nqtPHArdRqxODGq
	 AByYE9pN6m5jAIPGBvHCOr+9yJWEkhcqXaLx5A98HZo6QBLaA64T4zy3fRmDhuAY4ZuRf
	 1jyQPl7NbiiG7R6MUbyNMLfYGLn8hIWIAuCyTg+zzHzl6Hesz2nAdCZzMZdmKvyDt3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=Mg8Ueuj5;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37B2606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:20:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=Mg8Ueuj5
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9FD01497B59;
	Mon, 07 Dec 2026 12:20:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796642410; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=lqN+l/jy0gKFU7xK9FBv6T02bW1y3ADL0Vd6fmjeu4c=;
	b=Mg8Ueuj5Dhi/0W0Zecd26Jn9qkXQrIExgQDMRQVJkjFYuanX8Ln2JKSMVLxGcZ+A/v3Rl8
	pYMetkPYgQmnLdufx9jOcSKxmq4E91Hx3Zn6CbHAqCMXgDZzjVD+sXOePIpSn1E7Fp0Jmg
	Jw/Vzl//wk8iaTUYqqB5sX2Te8qHky5GkGs3cWlHoTAUZnOfXWRRPcVfG1XfooLpj6cgD5
	XqylfM8jl3nilIOuBdS97qke5jPZV5Kbdq1h+o4WUXuPQpV+4PfEd/oTLzzk4BH+CyOPd3
	CRd9EtcvdxVXDIXsHsWEUI9Dt8TJ2lVUgVdvUU4y6mxZqH6Ell3Mo8Du5JWZRw==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	linux-arm-kernel@lists.infradead.org (moderated list:MICROCHIP OTPC DRIVER),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 10/16] nvmem: microchip-otpc: Enable necessary clocks
Date: Mon,  7 Dec 2026 10:15:36 +0100
Message-ID: <20261207091603.37152-11-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Without enabling the main rc clock, initializing the packet list leads
to a read timeout on the first packet, at least on sam9x60.

According to SAM9X60 datasheet (DS60001579G) section "23.4 Product
Dependencies" the clock must be enabled for reading and writing.

Tested on sam9x60-curiosity board.

Reviewed-by: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - no changes
    
    v4:
    - Removed link from commit message and added Reviewed-by (thanks Claudiu)
    
    v3:
    - Rewrap lines
    
    v2:
    - Rewrite to enable _all_ clocks defined in dts

 drivers/nvmem/microchip-otpc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/microchip-otpc.c b/drivers/nvmem/microchip-otpc.c
index bf7e5167152cb..4286365686563 100644
--- a/drivers/nvmem/microchip-otpc.c
+++ b/drivers/nvmem/microchip-otpc.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/nvmem-provider.h>
@@ -241,6 +242,7 @@ static struct nvmem_config mchp_nvmem_config = {
 static int mchp_otpc_probe(struct platform_device *pdev)
 {
 	struct nvmem_device *nvmem;
+	struct clk_bulk_data *clks;
 	struct mchp_otpc *otpc;
 	u32 size;
 	int ret;
@@ -253,6 +255,10 @@ static int mchp_otpc_probe(struct platform_device *pdev)
 	if (IS_ERR(otpc->base))
 		return PTR_ERR(otpc->base);
 
+	ret = devm_clk_bulk_get_all_enabled(&pdev->dev, &clks);
+	if (ret < 0)
+		return dev_err_probe(&pdev->dev, ret, "Error getting clocks!\n");
+
 	otpc->dev = &pdev->dev;
 	ret = mchp_otpc_init_packets_list(otpc, &size);
 	if (ret)
-- 
2.47.3

