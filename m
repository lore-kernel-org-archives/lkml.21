Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328594;
	b=frul0UXTtMXx/RRvrKlf0Pyr6Gez90PXZrTUYF1J5mLa6zg2U3ysOQ6w1NyBo+NeVKNs
	 XuhP1mDdmPYPAuuOQSrRcHMS8ePbG5OjxFVrahcBhqlDy9xHlhVtkwwvrdrL4F4v+6UF1
	 arV2BaV8v0VL1WPYa+h3YIwVmx/5/Uy8vpPOLmikQ/lHObjoAxla1wQorA762BtkjSQrb
	 D5Eoj3Ba9vYnuOv67oiVmPyXeTy/CGgfbFi3vsH/PrLCmHyNtk9IiV/snCh4NsjhzdMLZ
	 +lL0eakzRBuhhi9NtNOb3H2XcgRKLCP7BTmQDtczTF0Lr6yza13j/u3lVTPebUA7S4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CI7Oj5jrdf804pnYYb5nL9k697fmq1NSHhNKLEsY8ms=;
	b=feg7zdYnvodRiuwbdnJYuvlJeySHtJzpy8kVvVKeTVg9VzKn2snnV3TTXKX/hUXDLyaX
	 sc46qUcmBK+Iax7KDTFnZ2nvaff2k3b1xFopUoqesZaxDVhmDQbbOJ3fr4ATV9xz6QJCm
	 W21Q2SkahXDd3+8THiHHAUZlmvafXOlBj1//+RSagfgF4psYIodSVnvauwhwf6hx+seA8
	 RP2xIhXIGMwdWXLL3s7aRpAxv369jXWTun9RY5Im4gRSagJmYIe36SS4KMYPM1j1lK/bg
	 bcF5pFQfGrifDMrkybYqEcE9UHEdPew3J4AEE4ls3ygs89Tekqcp8jyj3p09fWrxvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=D6LFdO16;
	arc=none smtp.remote-ip=209.85.160.65
Received: from mail-oa1-f65.google.com (mail-oa1-f65.google.com [209.85.160.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 773D6606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 773D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=D6LFdO16
Received: by mail-oa1-f65.google.com with SMTP id 586e51a60fabf-46556b9e02cso155380fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328592; x=1796933392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CI7Oj5jrdf804pnYYb5nL9k697fmq1NSHhNKLEsY8ms=;
        b=D6LFdO16IsvscN8a2qMpkJNoZzE5ivqaa5Ojnx6RSuodNKu3LYKmiczWsLN6dKcVIV
         rAR/oPu/RgzEqOTdSxxw6PNPBOkuTFZ79dH23c/fNUjm98MFpbYPl1o5Hp1ujnqoyIyQ
         caXj+FznyTNBCOKjou3kevtZoFWxNem0CqT3p7R967cnCubqWg5G1wCE+bh6nRzmF7iq
         hIhgA3CPy5QUxWRZBe5yU2F/nTlU5eqSp9o5Ee5wb/ARaXLRPiakDcEFTcpCZNPmKLqu
         UkRIbwNKHJzYFMLLrY4Oq8emMhxvl3kLEaS0IdyzqZzo6D7xE2F/Nxa1HyE30bV+i5DZ
         7wug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328592; x=1796933392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CI7Oj5jrdf804pnYYb5nL9k697fmq1NSHhNKLEsY8ms=;
        b=B7GJBvVK87VKppQO/CW0KqouzJLfBMlHOpNxs3+AFQXCnDQjx5CBOgs4SJNPKm458X
         VtG5JX7NnDHfq7bkXqiqHk6h6RCZ7rDDz+g6cND5uoI9e8AmJXNhtc3nzYL2y2PauV3J
         C94D1/OdFqH6TvJdlHihnyONp6e2TEmGobmWejxXjLZHYV6fXYuD+UAvpwSph5TQMIZe
         1kqDxOzUxlYv7ZLbfb/cKBjuJfxqCosV+rhqr+JLa1cEXhMGDx4/wmZevRrFSZ29Xvn1
         s8bhp859FQ78c0JJ1mqsnBVesJ8mIO2jtZ6hR8J3Hk5QxVaIa6vofhFJm3FJYIqV4MZi
         Q3wA==
X-Forwarded-Encrypted: i=1; AL+hErErwszMFuMk4gYHxKB39gxlT0Gn+IJzA5lkuI8A7REu/PAC1e9VYkcfSWkWIme+IoBmC+eLntzTMtOB0dk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bf8nkRdqtEjz9Wukp+JvHNo3mxUQciqb6vOZdxXP1/JEeybkx
	kCUrMxLwhOWhH58xKOhHnB0xo5v7Qc8T0qVObtVuw6YEZxCo1JfAag2Pcuo5wlz0ObM=
X-Gm-Gg: AZFdTZedZ+QgbVZamq0YoLp/ULsqCD6Xd4jBlWHlMoSvEoV/szHnhhaAHofO3F6exQE
	sH34I6dW6jgM9oz/OVuXNqNmZxyJrbEee/zbDuYTix/iixyhzvefMSpIt1aLkr1csgLeVgopri9
	hBiAHTCbkcLeulcPMKodxEm6SXYUlSLJlMM1VEgzV79hTTBdci7RlZxvxpo4W9gb982z42H+oJJ
	yQ3odzHVdgvB5pisPHM8CwUJuGSWzg1mGd20ffHnUdaBCFR9cC8dZb3uCJ4xSoGC5JJWQxCCaVB
	mnflBl3flGO0FjUCUiSBGon50fitbSuUKwmtl/jnRfnPEc2p3YnNBqXk/OP8ThkWcOgXRJVFVfx
	qK1nL6aJanZ/NycOIST2V1ZGllFcReDbkpkdsYKDb3E3Tpq9e91oAGYEzk9qXNwUMCyUm0VquMU
	Htdl2MrWVHCAuSi+NAXAhfvgtcpUq5JeZVPXbSH/JtqW+uC/cV6oI5Q88M/SyYT0ZXnQWhp4QZP
	DrA+naX+e7cUeau7SrYVZG2c21UDxDuBSy8EuliJgry//T37trmFSkxPTAIUv/Ifq9j7q15C+k2
	H+FYI9DyoE12UpdkzD5zXYeJsSpz7ClAqn7a
X-Received: by 2002:a05:6870:6594:b0:47b:e30b:893c with SMTP id 586e51a60fabf-4e0db3268famr2329401fac.6.1796328592324;
        Thu, 03 Dec 2026 12:09:52 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:51 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] clk: tc9564: introduce clock and reset drivers
Date: Thu,  3 Dec 2026 14:09:43 -0600
Message-ID: <20261203200948.1595470-1-elder@riscstar.com>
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

This series introduces a devicetree binding for a clock and reset
controller, along with a clock driver and an auxiliary reset driver,
to support the clock and reset components present within the Toshiba
TC9564 chip.

The Toshiba TC9564 is an SoC that attaches to a host system via PCIe.
It includes a PCIe switch with three downstream ports.  To one of
these ports an embedded PCIe endpoint is attached, and that implements
two PCI functions.  BAR 4 for both PCI functions provides access to
registers controlling blocks within the SoC, including the clock and
reset controllers supported by this series.

This version of the series addresses feedback received on version 4.

					-Alex

Version 4 is available here:
  https://lore.kernel.org/all/20261201160810.2422466-1-elder@riscstar.com/

Between version 4 and version 5:
  General
  - The reset driver is included before the clock driver in the series.
  - A few things have been reworded or renamed.

  Binding
  - Comments in the header file about the I2C and PCIE clocks being
    critical have been removed.  (These clocks are still registered
    with CLK_IS_CRITICAL flag.)
  - The I2C and PCIE resets no longer have publicly-defined reset IDs.

  Reset driver
  - Without public reset IDs, the I2C and PCIE resets will never be
    asserted, and the code that previously warned on any attempt to
    "get" them has been removed.
  - The reset driver Kconfig now selects AUXILIARY_BUS.
  - Philipp's Reviewed-by tag has been added.

  Clock driver
  - In the previous version, the clock controller driver erroneously
    added three separate clock hardware providers using a single
    device.  Instead, a single clock hardware provider is added
    using a clk_hw_onecell_data structure which now represents the
    PLL, fixed clocks, and gate clocks.
  - There is no longer any need to track the clk_hw_onecell_data
    structure that contains the clk_hw pointers for clocks after
    initialization.
  - The mapped memory address used for clock and reset control
    registers is used during initialization in the clock probe, but
    is not needed thereafter.
  - Because various pointers are only needed at initialization time,
    there is no longer any need for a per-instance structure to be
    allocated for a probed clock device.
  - Gate clocks no longer specify their fixed rate parent clock with
    an ID; they instead indicate the rate they need.  When a gate
    clock is initialized, the clk_hw pointer for the fixed clock
    having the desired rate (which will already have been registered)
    is looked up and used as the parent.
  - Each fixed rate clock is defined with a name and a divider value.
    IDs are no longer used for fixed clocks.
  - The probe function now iterates over fixed rate and gate clocks,
    calling functions that initialize individual clocks and return a
    clk_hw pointer.
  - The clock driver now uses __devm_auxiliary_device_create() to
    create the reset device, rather than duplicating code.
  - The clock driver Kconfig now selects AUXILIARY_BUS.
  - An unneeded include of <linux/reset-controller.h> has been removed
    from the clock controller driver.
  - A spinlock that was associated with resets in an earlier version of
    the code has been removed.

Version 3 is available here:
  https://lore.kernel.org/all/20261125202141.1288493-1-elder@riscstar.com/

Between version 3 and version 4:
  - The reset driver functionality has been separated from the clock
    platform driver source code, into its own auxiliary device driver.
  - The clock driver now creates an auxiliary device representing the
    reset controller.
  - A few definitions are placed in an existing common header file,
    to define the interface between the clock and reset drivers.
  - Reset IDs are defined in a header file separate from the clock IDs.
  - The three clock types implemented by the clock driver (PLL, fixed
    rate, and gate) now have distinct zero-based identifiers, and are
    no longer represented within a single clk_hw_onecell_data->clk_hw[]
    array.
  - Clock and reset ID symbols now have a "TC9564_" prefix.
  - The function that formats clock names using kasprintf() now has the
    suffix "_alloc", to make it more obvious the caller must free the
    returned pointer.
  - The clock driver no longer *depends on* the TC9564_PCI config option
    (for the TC9564 PCI driver).  Instead, the PCI driver *implies* the
    clock driver config option.
  - The clock driver no longer specifies that it prefers asynchronous
    probing.
  - The reset and clock drivers have separate Kconfig options, and the
    reset driver config option is *implied* by the clock driver.
  - The 25 MHz clock crystal is now defined within the "clocks" node
    in the RB3gen2 DTS, rather than inside the TC9564.
  - Added a Reviewed-by tag from Lorenzo on the last patch.

Please refer to version 3 for more information about prior versions
of this code.


Alex Elder (4):
  dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
  reset: toshiba: introduce a TC9564 reset driver
  clk: toshiba: introduce a TC9564 clock driver
  arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node

 .../bindings/clock/toshiba,tc9564-clock.yaml  |  73 ++++
 MAINTAINERS                                   |  17 +
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts  |  15 +
 drivers/clk/Kconfig                           |  10 +
 drivers/clk/Makefile                          |   1 +
 drivers/clk/clk-tc9564.c                      | 326 ++++++++++++++++++
 drivers/misc/Kconfig                          |   1 +
 drivers/reset/Kconfig                         |   8 +
 drivers/reset/Makefile                        |   1 +
 drivers/reset/reset-tc9564.c                  | 165 +++++++++
 include/dt-bindings/clock/toshiba,tc9564.h    |  26 ++
 include/dt-bindings/reset/toshiba,tc9564.h    |  22 ++
 include/linux/soc/qcom/tc9563.h               |   9 +
 13 files changed, 674 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
 create mode 100644 drivers/clk/clk-tc9564.c
 create mode 100644 drivers/reset/reset-tc9564.c
 create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
 create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0

