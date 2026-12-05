Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485251;
	b=2NmKx0+TlwtWhudUy3sMv8NkYV+W7Zyo1/IStbMKFfPbeb6b5gRlKaEmUqEY6NshrG4F
	 8rnygiN3mkmaqZ/ZrD+U6NCcG159d+3+81YA/K0X/liZ+Lqq+j4ojsTgBERlR9LFscCAe
	 3HEt4RCbQf0S6Jwjzx9zlIkqMHK2n4aSafIroS439gkxIRsiEqidUD8k2V6mr2aSdi1qR
	 jhHR15g6FC7ibBuz7G3be41Ruydm7tzS2SqGphYoRdqQ0mQ8VleKygyxBhegb1GpgAXwr
	 CoOnPBej6ZHX1A9rgs3Vyl64Ymq4WqFwJESszYEK5nR+BY7pIlHhHOYlKHydS7IGOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=B3KIc32cplVEhMGPZHVyBVJ+CAs1F9y/f4M0t2mXyIw=;
	b=SyyeWKcWGg/hU7sNXjtxOXotgs4kNnHwwPPIZX6TEo04x+aUROGhRQoiEJvYlmPu5wJ0
	 XJplflVHgHWc3FmVhQa9wfSkpbbLceaYAmkJSzcG81HeEZmeZ6qOwR2Z+WC6BpnYwYXj4
	 tg1ulWU8m7slmCZsmTW7t2ugXPIWlIzSTCHIvf8i3tuFQaKhEqZCrhv573Tm+UUwet+lX
	 SsOY0FXzLdcrX7NcCb5AIl4n70IJ6Xd2RIbfAmIKECjGHyNcO3srOhob/MC8KzqFUaKwr
	 9qALRRYCfjFHUKtXXjwoaUvRAdpWge+1UWGOFoQNuMPWrtIYvuI1QoGzE5a8RSLmVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kx+nokcO;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87596606A68E;
	Sat,  5 Dec 2026 15:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87596606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kx+nokcO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=B3KIc32cplVEhMG
	PZHVyBVJ+CAs1F9y/f4M0t2mXyIw=; b=Kx+nokcOkPLF0hIklY6YiA554/91FPb
	WN8D7mTIl4864G2Ul+Fkq3pwHaGuxJMOdzF3lc7giS8yS8+DHi8qMv72Ap2hSxQd
	t8IP/1MfqBSqfGhcYO7fKXe3BlkCsB+rjWQ4tckjw6z9gQpCvw3pvjHT/1LJ7Sbh
	eQc6OX1zT0cc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S2;
	Sat, 05 Dec 2026 23:40:07 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] Add AiLian MR-DHV3 board (Allwinner V3s) with SPI NAND
Date: Sat,  5 Dec 2026 23:40:00 +0800
Message-Id: <20261205154002.13537-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID:_____wB3ZzlXMBRrYH4nMw--.1996S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU7EfODUUUU
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BcBnGsUMFffAQAA3k
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Add DT support for the AiLian MR-DHV3 V1.0 (Allwinner V3s) board with onboard W25N01G SPI NAND

Changes in v2: 
- Include board hardware details in the commit messages
  (PCB silkscreen, SoC, SPI NAND, UART0) as requested by Chen-Yu.

Patch 1 adds the ailian vendor prefix and board compatible binding. 
Patch 2 adds the board device tree.

Tested on MR-DHV3 hardware.



