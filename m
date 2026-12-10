Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907015;
	b=bf4k7pQdaE/Gz0ITsjT1qJvjlu674R+vQ2vaFV5SY1VXgijFPfJk27Qciii/kFLJm/rN
	 AQmPQGNx82KkmYePs96l2FiR1y9aFcdPIJWcl7bysUTF8hZoeqpJ7q2VDBEFWERgj2YqH
	 r+zNuT7tIbN3RlvhGsvU9Zyzd1Mafk5A0A/UXkfEZvZMEdsaLv5+qFBrhD4sWjdhGu5SR
	 mlW58NEmdi3y+/619FCaQCYNKOa6QEwG/oOOjt+PkTzm0vHXqLm4/KehWps2V+sZR5iKe
	 aYGA6hAXixVw9+/DAGwBSbqxXO06G3/hn+lt/5jWdj4QLLfkQU00eeiyMqsWTpN4xYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=KlfZ8OK27ZYWVhDlBdYJ9gmI2pi5W3QJH2PDsqoqg1o=;
	b=nfMZ8NWweZnr+KrPNGNt1Cn7Rwe4dy/le8B0YNhxctHecLWQ8OaDjel1HiLTIfhLXN0v
	 BP56sF05qZB3T8FhhX8LCdjJ4NM87NaN0+npAjdNdQ6bAoribvwpXjTyf+ihj76zd30sM
	 ePWx0rVZ6ra0OOISoXgNEzS1LZfK2ghTQZNTyphXYg0dnxdVuvUiOpJru+nXpdp+P4ewI
	 BuSsKZ+RVmgmkOTYJ1tql2P26EghtEMC95rDchXgbpSNdTREP2wooMywJqTXMsttBShGU
	 d+VB4Douoo9NcaVKhANGCOgaOpcYg8YNxm15yqE7fpeCm5vIpIzJAxglP+ODAwtdRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="Y/tRUyxc";
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F343606A327;
	Thu, 10 Dec 2026 12:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F343606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Y/tRUyxc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=KlfZ8OK27ZYWVhDlBdYJ9gmI2pi5W3QJH2PDsqoqg1o=; b=Y/tRUyxc+WceFXBxLhuCZloPlx
	ZUABos3KQxZ1vgbD56i5+T4fMBJLcEBFXcJKWZ/OHwxPvv/L3RnH6uChLe/MErW3OO5qtsdVO0Xgr
	cfXsuqNrjGvenfL0O0HVzIdwwbXFR4DlHMzPGdNSO1OpErtY++w5GIzx6tGxvFmqBBJkHCuKaUBhx
	4D9nNaa8BUgWELvL/kE7xJrmehHOLZygCnU0suoolshgvFQmxVN1Ryy0Fr5mPlsJpXGK7Gdzshdq0
	H9Lybqo9/JU3XA8HQYwFkwaHBXVW6Kqvi6jRxMo9EFGYqEJtb9MMUWcr/6wfAnCjKCp/Rg8XTAFnp
	5JVr1gLQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbdb6-000XcQ-1n;
	Thu, 10 Dec 2026 12:50:09 +0000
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
Subject: [PATCH v2 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Thu, 10 Dec 2026 20:49:56 +0800
Message-ID: <20261210125000.7-1-emfox@debian.org>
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
MT9652, and for the FFALCON 65S535D Pro television built on it: the platform
Kconfig entry, a MAINTAINERS entry, the SoC devicetree with its four cores,
GIC, architected timer, serial ports, eMMC PLL and watchdog, and the board
devicetree with its three memory windows and the serial console.

Signed-off-by: Emfox Zhou <emfox@debian.org>

---
 Documentation/devicetree/bindings/vendor-prefixes.yaml  | 2 ++
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml  | 6 ++++++
 MAINTAINERS                                             | 6 ++++++
 arch/arm64/Kconfig.platforms                            | 12 ++++++++++++
 arch/arm64/boot/dts/Makefile                            | 1 +
 arch/arm64/boot/dts/mstar/Makefile                      | 2 ++
 arch/arm64/boot/dts/mstar/m7642.dtsi                    | 109 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/mstar/m7642-ffalcon-65s535d-pro.dts | 45 +++++++++++++++++++++++++++++++++++++++++++++
 8 files changed, 183 insertions(+)

Emfox Zhou (4):
  dt-bindings: vendor-prefixes: add FFalcon Technology
  dt-bindings: arm: mstar: add the M7642 and the FFALCON
  arm64: dts: mstar: add the M7642 SoC
  arm64: dts: mstar: add the FFALCON 65S535D Pro

Changes in v2:
 - the board dtb rule now lands in the board commit, so dtb builds work at
   every commit
 - dropped the ARM_GIC and HAVE_ARM_ARCH_TIMER selects, both of which arm64
   already selects and the latter of which does not exist there
 - uart0 is disabled in m7642.dtsi so the board level override does something
 - the timer interrupts carry the GICv2 PPI CPU mask
 - added the crystal, eMMC PLL and watchdog nodes, whose drivers went out as
   separate series; the timer now takes its rate from the crystal too
 - the first two patches keep their Acked-by

Link: https://lore.kernel.org/all/20261208073144.2257688-1-emfox@debian.org/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
