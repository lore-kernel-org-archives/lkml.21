Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796142749;
	b=zYWFKJ8gqoXcN2e2EaVmNN4vvychEcX9twuk09ievgInbN55sdjk5Hm7uKK/33jOoeG7
	 LzYkEs3ykeAxocRjOzjhDivmyfG20BjELvKlYubzxAH/nNST0N7kvTOS41piTe7WxXGmJ
	 kdQY47W81P31UUlRsja2JcpMisIT6aTc9y3ZHAc9FhfhReoE35A9JAO7l4SsV2js7n5PB
	 XM1KJm+gjY4YOrddwZW3iblBNSZYmYxfPbUX7dC9EhraMRhPFH6M/aDLT6EJ+eKTlS5Yu
	 JtN2zdtTTgkIqQiTyrJiz21RndqyIh7UwdLcNebYFEbQOuJEu9cJIaOCIMvsSDt8xRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142749;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FUdfTvjFotaJhIBvMVJ2IIuyxnJ5GRP7fs3lvvoi9wc=;
	b=jo69CZREq2vXjImY5fi/DCeLRrazwfw8O5aGUUyUp7W/Y1Exo1rpSh6hvuTjTYRJFwJ2
	 RhGoz+jq7x39dHTltZpkoC8+A42Th7w2FoCZ9Utm7JJ9CSpwfqZpZ0zij8s+unHZ0JVis
	 +Wb+e686iLm0aEV9zsXu9NDR2Qo5QQV4K+bnc8pkwBISbZGYj9bu2za2quF7o1EjK2Xd3
	 g59nSoOIXy/eBrosISmLm26p4PM/St8W9WHRF2QUrMPNEjiGO28iE3kbp/y1JzwyJPWlj
	 5V9r4+O4CuZGslzt0IO8+gGANTJJTG5DIYse2kPAroJTop4dnk1FN1rSregmcQqt7ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGoc5l+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CC3606A329;
	Tue,  1 Dec 2026 16:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGoc5l+q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796142748;
	b=RM7CsSg/+hGOj6T7otbcrtG6E/0e1iSL6mADS4D+w4sdujjxGPGb+9oKdE6h+BPwdHFp
	 dNaG5Usktcyz7Hl5tU4D2g38336ygfZvUWZzH8lEFj4xfFkrAvh3c4dj2fNSHojffuI5L
	 GgHTCSRBXcvaBuVlZ822KYV5SgWi6lwTq31H06BAj7d0eEyUhpCG6GAp8vVcs/lhesU0w
	 mUqmkPf+GZdUP0BpZG4ic3ZYtqfPyAeUjDa7Fvi3D0xM53d3fU9saQThUZWw7ldamwf6P
	 GfFuvZu0pNwJ3GJa2NSG+L9T4CGTNtmc7W6vG9mUBemO+C8Z5MsyusJDPQrODdL3Fhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796142748;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FUdfTvjFotaJhIBvMVJ2IIuyxnJ5GRP7fs3lvvoi9wc=;
	b=U9QsWLyJAPv1+d+3vE8XJS+ox2U7mlITGJLLON3B4HqBKzkKugLEVSdxXcvEw4pLJEyh
	 VlBkmbiaB/z2Q0Y9BNbtHWyn6gf+/8p7b0tLoXW407oZ928ieLZvpCJpc/1GfWHiC+Gyl
	 1jGG/hQDgMGzDHYeKuNkA2zXukf6I14uk2p2XIqgpcMJzHXk2votsm7NA1hCp3yObnC3r
	 xV+xONWIvuASmOCpqkcF43dKtBONOWnZCVyaIvUKERY2QERq1LXZZ0pPdY8bHLFOOmrdi
	 4/cgBs8vCdRfZSrTxSCR7raLQpANZNvKrBFsHp7yUKe4w64nQmrinO/P2AjGD6iWxMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C6281F00898;
	Tue,  1 Dec 2026 16:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142748;
	bh=FUdfTvjFotaJhIBvMVJ2IIuyxnJ5GRP7fs3lvvoi9wc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VGoc5l+qsq141tUIOjXJ5MkrFeEHkA96ac8ogmHwGyMQpRLqNhSzYLEOeRlDX6KMT
	 IN5dFrYG8b719yJwHb3TdAPDfKhWy4CEGX1+eskTL+t6C2DoNTrsMgcOiTqUOR63eu
	 stv0JR5XfVXfhbnIxGBogvl9aX+UTY2/+9Vn5HM0btrWuWdhPLZjKvB9cl8dC+PNXZ
	 HhndLS7vmFmfzkYU37wz0eiQ7Vcm96Kwvgr0KDEifJKReZhWPf3lbSWkpDiVQhyDDy
	 TMYcNShD6XVdkuj+hyBRyA9RSnDWUgD6WSqjrE0vOZRBgGh62byR0RTTWJ4hsXwElW
	 5o8GhkU5JL8cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED8CA4EEA0;
	Tue,  1 Dec 2026 16:32:26 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH v6 0/2] irqchip: Add Cortina Systems CS75xx peripheral
 interrupt controller
Date: Tue, 01 Dec 2026 19:32:25 +0300
Message-Id: <20261201-cs75xx-intc-v6-0-bcd0a80afd62@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6DIBQFr9KwLg2gX2xXvUfTBeJHaao2YImN8
 e4F3ehykjfzZuLRWfTkdpqJw2C9HfoIxflEdKv6BqmtIxPBRMEZB6q9hGmith81rXIhSsa1VFC
 TaHwcGjuttcdzY/+tXqjHlEiL1vpxcL/1LuRpt5U5l4dyyCmjTBWyNBkgmOzedMq+L3roSCoH2
 LmCHV2IrhEVStCAV6n37rIsf2BWvez0AAAA
X-Change-ID: 20261015-cs75xx-intc-b422801c7a5d
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142745; l=4029;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=E2YvHSY1k1Patu6IYM4v4YLj94n2/c1gfOU9641g0Zc=;
 b=iG0NGeR9s83AqW+fAMiHLn4Dbaz8gSYUHi84m+qCVwyHnxyz47tjvUu/RYf8EmVyfclltjVMX
 /bA8JuWKLKQD4XR6rlmKNWM6YHVdMLyIzLCIgKlUhf9v2+NYMtjY6hX
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

The timers, GPIO banks, I2C, MDIO, SPI and a few other low speed
peripherals of the Cortina Systems CS75xx ("Goldengate G2") SoCs share
one GIC interrupt. This series adds the binding and a chained driver for
the small controller in the peripheral register block that reports the
level of these 15 sources and masks them; each source is acknowledged in
its peripheral.

There is a second status/enable pair right behind it whose purpose I do
not know; it is not described.

The driver used to be part of a series with the GPIO, I2C and watchdog
drivers and the device tree changes. That series is now split per
subsystem. The driver depends on OF and HAS_IOMEM, with no dependency on
the platform series [1], which is under review separately. The device
tree nodes will follow with the other CS75xx dts changes once the
platform is merged.

There is no public documentation; the register layout comes from the GPL
vendor kernels and was checked on a Securifi Almond+ (CS7542), where the
GPIO and I2C interrupts of the board are delivered through this
controller. The v5 IRQ flags and normal initialization path were checked
in RAM with PROVE_LOCKING; MMIO cleanup on initialization failure was
reviewed but not fault-injected on the board.

[1] https://lore.kernel.org/all/20261122-b4-cs75xx-v9-0-1fc1b90bd097@gmail.com/

---
Changes in v6:
- Instantiate the IRQ domain with its generic chip and parent handler
  initialized before the domain becomes visible (Thomas Gleixner).
- Use guard_chained_irq() and combine the two int declarations.
- Base the series on tip irq/drivers, which provides the chained IRQ guard.
- Cross-compile the corrected driver for ARM. Check the publication order,
  cleanup and dispatch with a host test using the driver source.
- Link to v5: https://patch.msgid.link/20261120-cs75xx-intc-v5-0-f2be75c5e97c@gmail.com

Changes in v5:
- replace the ARCH_CORTINA_ACCESS || COMPILE_TEST dependency and
  architecture default with OF, retaining HAS_IOMEM, so the driver can
  be merged without the platform series
- build built-in on ARM and x86-64 with COMPILE_TEST=n and without the
  platform series; check that OF and MMIO dependencies gate the option
- require HAS_IOMEM for COMPILE_TEST builds
- mark child interrupts as level-triggered and keep them non-probeable
- release the reserved MMIO region on initialization failure
- Link to v4: https://patch.msgid.link/20261117-cs75xx-intc-v4-0-0a678f35e5f3@gmail.com

Changes in v4:
- rebase on v7.4-rc1; update the platform reference to v7
- split out of "Cortina Systems CS75xx: interrupt controller, GPIO, I2C
  and TWD watchdog" so that each driver can go through its own tree; no
  longer based on the platform series
- declare the variables of the chained handler from the longest to the
  shortest line
- do not wrap lines that fit in 100 columns (Thomas)
- collect Reviewed-by tags
- Link to v3: https://patch.msgid.link/20261013-b4-cs75xx-s2-v3-0-181bb0d23f4c@gmail.com

Changes in v3:
- rebase on v6 of the platform series
- Link to v2: https://patch.msgid.link/20261013-b4-cs75xx-s2-v2-0-94f8c0a90cda@gmail.com

Changes in v2:
- rebase on v5 of the platform series
- Link to v1: https://patch.msgid.link/20261012-b4-cs75xx-s2-v1-0-8a7641b7b79c@gmail.com

Cc: linux-arm-kernel@lists.infradead.org

---
Fil Dunsky (2):
      dt-bindings: interrupt-controller: Add Cortina Systems CS7542 peripheral interrupt controller
      irqchip: Add Cortina Systems CS75xx peripheral interrupt controller

 .../interrupt-controller/cortina,cs7542-intc.yaml  |  57 +++++++++
 drivers/irqchip/Kconfig                            |  12 ++
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-cs75xx.c                       | 129 +++++++++++++++++++++
 4 files changed, 199 insertions(+)
---
base-commit: d4673c92ff7f50ef7de22c887f0909b837c2a34a
change-id: 20261015-cs75xx-intc-b422801c7a5d

Best regards,
-- 
Fil Dunsky <filipp.dunsky@gmail.com>


