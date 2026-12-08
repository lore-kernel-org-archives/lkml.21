Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736899;
	b=zO6xTDW5cbOhA1bI8I5wGaQ1bZaIIzXx6g/j/gfng4syOkGZG8Mo9S0HbFRDMD/+lN2z
	 AMdPOABBgdjVcWLgwIPNQXQaLBPUhlLOb/fQqUWelWiOuqak8nweNzqjf43L6oJMcegvl
	 jO2wuCvfG7eP1NF+nIrs8f0/0HFdvzzN6LoGGHjoL+dIJRjhSHX2DzApZo9RXYlNCCPH7
	 GLndn3Zxne0Ydl+q78tj1J5pD57SWkm9eYuFylWVDmegkLlsHLADpwpJfACTAcAbzjFCN
	 nWAgsoOrYiL4wTnKIp3HP3UUX8Oye1ohsv3koCHSx1M0UiJC2uKQoh4OwGjzwmeuW3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=;
	b=yoDZfOvAIbhZ+qQnBeEb5fHtrcRytbN8KsKkZ15nyiOI7RoggSxKtOj/Bpr3PI5vbFtj
	 r5zKNCpPqeR8x2iIGIrt+7UKvuPTHZTWHCFFcMPcQ0YtFWBUCH79fjoyJHCRBCbN/4wie
	 RigE13bfYWxPdRPsrFa8keMKk7iCfj2OOGPk8jCqi+SmRBXPv8YMg4+6KkPF+4F/7oJka
	 AXwmxofvSYlpTGlcQabJ/bZVemyocxQeKCefIYvNzqA/Axvi/3qsHzMDEfKu1Jifgs/mx
	 fwRdVkqqsCfPf7jYWuaXappmUNHH6SaFiw4mG8dPPM/FLBc8WQ0JxuCD/vLLGonkBMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CQI2bIZq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FEE606A32F;
	Tue,  8 Dec 2026 13:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=CQI2bIZq
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 82AB12008E8;
	Tue, 08 Dec 2026 14:34:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=;
	b=CQI2bIZqAezcRtRYlQVTVa38doCYs0Y5NIfbsw7PAt/Tp8JhAw35H5+XupXOqKb4G8+rMS
	v8tNsYgvOi3UIDMhj1fSULpcuolR/ji40tsgeUFbrAgji84iNGbBqPEV8PqlWff4naOrhZ
	zNt3os4KDgRVIXkdml7p1hZzItCHE4eSYYt9S9WtAiyHvzkw5b7AJVM5WKmUA4tpKbXPcZ
	NOKvZ8q7cvBSjygrYJZycGq1vHG1TLlfM6zBNms8/3Pfsn+TqoaZ9ygJ9NayWnYp9wKqQH
	lkgXbD7/LWfDuN1+QasZVf9qUgAcGwRQN+rVe+iORWvhRch8vtUlolpco6bbQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796736895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=WR2ylRBYhwth8LAPdW0gx0H+PtUq8Ah2n8TQQ0DshM8=;
	b=SYIjHgt3u6lQnfXnULn3nS5TlPXu/QNnpyJfD9A2tHVueqym21A9ueco+lgIp/R4SQ0Pr8
	efLfGv4wMz2JG4SWgjd/KDZf7exCQ1qbQ4KxCHe9XwORZKG2DoNLjggpj/sTL5GaiRpfXV
	99yEaMEbnEpoo9C9jiBjg/m4j4tHajljtyBy9cm4wMDA5Uc3v15TAM8iBxDR3fNNO0BDK7
	QtkiXmzJwaiEksIPwmvxw5e+mkLaKk07kKS9kRQk35xI6as9cDC/hJnY0B7+9/MgcWaqDk
	EJBI7o76YjPPnRlwrl/MBAIZkIGx10pupg/KVl17SNPnN4VLR1/KsFIrhoEb5Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796736895; a=rsa-sha256;
	cv=none;
	b=J/bU22lTRX+dB5FKziux7sGli4mPW2qFa4thwRDFNh0LiGkQsyX2SMJ00ywYp4hnANGvSk
	QfPGySIGU8JxeEsiIaNsJtXVQJpD74ujp871L2PZ5OBq1+tMdpq5iU+wndyUCPCeIb0C7+
	FU+2FTIYY8Q+U1SKMDoqbEmPi40aLQo5nPWGjKxJymvdJBaXCclI47pLSZqq3WS/8pFVcy
	GTfonl1/k+QEnw8z5AvkEw8cS1TYzKETqvtXcI3f0r79BKyqf8Ijaz8NR69oIwFMTKyNF7
	C10VeTR4kQKQMxFSArLajkrVQjJ/uSHhDCigkXgbqqMLlq/Sqx6dWPs+XpwQSg==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xavLL-003QPd-1Q;
	Tue, 08 Dec 2026 14:34:55 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Subject: [PATCH v3 0/3] arm64: dts: freescale: Fix i.MX93 FRDM hardware
 descriptions
Date: Tue, 08 Dec 2026 14:34:37 +0100
Message-Id: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQQ6CMBAF0KuQrq1pixRw5T2MC+hMoSYU0gLBE
 O5uiy5MZPkz899fiUdn0JNrshKHs/GmtyGkp4SotrINUgMhE8GE5JwzarqlTKl20FFtFvQ0k7q
 ADDVTUpJQGxzuh9C6Pz7ZT/UT1Rid+NEaP/butW/OPP59eXHAz5wymhcAKEQVtvA2oG2m0fXWL
 GdAEjdm8aukB4oICkCZq1yr6lLzP2XbtjcrxQDgDQEAAA==
X-Change-ID: 20261110-imx93-frdm-fixes-56f8d5ef0c66
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Freimut Diener <f.diener@pengutronix.de>, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.15.2

This series fixes and completes several hardware descriptions for the
NXP FRDM-i.MX93 board and the common i.MX91/i.MX93 device tree.

The changes enable the PMIC's I2C level shifter, describe the USB2 VBUS
supply, and restrict USDHC3 probing to SDIO devices.

The changes have been tested on an NXP FRDM-i.MX93 board.

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
Changes in v3:
- Add Fixes: tag to the commit enabling I2C level shifter.
- Drop the patch describing PCAL6524 supply as fixed regulator.
- Drop the patch adding the EL2 virtual timer interrupt in favor of
  https://lore.kernel.org/all/20260523140242.586031-10-maz@kernel.org/
- Link to v2: https://patch.msgid.link/20261123-imx93-frdm-fixes-v2-0-dd97c7fca4b1@pengutronix.de

Changes in v2:
- Keep USDHC3 at 4-bit bus width and restrict probing to SDIO.
- Move the I2C level shifter configuration to the common DTSI.
- Address review feedback.
- Link to v1: https://patch.msgid.link/20261120-imx93-frdm-fixes-v1-0-78dde22a56fe@pengutronix.de

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Frank Li <Frank.Li@nxp.com>
To: Sascha Hauer <s.hauer@pengutronix.de>
To: Pengutronix Kernel Team <kernel@pengutronix.de>
To: Fabio Estevam <festevam@gmail.com>
To: Shawn Guo <shawnguo@kernel.org>
To: Francesco Valla <francesco@valla.it>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org

---
Freimut Diener (3):
      arm64: dts: freescale: imx93-11x11-frdm-common: Enable I2C level shifter
      arm64: dts: freescale: imx93-11x11-frdm: restrict USDHC3 to SDIO
      arm64: dts: freescale: imx93-11x11-frdm-common: Describe USB2 VBUS supply

 arch/arm64/boot/dts/freescale/imx93-11x11-frdm-common.dtsi | 13 +++++++++++++
 arch/arm64/boot/dts/freescale/imx93-11x11-frdm.dts         |  2 ++
 2 files changed, 15 insertions(+)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261110-imx93-frdm-fixes-56f8d5ef0c66

Best regards,
--  
Freimut Diener <f.diener@pengutronix.de>

