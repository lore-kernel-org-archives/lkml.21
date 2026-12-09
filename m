Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824526;
	b=C1W7Ie8VDtlFJFmVLrGoysie+AZqRPMNhQpbKHzc7SINdcYzg93YPslOaHBkGlSXow6Q
	 AYDnb5kEG6bzgph7re4LgpuBGgQgzqhHI7Ika7SzEBQZEI1K5TKmZHBn+eqmBllP3ULRX
	 JEejgOQlN3rC5GAt7M288AZySOh4HhpGEMsNGUULCYlRPyr0NQinwBnmTksmBelYYU2gP
	 syBgjBSqcIng2DVI7CQWzTDJBnL9ikJQHz/1sExMp2WhdC3kPLO6eyHv/hUL1p9Rq6jVP
	 G07MgF9R6oWZ/m+FBovm9FfBXadHmPLcwlAlOKQUDPduG/6Rkl7LQ8mUEJB5YhqYoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824526;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=h5I4KoGcphLO3YWDdzurw4bb3Re2g0VncuJq9Cn+Aifo/nCZcr8g/DKiysCaMkc1KkoF
	 AGvD8NvVWoTB4miqsQZPyDVm7ZJlR6PKsa+4gSMJ8ovgipJHhJ9HGhUv9teItG9m5hBDh
	 SAWbfpZwG1bJm/8q9B1GWqybWsUberNNS+7STM/NKkjvIPBAlDJbSiPH0r4ciCsYPk4lp
	 zvZ4/p410cNJRehCEWytxtW+ZqAuhNS4vvJnOwDD2nOzjJguUqLq54b77jNo9D9PR7xMl
	 E/En9TWkWRFMPJ9ZAkkGfuZUSvXE26GhmIGxzZC9FUE/hOZv7Nowm22rg4yASUdduNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28CA606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=I7mTVVM0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 409444E4192C;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 103DF601DE;
	Wed,  9 Dec 2026 13:55:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B632011ED1862;
	Wed, 09 Dec 2026 14:55:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824522; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GXZuIO54sDHmAR38hPhUKxQcYpHdeFEipzWPrFK3FYY=;
	b=I7mTVVM0uMZoRq8AOUmdvmtJxSAkz/Q9qzeDQe70MySOYmUgHD+jgrX9tWsq6s0yU7oYu9
	UzzgOMqk6FAo7/FyLi7amnuLtLe9N6lKP+7Ya50bslXdmycCvIRlWnikjB4Ygd+zm4W7xG
	35rhChM6bMXQmvuPHno3c8nd6T4HQV0P4hGngV3miSYXQvVCXI2xRGjsohk60GQtAu9qZk
	Bb9FLQahljKRHLhsAiTCS+r+66eMNb5yNewDZ599vLXo8RNrD3uYYybCmUxaQ75aGa3ef8
	iWFA0gJkzJfJAdghOH+voGMI7AUrKLCCg4tanPJm9VdCwVimO28UnwEkF9cOkQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v3 0/5] arm64: dts: nuvoton: Improve MA35D1 support
Date: Wed, 09 Dec 2026 14:55:08 +0100
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ7CIBCG4asY1o6BoT/WlfcwLihMLYktDSDRN
 L27tBvjxrh8v2SemVkgbymw025mnpIN1o055H7HdK/GG4E1uRlyrPhRSJjIBweDkqUR8JhC9KQ
 GMDFA03SVMISaC83y/eSps8/Nvlxz9zZE51/bqyTW9R81CeDQtijrztRaajy3zsW7HQ/aDWx1E
 36shhe/LMyW5JqwLFXBRfdtLcvyBq08F0cQAQAA
X-Change-ID: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

I am in possession of an MA35D1 NuMaker board. The SPI controller has
been contributed, but:
1- it lacks a DT description
2- it does not work with current clock driver
   [fixed]
3- it can be improved
   [done]

This series is addressing #1.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v3:
- No change, just resending the DT bits alone since the clock bits have
  been applied.
- Link to v2: https://lore.kernel.org/r/20260904-perso-ma35d1-upstream-dts-v2-0-30ce255a401f@bootlin.com

Changes in v2:
- Edit the binding file to mention the new compatible.
- Add a model and a compatible for that board.
- Link to v1: https://lore.kernel.org/r/20260813-perso-ma35d1-upstream-dts-v1-0-bb237fd7c3c2@bootlin.com

---
Miquel Raynal (5):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board
      arm64: dts: nuvoton: ma35d1: Drop HXT clock output name
      arm64: dts: nuvoton: ma35d1: Add LXT crystal and clock-names

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +++-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    |  7 +++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 14 +++++++-
 6 files changed, 73 insertions(+), 4 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20260813-perso-ma35d1-upstream-dts-99f61de2c01c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>

