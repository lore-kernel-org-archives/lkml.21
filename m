Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847841;
	b=KNk9F/YWO1izt2F1h7va3c6LKfyQMqtMZ1b3HbHPx+3xWOHWOikEgvgDq85pfwTcIp6M
	 yCU7QG6J848ugIPwtF9U6OqTwj7VkERRIsfKfgiILALXr2fkeNGv+aPwkT0hMpowEoDVF
	 Qj2aCmzVNKuYyusuCU/rDQiACt7EihM+mHVKuaif5gF9gm4nTkiN+9teVd1J/EcAXRbdd
	 7Wh+v6kVFYbTUyMXbAsXROmOlUOPymHosYY9LamNl0RWQCnZPi//mkDQoWUo21TuWUr80
	 85+dCgk9vrdRZ7xQfDFHtVgzp7NQyuvIbGeZGqLU7er5oyVZJ98PfLIvohs/5Nvm3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
	b=tCia72wUpSkP1WCAioVB5t3vcUgJ9rPB8NZBtBaH8HrIG/AffwRKyi0binDOVB9fI+OU
	 X3YU16L5y2B8ANVrb1vk2sDxzu16Wmy+CuL0EL/7BdZi1ZzxVdydXbmHoYHKrNRjty2sz
	 4eiuBr9qU26uqiwmH0cO72zuw88rawL43CbWj6/7Q4EZwvjYBBNS6QTZr79aeDyvN5zOv
	 GUL0WV5gCsMFTFCpcTnH2aKZ4phBl4PVq5Wz2WNFlkXpXUZLvqY098UGAkHlHAZAp6XSI
	 nT8KHHxQ8HwMI76Y2AdcVIu6AcTlx5kpQrmmEFz0+GQ2JlsYU3gz0Pkp9W38evT0l/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0PfBfef3;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831D8606A331
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831D8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=0PfBfef3
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-483a66818edso740800fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796847837; x=1797452637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
        b=0PfBfef3aHveePOn4yrejAbZhTo2yTbm3NRx9wOkTvXzCOieW8mmJ+lpYSNPQoThA+
         8HNx/LGpO9bA1yumfdh6gzOTqlsuotfWDMFz1p/1qkcYHGvJ5naXKYedF2bMAYlVEec6
         CUBu1u3TFitxxUic6k1UivjtbEy+LrppSJR4eYwOHdNIARmJqUoSKDtpe/d5dXxRoide
         P6TUloqtdFShS9MArtFJWDFWe83RxojQoFB4dlqHfCq3c+Boz1TEyxbves/iVdxFQl3y
         03FYYiCuXvU8Jqa0jBh3RtTEgt8mU3bieRBdVkTx5Hg8ZNNjGme71iDfdu4JL7FOLDVH
         MXWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847837; x=1797452637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCVdKtyS4MbsTaYWHbqYUv3zLSLV1n7U8OgZHqiTnpU=;
        b=KNZgwfb2cXPPeP17/6p7gwoX5OYg0Qqn6kyVG7F0ybv//vaxkTjQhxApVTB0oPHyZw
         mK5g6x2FhMX6cwfDD2RZGshuFh91//25onPIk4bAihGU3e/RHxBG1w+OfaNYCehMwt8e
         tBGehCwvW7Rx79l8x+HHEqcUWB2OscxUh02tk/pLRVm7Vxc7K9DbF6fHhORoF9qi/iDR
         YCjPmdLqGkCy83wzPtPrsqSTgj/8IlcVakySO6q6TBWOyLrBkrbKzlzdybsfwWUR6RSc
         sv15tH5Vf2wgVk/cdgf/DUg0V9t+bTk833cO8fwHE8g5nUEAJM5DiwqZzgQeBR0wyiZf
         GkGA==
X-Forwarded-Encrypted: i=1; AL+hErGXwPo+km2ptzZ6yyyHyfGS7A6tfBijahi7N0Mtg06qIAmZvXzS5WTlHLsTHmJh+Qfxvdkt6qee7Vy3Yq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNqn/3AhE6v12106ai7sq58sAYh53a68QTz9ZlqXfXoVWNTsIf
	7WaKirCfbpjMAZbpUgTcb0JARHbT+nFeHALq1DPrR0fzyeiV3Jc1ZJ1gaIXan5kq2CMil2+42RO
	BxCnq6VU=
X-Gm-Gg: AZFdTZd2hKfUxgZsKYDSv0ilIjBG5SWQPWSmr4xenVBW+iooCg5e9zMIRRZBgIy4LP7
	6K8ZrV6iI4lQe571w0tNyg4cD3kVlQeBosRkZVo3oJBov/LbmDfq/agDJjzP6s+3PC0a1yVrFpq
	2MDExnIgnpumOouCEW3jOLEYwhIzeyBAe4yrGvswtdIXpU8Q+EAtbAz0wjfp0g4WALxxbrXhdVW
	dRWAceplDlhdeEyma6AMM8mLGiIzRlBQRYdJd7hGSRYMGTymGvgx74WOgZOAcGAN0NeSINErFLL
	nkc0KX0DgDA9W4dkHf0KT5ITtIkwgpP3YeairpmfoTsYJyr36p5tsibWcGyZcXGHZoiF+uksIpC
	88iTw4O5SwmkJI6a5jKHi65xSzRWvXB2mKQxeetySYWjjuGRZ2Cg4XxgOOScnx7zVT8CylVkrc0
	5DzzAoB2HBMMCo9pUDBhIzX1zmkZnks6YVNdOFbtngq6tJQxJGFabjhuCxMWUCdT14abHjvGZtx
	2ILcg+fRTApc485r3TholZ3Kt09otuvWfcxYIpxecEP6XiAuPhJMmhzuSFjR3U97nYIlmrnMEnH
	kd/cxYG5G8V4phLQeN/pLxIa3ptq37GP/lPe
X-Received: by 2002:a05:6870:56a5:b0:4b9:307f:e4f6 with SMTP id 586e51a60fabf-4f50694ebdfmr3046881fac.0.1796847837333;
        Wed, 09 Dec 2026 12:23:57 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2743147fac.8.2026.12.09.12.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:23:56 -0800 (PST)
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
Subject: [PATCH v2 0/2] irqchip: add TC9564 MSIGEN support
Date: Wed,  9 Dec 2026 14:23:51 -0600
Message-ID: <20261209202354.2239914-1-elder@riscstar.com>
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

					-Alex

Note:  This series is built upon a clock/reset series that is currently
out for upstream review:
  https://lore.kernel.org/all/20261209141839.1235590-1-elder@riscstar.com/
These patches, along with the ones in that series, are available here:
  https://github.com/riscstar/linux/tree/outgoing/msigen-v2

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
 drivers/irqchip/irq-tc9564-msigen.c           | 234 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 6 files changed, 326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/toshiba,tc9564-msigen.yaml
 create mode 100644 drivers/irqchip/irq-tc9564-msigen.c


base-commit: df69aadb2d0ce8e7d73e903d75cb4cf5c2f758b3
-- 
2.53.0

