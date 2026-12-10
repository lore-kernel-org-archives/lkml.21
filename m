Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935209;
	b=LXJmC/oeuC655yXfe832p8lrQ0JxdpLtvUHw0edt0ubW+XodwmLkMoxg387lI1BVv331
	 aR7fWnxG+M6kyhrvbUijlaLP86AaVufIz904UFpC1BhZfmVcE8ISmV9UU+0iKVy04vSdx
	 YpYCp2vgxc6E6TQ4M0HwFe7wYIp7A7vTTRlATYDGvh+JrkOlHxwX1KPRKIc2vRfg4osMg
	 1+wuJLwqOZp5cNhKigAca3dvFgg0WKqTO5CJrpjc7NzCRoSsTJugLgEZrFOw4qXwWR3aS
	 iFu2FMO2qQ3HsGxkDvXVmh9GMhUxMJ/VKRvxhqBrKmN7Ern0CYbG1NEBh25BNHiKalw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935209;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SSkefwoWbSQuTbtBtylw26QAAbMOHZWf2NLUuEo94pc=;
	b=pB+XA9p9/eod+bY5m7ixdUXFXFmsgJ5mXS2XBnikxnDCEKHFAzivkxzkItzCKESn7O+G
	 K2oPyOElcpd/Q2AGG1ememi9ZUoKFCfUhsWG3U41BaaCzb5FRs6pwNpK0S78DYa5sdvFx
	 ca2piDZHBiWKu0Ll07AVtkMpsG77Vnz1UntwhbHxX2qM7yyLrBc/e/rXyFUEj4TtsDTK4
	 N4bGNiybO4ORvBn+k4r1rsnNWAlTWpluy6abD9WNQsLliPLvbf65K2AyFqFzUsT7GM1D+
	 SfChHtenexsk43clyR+/JfYx8fkCRGFLoz9W3se5yMGvxoDigMntO3os/prCDK2SX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsImiFnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17432606A31A;
	Thu, 10 Dec 2026 20:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PsImiFnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8492E1F00936;
	Thu, 10 Dec 2026 20:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935208;
	bh=SSkefwoWbSQuTbtBtylw26QAAbMOHZWf2NLUuEo94pc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PsImiFnE8UorrevRrGRQHJ7NxeIWfYdvfKZPvDkE2KdkY0iQT35FOt8JGgPGAjgJM
	 ET1pXgEwqQQnAWA2L2nwPV873dUFLH5J38ADTWysxaMYiROL7uCAhPsRJ5FTcymKoa
	 FXfztzdGM9FSUu3Jb2C2DIGFQ+1LDe/4sD8uzTsvH/kUp5radqG1alWhKg6jXJ15S9
	 dc6pFLoeUJ39I/1gFZua1vDdnr48uzoI/5uaNLRrhfqpgpxCTZZJGi50B9vSocPrrr
	 jR5I1mb/D4WkTP+pMiE2auFrcGwfBZyLcVVF6++IWRCwxwwbid7jhSHTN5OI6IK+PM
	 k9kVvk1ypY9KQ==
Date: Thu, 10 Dec 2026 14:40:06 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Hans Ulli Kroll <ulli.kroll@googlemail.com>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v13 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
Message-ID: <20261210204006.GA1837331-robh@kernel.org>
References: <20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com>
 <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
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
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>

On Thu, Dec 10, 2026 at 02:05:39PM +0300, Fil Dunsky wrote:
> Describe the register windows, interrupts, resets, GMACs and reserved
> queue-manager memory. LSO and SSP share the DMA register window and
> reset line. The reset IDs in the example are defined by the Cortina
> CS7542 global-controls series v7.

The last sentence belongs below the '---' with the link.
 
> Link: https://patch.msgid.link/179689732708.3148.2299114981460369238@kernel.org

Drop. Don't need a link to v11 recorded in git forever.

> Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/net/cortina,cs7542-ethernet.yaml      | 157 +++++++++++++++++++++
>  1 file changed, 157 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 000000000000..0626e7266cb7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,157 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/cortina,cs7542-ethernet.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 network engine
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description: |
> +  The CS7542 network engine contains three GMACs, the network interface (NI),
> +  forwarding engine (FE), queue manager (QM), traffic manager (TM), scheduler,
> +  CPU XRAM interface and packet DMA. The DMA-LSO and DMA-SSP functions
> +  share a register block and reset line.

blank line between paragraphs.

> +  The three GMAC station addresses share their first five bytes in NI
> +  registers; only the last byte is independent for each port.
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-ethernet
> +
> +  reg:
> +    items:
> +      - description: NI registers
> +      - description: Complete DMA-LSO and DMA-SSP registers
> +      - description: FE registers and indirect table interfaces
> +      - description: QM registers
> +      - description: TM registers
> +      - description: Scheduler registers
> +      - description: CPU XRAM
> +
> +  reg-names:
> +    items:
> +      - const: ni
> +      - const: dma
> +      - const: fe
> +      - const: qm
> +      - const: tm
> +      - const: sch
> +      - const: xram
> +
> +  interrupts:
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt
> +      - description: GMAC1 CPU receive queue interrupt
> +      - description: GMAC2 CPU receive queue interrupt
> +
> +  interrupt-names:
> +    items:
> +      - const: eth0
> +      - const: eth1
> +      - const: eth2
> +
> +  cortina,global-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and status.
> +
> +  resets:
> +    items:
> +      - description: Network interface reset.
> +      - description: Forwarding engine reset.
> +      - description: Traffic manager reset.
> +      - description: Scheduler reset.
> +      - description: Queue manager reset.
> +      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.
> +      - description: Network interface XRAM reset.
> +
> +  reset-names:
> +    items:
> +      - const: ni
> +      - const: fe
> +      - const: tm
> +      - const: sch
> +      - const: qm
> +      - const: dma
> +      - const: xram
> +
> +  memory-region:
> +    maxItems: 1
> +    description: Reserved no-map DDR region used by the packet queue manager.
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +patternProperties:
> +  "^ethernet-port@[0-2]$":
> +    type: object
> +    $ref: ethernet-controller.yaml#
> +    unevaluatedProperties: false

blank line

> +    properties:
> +      reg:
> +        maxItems: 1

blank line

> +      phy-mode:
> +        enum: [rgmii, rgmii-id, rgmii-rxid, rgmii-txid]

blank line

> +    required:
> +      - reg
> +      - phy-mode
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - cortina,global-syscon
> +  - resets
> +  - reset-names
> +  - memory-region
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>
> +
> +    ethernet@f0010000 {
> +        compatible = "cortina,cs7542-ethernet";
> +        reg = <0xf0010000 0x500>, <0xf0090000 0x800>,
> +              <0xf0020000 0x4000>, <0xf0030000 0x400>,
> +              <0xf0040000 0x800>, <0xf0060000 0x100>,
> +              <0xf0400000 0x100000>;
> +        reg-names = "ni", "dma", "fe", "qm", "tm", "sch", "xram";
> +        interrupts = <GIC_SPI 37 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "eth0", "eth1", "eth2";
> +        cortina,global-syscon = <&global>;
> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;
> +        reset-names = "ni", "fe", "tm", "sch", "qm", "dma", "xram";
> +        memory-region = <&qm_reserved>;
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        ethernet-port@1 {
> +            reg = <1>;
> +            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
> +            phy-mode = "rgmii-id";

blank line

> +            fixed-link {
> +                speed = <1000>;
> +                full-duplex;
> +            };
> +        };
> +    };
> 
> -- 
> 2.53.0
> 
