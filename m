Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796865;
	b=HzHnLW7XNnm68DA+BxH8aOt0ioi1tf4++5Y0Abl2W5ouzCZ9xZDHxVZd6a7Txi8jMV/l
	 I2JW+NvB0gLHBxZOPcFUAqSqEbm0TLzLRE4noeBzSLXFnlaS8YAuziOc6jxxQMmvX08pd
	 76LlvFDKVvSnqMVqxrbDwMPSjLHfFLIAaJSNHveg1haUfKb6QSzFu78DMaf6W3Iyf7umv
	 DfU5JIXWg0ND9ACDWSApdFMYpt/k+QLLrd4VgnPJX82/IE0b3wsW7BulgXYmfFmQE0vJY
	 rt43/3RID8lGz6qZzly8RN77gyORqv2eRPY0wxLOB1cn3tFbwWy5+/hrKl6W40jdjpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796865;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=06PGXlaLRAWKxs0yhvXH/Hf+vmWnZuLzZU6Nq8zvtE0=;
	b=Ev1cd6H9h8vrWaqCsZ/DynoBGI1XSwVQtbq1ihqD9ufr6MZJR632EN6LIOuvbh9wdfvO
	 VSV3dRHzBDCsA8JXdhSKLFtdFerk3CIGorwYGH0kNqvxXeYd3yy+QVMeASSU62HqDjo41
	 VCgprIuwILzqGXvHVkJ4qHXNg/dmhkCoQxgzkyYW01D4b95YnZrsHaJ0wklK5mSwqKJE0
	 11bbqmjrLunEIKcvg2bt3gz+Fhs5eFRc2f1rUu9k+2cWJigyPE5xdYdUQfKiaNulAXfYA
	 quZ9AUVm6KQjrupd4QKAM03tkepHGVGmOH6zbSBmTkOWWCqLMCZiX880izdb+KbxhFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ne8QzFdL;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2A8606A32D;
	Wed,  9 Dec 2026 06:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=ne8QzFdL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796796776;
	bh=06PGXlaLRAWKxs0yhvXH/Hf+vmWnZuLzZU6Nq8zvtE0=;
	h=From:Subject:Date:Message-Id:MIME-Version:To;
	b=ne8QzFdLoJpOf+HUa4VberMu/BjyXgDLgHo+HVsj4pBHZyjQBUNF41gQRO+5tOQ5K
	 Bs9b3GTOOa+jZ0fzXturz95+9s+t00PUbVUUq5ggwLqmBIXAbsK9AoVDcVYyibUt4f
	 hPDuH5Uo3EMMPMw/0PV+PRvzh/K7dMmDbDCZezuU=
X-QQ-mid: esmtpsz20t1796796769t0fe93ef9
X-QQ-Originating-IP: lYrPs0gXmpLWAOzyLm1zxuKdAy9lDzvAtTTG9tfK2PA=
Received: from = ( [183.48.245.196])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 14:12:46 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 942346110095214293
EX-QQ-RecipientCnt: 19
From: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Subject: [PATCH v6 0/5] Add SpacemiT K1/K3 SoC timer support
Date: Wed, 09 Dec 2026 06:12:44 +0000
Message-Id: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPQW7DIBAF0KtErEsEA4xxV71H1QWGoaFq7Mg4V
 qrIdy9OVNULvPzSn/c1d5ZpTJTZ6+HORppTTkNfAr4cmD+5/pN4CiUzEIBSyJbni/N0ThPPg+d
 TOtPIvQtRCWsDWGTl8DJSTLcH+v7xzPnafZGfVmltnFKehvHnsTrLtfcckELVBmbJBVfYAGiQo
 UN6+0799Xb8qx79cGbr0gwbSzZVC4rVAuogyDWNMbuW2lhgqpYqFqFqRVSOtMNdS/9bIGTV0sV
 qlO2CcTJa8ruW2Vq6aplieYuqwxg96vqPy7L8Am1f4QD/AQAA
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
 Iker Pedrosa <ikerpedrosam@gmail.com>, Anand Moon <linux.amoon@gmail.com>, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3623;
 i=troy.mitchell@linux.spacemit.com; h=from:subject:message-id;
 bh=qcgmOR9QNN5Em79mQzvL8rwOJKMdV2T4src8jbH+brQ=;
 b=owGbwMvMwCU2g/N9w09jE33G02pJDNkSH2NTAhq/14T//NVQVXdWs/brn1/ZV05lHeMQX/Xp+
 iuHTRPud5SyMIhxMciKKbJ0P+DZVuATZVsgUOgLM4eVCWQIAxenAExk/wJGhg/ttcrXvVWOKkYz
 TD/40mvSRV3Tkr6rr+tuL7ELeMR6cycjw/Ifyxc/XnlRVeCfpK51e0ru5GPPmKtKy7xOePUyzNR
 LZgIA
X-Developer-Key: i=troy.mitchell@linux.spacemit.com; a=openpgp;
 fpr=3FE5535CF1B0E658E57DB59BAE1C2FBEA7DB42E1
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NY7N4KDmsCacV4UOaeGxz3y9+XwOifL0Wq2UY2XOPTZAmePntjn845UL
	DbiOxuY2DyurfoVP4gD2Aa0V3fClJ4bonmLUOGG2dozJvpGwLs5xneFF4x2ldjjiMz+ayut
	jJqtu0hubLIXSQtBlRrGVsa9T4SqxNYcagCTVOHwgbckMKP0N/1+Ha4lVo9bN+ticmx89ML
	rS3mfeuNyVA/m0QVaqTGPNObAIYKNWFdJ0gxkDlXuovxPKuT+4myUp7w9dwdnneAU2bVhLT
	WXJveF2jBU8mGMUl+y/rKbdq/z+0LfpZvXHQDjoSFvuIU8XW9N+cMsFZa5DODviGE7VU8rj
	6oNYxWMY4Y2/CDzUkFFCqqVgSw8fdw5DASXgpXYlaJEQqU7i++tK26vs7M92enahBYZtX0J
	vW2SY/8GOSXro2eoXGlVomGKs+5xwgYv82L9t7J/9WZqGwWfxNf5p7huUmH+3LUVWRCzOBr
	o3ezS7w3m8IlGC6fySWEg6L8yTU9LddWH5SyCc2Ge/VLz5D/ZDqZAav0OYraNxACPyzN65R
	x2JGngaTP1cEIVAcOdSZFYO9VxRv4p/tDx5vFS4VVDp893vFUxbekNIgZYDnFu0SFh5kSxD
	9Je/1QmL7S8RZYUK2eIqHHjNeQ4ZNUsArE3vZv98W/PNx9tRpoHgCAi36XhAo2vsSltzx+1
	Li565X6FDffMBgTWn7ZRfl24A7HswQu3762D+V9ks4IHMYM9hSC8Epwf9fA249ZkxTu5Tyr
	55o07Nzu2/l1uo4jMIKNj3od/R2vzO1/9qhvnk3COu0hfgZLhQto2wK5AwRLbbR1mMiVKcp
	uC3h7aU8BAG/qabTKofFU0aX2VDSD0o75VKWkIprzondWZ2N8eJLUb3qo3B5sxZgG/a/sy+
	5574RLqGHZ1y7SAAvkMwIJQ/opPvtU87p8si2RymazQ79kYgmXSUtq2tLDpBAlc3GZwI1hm
	2mShQavQn30n3VJe2pBQyIRmSZkM47pUsMgVj6o15B/TJBlr89jv4ofe8W2LkRTWEcAJJE6
	JehwzWQXThOYSbDeUTann/FazyHc0EykreHWz2agELge9qcmhREYnKMPXpu7Y2yplBYDXjV
	+zZ/tWfYExuM0OXb0hL0Wg3bokzXVd0nzbvDdzK0Fzw
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

The SpacemiT K1 and K3 SoCs have APB timers that run independently of
the CPU cores. Each timer block has three 32-bit up counters, and each
counter has three match comparators and its own interrupt. A counter
can be clocked from the functional clock or from the 32.768 kHz clock,
and can run in free-running or periodic mode.

This series uses the counter selected by spacemit,counter as a oneshot
clockevent; the K1 and K3 device trees select counter 0. It is
registered for tick broadcast, so it can wake up CPUs whose local
RISC-V timer stops in idle.

K3 uses the same register interface as K1 and falls back to the K1
compatible. Both SoCs run the timer from a 1 MHz functional clock.

---
Changes in v6:
- Select the counter with a new required spacemit,counter property
  and describe only that counter's interrupt, instead of allowing
  one to three interrupts (Krzysztof, Sashiko)
- Address the counter registers through the selected counter in
  the driver
- Select counter 0 in the K1 and K3 DTS
- Link to v5: https://patch.msgid.link/20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com

Changes in v5:
- Drop the Tested-by tags from the binding and MAINTAINERS patches
  (Krzysztof), and from the K3 DTS patch, which was only tested on K1
- Link to v4: https://patch.msgid.link/20261201-spacemit-soc-timer-v4-0-738bd5a1f8ec@linux.spacemit.com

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

 .../bindings/timer/spacemit,k1-timer.yaml          |  78 +++++
 MAINTAINERS                                        |   6 +
 arch/riscv/boot/dts/spacemit/k1.dtsi               |  13 +
 arch/riscv/boot/dts/spacemit/k3.dtsi               |  13 +
 drivers/clocksource/Kconfig                        |  11 +
 drivers/clocksource/Makefile                       |   1 +
 drivers/clocksource/timer-spacemit.c               | 341 +++++++++++++++++++++
 7 files changed, 463 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261019-spacemit-soc-timer-cadf3088d286

Best regards,
--  
Troy Mitchell <troy.mitchell@linux.spacemit.com>

