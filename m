Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294595;
	b=FxztlKW+H8zcBjaP00tcNtVbDxNh5yBH1Kr43B2xAv9WV/k5vIWy5GVjvdKsEaf6qNIj
	 2Iu4hSmEirMQlto//RXNzzYtK5Bpxn1Fv6JekZSchD4CEjfYD1l5qa0hOy42EO7CLSSJ8
	 8OCDzwQRb1Aqs/mruZrbNMczfgjpe7XnuvpO6wrVijdW5mmbyWpwLfjV6KlwtRBo1I5wp
	 OZ/3WvOff0Yy53FefVr1Pn7GKR1Q0bSwsvJ8FbbC13E1vtzT+rh3LM64cvGqWtNyfv17S
	 v9HCPKQGjqWFYife2A/VNcsL5GsXi8CkSaZN9qMsMerC9SDgKo7IjkBp6AxIycO9hBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294595;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition;
	bh=6T46157/RCboi+rpkHCijDHiA/zWKmzJnsG0JBdB8JU=;
	b=W7djdpyWxeM1JLGCCr/AFjDzwoCb9CP9Ay9DkmecGPO4LAyF+7lGM/K76OsV1uBtg66l
	 T30hSTEsWUh2Ah/+zjiNYhvwlAZz6b1HiPdNxK8qnh3zJUSGkAm74TOPAfpKLNC/ERWtw
	 qs0/Y37mR28VVztbTyF2l9E/zSM4EjrpiTBn+KWgjOND+K2UqaBctmhHfJUAbUHWHEeCY
	 s1yXo91jGwp5ILUmfKi9MdIxqyUSGXIpFkE2pSecbUPXq+73SHoQnmZm7RSgZMSDSm222
	 15QHJfHJd6cZzQ+Gr7GbpyZkRQC0XSIM5Ah0nV+KJfDzlCUejEaDgB4mLscw7Don8uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8AJvMyL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA20D606A32D;
	Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8AJvMyL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CED1F00896;
	Thu,  3 Dec 2026 10:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294594;
	bh=6T46157/RCboi+rpkHCijDHiA/zWKmzJnsG0JBdB8JU=;
	h=Date:From:To:Subject;
	b=Z8AJvMyL8wXyn3Y1HxTz3t7sYp+QOQyprraaK0BYgJP8ptoUQxEGZHUP6n0LLLLUX
	 3GZKRAA0H1o+JVKFp8SFtFFtcve7xheU+Kq4VUVaR6fDlHrGg4VgPV22IMCyuspYLh
	 ziYEBYCQSXWWap5Yqfev6DPkvHVeLWMzHA31lQNOYGY4taYEXouyySK+BMQeFiPFCw
	 0PBwEzByL+MRkMteTDToCRznQ7UcTjury+S/KfSJAZ6usVd6hmYjuHNxqbtoo1VNXD
	 3FBxXSoO+v8gcACrXi1KmGWt7rZqOBUNydcSfNnnGQoRwOdb0AIXYFL+X0o/AUqaUy
	 U/YdeK4zMCGwg==
Date: Thu, 3 Dec 2026 02:43:13 -0800
From: Drew Fustini <fustini@kernel.org>
To: soc@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Joel Stanley <jms@oss.tenstorrent.com>,
	Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Drew Fustini <dfustini@oss.tenstorrent.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org
Subject: [GIT PULL] RISC-V Tenstorrent devicetree changes for v7.5
Message-ID: <axFHwSsA1y9iZ_Dy@thelio>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/tenstorrent/linux.git tags/tenstorrent-dt-for-v7.5

for you to fetch changes up to 77d9e5c06412cd8ce25bd350f86e50d83e3ca2b5:

  riscv: dts: tenstorrent: Add Atlantis platform (2026-11-29 22:00:38 -0800)

----------------------------------------------------------------
Tenstorrent device tree changes for v7.5

Add the Atlantis platform, based on the Atlantis SoC with eight
RVA23-compliant Ascalon-XG cores:
- Document the Atlantis and Ascalon-XG compatibles and the Smrnmi
  extension
- Add the SoC device tree with the cores, APLIC, IMSIC, the PRCM clock
  controller and the UARTs
- Add the EVB, an internal bring-up board with UART1 as the console

----------------------------------------------------------------
Drew Fustini (Tenstorrent) (1):
      dt-bindings: riscv: add Smrnmi extension description

Joel Stanley (5):
      dt-bindings: aplic: Add Tenstorrent Atlantis compatible
      dt-bindings: imsics: Add Tenstorrent Atlantis compatible
      dt-bindings: riscv: cpus: Add Tenstorrent Ascalon
      dt-bindings: riscv: Add Tenstorrent Atlantis platform
      riscv: dts: tenstorrent: Add Atlantis platform

 .../bindings/interrupt-controller/riscv,aplic.yaml |   1 +
 .../interrupt-controller/riscv,imsics.yaml         |   1 +
 Documentation/devicetree/bindings/riscv/cpus.yaml  |   5 +
 .../devicetree/bindings/riscv/extensions.yaml      |   6 +
 .../devicetree/bindings/riscv/tenstorrent.yaml     |   4 +
 arch/riscv/boot/dts/tenstorrent/Makefile           |   1 +
 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts   |  29 ++
 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi  | 467 +++++++++++++++++++++
 8 files changed, 514 insertions(+)
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-evb.dts
 create mode 100644 arch/riscv/boot/dts/tenstorrent/atlantis-soc.dtsi
