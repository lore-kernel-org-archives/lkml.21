Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262746;
	b=BWokb9+cwqgZ5VnnMhFJhUvjeSUlNGj4Phe6SUwLsIwqCCk02Hm5shtIn4AA3I4eR56n
	 ve9kRfVFpcFJXqMnZkHIi9GGNMwmP24NWAsUEkmpZh2+9yoJ4XSM89fczO3vPmbaK4oua
	 VvSaJ4YMCW5b1OSx5F3xmmWKSEE1OkTwkMRyTHH8CVRpGajoIlNcKahrdkIMtkYDjwBs4
	 LobPAfao7xParhCNfvyilZS2+GVdktAzKylrNoRqYvZRlP8C9W+s/PaSMf1U6PbWjcM+D
	 7L0IOSWFeG5Ah8aqgxE8DmoyLyZ9VSXJ23bdN5TiPeIFp+VarF4oumPP0Vi1QOxRAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262746;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=Ckp6roBcoiya7ReD8YySX81SVv9Y+kljpxwlO94m3yU=;
	b=sOoSMdh9b5ciiQJbdr2D4eWsi6Mlz+5/UzvuaJWWzoIcBvTEQk5PuEEZ5LyZz1VbN7DL
	 yavLcj4fAVc0L1EsyBUu/qe8/B0ItW7bmBI6jDrwXWqgakUBZ9KyOrRuFg5Tvcjc5USrR
	 jiiD05ZcBKWwhyjxWuyno4ra8HsZWv6/yM6o/rPTwg9kVHPHFDp01yfgdEfVUhmrnT7UK
	 gApAm2fVRgdrsIW65fVVjB1vHAkjsHxx7jcz0wT1HG5lk2fHppGeaX37xkPTSQPBUg4QY
	 KOdJj/nwq52xsWtTGaLoAasyWKnl47miEP2gPE331gvjQoae2HLB+EabfZe45ITdqXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kjhdBjq9;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7905F606A336
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7905F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kjhdBjq9
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CD09C1A1AA0;
	Mon, 14 Dec 2026 15:39:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A0ED460223;
	Mon, 14 Dec 2026 15:39:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 53284103C1BA5;
	Mon, 14 Dec 2026 16:38:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797262742; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Ckp6roBcoiya7ReD8YySX81SVv9Y+kljpxwlO94m3yU=;
	b=kjhdBjq9sOyDIcCB2S2jZMcWAjwyFB0QsecZONPd0ghctrBAR6dAhzuPqBVDdttC2IUGq4
	1Jos70trwMTMeGlMXnPnt5WfexMAbOkK8sdMvQJsWyuhd9udNF08RfuxPy5epkAbll66Qq
	wkkc3F1N/sQu81j56PIvDk0YX0kIiargjzy3s5n531L+G7gOAxgxCrWITOA7tjece3djRF
	VFFIG+SqKS/8pgYZ5So9zJEnQKie1ovEKNBSi5VJPWfm7I4iP7yN7deIxFLcyPk9k+GjjH
	mr+CrYmgD55o9D0/DeZRnPIAfEfGZB1K7Oyj8q1Oxyqc42X1P/zemNI8sUnhJw==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Subject: [PATCH v2 0/4] clk: metanoia: add MT2824 clock support
Date: Mon, 14 Dec 2026 16:38:47 +0100
Message-Id: <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIcNIGsC/02Nyw6CMBBFf4XM2prO8Cqu/A/DQuogVWhNW4mG8
 O/y2Lg8ybnnThDYGw5wSibwPJpgnF2ADgno7mrvLMxtYSBJBSIVYoikKBO6fwqpVZ6WWUEtMiy
 Dl+fWfLbYpd45vJsH67gWVqMzITr/3d5GXL09TCj/wyMKKdKmUrmqshJVdW6ci72xR+0GqOd5/
 gExqcJTuAAAAA==
X-Change-ID: 20261126-mt2824-clk-0c8537462f1e
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jun Chang <jun.chang@metanoia-comm.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the clock controller support for the Metanoia MT2824 SoC as two
providers:

 - PLL: decodes the platform clock rates from the live PLL
   registers. It provides pclk, pclk/2, pclk/4 and the PLL out3 clock. The
   boot firmware programs the PLL and the driver only decodes the rates.

 - CFG gates: a sub-block at offset 0x404 of the shared CFG system
   controller ("metanoia,mt2824-cfg", a syscon/simple-mfd). It consumes
   pclk/2 and pclk/4 and exposes the peripheral gates.

The rates and gate behaviour were verified on the MT5824 EVB, with pclk
at 900 MHz and PLL out3 at 180 MHz, from an external reference clock at
20 MHz.

In the initial series introducing support for the MT2824 [1], the clocks
were defined as "fixed-clock" and this series sets out to address that,
by providing a proper clock tree based on the hardware.

The bindings use the "metanoia" vendor prefix and the Kconfig uses
ARCH_METANOIA, both added by the upcoming SoC DTS series. The drivers
can be built with COMPILE_TEST until then. The parent CFG syscon
("metanoia,mt2824-cfg") binding and node are also part of that series;
this series only carries the clock gate provider.

A branch holding the vendor prefix and Kconfig entry is available at [2].

For reference, the SoC DTS series describes the parent and the gate
child as:

	system-controller@10010000 {
		compatible = "metanoia,mt2824-cfg", "simple-mfd",
			     "syscon";
		reg = <0x0 0x10010000 0x0 0x9e0>;
		ranges = <0x0 0x0 0x10010000 0x9e0>;
		#address-cells = <1>;
		#size-cells = <1>;

		cfg_clk: clock-controller@404 {
			compatible = "metanoia,mt2824-cfg-clk";
			reg = <0x404 0x4>;
			clocks = <&pll MT2824_PLL_PCLK_DIV2>,
				 <&pll MT2824_PLL_PCLK_DIV4>;
			clock-names = "pclk-div2", "pclk-div4";
			#clock-cells = <1>;
		};
	};

A branch with the series is available at [3].

This series is based on v7.4-rc1.

[1]: https://lore.kernel.org/all/20261106-mt2824-v1-0-86087eaf5af4@bootlin.com/
[2]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-prereq
[3]: https://gitlab.com/metanoia-comm/mosart/public/linux/-/tree/b4/mt2824-clk

Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
Changes in v2:
- use devm_clk_hw_register_gate_parent_data() and drop the regmap from the
  gate driver, which also removes the missing REGMAP_MMIO dependency
  (Sashiko)
- drop the unneeded <linux/mod_devicetable.h> includes (Uwe)
- move the clock count macros out of the DT binding headers (Conor,
  Sashiko)
- drop the fixed-clock node from the PLL binding example (Conor, Sashiko)
- reword the PLL binding description to not claim the rates are read-only
  (Conor)
- allow building the gate driver under COMPILE_TEST without the PLL driver
- Link to v1: https://patch.msgid.link/20261210-mt2824-clk-v1-0-3b9858947189@bootlin.com

---
Benoît Monin (4):
      dt-bindings: clock: add Metanoia MT2824 PLL
      dt-bindings: clock: add Metanoia MT2824 CFG gate clocks
      clk: metanoia: add MT2824 PLL driver
      clk: metanoia: add MT2824 CFG gate driver

 .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    |  64 +++++++
 .../bindings/clock/metanoia,mt2824-pll.yaml        |  51 +++++
 drivers/clk/Kconfig                                |   1 +
 drivers/clk/Makefile                               |   1 +
 drivers/clk/metanoia/Kconfig                       |  22 +++
 drivers/clk/metanoia/Makefile                      |   3 +
 drivers/clk/metanoia/clk-mt2824-gate.c             | 133 +++++++++++++
 drivers/clk/metanoia/clk-mt2824-pll.c              | 209 +++++++++++++++++++++
 .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    |  35 ++++
 include/dt-bindings/clock/metanoia,mt2824-pll.h    |  14 ++
 10 files changed, 533 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261126-mt2824-clk-0c8537462f1e

Best regards,
--  
Benoît Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

