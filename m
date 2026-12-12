Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056775;
	b=BezjoASdiqNSrP8CcfVfGhcjr2kjIm+N8DqC96IuNDMzty+OW3CkMYJxC5KxxgDLu/AU
	 Y+n49jM0pbBPT2EfQRN7nvpnehoIntrY6Eh6oamTIZ4ygmd3jNhqT94tsUqRt87Q6m99A
	 4/4gAeuiO7n5M5PdcgAqvmvWCUikKgM6qVSV8x3vpzxrpD/2woqc0l1OBlRdMfWc7BOYQ
	 TCn2G4foYiK406+hZ3oWvkwwPEBU3YlO6YGnn0dhcoq47kWxcpHiAKbdESbz3MfkjW/IU
	 N7Qly5JqfJ+/EhYYdaJXo/+C7aK8BxPXTsDtj0YjtSCu4fsndl6gEW6DYZTTbI3jc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056775;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	b=0tE7if1a1JY/EW8fUmwcJjbeY7POgzOrz1CU6juLfkURasxg0mxsZ69VUSlTFcisy6lT
	 KJGxOWA2dAOU6S0d8Kh3C4shbmuJcDmFgvxe5FVXCuqDirdd8AHN9eOBGweHxXUuOuz1U
	 wotJqNh6OPHT+Op1Y2dZKa6T9AsVsruRL1Oc2SAN+geTmGbU/3B8mIGzEdZ1jYC9/0qKt
	 glnUd7/nY/zusph1g2LDx4n7D+aFUholeRNrOWSNt5RLeziJ3CE+N14/ZFAZqbi9gHVdu
	 u0EHenck6Ej0nUKsOEwpzxp6CSbEDotI/vDDI7GJiFWVbR5Dh+Vfi4SPyUeQDaZcutw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CC9606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CC9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lfneHQdd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797056772;
	bh=r1+YiVt8Y2/qm30DNw6NXDuh/xhJQyHOUbWPW+Mo5co=;
	h=Subject:From:To:Cc:Date;
	b=lfneHQddcYW27JLXyZ7wS9jLU4T5kmMWzSQFAujiGAhJHbZa+82GzOCn5aLhLn00s
	 08rP7eqVWwom8WLHSrrBSIPL4odJ+1EhBvTyBkf1IUTFFdDbfZFYAxFPcNVi2cVvv3
	 fSC3DjGKEdNcI26C+gE1dcnPoT9hamq/mcDBirrakoVf7eRy0RFvFUqpaVEFwS2X+5
	 WkZal3D2t6d8emNOnrg0PdnkDNf2wXmLUwoUX/yBkeNyympE4dZ3ShQOOrHGHyLLvR
	 U7ID0JvcCwlnGrxH+WVpG5v4YMuW5QRgZnlX/juvkFvYQjpfnpgFyoNke5HkjfuUwm
	 WOns0EI0QDv8A==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 041A160866;
	Sat, 12 Dec 2026 14:26:11 +0800 (AWST)
Message-ID: <740a32b8d72393b93eaf0c5aa6942589358d7684.camel@codeconstruct.com.au>
Subject: [GIT PULL] nuvoton: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, openbmc@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 16:56:11 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hello SoC maintainers,

We have added the NuMaker MA35D DTS from Miquel this time around, with
some other smaller additions to the broader MA35D support.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/nuvoto=
n-arm64-7.5-devicetree-0

for you to fetch changes up to 16f04d7fb5ed4ba7f83228dc061e9ed8a63e7959:

  arm64: dts: nuvoton: Add WDT node for MA35D1 SoC (2026-12-10 12:02:10 +10=
30)

----------------------------------------------------------------
nuvoton: First batch of arm64 devicetree changes for v7.5

New platforms:

- NuMaker

  Nuvoton MA35D SoC is used on the NuMaker SoM, itself plugged onto a carri=
er
  board labelled NuMaker.

Updated platforms:

- MA35D1: Add CAN, QSPI and WDT nodes

----------------------------------------------------------------
Miquel Raynal (3):
      dt-bindings: nuvoton: Add NuMaker compatible
      arm64: dts: nuvoton: Add QSPI0 node
      arm64: dts: nuvoton: Add NuMaker board

Zi-Yu Chen (2):
      arm64: dts: nuvoton: ma35d1: add CAN nodes
      arm64: dts: nuvoton: Add WDT node for MA35D1 SoC

 .../bindings/arm/nuvoton/nuvoton,ma35d1.yaml       |  6 +-
 arch/arm64/boot/dts/nuvoton/Makefile               |  1 +
 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts     | 42 ++++++++++++
 arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts    | 32 +++++++++-
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi            | 74 ++++++++++++++++++=
++++
 5 files changed, 153 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/nuvoton/ma35d1-numaker.dts
