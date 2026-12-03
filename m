Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290215;
	b=nx165VIVfDu7ozsAuk4T0J5FS6/FkQcDqyytmOInSCUILAAnYSMqF5M9QgvzZOorM2h2
	 3IT5OagbH+7qh8mCUIYkLEWVpCScc/KMmO23D+MW4G2hdzTvOLQYrTVXO184ox8fKecYp
	 pKJJQIuup4W8tWtadbs8D/gmTzYQIM3rsYj8RzDOngXK8dBOVjQDf7YgYhVAA+KW9N3p5
	 vIdqwwfddHsd7iCcgD0uwbNXwyXKTUtN2fLWCN3hp7l0LrGlNDlipUJy8qmE2tiux2LVg
	 6hqsW866G9qy13FH1SPTer47LeP9dNSb0ImalYg26OpPA/Zlph53W2DK6CosFEzrMCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290215;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4rT/dYMmECDlcixaMjxqOABEmibkizwSyWGZvBp5PQ8=;
	b=BlQf+IjrRXGPR/YCKbpDsYLndPOxCJ7z4hqKbHpUYufqgPBdN0stqLlhvXU5t+LSgafu
	 zmdPMnczxTNS0yn2/f74vGqrcKOsKau0prmTcZD1wvCjVDn1JXR9Nnjkc3kXl2KYvA/Sw
	 NsEU27L1f5EogOhC2W8NplIlIa1WB83EEuZgRUpJR9XWHnklj8Lp0FAB9fVQ8/D/oEnxf
	 NcOzmzzhl658fBMRwLjQ88oah15MtwTTuM+eMRvR4RVcxru4Iv2dUs6JMkxguf+HYS1az
	 bV9Yvw4QEx5xFUDRYKshJl8qCc/L85hDxXt4qSiRdwoT1O0o/oEABQpNyCq3aIrRXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RCqRxMGo;
	arc=none smtp.remote-ip=95.215.58.133
Received: from mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1765606A33C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1765606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RCqRxMGo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xQqR6NepKuyDXdqnOznX+JoNcj78i4JeXWIo5z4EC1g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290212; v=1; x=1796895012;
 b=RCqRxMGoeVmISFUOTZ5xXkF2fxt74ZIUkgq2v3nqx2v5ERcPgSKRjxwpbeipwgebPnq5jsfa
 uIdhnWxm2uDJ3No3suDDOnIP5h+RkntT/iaXtcTQ0J3hR/C0Q+SBGDPAW1uof8KgoVpz877el8w
 uxa38z16+7f/hTAfX7UlvWo8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4331bf169842e4fc;
	Thu, 03 Dec 2026 09:30:10 +0000
X-Mizu-Trace-ID: 4331bf169842e4fc
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Thu, 03 Dec 2026 17:29:18 +0800
Subject: [PATCH v2 6/8] irqchip/imx-intmux: Don't WARN on malformed
 interrupt specifiers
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
Message-Id: <20261203-imx-intmux-v2-6-a6db1eed3b5f@nxp.com>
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

The xlate callback validates the interrupt specifier cells, but uses
WARN_ON() for checks that can be triggered by user-supplied device tree
data. A malformed specifier is an expected, recoverable error, so the
WARN only floods the log.

Return -EINVAL without the splat. Also reject source numbers beyond the
32 inputs of a channel instead of letting the association hit the WARN
in irq_domain_associate_locked().

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/irqchip/irq-imx-intmux.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-imx-intmux.c b/drivers/irqchip/irq-imx-intmux.c
index a9c554eba958..369132b4677b 100644
--- a/drivers/irqchip/irq-imx-intmux.c
+++ b/drivers/irqchip/irq-imx-intmux.c
@@ -145,10 +145,13 @@ static int imx_intmux_irq_xlate(struct irq_domain *d, struct device_node *node,
 	 * the 1st cell: hw interrupt number
 	 * the 2nd cell: channel index
 	 */
-	if (WARN_ON(intsize != 2))
+	if (intsize != 2)
 		return -EINVAL;
 
-	if (WARN_ON(intspec[1] >= data->channum))
+	if (intspec[0] >= 32)
+		return -EINVAL;
+
+	if (intspec[1] >= data->channum)
 		return -EINVAL;
 
 	*out_hwirq = intspec[0];

-- 
2.56.0

