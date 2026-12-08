Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756778;
	b=cqFglCDpqrZLFw14fK2k3DJn03MqLrZYVWL1e3LoRa7MNlr60Mod2QySjg8/eKoJi70d
	 xpbxrxuc64Sr2sCoOK24u1DBkuoIRxCYwHQZjm2Hy1YloOo5i/FFb8/7LCSbkHDWFo9mk
	 pIUImS/jRYsQ55G4B+zgtRawXpBgKJT7LuMoJUiX9dfwEarWHGIApo/bYhD7UiKNp7Xpl
	 xePS0vIHP40UWT6lqg1Qswuttyo7HdRruDdG4tKyPmmyPDp0W8wnDK8mL6dHFrTEbJ/AD
	 LEXAMhLn4gM5Miq0J3mbCG4M0qx/ViDNgV34eg4KXHrsV3eVrb+k/HSQRwSZcVkr4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pW2TM4CpIYWDbRMdXZM7WbC4ts6j2fYNvFrbwrZdpR0=;
	b=VwwdtrV5QF5cRPASlHk4ewElfFtiksH5ghdF/IoRXQd4IUovX5fPtqpswuw3xUx/ccvd
	 g8TV5c4xxeeHhnU8N+2Xb8Us2FH/id738l+AbNcid1VxvbgFe2LSjveV/jxHNLnJb7rLH
	 eQlhTkSMr/bMQhrJnPiukUAslPfG0VoPFWpoHhi5iZAgP/IdoG+csTt1BTfHNT9lJ/G14
	 KG0QXk/fuFJcJaFnBzoGoDxJ2VeP0rtIfEr2XLxzWYm6kWVmsE7d8s+QeUAS2rCfa9VhH
	 KPIVefjTzc98EcBqUczfhWiyZcdV2FtNPPeJK1DQE9Bud/s0UvCwWHke22toMXCLQFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w816lega;
	arc=none smtp.remote-ip=95.215.58.214
Received: from mta1.migadu.com (out-214.mta1.migadu.com [95.215.58.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E724B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E724B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=w816lega
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796756775; v=1; x=1797361575;
 b=w816legaajudvtAAZt8qUOri5H9MzTmrCF8naYUa27Fk6cQCMRmz8b3p0obQCVYINMMsb+Ya
 OudFWqXd25ePznBfzyF524wh9g/x2MeOrI6jfufsAAlr+wdlbHpVqpXql8bITglCRdPKdlqe8DO
 WpY9gh2dwDxWUXe3pEzZJ1rI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1cd59ad480662273;
	Tue, 08 Dec 2026 19:06:14 +0000
X-Mizu-Trace-ID: 1cd59ad480662273
X-Migadu-Flow: FLOW_OUT
From: Ze Huang <huang.ze@linux.dev>
Subject: [PATCH 0/4] pinctrl: k230: Keep the IOMUX APB clock enabled
Date: Wed, 09 Dec 2026 03:05:34 +0800
Message-Id: <20261209-zehuang-k230-b4-pinctrl-iomux-clk-v1-0-1412e6c93649@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAP5UGGsC/y2NSw6CQBAFr0J6bZthGEW5imEBbSst8nE+hEi4u
 6O4rJeXqgUcW2EHRbKA5UmcDH2EdJcANVV/Z5RrZNBKH1OtTvjmJsQdW50prA2O0pO3T5ShCzP
 Ss8WzStlok+UHYoie0fJN5l/jUm7sQv1g8l/x/2H5FWLcbzeoK8dIQ9eJL5Ip3xu0pKFc1w/ZO
 jZesQAAAA==
X-Change-ID: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796756753; l=1294;
 i=huang.ze@linux.dev; s=20260704; h=from:subject:message-id;
 bh=Eo3k0Xd4TtN8DHNoWZvKybnK4zu87Ip9GNlanHr/MRg=;
 b=WooBmsQc65BliiB/yMyqaj/ayr+i3bOjWXc3A645Y6GTvl6eTU/chAeqp5a/P1L3l0YYOy7Md
 WvUylaVFmP/CawLBXL3FmOeyTRKXQAb8nhTP9WMYt1W4jz5n4bJ+tgv
X-Developer-Key: i=huang.ze@linux.dev; a=ed25519;
 pk=pSsISLZF2ubEjJRmslsa6Ps4W3yAuPY7yaircQTlQQU=

The K230 pin controller needs the IOMUX APB clock for register access.
Without a driver keeping it enabled, unused-clock cleanup can gate the
clock and leave the IOMUX registers inaccessible.

Describe the clock in the Devicetree binding and connect it to the
IOMUX APB gate in k230.dtsi. Enable the clock at probe when present,
while allowing older DTBs to omit it. Build both the K230 clock and
pinctrl drivers into the default RISC-V configuration.

Signed-off-by: Ze Huang <huang.ze@linux.dev>
---
Ze Huang (4):
      dt-bindings: pinctrl: canaan,k230: Describe the APB clock
      pinctrl: k230: Enable the IOMUX APB clock
      riscv: dts: canaan: Supply the K230 IOMUX APB clock
      riscv: defconfig: Enable K230 clock and pinctrl drivers

 .../devicetree/bindings/pinctrl/canaan,k230-pinctrl.yaml          | 7 +++++++
 arch/riscv/boot/dts/canaan/k230.dtsi                              | 1 +
 arch/riscv/configs/defconfig                                      | 2 ++
 drivers/pinctrl/pinctrl-k230.c                                    | 8 ++++++++
 4 files changed, 18 insertions(+)
---
base-commit: fd9230005e85472b81c1c7c16afe93dd878996b1
change-id: 20261208-zehuang-k230-b4-pinctrl-iomux-clk-901e424375ce

Best regards,
--  
Ze Huang <huang.ze@linux.dev>

