Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715123;
	b=m/Bbbkvevg3cxMmKZ2U2TO6ulNAVdNsJ/tGdreCz4Sxgch6GszpTpE4rW5JbKy5nBZrO
	 QdJ2z2+R8HJYx4A7PBh4BFIY6KnAEPOdTQHWMrag6cMUIm6+Ym5QAYCzr0zs3AdIbjEO8
	 3qVU6vXIO/b7kvOhWT3qN0I8tcwO+LH25oW6MbMrNPGbiiCgszW+z5y07MbaaZiLOkZTU
	 93uECSaFtrothWfmqTd7fThAnPONY0H7EKXGsbqoG9HWwWXnuoUuhTLwmcCXIZqOVSLom
	 wTBCKd8P7tof3QtrGikyZ8MYkN3AqcDE5FtJMcOXS8NMedJjWKSUVDTazv1s1Ctbn7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715123;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=+MvJ36p/JRetrF4cW3D85tGQ9iwKovkXMNSXFStq8Fc=;
	b=IDAF27yLkRb646PPf/G4iSPMZfCkdToksLmcYSyrq+QpWNU1PVIat+zUvxq0qRLqN/rM
	 Yrpxtw2OTVfmQTUJpnoWzEUg20wJa5ROfuqso5tv9JaAyrl34vvaP+CHZ/SKGdOfmgowq
	 0XqIb7vuBW7W5si7XeT5J6AO/QflBCsmntsXh00lqBnqa0y37ywxvgL9FgNCmWlnWV913
	 B9yc0sOV/0nUmGYgzDL7xAaaXzkACNCOcrWOgslJrnqvuz+k8AjkLrV+fUfPb7uOQhVPI
	 pkPmRGfWale+ZH6tRGAEWrkGbciV5qM2OOn1Act/q7CmawNw/t8rZkFyQj3RL2swU6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=CfvN1wG1;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D04606A333;
	Tue,  8 Dec 2026 07:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D04606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=CfvN1wG1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=+MvJ36p/JRetrF4cW3D85tGQ9iwKovkXMNSXFStq8Fc=; b=CfvN1wG11E1JFPaylS1blK+Who
	SFh+bRm+cG4SmdFilOdMCbvH58b2pddqp1VyFDr9bAeUo5pB3BrS+yCUpflCxVaqB7/+ZOyxKBwgj
	hwafvYm2IC7Upijzi0uW1g5cM+C4TyXydrgIdPee8DYlieXoLLlrTKHx5kOu/pEwNtiV5qWoTjH1K
	pWmZNSe30MyOqFwhMJNlJ2kd03YSab3gnhtrUzZYKzUDIYNx5MTwLmab28bRYc1kUM5KR3kCbB4Z3
	rEh6A2p9k9FKf214gSIcaVGedXFBmqTIlp83PoW8s9ex4EHRcX3IL3nMhAh5v/FxLvpQh5FdHeoGZ
	/QT/GWgw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapfz-0061r3-1x;
	Tue, 08 Dec 2026 07:31:52 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Tue,  8 Dec 2026 15:31:40 +0800
Message-ID: <20261208073144.2257688-1-emfox@debian.org>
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

M7642 is the TV SoC that MStar designed and that MediaTek sells as the
MT9652. The vendor kernel, the system image and the running Android all
call it m7642, so the "mstar" prefix is used rather than "mediatek"; the
two are the same part.

The board is the FFALCON 65S535D Pro, a 65 inch 4K television from
FFALCON, which sells its sets under the TCL FFALCON brand; the retail
box names this one He6. TCL is FFALCON's largest shareholder but FFALCON
is a separate company, and the "tcl" prefix is already taken in the
vendor prefix registry by Toby Churchill Ltd, so the board uses
"ffalcon".

This series adds the platform and describes only what mainline can drive
today:

  - four Cortex-A73 cores with PSCI.
  - a GIC-400, distributor at 0x16001000 and CPU interface at
    0x16002000.
  - the architected timer at 12 MHz.
  - the console, an 8250 at 0x1f201300 with a 123 MHz input clock. Its
    register stride is eight bytes, so it uses reg-shift = <3>, as the
    existing SigmaStar trees do
    (arch/arm/boot/dts/sigmastar/mstar-v7.dtsi). The reg-shift schema
    currently allows only 0..2, so dtbs_check flags this value; that
    file has the same one.

Everything else is deliberately absent. eMMC and USB have drivers that
work on this board, but they are bring-up quality and need cleaning up
before they can be submitted; ethernet receives but does not transmit
yet; and clocks, pinctrl and the display controller have no driver yet.
The nodes will come with the drivers. The vendor device tree describes
all of it in 23 kB and none of that is copied here. There is a second
UART on the SoC; it is left out because its interrupt number has not
been verified on hardware.

Tested on the board. The image used this tree as its built-in device
tree (this bootloader hands over a vendor tree from a raw partition,
which is easier to leave untouched during bring-up). It came up to
userspace with no eth0, as expected.

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON 65S535D Pro
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

 .../devicetree/bindings/arm/mstar/mstar.yaml  |  6 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 arch/arm64/Kconfig.platforms                  | 14 ++++
 arch/arm64/boot/dts/Makefile                  |  1 +
 arch/arm64/boot/dts/mstar/Makefile            |  2 +
 .../dts/mstar/m7642-ffalcon-65s535d-pro.dts   | 45 +++++++++++
 arch/arm64/boot/dts/mstar/m7642.dtsi          | 80 +++++++++++++++++++
 8 files changed, 156 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
