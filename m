Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009907;
	b=WIIaEJx+CRsWlPmptyX07vFkxStVNKdc0aAfib31ZX3wf9WrXx8wB+TU7xzrkWObJ8OK
	 tVDN/tLdGs6QB0qLDxfuPFze4otF6P9dfPx/NG1AWamlfUnowlr1pxa3Gq/xsIRrA8EVp
	 eCsupwCQhjF2F4Pzrv9XAwnTT/n2xpkCiSVyS9gc1n2BoZPUa+RSyX3r0yaGuuju25o71
	 0wQ2MiskcSgYa96p2GABleynxonOcnXNIQUwoVM2RW9KAOXQ5d1OkcPrRM15m04DtjCcI
	 FkIwIEzXcvgb2lU/JEh5tfa6vPQ20CRwYYCMSG+BLVpesavqXVh3hAzQfhUZQdq/wMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009907;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tSesA7uVGo+hk+H7EBaoEN0gmEjx5yruq2sHmeNPSQE=;
	b=eTta3rtwmYW85Yk5VC2wCWVdhPWvOSAGW37HbOmzLSiWo+oydwQuf+byMtYY4KBepThk
	 sN/cb2goVL6F122mJOrtqZFABCpDLUJCrwrXaLxGnBz2mYEr+MlSb5EFS6j/Pv0uq0jX/
	 SqwFzfgVbRCp5i7Z3uNElvS7ExIrjULdzyjLBCXzVMItAdDuskUmQirta7KD8VYWM0Bdp
	 3fjTVz0yEFWPDf1kATtzb+kpwtWa01Wil5dsKwhX2TJCxcTDuZm3LBdyiX3WRiOdNKV7u
	 rFK7Ktgzhf7HHCJ1KtZQ6J9ayoIlJxq69ohG8uqq+lWxBxfDLQFud42ohYtKMp23eQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=jpwQLbL9;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439EE606A327;
	Fri, 11 Dec 2026 17:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439EE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=jpwQLbL9
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 71764234BB;
	Fri, 11 Dec 2026 18:25:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009903;
	bh=tSesA7uVGo+hk+H7EBaoEN0gmEjx5yruq2sHmeNPSQE=; h=From:To:Subject;
	b=jpwQLbL9DGEyMQKnDnpM30AMVkCcy7l1geH4pkP7xek2JpRvb2Ec2T3A2Z+tW5LV+
	 OD58+kLYmA+81rzsas1Qw3wCXGNqRfGuwZ4Xp2aqRSABSIRVN4ghjl/JaWV4yDL1dn
	 ukvUTbFpGkcJnapmDROsbC8c8X3MJ0SUgVpVOOUFVa9fi9thEJArQy9dhUWszL7J9x
	 qFgn5CbWqT5xgabdMLJWQ64smas+JaBP9ja4OQLy3Eq9b5OttJjx2QKl64iT4br8ns
	 UV0oKzBYgemwhGmSrM6lam06KE5W2kw/P6+MsBAEB/X5No8R40eIwlXJlJQhktSan2
	 12i0/UGKriHTw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/6] arm64: dts: imx-verdin: Assorted collections of small fixes
Date: Fri, 11 Dec 2026 18:24:48 +0100
Message-ID: <20261211172456.218207-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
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

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Assorted collections of small fixes and cleanup for Toradex Verdin i.MX based
boards.

Francesco Dolcini (6):
  arm64: dts: imx95-verdin: Fix Zinnia UART_2 CTS GPIO pin group name
  arm64: dts: imx95-verdin: Fix usdhc3 200 MHz data pin comments
  arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
  arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
  arm64: dts: imx8mp-verdin: Configure the ETH_1 PHY interrupt pad
  arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include

 arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi   |  1 -
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi       |  2 +-
 arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi   |  1 -
 arch/arm64/boot/dts/freescale/imx8mp-verdin.dtsi       |  2 +-
 arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi    |  1 -
 arch/arm64/boot/dts/freescale/imx95-verdin-zinnia.dtsi |  2 +-
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi        | 10 +++++-----
 7 files changed, 8 insertions(+), 11 deletions(-)

-- 
2.47.3

