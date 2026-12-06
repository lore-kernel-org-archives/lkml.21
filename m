Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593433;
	b=lg2wO/O6CJKCxEmCDqlJ6cAhtELvuS1gbgyjFHkXmDTHOPuTWuDRyHTSsvROTbLIwd5V
	 S21PAflbNyvZe+iiqhSsdMzviKRVHY8tocptDLXEnToV2my8PJEo9x8oiav5IzsZLTMcS
	 m6zeITX7BAKjoTMbuuCWRxn5m0cVbkB3bfE3v2xhaNNqwb+H9ytUI6kuY2e3Xcnr2WU03
	 xwqFz2ugHA9DC308t2HVUYHJjcU0uHhMfusCrnJjsV8ql4Kyxx55617rfsqTGHYb39K0Y
	 PBZxKqfecdeVckN9fzlAK6JaZN4kFrt7ntLv8/qFPm0s82hHcsNBQIo5DdQFDZis87Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593433;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=TxEPgJFI9mx1uk6oL8uL6Lq6ytGitlJeTkkklcU6oXc=;
	b=AVA6DWgHDLsB9tVYXG88x7xv9hWWDFUTARFgxZAaUvg2fQKKT757x16QO+BVubFN26Ar
	 sj4UF3E+K/aLCGGI+4c+mw+t5d7ZI3TBvZ22kRF1xxyaTT9/vL0M6sBnx3GhOAIbc8gcf
	 9YILEUdXUOuUc+bBCGctSTT3UGHJsGHYDgTCh5yfpYf6eR9EKvfpHX3QM1J7MMxIzI1QR
	 MEl9DJcgPN1AhLMxru5kKnK+cMZJ+QCI/vtqyglVu7nXXCXEQ+oYj7IuQBlI3dbCwnC3R
	 yh9sRtHJ+ZOiuFq2/LfjRy8QMp9WqCJLS4XPi7XxXX9YmW/xWgdbQKR1+wK7wnLnF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=oKtqGzit;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AFD606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AFD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=oKtqGzit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593431;
	bh=8opAHv6j17wCxoKI0sO1feeYF+Db4IaHSerIMZvKJhA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oKtqGzitl4tGZYg2deNTccZxVwAEwMMNHP6IRvITQPuRPJ+rWCpXuMR38pMGlISCC
	 c3ycb8NQcnJPHrjydx5s+f5d/qh8izak0GeXLR/h7w1cULV4TFnbcKHQGXeaLcSvQw
	 3icuOgIpTp3C7QxD716JDMexKewdw9aO2v6PV+mfAgfS6nB2BhcW/S4mr0BbX+ioHR
	 mpL2wVf2tgSm2R6i0tVuy69liaDPbM56l241Fi64juf75tcUMgchxu5JiXBNL71W80
	 DdWI6B4W3b2x5G7YrzcwK5jRTabWJb+PlnfX6xF0nEZupmcuG9jlVkkNETy+zvj2tn
	 9xkFY7f/F4ysQ==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id A7D361C0638;
	Sun, 06 Dec 2026 23:43:49 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Sun, 06 Dec 2026 16:43:05 -0500
Subject: [PATCH 3/5] irqchip/ts4800: Use the implicit irq mapping disposal
 on remove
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
Message-Id: <20261206-irq-rm-mappings-v1-3-47f61a6ef487@rendec.net>
References: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
In-Reply-To: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

irq_domain_remove() can dispose of the active irq mappings automatically
if a specific domain flag is set; use that instead of open-coding the
irq mapping disposal.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
 drivers/irqchip/irq-ts4800.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/irqchip/irq-ts4800.c b/drivers/irqchip/irq-ts4800.c
index af4b40feb5e6cbc4d3a76a9d236ab3ed7b1f8807..630487849d5411af369099b8e671712e56b491f4 100644
--- a/drivers/irqchip/irq-ts4800.c
+++ b/drivers/irqchip/irq-ts4800.c
@@ -129,6 +129,8 @@ static int ts4800_ic_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	data->domain->flags |= IRQ_DOMAIN_FLAG_RM_MAPPINGS;
+
 	irq_set_chained_handler_and_data(parent_irq,
 					 ts4800_ic_chained_handle_irq, data);
 
@@ -141,13 +143,8 @@ static int ts4800_ic_probe(struct platform_device *pdev)
 static void ts4800_ic_remove(struct platform_device *pdev)
 {
 	struct ts4800_irq_data *data = platform_get_drvdata(pdev);
-	unsigned int hwirq;
 
 	irq_set_chained_handler_and_data(data->parent_irq, NULL, NULL);
-
-	for (hwirq = 0; hwirq < 8; hwirq++)
-		irq_dispose_mapping(irq_find_mapping(data->domain, hwirq));
-
 	irq_dispose_mapping(data->parent_irq);
 
 	irq_domain_remove(data->domain);

-- 
2.47.3

