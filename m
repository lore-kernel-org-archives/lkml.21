Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756795;
	b=ODvPmPMC8QTO+ig3yiBR5cF/kR0RhwIHLuYT+Ujb1xBdxcoTvfSNIjFPoRlByyYJkBd3
	 yDGbYaLg1+I1UazL5GCT+aKZ75sWto4pjoju9H8tmIhdefrd/Xlcv7pTs5isPdfCJ6wi1
	 nUIvswMznrCYCdbVpB4aE+cGDReTd8MZqMbL+vP2xUUU0TowEW5DSKAnYH5WyDBt4P3bL
	 IAydi8c3PGt/dNYxdd11/LEDTPx49k0rxsoeqfRAfYhDuu/8FxdS/4QxGLi2aup6g8VXQ
	 s7iM6WHUqry7HDyMQXAyi7IFIXAHPIV36CxbHH7/2aYqrCPQMSuu6Okc9aIKvU3xefg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756795;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ecKwxlY9tPe0Nef/5PDWQoB/cWI6YufcR995ZO4Gx50=;
	b=ktYFPa7XdlcY7Tcv0TxAtW7JoUyu0YTIcKKfiaclg6dUg9kPlRk7mKMxv5SV2WNZRrgB
	 MQWdXGwXFpJftByxMw+/cUA4L0cygilcFWc6+7GzL+SlF+nnHLAh6kc4PtELJcxnOv2yU
	 nzugV+qYbrrIDF/dliKa6jYSkaomyTBLaVddUIg35+YwcOiffxKNHnEnNXh6n10/cY2pY
	 49ncxqK4rfeJRDTPKwbJ/OeSgddXdN9wifDss4WIdmza5b6TzdTOeD1Hipxt4ZK7+xt1V
	 o9dEuO8XbRFu7/dooVzL7fFjvtDlwFjXETT0lq0IGM6E/MXHxhoNAfQ8xOh+/0r5sNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gr77nKcF;
	arc=none smtp.remote-ip=95.215.58.226
Received: from mta1.migadu.com (out-226.mta1.migadu.com [95.215.58.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70385606B4D5
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70385606B4D5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gr77nKcF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756792; v=1; x=1797361592;
 b=Gr77nKcFU35V/TE/CcW/VTA3wsaDisl6M3EIYZC8C8xFI04lbo58Q8Mgyw4GBQvyjSbZnKaY
 x6eLY4i7gTceEYbAAe7gAwnY6cNBR65KoDxGC6doTlHx7+ZagHynhhMY9j0cRBtoSE+F+0mKfOv
 KUP7c1krRcxTrJwD0kAMIuAA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 22555825fd1152e5;
	Tue, 08 Dec 2026 19:06:32 +0000
X-Mizu-Trace-ID: 22555825fd1152e5
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Date: Wed, 09 Dec 2026 03:05:36 +0800
Subject: [PATCH 2/4] pinctrl: k230: Enable the IOMUX APB clock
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
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-2-1412e6c93649@linux.dev>
References: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
In-Reply-To: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ze Huang <18771902331@163.com>, 
 Conor Dooley <conor@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Ze Huang <huang.ze@linux.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1461;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Wb5kodaGkPYUpKoYyagYYv000io6fyANiwzCaWTG4/0=;
 b=3VyjvO6OHks39BoBHHFGkoO7pxYY5ThIpu8KygSj8qdkwn7N9WneiMy/OZDc35XjL2sqiGReR
 4lrotBjx24nAVpWDWEFVGh6JERonzYjrWV20nCxxg1rrtd3UyOawY9l
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

Keep the IOMUX APB clock enabled for register access. Allow older DTBs
to omit the clock and propagate failures for a supplied clock.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
 drivers/pinctrl/pinctrl-k230.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-k230.c b/drivers/pinctrl/pinctrl-k230.c
index 668bb3c4dfbd..aa9c57c42dba 100644
--- a/drivers/pinctrl/pinctrl-k230.c
+++ b/drivers/pinctrl/pinctrl-k230.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2024 Canaan Bright Sight Co. Ltd
  * Copyright (C) 2024 Ze Huang <18771902331@163.com>
  */
+#include <linux/clk.h>
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/of.h>
@@ -587,6 +588,7 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct k230_pinctrl *info;
 	struct pinctrl_desc *pctl;
+	struct clk *clk;
 	int ret;
 
 	info = devm_kzalloc_obj(dev, *info);
@@ -609,6 +611,12 @@ static int k230_pinctrl_probe(struct platform_device *pdev)
 	if (IS_ERR(info->base))
 		return PTR_ERR(info->base);
 
+	/* Older DTBs do not describe the IOMUX clock. */
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable IOMUX APB clock\n");
+
 	info->regmap_base = devm_regmap_init_mmio(dev, info->base,
 						  &k230_regmap_config);
 	if (IS_ERR(info->regmap_base))

-- 
2.56.1

