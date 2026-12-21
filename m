Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876040;
	b=NAQXLasWo8j/QFp/ga8n6SSiAKSoI2S7HvTv/6gNiplD2LDJXx5pjpRxFv81D6T7cVgC
	 2fSbpilAbPB/OAie612ZO6yYsqCVCrbsfvXOsJJ3ZQrfQP3cwsQoSvOTfod9evRQmoZZN
	 DuJfSKRQpEXU5dGK1CVG0h/64uuNbFUIKpEeamixKoAmyMu1sNxJwpmQEN9Q0jg5D5hK/
	 EdmFwiB4a2DhXVDBFFWwGe6OGDUsEr+7psxooaNtt8j0gOEGb8LhMB2sFpAEDt+9CCxwA
	 bm02HIcC+4r0kU0UAriPIWBLWo/K1L89Au89VilmMhIcryLW+ceDH2xQgN5sbLvMUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876040;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=ykYkv0p8bgIKmUfvVADjYRhIXBd6ORw7GWcaR80GwY4=;
	b=Xhkc20Pe+SEkiah8AoQ2PieK19ZJM7yFTlP9bUdh41BfIs5n9WRAM1p9Fx0hf9hVjqId
	 kdKffiTDMmpcvZ46dY3tanh0H1hUoHMZt+8Ptwg0yguiSqYr50gK1qPbzKFVbWivEhDaF
	 Ue84fUzXsxPGGo21gJO7/xOnS+eSOQgSMkCbM/VehM5jfmPPvr2dMP5e876LLvLTf8bWS
	 HAYWpfvP1ofzoeYRfnOKD6I6WKHuYOonyWPmw/z+BdSG7W5qQvHBkEruRMlaU+grxjksF
	 QW8wfBwoyAh17cjzekCoEGo7u40/fClfGPQ9g+amEVS207cB8a5QVb1mD5Hj49jcu7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=bGAJASfI;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641DC606A688;
	Mon, 21 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641DC606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=bGAJASfI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ykYkv0p8bgIKmUfvVADjYRhIXBd6ORw7GWcaR80GwY4=; b=bGAJASfI7JsPa0fMMwhxQxC2UF
	JPJJt0KAAgdfbIm0R5ZoPSVQu9+3Dzke8gC3VOU010ppS3gaT2OuMUFgvQNupDUG5DV4NpObrcALT
	KBy+r9C4udmsBBp2dBF1hOdveAoyvW3UsZFJ6DSs8TfKk6f3zqbBtcE3DtuICUdMJg35XqjKYQHrW
	PaF8PiuZh8zDhvsdV+I9Xww5x3+fwylnS6uvCwlGXZEPND7+kHrKABV2gPMSFZWx2fvI9TJ/7Rjg1
	Tb36y+3JBc04PC2IJ8fNwxsMl4mri9hH2gWV8IL7/hjN7xD92pL9CnuWpRqujx/tbt1L25oUUmGq4
	Ro6LdGhg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xfhgY-000uW7-01;
	Mon, 21 Dec 2026 18:00:34 +0000
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] arm64: dts: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Tue, 22 Dec 2026 01:59:38 +0800
Message-ID: <20261221175942.4-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

This adds arm64 support for the MStar M7642, which MediaTek sells as the
MT9652, and for the FFALCON 65S535D Pro television built on it.  The SoC
describes four Cortex-A73 cores, the GIC-400, the architected timer, the
8-byte-stride 8250 UART, the 12 MHz crystal and the watchdog; the board
describes its three memory windows and the serial console.

The watchdog is the existing MStar MSC313e block, so this version uses the
existing "mstar,msc313e-wdt" compatible directly and does not need a new
watchdog binding.

Changes in v3:
 - drop the eMMC PLL node; its clock binding needs rework because the gate
   lives in CLKGEN0, not in the PLL block
 - remove clocks from the armv8 timer; arm,arch_timer forbids it
 - rename the fixed-clock node to clock-12m
 - use the existing mstar,msc313e-wdt compatible for the watchdog; no new
   watchdog binding is needed

Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://lore.kernel.org/all/20261210125000.7-1-emfox@debian.org/
---

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 arch/arm64/Kconfig.platforms                  | 12 +++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 46 +++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 94 +++++++++++++++++++
 8 files changed, 169 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
