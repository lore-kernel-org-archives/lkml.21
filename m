Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290205;
	b=PUGEelUpdcsoYaP23oKVlWg9auMDCCq3nAbCQq75BfeS2kVJkIuqlWUsN26CHuNKLGsD
	 UhMcU3y3ptq2uF/Dj5ZCHA8VCpzI8DkwTspk87l9ymQm27Naqv55mDXNWFU1ZQfzMVpxV
	 c5zn0F+vkQihdPTj6eLaOadPAuhgmK5lqTYQcbDvdB6h7Wo2DEBqnX0pO0GDGfJThBkwv
	 4vSFEUnbj4k1KkgxBRNQgvosW7pe04XhUYpZIPcvrJHlQKKpFbTTTLgsYU7+zU23R4qun
	 ABfIylVYnfUnKwbzNM/rrtc3guVVh0TDCORP7vwQSe0SZlVeNwxUgNAMiuwvJ1AV4CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290205;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wkENjjTvP0gO8LRPNmA+3yuc/VYZZOToj0ZhoN+K9QU=;
	b=yOdaPRXjI1DmzxQlm45ko1lKOjPJeJ4AuY3rQjsJytaaB/E6Y15N6mub04BH1wROS7Ax
	 qPQogo0H84AqMBlj3TJNAWA+04O/Ia5Ur8/yeqbS1yhgksVRtPnO7g5qbcaKRGdj3P9wa
	 tiKlwPPiSURnguyJtbDUg+q3e4OJgbys+nrwHt0ZDl2nPGm1DyB83Q/XutlsqXQV/s5O1
	 4ffmaGkdzlKKgK6H+MvV2Rez2O9SEvtP1pcp/qavvDbM/A4JUzIE/ybgcO0DUNgB8G40B
	 6tUCN1CgeYgC7ikMKeWoH9Yxd03iw8nbwfaJWFN8FkBe4+CyiLmxsQPIQfDvny/ZmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I8rt1lMw;
	arc=none smtp.remote-ip=95.215.58.123
Received: from mta1.migadu.com (out-123.mta1.migadu.com [95.215.58.123])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBA606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DBA606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I8rt1lMw
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BkuHWDbh6rbuwk79pU1AyNnX+0GVed9Kr02gep7QWgA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290201; v=1; x=1796895001;
 b=I8rt1lMwHpT+pKBISoLriSE9xhBKEjrnoiXTUixjePf/nahIzrwu1MwJ7ie1xRo5vQyGlvGX
 8Favg00R63M03Oe94VDDsGmzT5DU/naqcfd8/FeIl1KJHnWyMnfwfk1E2JLpuPJSPg5kEDmEE34
 /fn+uS5EvG1OBMLV1uTsY9X0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 57a451147556b8b2;
	Thu, 03 Dec 2026 09:30:01 +0000
X-Mizu-Trace-ID: 57a451147556b8b2
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:17 +0800
Subject: [PATCH v2 5/8] irqchip/imx-intmux: Mark input interrupts as
 level-triggered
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
Message-Id: <20261203-imx-intmux-v2-5-a6db1eed3b5f@nxp.com>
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

The child interrupts are handled by handle_level_irq() and xlate()
advertises IRQ_TYPE_LEVEL_HIGH, but the descriptors are not marked
IRQ_LEVEL. Apart from the inconsistency, the flag feeds IRQD_LEVEL,
which makes check_irq_resend() skip replaying level interrupts.

Set IRQ_LEVEL in the map callback.

Fixes: 2fbb13961e74 ("irqchip: Add NXP INTMUX interrupt multiplexer support")
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index 8eae3ed121c8..a9c554eba958 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -124,6 +124,7 @@ static int imx_intmux_irq_map(struct irq_domain *h, unsigned int irq,
 {
 	struct intmux_irqchip_data *data = h->host_data;
 
+	irq_set_status_flags(irq, IRQ_LEVEL);
 	irq_set_chip_data(irq, data);
 	irq_set_chip_and_handler(irq, &imx_intmux_irq_chip, handle_level_irq);
 

-- 
2.56.0

