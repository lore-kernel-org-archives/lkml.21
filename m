Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695668;
	b=QgfhSrXDdqMNOeW9qJMHTjsn9FY3xeqSedmktWs109+yIw1fkSRjgRsiqau4a3Xe9zba
	 dCmLH6/ElDI0iBNA5QpkDWu4c8odm7UP75/4+FAwJXNh9NtcRScfrpm7dVpfgjy7R8wN5
	 c6f+Fzdk3qOKgQ9XvNrWxSy20O/Vy+GJgmMDV/LiiBcDpKuNCg60N79cpYbRSZhGfSK2s
	 gQ135cOjBX1ZZ7IPW+67EkJIBgeNEcQgzjMgh78Mqh1DRPaaGFjuMHp3z9Sr6XCqNM3S8
	 9vlVHJcteU63p3Qa9q+ActRZJNuC4txkRjVLq0ONi4QEGJc+3NlQatQWfWEF0m0c/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
	b=YWKeyr+7gEhJUIi5WHD9CEHY3HDz8TdVpt8bDHmMsR3YTQZYBOdzdT2yVL/mRPLYOnBV
	 TsAxz5+LwTN1MhKFI9/MpouZKQRZ0BuLSP9yyIzfB7UOZRO1+f7PY0Eb5bbKGouriI5AH
	 EmzdXWEIgiaopOIePHaxLsKXAFPNSDshjHEF7EPXgw+5FGydeR8n9WTodOH2J6YelMm6a
	 PS9oPuC2nCBo1Y2r+FT4wxAok2TfYRB0f9la/zS9ATdCo9/h0vOt0Jh2+ZC7pT3+6dEkg
	 mY6nJEixqNj9G2eFKuTJAqK5c1LiKuNLeD4fzMPqH65Reg1RwTN2BgUSIiMriBkuj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpqDbRNe;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D21606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D21606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpqDbRNe
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b271e573adso1313828b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695667; x=1798300467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=IpqDbRNeHn+rQ5IMPN/CIjq2llalZAMgtveAqP8x4wlOy39cUuYT/b7XnRT7wz1d60
         vJUeKRBLPkKxBs/H9cwiheo4eLLCbKcvpi43ZMih1BU7BWjHBEu+TNt+x2IpT2uUpljy
         Z4Oc0OCp67SNk7X49PG7/e7Kal5leKjr+UppNwfjnU/qwov+bfVFymCbPB47nySDFdHs
         /X5UmSlWGudjIYYgUbvA5GAiRLlfS9W9QJ0Ro1LpXhmgpIWJU6tzwLlLjtO3g11DZQGs
         saD3S4YCNOnMRFGkkrzX0A3Yu0gYrQEsdFZ6fN1MmtMxE73ijJUCIho2Hua4+f64OC3e
         A0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695667; x=1798300467;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR5hk61lgGa7qVdIqrcnB2HTF9nvw/CdceIqqvkGfk0=;
        b=BR8ggXTOtzGcYHF/nyy/IWblkaspk7dWJToidXFYZgBpyADSWQuB0HZcC1AJRLScdN
         T0cwqOITKJqsTpeLAkP6ZewzQxdhsvSksyOSkJi8k5esQlHd6AsTjKGbFxXZEi2Aqo1W
         aRJScAKOh+X6TltKqeMyxInjlbrJmBYs41T0oiLWff0JKddSpcsHkpXNwtuoTXK6/fmW
         2ES+uCJXVvVwG0NzaCaR1EjFtPZOGKivcsZlhhA9vXyUHa8kldGuug13PndEs7LQP0nE
         mvqD5hVkcQOjMbN8N3sJoUIy2XpssWnVYHPOQol4ElzuliS1k6nKkfV67/jKOlHMBW/c
         fOvA==
X-Forwarded-Encrypted: i=1; AL+hErG/+V1mPGWNpqDUp7ajDJfPhMU4fX0b1BgtZjidC62OgvOWWQWPtSBdc66wo7bQs88EKP3qeUG5GJUVa54=@vger.kernel.org
X-Gm-Message-State: AB4q+uH75cGclppXSUH4PkxaA4VjGB3sybeLMtklKi7bqyaqZaHolrpN
	uQzIoceCv+BFIUz0OsBNiajPh6nEvDFwXlxQsR4U1drn051aqNrIp8jo
X-Gm-Gg: AZFdTZcl7rxAeREdNCo9OGD1JrkzXC8K/jxdQqDqV3aGISMsU76HK5o7MMlT9vy5kLO
	P9e5/hc335g6MFtF0Fza4+R2zYKVYbtUaN3CmgZocOViXg1xF274fgn0Kda7RRNvKJSyC8oYG6R
	UskZ9I8pREhppahDGcLRkuVcTtmQYlhwuEx0i+j603uanNl0V7DkdOoX9VJwI3Ki3LHDM/Oq9PN
	6ulJCB8zWTsUACXNtpk1OU8pzRPjJOMRhpFPU916Htfjn0V3xMBxaPonRqPg/QJOc/TuM2po1Us
	6Th7r5Z+D7ZNwJvzYqEeoX5jOQDN4j3Tfri2KQbdHp3hZ1PTj5GjBaMBt9uACYqb3F9BT0yhPrc
	C3+5aho+CgRfnz8qhfsUsATiWP5YYNN8DmjAywU/6eR4+nhFjdnh++rXKcZnBKbop4wS295Oc1i
	58v19Lp+QNqc5Lh52PLYZwYpAMOVs80Y+EiSVYlAsk03jZl9W8GpkVq91k2+GQOfWk6QCMKNDYM
	SFxxwPfic+eVv13hlcZpK5QTedS63j33czSfHRwxUD9uXj+5pEKvE9eB/U/dbqeSPTJpGLqn2dR
	SOAIKj7RR8vSacG62r/SmHgzjJo76x3GBNRTJmPuxgCdTvU+Bs15mq9KEP0=
X-Received: by 2002:a17:90b:2243:b0:3b9:bdb4:8164 with SMTP id 98e67ed59e1d1-3b9bdb48325mr1151157a91.64.1797695667514;
        Sat, 19 Dec 2026 07:54:27 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:26 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/7] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V3 support
Date: Sat, 19 Dec 2026 23:53:58 +0800
Message-ID: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series introduces initial minimal bootable support for the Phytium
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V3 single-board computer:

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium PE2204 SoC and Phytium Pi V3 board bindings.
  4. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  5. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V3 board dts
     (CPUs, PSCI, GICv3/ITS, architected timer, bootloader-populated
     memory node, dma-coherent soc bus, and PL011 UART console).
  6. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  7. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

Boot-tested on Phytium Pi V3 (4 GiB, open-source TF-A + U-Boot) on v7.4-rc7.

Changes in v5:
  - Link to v4: https://lore.kernel.org/r/20261210152731.95070-1-idleassetsd@gmail.com
  - Rebase onto v7.4-rc7.
  - Split out the FTC310/FTC664 PMU binding, arm_pmuv3 driver, and DTS
    PMU nodes into a separate series for the arm-perf tree.
  - Switch the target board from Phytium Pi V2.1 to Phytium Pi V3 in
    patches 3 and 5. V3 is the more widely available hardware revision
    and drops the V2 legacy non-standard USB 2.0 host setup, making it a
    cleaner initial target for mainline bringup.
  - Drop Krzysztof's Reviewed-by on patch 3 due to the board compatible
    change (v2 -> v3).
  - Patch 5 (pe2204-phytiumpi-v3.dts):
    - While developing an open-source TF-A and U-Boot boot stack for the
      Phytium Pi, I found that the stock vendor bootloader leaves the DT
      /memory node untouched and requires hardcoded memory sizes and
      firmware carveouts in the DTB, whereas a standard U-Boot boot flow
      populates /memory dynamically via FDT fixup. Leave /memory size at
      zero (reg = <0x0 0x80000000 0x0 0x0>) for bootloader population and
      drop the two vendor-specific reserved-memory nodes.

Changes in v4:
  - Link to v3: https://lore.kernel.org/lkml/20261204005905.29740-1-idleassetsd@gmail.com/
  - Rebase onto v7.4-rc6.
  - Pick up Acked-by from Krzysztof Kozlowski on patches 2 and 3, and
    Reviewed-by on patches 4, 5, 8, and 9.
  - Patch 7 (pe2204.dtsi):
    - Drop the three GICC/GICH/GICV reg entries (0x30840000-0x3086ffff)
      inherited from the vendor tree; the E2000 programming manual and
      hardware tests confirm this range is reserved (causing KVM to
      register vgic-v2 against it).
    - Add dma-coherent to the soc node (PE2204 has a cache-coherent SoC
      interconnect).
    - Drop Krzysztof's Reviewed-by due to these DTS changes.

Changes in v3:
  - Link to v2: https://lore.kernel.org/lkml/20261202083046.13304-1-idleassetsd@gmail.com/
  - Pick up Acked-by from Krzysztof Kozlowski on patch 1.
  - Split pmu.yaml out of the cpus.yaml patch into a separate patch.
  - Expand the series to a full minimal bootable SoC submission per
    Krzysztof's review (platform bindings, ARCH_PHYTIUM, minimal
    PE2204/Phytium Pi V2.1 DTS with GICv3 PPI partitions, arm64
    defconfig, and MAINTAINERS).

Harry Bit (7):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 10 files changed, 307 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.47.3
