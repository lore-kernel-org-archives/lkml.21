Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121939;
	b=s4LjWAJQIXe8M7Hnoi4Ip9NL0cLRY8q0P9GVE3tipUsYMWqHYx8RskVqzABfFyT619Mn
	 +m0gLQ+2egg6jMiBdb4fzUJBbLjK35N0If49L/AK5kRVDns257cRuirCJrzBz9zhUqvoq
	 HxRNlgDUfZ5sfi60JzALx2BOsmTD1EPjPRQL5j1+aTCkrktn5FFtJ6rXNArRqoJmI8dmq
	 ReTZOyTkkKbkJRO3QBtVWfRZBj7wOt0g+a0GDVDmBWu4UDvqMc99yBWANHzQMba6YAPsp
	 vFDsGp7l2nkgtUtSs3SM66HRRWkbDNh+74litG155rGH/e/DdTxPHAU7152ty1imqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121939;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/0tU8R3SFGSGruSoQMTxzPTunafQFgEU6UXPwJyO86Q=;
	b=U+Vvi4SMxHjQ1pmQa7jnCQLuNZYrMc2zdYvhy1vpXJr6AyZjgLkFdg/MzN1iDQtfL14t
	 icdV2yZVojwTcQXzEdfb50NWfNjdAKtp0U8HGkN+RnuxQp5zEdRelPbeyX0YMS7xJqg2d
	 q0Zy8qD/9iMh3yW5Cp3uAeDbnrvGR5gqjlqTJuN0oGTvFPNvVdwJTKSKFMIXKlASBVSgT
	 WceirXUzT4hXNG5fLOnhPAXSTBMa+Av1Jo7lwoCrrV8P0gixdZruvDDmYgSiwsXzvs3lN
	 s0gi7UGPSRP0stMyg4VjpuPfyKSIWnMr+1GElEzb9YxuHu/GQtPyP5MparFsBfZLH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=a6S6dlma;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48038606A696
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48038606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=a6S6dlma
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e34;
	Thu, 24 Dec 2026 22:18:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 3/3] irqchip/uniphier-aidet: Prevent manual unbind of the platform driver
Date: Thu, 24 Dec 2026 22:18:41 +0800
Message-ID: <20261224141841.1265627-4-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2a86b31e803a1kunmf4c5a2541d69b9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkpDVh8ZTEJDTkpNQk9MGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=a6S6dlmaDOs0d2Ohn8Bcd/9+8LvDLivAnNfkwz5Lh/0bTnFRnBzOtvw0JjgNKmFYgv5j4thSekIniW5Qm4JA3uAr0sVf6Ryw6FOoJwAIglSLiYp+9WrR3rLsGWemDaw+MOcCWbP0pV2j2vl1Qrbe+D4eJIWD05KLRkNh3qbW0a0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=/0tU8R3SFGSGruSoQMTxzPTunafQFgEU6UXPwJyO86Q=;
	h=date:mime-version:subject:message-id:from;

uniphier_aidet_probe() allocates its private state and MMIO mapping with
devres and registers a hierarchical IRQ domain as its final step. Since
uniphier_aidet_driver is a built-in platform driver with no teardown
path, unbinding the device via sysfs frees the device-managed state and
unmaps the registers while the IRQ domain and active mappings remain in
use.

Set .suppress_bind_attrs = true to prevent manual unbinding from sysfs.

Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Set .suppress_bind_attrs = true instead of calling irq_domain_remove()
  without disposing of active mappings, as suggested by Radu Rendec.

 drivers/irqchip/irq-uniphier-aidet.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/irqchip/irq-uniphier-aidet.c b/drivers/irqchip/irq-uniphier-aidet.c
index dca3c6003539..42e518ef9652 100644
--- a/drivers/irqchip/irq-uniphier-aidet.c
+++ b/drivers/irqchip/irq-uniphier-aidet.c
@@ -246,6 +246,7 @@ static struct platform_driver uniphier_aidet_driver = {
 		.name = "uniphier-aidet",
 		.of_match_table = uniphier_aidet_match,
 		.pm = &uniphier_aidet_pm_ops,
+		.suppress_bind_attrs = true,
 	},
 };
 builtin_platform_driver(uniphier_aidet_driver);
-- 
2.43.0

