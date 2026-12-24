Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121935;
	b=IkCqL6Gxt+M3uEcZ6cYiRxoaMzgrSDNOfyBXheVhRwtBrofR8w79ltThem+Qyb7AOGge
	 0eJKGrvMJE8Lr5UZpgayUEAQYaWMYsetDuAHzkfRFeH46OzYepK6J9roieNVRk0tLp/bp
	 ajNJr7A5UCCoAjqgAqcc2tvF/mTZK4ubA2s5rUYn+mYRtS+I/WBNMK052xnp2dUIxrnkP
	 wsB3qRgM4CdtIF63Oph32gIDwj80vLKam6J1c6JIJgFPWZ+oCvRQXU3HJXU/f724iOknq
	 /RaXvyq2tgMGDrdG48mdeEGmrETWQD6GUPrioG/qt6CAABPzcTfC86R7GR5Q26yPHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121935;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=znjWvrXwBgG8dobiV4W8AVpFeJaR7/H9ENoO9Lv6Frw=;
	b=XKKRrsnk3p+2sSH1rXQf3taO4Fw28Pz75aFvJbaBDPZWlk/TFtOZM7FO6z2G8dijizkB
	 xD6bWkfCrQfjX7/7n74ohceNnrUL56gS58qWJxQQj81Uz+NOKtljWsMPTRaBPskOOPQ6S
	 k14/0V7ZLaflEPKKE2zmpV6HqSM6XQbYNp9Nl+h5m+KOgnoiPJi4xS+TKw6WD6G9jojYr
	 8FSoJvL9uHfcrpb3161ZXAxYz4SS9X+8DO2ZW3gjl5LBKCEH9GLd0nfTO27TKbgq0CtTk
	 wVkQy1FRkXhW9oGN5panpScpED3crAYk3USbr5rVAC9MddAH/gCxTYBGzHksE/8Goiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CFjAfo6p;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59630606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59630606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=CFjAfo6p
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7224640c5;
	Thu, 24 Dec 2026 22:18:42 +0800 (GMT+08:00)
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
Subject: [PATCH v2 0/3] irqchip: Fix IRQ domain lifetime on driver unbind
Date: Thu, 24 Dec 2026 22:18:38 +0800
Message-ID: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2a86b1f7f03a1kunmf4c5a2541d69af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQxkfVk5MGB9NGB1PTU5OTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=CFjAfo6p2CqTDgJxXBgq+WQDKVkgsy0cYGYI+zaQ5x13SrI4qDzr571wxV664Qpya5hghNYKoiq17XcbVpQFzczJ5o0enrpWhf3jescy791RklXQz8W3oAoWV5qHrCh0gslcQwYViitgzQ0J/dUdHo/yb+LL6kH+MficgceirXk=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=znjWvrXwBgG8dobiV4W8AVpFeJaR7/H9ENoO9Lv6Frw=;
	h=date:mime-version:subject:message-id:from;

The LS external interrupt, UniPhier AIDET, and TI SCI Interrupt Router
drivers register hierarchical IRQ domains backed by device-managed state
without tearing those domains down or preventing unbind.

Following Radu Rendec's review, suppress sysfs bind/unbind attributes on
the built-in ls-extirq and uniphier-aidet platform drivers, and add a
remove callback for the modular ti-sci-intr driver that disposes of
active virtual IRQ mappings before removing the IRQ domain.

Changes in v2:
- Set .suppress_bind_attrs = true for the built-in ls-extirq and
  uniphier-aidet drivers instead of calling irq_domain_remove() without
  disposing of active mappings.
- Track mapped virtual IRQs in ti-sci-intr and dispose of them via
  irq_dispose_mapping() before calling irq_domain_remove() on removal.

Compile-tested on x86_64 with W=1.

Guangshuo Li (3):
  irqchip/ls-extirq: Prevent manual unbind of the platform driver
  irqchip/ti-sci-intr: Dispose of mappings and remove domain on unbind
  irqchip/uniphier-aidet: Prevent manual unbind of the platform driver

 drivers/irqchip/irq-ls-extirq.c      |  1 +
 drivers/irqchip/irq-ti-sci-intr.c    | 44 +++++++++++++++++++++++++---
 drivers/irqchip/irq-uniphier-aidet.c |  1 +
 3 files changed, 42 insertions(+), 4 deletions(-)


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

