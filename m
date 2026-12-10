Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916462;
	b=l+upOyjVnzPGf6AHJgUuZ3kJq3o7rMctkr3q1dnVtF5kO0iQBJmWtq55La4flBSiL1+n
	 v4Zc+6ndHb4sFqihfh3zjoh0H6Tw2JFVL8XjNOAsPHii6VayvuPi+3lFfL/0JqFrrxAJW
	 oljNn336YHFiGChwgzDqhqhr0UQ/owP4miWpQLnzzrskjcnXxx4uFZ+yAKQ2LiKiIrjI+
	 oRETHl/CINbnJMLQ9DEwOeTfKsg6sB84FWSL7fsZsA7zlxoBep2ZldKwXxe8XJQ85F4pD
	 e+I6Twede+Xvw3z6S1gsWvdRpba/9+DrqnsdvjQL7beR/vlQWzwxShXv6wy70MMrzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
	b=PNESvKUIdktCb52UuZpZ/HDrTrA0f8UGplt2iPr0ZzVOT1yQxM93XN98RMBtn34ZzUEf
	 8pwNSNmCnCFEifBIrINlDtLgsPIaIacWfINu+HUgol/To4uQUGSTyoOWCWS7P5VDi13ZL
	 XSIPAeJVE1GI/OM1FDy81S1DCWdWBoIK+b4V752QAl0GPhBFBOWduIqFrWiU1XgpsYwjC
	 UggKzwtgfMMrXE5/NmIW3O+dZwHDnGIOCFH9dCQcQaya/53VzLeHDNnLGMFsrVoke56Fa
	 Fx5KS441caiF0ReT0NKfdl3v1hTGqHZc1a94ZMQ5d8MJbx90raSfw279CsWmQWwKD0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMQ7vIbQ;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29BC606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29BC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMQ7vIbQ
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03920c477so17359965ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916461; x=1797521261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=CMQ7vIbQ4rt2heVd4/Oofio81gtO+sirlDe/Xsg2CcSiXzv0GJMM7I8xD57s6O5NlG
         j455nt9O9ywSZMaKn6yKIg2+CmSKY7mzdhE2f2fC7e5bZ3R9Zt0JwzaY0lu7/cSl1e0y
         3mZtF4rnhBvR0LxAYcRoo0gFuG+mj4bCLHwbGZMdTcH00voXmyiRB5Lofikc9+fBod3J
         PPBrSPZMPHNl2J7PCZ1eqRl7b60B68Q0x2LbHPrcpOy1NbgH9a4dHzjLilu9SEZMVN1l
         OpRks7o+nvn5prcTJqOT0gQva5a7nJQ8dJvX6ny+AYGWsmAU2lEFs/3fQZVWmac68qP+
         1vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916461; x=1797521261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=wQ245yg1uc2zNkwvI/rWn96wYnS3oNnJKRP6D8knS4D8/ZmdHvaN0UPQSqi2INM2U1
         +96Iv4fox8UzY+GtEQ0Cmjs/5EOv9Gd2qfhaGqBGFpcAJx9Hz7pxF4+8uQF7Ui7DYJcE
         oxnTu9CPDifYmOlwpi1iWjm9tV9UNt2XFX+8u8B/PDMNKzfpCrJ8QFtuTMjxlFCic/PH
         w91Alulif/4wU9O84g0U1BrrxQmS9usP0IInESo59kjYZ46z1sdCLssq0kIu8RyZkAQR
         LB6imY+xJzLMTxnXZOz0sQrKE20/zIlUy9xtKYzB8+nG2HQG8MCBZvDFSPG9Dyrc8BD/
         AncA==
X-Forwarded-Encrypted: i=1; AL+hErG1FYOEJB4j5kKr8rL2/c0LHlwEoHOyPihfwWcDLHv1aoDiiAFDIREg+wEqMPtg+LDgEq1foe1u+NJO21c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSJ+JA4hh1LP2b6L0G/Por6lGztt2vbWTziZN71YXAp71yz2tW
	Xd7ozHyXe3gM3PAvR50TQtE944S4z9heo272cbnf4sCi/SLFmtjdl8Yd
X-Gm-Gg: AZFdTZdVM9Q2RvA3ZfU3+i0tPagOoExgb6eY7A9iZdKPrlREJBUTo9bpxsLvcu5pD78
	0UZjv4IMhPsPxSYCC1Sfq/0gPfQyw2ffZudzGPmEVXkp3LgqRJisDPaPGDx85s1UMqioOIn4bMj
	EJgWWL8iM0uQiwCg35FFHNDgmdyCMtBo5cVar9mjDYOoI617rvlQ46mrkQj1NORfRn5dz8po+Yu
	R29QM9JeBMA3a5ejR7MHDxU+Zkd805H5VS0GA9grZ27m8R4j+1YzBMaZ+C/sjkhd++By7LsqZKj
	LHhZkeroaTbd+pJjAZR9CVDBv0WqX6/MaCuyiBijIdnfSpS0/nZB7tAw35QRRjoGHVmikWTIh1W
	IHtL8DWLX/uRXkukZBuGc6cdc+njj3/Sjg8hDebXtooHJVxpjEmDfAU+LnXgtOs9uUSxcluWlmb
	2BtIC+xyYswVAXFA3obJfnF3F0DwRpF4FL5K3Vw+iop+STg/UIlYMKA6E8QAGJySIzs3Sn1PI/r
	tXAsmk6QAQpmXAO+CeYfEfFKIAguYn0r0/Kzki8xPwIfP0ysT/8q1ma4+SmSs9uuljMYMaF/n3I
	ri7n22UeISRaO//qveq+VkU=
X-Received: by 2002:a17:903:1a2f:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f42c2711e9mr69233955ad.0.1796916461105;
        Thu, 10 Dec 2026 07:27:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:40 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v4 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Thu, 10 Dec 2026 23:27:22 +0800
Message-ID: <20261210152731.95070-1-idleassetsd@gmail.com>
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
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
following the SoC subsystem upstreaming guidelines
(Documentation/process/maintainer-soc.rst):

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium FTC310 and FTC664 PMU compatibles (Acked-by Krzysztof).
  4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings
     (Reviewed-by Krzysztof).
  5. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
  7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
     (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
     GICv3/ITS, architected timer, memory, firmware reserved-memory,
     dma-coherent soc bus, and PL011 UART console).
  8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

The series is intended to be merged through the SoC tree once the arm-perf
maintainers review and ack patches 3 and 6.

Boot-tested on Phytium Pi V2.1 (4 GiB, U-Boot 2022.01 / PBF E2000-v1.08 /
OP-TEE 4.0) on v7.4-rc6.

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

Harry Bit (9):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/arm/pmu.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 236 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 drivers/perf/arm_pmuv3.c                      |   5 +
 12 files changed, 342 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3

