Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290186;
	b=ECPGTOlmHsgHlpIm7/JQXoxmDtTXbE4pAYn9afqz1OTV6Ndm54igxyMPxQ2KlBjZ+Inn
	 syi4NrIG37kVlz3VGyFXnVbp+csGg7gC4LIMNBIczitPQ9zX0VcLjiMbnB45TGbSafY4C
	 zp3Ry0+8ppHdV5dJn9i16DWoUJJa1ujMfECqo1rgn14ZCQ+nKrgNDcJbW5ZHlZ70FFwWe
	 b8DwdTrVSE3vSIr38LJDEaNOtwenJzhX0oaaO/omFiYpjYKEi+5BBcbOy2DR1dbCq/5YC
	 3nUpPXG4V1lHC5nEAzrC4n3co9ipR77jJ2ZBWlWnGUWBzhYhPcKDisCv4b6nwNyAH9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290186;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=bjzZbmZ/zQhT3qel//KfqSdYr/mAgOTYgGbO1DXAtBs=;
	b=pgxh9FwlruoQeLq3My6av5ZlmkeYQuDqnBatAEXYFshWwHwPrjXAdfSW49z1T5i7K7ak
	 w2NOvKOo5fJHVHVFBZtiQEdP3wMpqkd97SGLGCfHVQ/0mNNBiPOTJTB/PGeeN4T+KsVwm
	 Ai3z9DdmiFZ3a5cCrgp+//hUDtpWO8+TfyQO+m1RcsZzB48sqsHxFxVSmLgpZYakUGNpH
	 clWd5LlG19sEnvW5l3KYcyKZiotXgL6LsuVRSHAu45/AWbscq/z8lD/bGo9etynGqij7E
	 yE3Sw879QyJkltivkqq95jgI/rzfVO3uvoHL1T/B7lc8Cv2M5xM0z1mh3FgTcLbozIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWKcB+aH;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97F0606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWKcB+aH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kvJl0ZyPh8j3J1i2GZdZ3g18wTaZ/bzRnjcViPxdWsc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290183; v=1; x=1796894983;
 b=aWKcB+aHlI6+/xit6hDbiHtiFpoX/XRhJgGFZsAuAgoKMucANS8xeREKwERVSCEx+3mY+t/N
 hkV2ST7ZAlO+v3pXbSg58HFqovrupfvX1UxkEaIGtPl0mezF6adGFzHSJ3i56vsjiz9QcIpiJts
 IvCVXB3pyv4b/RScpmIm3Eds=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc01bf7f0cbbbdba;
	Thu, 03 Dec 2026 09:29:43 +0000
X-Mizu-Trace-ID: dc01bf7f0cbbbdba
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:14 +0800
Subject: [PATCH v2 2/8] irqchip/imx-intmux: Dispose IRQ mappings on remove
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
Message-Id: <20261203-imx-intmux-v2-2-a6db1eed3b5f@nxp.com>
References: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
In-Reply-To: <20261203-imx-intmux-v2-0-a6db1eed3b5f@nxp.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

The driver removes its IRQ domains without disposing the mappings
created for their 32 input lines, and it never releases the parent
IRQ mappings obtained with irq_of_parse_and_map(). Removing a domain
while mappings are still present leaves those descriptors pointing at
a freed domain, and the parent mappings leak on every unbind.

Mask the parent interrupt and wait for a handler that is already
running to finish before detaching it, then unchain it, dispose the
child mappings, remove the domain and release the parent mapping.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 7552a3d0c369..3b4eb9bd6678 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -296,10 +296,19 @@ static void imx_intmux_remove(struct platform_device *pdev)
 		/* disable all interrupt sources of this channel */
 		if (ret >= 0)
 			writel_relaxed(0, data->regs + CHANIER(i));
+		/*
+		 * Mask the parent interrupt and wait for a handler that is
+		 * already running to finish before its data and mappings are
+		 * torn down.
+		 */
+		disable_irq(data->irqchip_data[i].irq);
 		irq_set_chained_handler_and_data(data->irqchip_data[i].irq,
 						 NULL, NULL);
-
+		for (unsigned int hwirq = 0; hwirq < 32; hwirq++)
+			irq_dispose_mapping(irq_find_mapping(data->irqchip_data[i].domain,
+							     hwirq));
 		irq_domain_remove(data->irqchip_data[i].domain);
+		irq_dispose_mapping(data->irqchip_data[i].irq);
 	}
 
 	pm_runtime_disable(&pdev->dev);

-- 
2.56.0

