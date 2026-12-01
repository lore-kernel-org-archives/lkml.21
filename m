Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104985;
	b=rBvFx/76ibMJYx7d1nXKeq8o4cz3wvim9FHgn7lMfQz877YLq9f6uLUtGqff0ib8zUOB
	 4JtqXILx8vr+4tn36IyT+8h2vDI98D5k9uwUZvr+fNTSm6RrdrI1bKnyO/REbc9nfeCdH
	 2hPjFT659mkWPZ9eKnYnXCexTkblWMr7nimJAKm64LI8q3x4tAbHGlQrIH4cgJFnMHVQm
	 3AXezVx16paS5zaqqElmJ+auMk813avUDubfX1pUHoA/RVZGV8raUQhWK6iAHKHX6kwdQ
	 i2DKCiuWe0oC/JScvztSv33ij8eTC/1X1LZ/0A5o6KFl09Soeatih5VjyrGuTkmNJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104985;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=bArYsUxdd0UJzcb0PvK/PUq4N0tnAAlShlTCLodaUek=;
	b=FEYWyNATyyO/TzGqZYkA1j+J/FLDWRKv0Sax8hQIIuEJjPfaWN5JgavXLJ3QwzOXMWRU
	 m8/7PEHnzRorR8HOT94v6Obck2OguyTWP2ODhoAr0YK5LTFC4jXWkrDnTAzNeSh7AwjSN
	 w7xg98w79T28TTqohWn6T++KhDDHoKJ0klA2h23LR4oxg46gnK3gNMRhak5QiadGQmElA
	 Gq/tsiOwk1650cluQrSES5VbDY/f4jPMKOpqobrFAF7GEFi2aYFob2Rk4mswAwyFDTf9Q
	 CCmnCqybxdctsTGIpQ9Ur7gTyRkkLkKtiHakcu3QSf79PqWj19T1m80kpa7RH6vO8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=BuBP5WIM;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3175606A31A;
	Tue,  1 Dec 2026 06:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3175606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=BuBP5WIM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796104917;
	bh=bArYsUxdd0UJzcb0PvK/PUq4N0tnAAlShlTCLodaUek=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=BuBP5WIMETgS5+iqOrOsxKtnPdTNMAoFoBntg0LPebYlSgUBBxGO9iI77MP+AUxQq
	 Jrqdwut8PfyRFBUsm2zKiRbtc0gOj10qwyrDvx+1eNoTvRpksmnGPtQW3qySQ9n4zN
	 0n7Wm9vAUArWdIklL/brRhGTcg6T8l7tnNY2y1Pw=
X-QQ-mid: zesmtpsz8t1796104910tf8d8b777
X-QQ-Originating-IP: m/usqWKrbosz4tJkUyDpy30w8i8MkKNyUfu/pTQJVmg=
Received: from = ( [183.48.246.22])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 14:01:47 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2971281185710993564
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: [PATCH v4 0/5] Add SpacemiT K1/K3 SoC timer support
Date: Tue, 01 Dec 2026 06:01:33 +0000
Message-Id: <20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XNzQ6CMBAE4FcxPVvTbqGAJ9/DeKjtomvkJy0Qj
 OHdLRITDnicZOabNwvoCQM77t7M40CBmjqGZL9j9m7qG3JyMTMQoKWQBQ+tsVhRx0NjeUcVem6
 NK5XIcwe5ZnHYeixp/KLny5JDf32g7WZpbtwpdI1/fV8HOfeWAynU1sEgueBKZwAJSHfVeHpS3
 Y+HX/Vgm4rNTwOsLJltWhCtAnTiBJosS9O/llpZkG5aKlqoVSFKZTAxetOapukD4aiz6WcBAAA
 =
X-Change-ID: 20261019-spacemit-soc-timer-cadf3088d286
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2858;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=UjjwM90EYeRhX6FwYAmOeaSYeEjNtw4YurUJEqaSczU=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNl8Scfer/z2/IjIaQ2Xe0983tRyS7K/cy3Lq5zFe/X8V
 Ks59q/OdJSyMIhxMciKKbJ0P+DZVuATZVsgUOgLM4eVCWQIAxenAExEYBXDX3GHLfFWjt8XflTg
 /33livXLPde3Lgkpsd5adtTlt1743AKG/4HR9YcyuS5vmVc7WaBieoHzBx57jduJC1Ju7qnXmLF
 qIz8A
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MTI/6z+04aqClnb3L8JEznp3yYmEQvN3ZcMYl2jXecKUkhq6+UPPLRGc
	899dqaup/y13T6hxlv1ethjFirEalbfHZYXJL1ZvyrgDcm8fSKhWHki1NMBBodoIuJmAMJi
	8abgCUM5F1FGObuc2N/EkLYawDGHAP0wBnyAkwcP5V6K9n6RbHeuCu1ozesKYE7OuxM03qr
	RbqjpHOLNXSS5/U/cjHMZ0iuNXbXGMZiwPEh3M4Ly7aMHK0DI53gFb/yZ/w7J2jq3TNDjK1
	xPpBHjqWxC3I8t6NzuQhNiFIsoVi9Tsyx70W5UWPOAFAMt2m9OjVLE2LW90UZaVRvIX8uHY
	wZUPGxMc+WF+p0k+3Q3NrKM1UrnEuwzBeGrmOZdNBC030xxt8aGy11+Rq/A/Jye1nLOGskv
	qFLRHTOf+/4kAS/XqMMr2sQP0qEMgzCDX6MPPPkUNmQEz505ZQepcbtrbFKbPhjFyK7rF5H
	l1Xg710DF2bjajJPn/KH/JyJkF21u8e8ptBdlJpEbfSackcETtKn/HRtMiariedWhk8Kt2u
	QACxLhsOqCthjJr5gIwKbZMnMpgg6M3B1S2eQJtqcy2nPf5yK1vgZ/nQ1EIqqj2kw1SuXlS
	00VdP85ue1zVKXMdpPncqq/+BebwMLAXXDPXbXP3oKofNQyr+/zSOsDEw8C8XUfjiEJ3T9/
	ZPxNe/toAdycSq39TDdwOfqSwyYvBphRa/8hkC6gWKU7i3WJQOwFA/ZjVnLyKK1sRlvHM4P
	Z3bAKv0lt9Sk2i0ZdeTWFNCpI1ezve+uzoK2cJ0skO2D+m6LNVGz+KGUWh3u363/C9Dq5u7
	4C5GjfP7G9pW4yf0FMoo6/b+OQ8A+wsprJDXAqevJ9QatNbAsTI6UQHvDi2QIhz2ehJR3Uo
	vkjElzDPR6+NAxylVHMqS6qAiXO4qYAi33ioA/pw68ME1W8/NKmMay3ByvdmkMVZO8XHpKu
	dbSYRLzh+P9PVILGt+JbL5zXYS7nkIF0zWpM3bYCf6mcCPjMcmjoKPTph0RRg/MdQeU6gI2
	aARM/6nqCXqlPRsNhCi97GHE9/HdwiXiQ70z4oC2jc2pKP7IR0TxbDM4vecYIErXQr8cEjK
	60K7f4edqUV0q1y7DonHE49cu05tv4V458WXnWpFK4MkuCxcRbQuKg8KbayVqHeiA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

The SpacemiT K1 and K3 SoCs have APB timers that run independently of
the CPU cores. Each timer block has three 32-bit up counters, and each
counter has three match comparators and its own interrupt. A counter
can be clocked from the functional clock or from the 32.768 kHz clock,
and can run in free-running or periodic mode.

This series uses counter 0 as a oneshot clockevent. It is registered
for tick broadcast, so it can wake up CPUs whose local RISC-V timer
stops in idle.

K3 uses the same register interface as K1 and falls back to the K1
compatible. Both SoCs run the timer from a 1 MHz functional clock.

---
Changes in v4:
- List clocks and clock-names before interrupts in the binding and
  DT nodes (Sashiko)
- Collect tags
- Link to v3: https://patch.msgid.link/20261125-spacemit-soc-timer-v3-0-e6390f3ae4a6@linux.spacemit.com

Changes in v3:
- Drop the unnecessary RESET_CONTROLLER dependency (Philipp)
- Link to v2: https://patch.msgid.link/20261117-spacemit-soc-timer-v2-0-9264d0ea7755@linux.spacemit.com

Changes in v2:
- Use named constants with comments for the counter sync latency and
  the minimum clock rate (Iker)
- Link to v1: https://patch.msgid.link/20261103-spacemit-soc-timer-v1-0-36722421db6e@linux.spacemit.com

To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Yixun Lan <dlan@kernel.org>
To: Philipp Zabel <p.zabel@pengutronix.de>
To: Paul Walmsley <pjw@kernel.org>
To: Palmer Dabbelt <palmer@dabbelt.com>
To: Albert Ou <aou@eecs.berkeley.edu>
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: spacemit@lists.linux.dev

---
Troy Mitchell (5):
      dt-bindings: timer: Add SpacemiT K1 timer
      clocksource/drivers/spacemit: Add K1 timer support
      riscv: dts: spacemit: Add the K1 APB timer
      riscv: dts: spacemit: Add the K3 APB timer
      MAINTAINERS: Add entry for SpacemiT timer

 .../bindings/timer/spacemit,k1-timer.yaml          |  71 +++++
 MAINTAINERS                                        |   6 +
 arch/riscv/boot/dts/spacemit/k1.dtsi               |  12 +
 arch/riscv/boot/dts/spacemit/k3.dtsi               |  12 +
 drivers/clocksource/Kconfig                        |  11 +
 drivers/clocksource/Makefile                       |   1 +
 drivers/clocksource/timer-spacemit.c               | 317 +++++++++++++++++++++
 7 files changed, 430 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261019-spacemit-soc-timer-cadf3088d286

Best regards,
--  
Troy Mitchell <troy.mitchell@linux.spacemit.com>


