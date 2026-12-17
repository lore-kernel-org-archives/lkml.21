Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517583;
	b=qNYN+JcdM5KmVlo6lY1i7yDsOzB7RcLaOk83O8xXNVAAslU1cr3vTMd7wjyHd0q/E7T7
	 M0CjkMGfoEktliG+U4ndAiLmBIdOCT61hhmAU8yMr2QudEkaouBO2bH22H19KVztYyoCb
	 rNlhhR8FBeKXZchgKVU0n0bnnsCTQFA5uIy7xCfZ88P0HaOl1463RsDU6bF+7bSlNd7tT
	 2N1M6R0zGDR2w0FBM1SVQBu4ebuEp9Etlw5ArVqXqtVvztMo9+szyo8+X4llKCsIYhYjJ
	 YO4XENVLaIh8huLJvJzxuifC3bmlpNpGiM7Uzfdgejb8brgtMGQjhgYBXR9lem5j2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ka2+Gf1dKoQldSqZjx9EVHNrn362VTR0Cs1PoxskQzI=;
	b=nhFanwM9dwHYj1FTgU4g2DWeTq0j1dMo85JS0XuU0zOmteRI1az0owN3yhCPpbIedWIk
	 ZtP3xmgR6lqsPf1n2uoN973/nsH6sMqxpbXrvqi29bFOhj6+AUOV9hbtIJegGePJWpn8T
	 1dnW7NPRQ/MK1/f+ASYjwapXEE32acR3vWH+paJ+618KSfaFHl6AAPhPQa04ZyVGKnbSM
	 wSEB5DrosVp6keUThfriYVYLsQrLIBZOv2o+68yHT39dJP8jkYM3cCM5aRhDAC3txdmhg
	 q5CUXOz17ulsyGVZA8BdPAJdh/ZSOL4Ece3VVk6tCfXkKzLgCfM5yu69vJQ2au2rdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BP/hJJgR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CB1606A329;
	Thu, 17 Dec 2026 14:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP/hJJgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B981F01564;
	Thu, 17 Dec 2026 14:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517583;
	bh=ka2+Gf1dKoQldSqZjx9EVHNrn362VTR0Cs1PoxskQzI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BP/hJJgRAmMnzdlsn2n+fmQaUsXcDEBUJzHIYlwSjq7rDQ5a5CHETfJQvH6DaTyB/
	 Y0h0r0IBkb9IQPiqnQnterG2j8dF63fWrs7CCAWI8i1Ezw62GNK90C8r2edDCcOPde
	 mxLqiXd6d6aU8JdEbJVvndWWnBXRYQFOjjj9euxtdcM15fAWSRSjhP0Qa4b3/v5tnz
	 yLPVNzG1zHyjG/jeQcqPxGD8/CW0B1GRiaogYid5bMLAqafbcOfrWTWtwJyroocQLv
	 axTUvQxVgA4G7XxvDs3VildQzAoHJwoRpAdde7uEPJa45nq+AMyotjAak4t+y66hzz
	 YiZofw4O4e1/Q==
Date: Thu, 17 Dec 2026 08:26:21 -0600
From: Rob Herring <robh@kernel.org>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com
Subject: Re: [PATCH net-next v6 2/5] dt-bindings: net: xlnx,xxv-ethernet: Add
 Xilinx XXV 10G/25G Ethernet
Message-ID: <20261217142621.GA4026176-robh@kernel.org>
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-3-suraj.gupta2@amd.com>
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
In-Reply-To: <20261217072114.3620317-3-suraj.gupta2@amd.com>

On Thu, Dec 17, 2026 at 12:51:11PM +0530, Suraj Gupta wrote:
> The XXV Ethernet IP integrates a 10G/25G Ethernet MAC with an in-core
> PCS/PMA driving a high-speed serial transceiver. Its data is moved by an
> external AXI DMA or MCDMA controller referenced through dmas/dma-names.
> 
> Add the "xlnx,xxv-ethernet-1.0" compatible with the 10gbase-r and
> 25gbase-r phy-modes, the rx_core/drp/s_axi clocks and an optional "ref"
> clock for the GT reference, for boards where Linux manages it.
> 
> The statistics counters are an optional build option of the IP and,
> unlike the 1G MAC, no register reports whether they are present, so add
> "xlnx,has-statistics-counters". Require "xlnx,rxmem", which the driver
> needs to bound the MTU.
> 
> The subsystem has no MDIO bus and its PCS is in-core, so disallow
> phy-handle (and its deprecated spellings), pcs-handle and fixed-link,
> and constrain managed to in-band-status.
> 
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
> ---
>  .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> new file mode 100644
> index 000000000000..0f969f480f63
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> @@ -0,0 +1,148 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/xlnx,xxv-ethernet.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Xilinx XXV 10G/25G Ethernet Subsystem
> +
> +maintainers:
> +  - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> +  - Suraj Gupta <suraj.gupta2@amd.com>
> +
> +description:
> +  The Xilinx XXV Ethernet Subsystem implements a 10G/25G Ethernet MAC with an
> +  in-core PCS/PMA driving a high-speed serial transceiver. It supports the
> +  10GBASE-R and 25GBASE-R line rates, with 25G operation following the 25G
> +  Ethernet Consortium specification. Because the PCS/PMA is integrated into
> +  the IP, the subsystem has no MDIO bus master and is not managed through an
> +  external MDIO PHY; link state is read from the MAC's own status registers.
> +  As there is no PHY to manage, the link is always managed in-band.
> +  Any SFP module management (e.g. I2C) is handled by separate IP outside this
> +  binding. Its payload is moved by an external AXI DMA (or multichannel DMA)
> +  controller referenced through the "dmas" property.
> +
> +properties:
> +  compatible:
> +    const: xlnx,xxv-ethernet-1.0

Where does 1.0 come from?

Maybe I asked, but I'll keep asking if this patch doesn't answer the 
question.

> +
> +  reg:
> +    maxItems: 1
> +    description: MAC control and status register space.
> +
> +  clocks:
> +    minItems: 3
> +    items:
> +      - description: RX AXI4-Stream clock.
> +      - description: GT helper (dclk) stable clock.
> +      - description: AXI4-Lite register clock.
> +      - description: GT transceiver reference clock (refclk).
> +
> +  clock-names:
> +    minItems: 3
> +    items:
> +      - const: rx_core
> +      - const: drp
> +      - const: s_axi
> +      - const: ref
> +
> +  phy-mode:
> +    enum:
> +      - 10gbase-r
> +      - 25gbase-r
> +
> +  # The subsystem has no MDIO bus master and its PCS is in-core, so neither
> +  # an external PHY nor an external PCS can be attached. phy and phy-device
> +  # are the deprecated spellings of phy-handle. The link state always comes
> +  # from the in-core PCS, so a fixed link cannot be described either.
> +  phy-handle: false
> +  phy: false
> +  phy-device: false
> +  pcs-handle: false
> +  fixed-link: false
> +
> +  managed:
> +    const: in-band-status
> +
> +  xlnx,rxmem:
> +    description:
> +      Size in bytes of the Rx/Tx packet buffer memory built into the IP. It is
> +      fixed by the hardware design and bounds the largest frame (jumbo MTU) the
> +      device can accept.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +
> +  xlnx,has-statistics-counters:
> +    description:
> +      The statistics counters are an optional part of the IP, selected by the
> +      "Include Statistics Counters" build option, and the subsystem does not
> +      advertise whether they were included. Present when the design was built
> +      with them, in which case the driver reports the MAC counters through
> +      ethtool and ndo_get_stats64.
> +    type: boolean

vendor properties go after common properties.

> +
> +  dmas:
> +    minItems: 2
> +    maxItems: 32
> +    description:
> +      TX and RX DMA channel phandles, one per entry in "dma-names".
> +
> +  dma-names:
> +    minItems: 2
> +    maxItems: 32
> +    items:
> +      pattern: "^[tr]x_chan([0-9]|1[0-5])$"
> +    allOf:
> +      - contains:
> +          const: tx_chan0
> +      - contains:
> +          const: rx_chan0
> +    description:
> +      Should be "tx_chan0", "tx_chan1" ... "tx_chan15" for DMA Tx channel and
> +      "rx_chan0", "rx_chan1" ... "rx_chan15" for DMA Rx channel. The first
> +      Tx/Rx channel pair ("tx_chan0" and "rx_chan0") is always required. There
> +      is one name per entry in "dmas", in the same order.
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - phy-mode
> +  - xlnx,rxmem
> +  - dmas
> +  - dma-names
> +
> +allOf:
> +  - $ref: /schemas/net/ethernet-controller.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  # Single AXI DMA channel pair
> +  - |
> +    ethernet@80000000 {
> +        compatible = "xlnx,xxv-ethernet-1.0";
> +        reg = <0x80000000 0x10000>;
> +        clock-names = "rx_core", "drp", "s_axi";
> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
> +        dma-names = "tx_chan0", "rx_chan0";
> +        dmas = <&axi_dma 0>, <&axi_dma 1>;
> +        phy-mode = "25gbase-r";
> +        managed = "in-band-status";
> +        xlnx,rxmem = <0x8000>;
> +        xlnx,has-statistics-counters;
> +    };
> +  # Multichannel DMA (MCDMA) with multiple Tx/Rx channels
> +  - |
> +    ethernet@80010000 {
> +        compatible = "xlnx,xxv-ethernet-1.0";
> +        reg = <0x80010000 0x10000>;
> +        clock-names = "rx_core", "drp", "s_axi";
> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
> +        dma-names = "tx_chan0", "tx_chan1", "rx_chan0", "rx_chan1";
> +        dmas = <&axi_mcdma 0>, <&axi_mcdma 1>,
> +               <&axi_mcdma 16>, <&axi_mcdma 17>;
> +        phy-mode = "10gbase-r";
> +        managed = "in-band-status";
> +        xlnx,rxmem = <0x8000>;
> +    };

One example is enough.

Rob
