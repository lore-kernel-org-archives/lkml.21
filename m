Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.20.114.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958383;
	b=Tpc+4ZCwAgyIKe9zXFSgo4Mc2igdeBjTsGAwfz2my8dyKYlbYfb5qkGaTWxVdrM5gt2Q
	 M/z5IdKEyPJY9Weru9l5yol8pbeQxZ7AmOQCBgBmCw1bVb4DsfeGQTXL/l8s5wiyKs8Jh
	 rPIESwmNG8dUvgu3MO1lVyFu1FwRuMbAHLVZ23RZzdUIXyVpBrKcsjxEkg/P1/fXHtW+B
	 fxjF1o5Xk8kNutxay8x16BgiRrhB7RvB6bd1Nul2DN7X3Sih5ktBXkt3nNAu0P4Xt2b6a
	 KUAn+lGx5MyvikQVaWO6+3cmzWmJg8BdO84qzD2J0i9nn8xYkSQvM0qaPI8Qf/e0vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958383;
	h=DMARC-Filter:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:References:
	 In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XrtX+LHuUQr/3hThUHcAgdimpWTDPOKt43PMR3xZYx4=;
	b=K9FiTnMjXaF8DW0v9ctYJYCYb6PAVijEkVA1HeO19cGyu8Aq4m8bMi1pLChUzBloSI84
	 qtKY3+zCacZl80ZlO2UPvgj9pmqmqnDvZDn7LRmdSg9ngTfokivF3ethK9hH0Btg4So3r
	 77tIO84m2aYJr3ChWghnQz8HPVLbHJY0M4qPKTGNd+U2F5LuNxQsU6GA3Q0EtOShY3v+i
	 bzxqFPUiFKmweGi8BWkOjKG5piCHULPJXD/EPhV15EYR1q10dOvsjQXTli5r4gaeuwt0+
	 o/o8Qg8u33B2z1Hum/e68rg7i+gQr8RVD9FnfYzgqTRDz7VWAjwl2WdVtplKvSOKAIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	arc=none smtp.remote-ip=211.20.114.72
Received: from twmbx01.aspeedtech.com (mail.aspeedtech.com [211.20.114.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6894E60A2613;
	Fri, 11 Dec 2026 03:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6894E60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Fri, 11 Dec
 2026 11:06:15 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 11 Dec 2026 11:06:15 +0800
From: Ryan Chen <ryan_chen@aspeedtech.com>
Date: Fri, 11 Dec 2026 11:06:20 +0800
Subject: [PATCH v9 08/10] EDAC/aspeed: Disable interrupts before requesting
 the interrupt line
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
Message-ID: <20261211-edac-v9-8-c8fa9101bb42@aspeedtech.com>
References: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
In-Reply-To: <20261211-edac-v9-0-c8fa9101bb42@aspeedtech.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
	Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
	<linux-edac@vger.kernel.org>, Ryan Chen <ryan_chen@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796958374; l=859;
 i=ryan_chen@aspeedtech.com; s=20251126; h=from:subject:message-id;
 bh=sU4foj7pzQHAR/2F+KfWFnpzQfKmq5x1NhrHB9sgSug=;
 b=FsxHuZXNWApL3LEXEbmDT0i1MLn0bb3o0bqnDxgNFkI6f4SsbEye3w/Lygzpm/weQfYN3HOAx
 oM79ZceXLdXCwOyJY15yIF3yQ46NC0vxIfh21EIKfxXc+HHxF1kw8JC
X-Developer-Key: i=ryan_chen@aspeedtech.com; a=ed25519;
 pk=Xe73xY6tcnkuRjjbVAB/oU30KdB3FvG4nuJuILj7ZVc=

Prepare for the AST2700, whose interrupt line also carries memory
controller events the driver doesn't handle. They may already be
enabled when the driver loads, so turn them off before the handler is
installed.

Signed-off-by: Ryan Chen <ryan_chen@aspeedtech.com>
---
 drivers/edac/aspeed_edac.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 84e7f9851b9f..94aa0f9ffff9 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -227,6 +227,9 @@ static int config_irq(void *ctx, struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	/* keep interrupts off until the handler is in place */
+	priv->mc->set_irq(priv, false);
+
 	rc = request_irq(irq, priv->mc->irq_handler, IRQF_TRIGGER_HIGH,
 			 DRV_NAME, ctx);
 	if (rc)

-- 
2.34.1

