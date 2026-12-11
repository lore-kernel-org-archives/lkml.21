Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007981;
	b=rxG+T7E5rmrDPk46to9b9Nsg7+oxIJ2sR368iwvlMVaxZ+NYXKJpOZHlPECM7wrUfZ+u
	 F+w/As44lnbJvxk1OjdTIbHhxNYw6MDyhFxJkBQBZ2D6Wz6xmGbaDMx/qIYG6XutjqK2A
	 C/0KY/n1+enL1ruacCDkBC7mqL4N/OXmm4wTQHuozFEXZTuZf2nM6O8dvztjSqhLLuWxS
	 Kolngn8trxlRwftM4n9Df9ObOe52uLMVBgMk9Negz1tmdvFN2xIVDIChjbwd+RRxRsLH/
	 Dq9JKY0ks3D5oFaIV4L9qWdR6BaSSkjJ7MrvE/EUXNG/BncITyOyJJ0scOO9//nhAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wm5H5qb+3ezyoWStJ2DzIStUiTZzSpUDuc6MDDagZSQ=;
	b=MEf66GL+dNu8lm6KYynfWYRk0FFYVAgDdBuGl8xqv4XimWc+o4TkK1QEhsAttZejoY66
	 Y6vwimAwA62w4Zx4TeTI5SZEwVKWVDmwmLb5JrEWSCqDGUOHNLVTDP4vv3zruneeqpPWx
	 /i3g/FqKRPrxZZ6GbfY9FOMm6UIjuyxwuNaU0pwl1Jnc+l4hZ4dXmQWX0AD2vWKUESgXm
	 j4H7opEhIkFpcH8RFthJc+zsHyXU1B+p6DX/j54wwuIdQSE2wTe1neEIFPqKfoT6hmSfT
	 TXavDvFArP66H/OXjHHW2bUYHsiKlB6Y74Nziw5A3BdFA4TNEG8isGrZ82L5Ncq50Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bhkQ+wgB;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E962606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=bhkQ+wgB
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-6e560e00a86so612796eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:53:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797007979; x=1797612779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wm5H5qb+3ezyoWStJ2DzIStUiTZzSpUDuc6MDDagZSQ=;
        b=bhkQ+wgBa0EopnrTByalSeJX90ZwVkHnzjnb+dlFFcfIn3L5mVDWhkwP1k/KYFFxMs
         ocz3U2nRq+DggSXoQwbKdOxO8zka7V/pu1fNBc1OipR7hmvR4DnWrXUF9skQ7qG/zLTP
         6fol6l1JozbOgTb/+AG5CV7Taz8Sd7meQylFjK+JnF8bF3dTOf2KDTvdlXljd1qMHsOu
         dIRwoqwAyws5XEcUg/S0MTHsYl7GaB9OU1fEH+iA6rGOtmEaazP9/95zowOoAEDTMwmZ
         bhKbifzdB1SvFNH6rN/xBKw/8J6K3iTF/rZDrK5UHekAfMPvfJ7VewOZ1cEyU6IxNdm8
         5dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007979; x=1797612779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wm5H5qb+3ezyoWStJ2DzIStUiTZzSpUDuc6MDDagZSQ=;
        b=eQdlOSTShZaYkDUWkNaZukHunF/ykChkmxhvUcVtJjbKOzURVoUbyP3761SUl6m2iu
         dxqGFh+lMNBuqY91OKtasf2pxknD4tQaqfTltUj8EEiMyMgH69jLxndl352WtXxe7bZz
         nB6Egsd05QvBb15YzTgOVQ3KFYXrxnqvQsya1U5sSBwh8PlhFXFYMst0IUlduyQGhLiY
         7xWb/KQwQrLeBHTEZR/cDFCBUIBX66ZU8BsshCpDmVRHowwwt2oLIVIcmkY1/X4l4s4G
         oCakHTefdozGbR9LrBgPU0AH0hqcyG8kiPGlpPzKDYZfhLWvuujV5i3ZT5SNxtjkCpVy
         ZYeQ==
X-Forwarded-Encrypted: i=1; AL+hErERAQ7gmDZSZNEJYOBVj1IpZkjm1TMoy+hgI1MRqTr83r79KT9z1GvK4h66Yq7zrcW6vW65aFGNpU6I5uc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q3izu20QLhWDFejBw5PuJTmhfTGPoED/ZrTzkYLGJL3b8M1gz
	7CQhJeb4d9cWV5lIxJO4UMP54Y5zPha+HIXD+VMVDSNbKrKGg7pP0vQy5ds3i1/Dx00=
X-Gm-Gg: AZFdTZeIqwS/GS6XOZqIcvf89H002/nPTBvzWu4Xefjh+TzmTXRQzhy2UfKNb3TCTUp
	5csg/uL6TpNc35LzyIjeitVG7TFrdXfzjL3+QPLpT1aLS55d+1q8pxlPuhMTQwUroLZn7OtTSV3
	E/emHbao1NAKLE7WxjOX8V+lynxKApFhivoKBI2vuEnfv3urHrJFzgsldbOOTZdFU7R0NO1mY5M
	0zUWg8iDk+Jd7RZSQ4hR5bE3w2qHtnOZUfSHRiEy1g0a0knj7df0jZ7KjikWL0oEwa7myaNtbgV
	7MN8vZMFQJWV6IGXwW9qj06o9GPwS8QZ0xICUEq0QY8AXVUL/WSWkW7sYqQinCBEH/OorHTW9z+
	327CbdL1Q2nCznynDATR4Bvr20f8bOQSNTkp/50vlvuQDT7jqEEDJZnJgDos9CnAlmjKMs6BaRx
	4CBQN1dJg2kS/GXnh1JNCCh5Ds70wh/b6BcduG1m6UAvUix1TWtg6X4lEh7eY8Q63tdZMpl1/6S
	eFtpAXJ9kX2wxeeCE8HEwXUmbnahl06Z8lWaF6rTCixMIV7ryK9VWEJZ7PDp7yShFdRRpb3GyG+
	W0pHequ2QMomUMiae2JNOVl2iTfpbJo5rIJ14ABvK/LY/71iQqGAvo1S6A==
X-Received: by 2002:a05:6820:81e:b0:71a:f082:3c88 with SMTP id 006d021491bc7-71c4cf038c1mr2514208eaf.15.1797007979307;
        Fri, 11 Dec 2026 08:52:59 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460d577e0sm1824447a34.18.2026.12.11.08.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:52:58 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: tglx@kernel.org,
	radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: p.zabel@pengutronix.de,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	danielt@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] irqchip: add TC9564 MSIGEN support
Date: Fri, 11 Dec 2026 10:52:53 -0600
Message-ID: <20261211165256.3050979-1-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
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

This series adds support for the "MSIGEN" (MSI generator) interrupt
controller present within the Toshiba TC9564 SoC.  This device
collects interrupts generated within the TC9564 and forwards them
to the host as MSIs.

The TC9564 attaches to a host system via PCIe.  It includes a PCIe
switch with three downstream ports.  An embedded PCIe endpoint is
attached to one of these ports, and it implements two PCI functions.
Each PCI function implements an MSIGEN unit.  Access to the registers
used by an MSIGEN is provided by a PCI endpoint bus, which exposes
BAR4 of the PCI function it is associated with.  

This version of the series now uses a hard IRQ handler rather than
the chained handler implemented previously.  The new code is based
primarily on code provided by Thomas Gleixner.

					-Alex

Note:  This series will have a minor merge conflict in misc/Kconfig
with a clock/reset series currently out for upstream review:
  https://lore.kernel.org/all/20261209141839.1235590-1-elder@riscstar.com/

Version 2 is available here:
  https://lore.kernel.org/all/20261209202354.2239914-1-elder@riscstar.com/

Between version 2 and version 3:
- The driver now uses a simple hard IRQ handler rather than having
  the handler rely on the chained IRQ infrastructure.  This means
  rather than including <linux/irqchip/chained_irq.h>, we now include
  <linux/interrupt.h>.
- To support the new model, we now keep track of both the PCI device
  and IRQ domain pointers in the tc9564_msigen structure.
- The IRQ handler now uses readl()/writel() rather than the generic
  controller functions to access registers.
- The IRQ handler returns IRQ_NONE if no interrupt events were foun
  to need processing when it is called.  (Note that we still need to
  signal EOI on the MSI interrupt even if there were no events.)
- Initializing the IRQ domain and IRQ is now done in the domain's init
  callback function.  The reverse activity is now done in the domains
  exit callback.
- A few comments have been tweaked, and a few hunks of code have been 
  rearranged.
- Added Lorenzo's Reviewed-by and Conor's Acked-by tags on the first
  patch.

Version 1 is available here:
  https://lore.kernel.org/all/20261012190245.3988619-1-elder@riscstar.com/

Between version 1 and version 2:
  Devicetree binding
  - Added clocks and resets as required properties
  - Reworded the description a bit
  - No longer use symbolic values for clock and reset IDs in the example
  - Added Lorenzo as maintainer

  Kconfig
  - Added a missing dependency on PCI_MSI
  - No longer depend on TC9564_PCI; instead that Kconfig option
    *implies* TC9564_MSIGEN
  - Added a comment explaning why the GENERIC_IRQ_CHIP dependency
    is depended on rather than selected in the Kconfig.

  Driver
  - Now use generic_handle_demux_domain_irq() to handle interrupts
    rather than generic_handle_domain_irq()
  - Now define a irq_pre_redirect callback, masking interrupts
    before they are dispatched to a (possibly remote) handler
  - Now use guard_chained_irq(chip, desc) in the handler
  - Added explanations in the code about the device being accessed
    via PCI, through a PCI endpoint bus.
  - Initialize two struct variables in the probe function statically
  - Added a MSIGEN prefix to the names of some register offset symbols
  - Aligned struct field names and static initializers as requested
  - Re-wrapped the whole file to use 100 columns rather than 80 as the
    approximate line width limit
  - Added Lorenzo as maintainer

Alex Elder (1):
  dt-bindings: interrupt-controller: introduce
    toshiba,tc9564-msigen.yaml

Daniel Thompson (1):
  irqchip: introduce TC9564 SoC MSIGEN support

 .../toshiba,tc9564-msigen.yaml                |  71 ++++++
 MAINTAINERS                                   |   8 +
 drivers/irqchip/Kconfig                       |  11 +
 drivers/irqchip/Makefile                      |   1 +
 drivers/irqchip/irq-tc9564-msigen.c           | 239 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 6 files changed, 331 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

