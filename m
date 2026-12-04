Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390633;
	b=UMNXjp8J3no4zcgx5pYu2pE8BPBXLcsYau4j8cR5hkfvzI0iJXwYVeZqVYP+B5GsA0Ks
	 QY94ihvcQtesJPqU+RpvK8su+B1KO4n6Fn5zK2N9087metBfVyqHqLKUDWYytDcl13p8h
	 zdsTvw1KxBS9JfAaa423BQBSjmUsY9cqXav7edmWcu+oJSLwb9hBpXyHPDs6simrRSEoM
	 ZpuXNhP5hHql8CrfMmca/2lEH2CZw8mjwwNmwlSGKlOgHjAAUIaA9UuRowUq36tZEQPis
	 4DBkvqDwXBq0Gklnc8WaRSk/NC++AdiNIHpRR8ikmwNju87DBhPlxr4w0qJDefiJwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390633;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qVD456jVBZpwc75lc7A377CohfoyFroYmPVNU+Slap4=;
	b=tmp4PSA8byXwbfGEDyFhoTZJTVxQnxsOBHdStKuW+DwR7ridXe/3D4mhNx4DgmkJHFIM
	 9Ov43oqpX043N9FOxCpAIc2kBhNYtMBLUI0WeRp0bdekmq9nWClOQ+bmc7wbtiMpZbNBE
	 h33fwyVde6EhZHJVaW0peUW5Ci8/ICcVAA+03Bcd+mlYTeK9s6mCXB0S+1bog/kVuapr5
	 bZ7Et+CcNonRJNWcJopDWwuVY8hrVhvhz3a8wrPCesBRkNTUK+OLXlL+m3gOIvVLoOtDa
	 REFKN2H4SHd3DX4BVempF1GV3wmNuOrtuC7kKwSKx6wqigIAx+c32krLrZMUyYej8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWGnyKCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02696606A339;
	Fri,  4 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWGnyKCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792FA1F00934;
	Fri,  4 Dec 2026 13:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390632;
	bh=qVD456jVBZpwc75lc7A377CohfoyFroYmPVNU+Slap4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oWGnyKCA47pLHwej47onyd8yKSmDN3zII6kMLKQ5hKLI7cOCva8ZdYc/6are5/+wK
	 nK7jkW9eHZ8hFIdV8YIeWlCjMSUYqi3UKe9GNQgdbUyjVagRtQiHFh6tqEtDeRMez7
	 7uz9s2Rb1oBd5PI4cqQx0mHyNvsjWegu1NHiBt8pDoUYCoYsxHsH9vgjmPQs2OXibQ
	 9EVxvyu2xykxToADILmAaguXVdSaw+4oIiwqm6LK8rvww36KTZ7GKbAvUX10pZjCbM
	 Oh9sfSp4Ntkzq2wDCLOIycku6ajYmAHTtjLWIHloT+tu6iCGZd+yrwOEjdqevkW4sc
	 nSnG94clgwjBQ==
Date: Fri, 4 Dec 2026 07:23:50 -0600
From: Rob Herring <robh@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v4 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <20261204132350.GA2486400-robh@kernel.org>
References: <20261202151531.28480-1-jszhang@kernel.org>
 <20261202151531.28480-2-jszhang@kernel.org>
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
In-Reply-To: <20261202151531.28480-2-jszhang@kernel.org>

On Wed, Dec 02, 2026 at 11:15:30PM +0800, Jisheng Zhang wrote:
> Describe the Synaptics SL2610 integration of DWMAC 5.20. The PHY
> interface mode and the routing of the shared MDC/MDIO signals are
> controlled through system-controller registers.
> 
> Add the compatible to the common DWMAC schema and show a PHY connected
> to MAC1's MDIO bus in the example.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>  .../devicetree/bindings/net/snps,dwmac.yaml   |   1 +
>  .../bindings/net/syna,sl2610-dwmac.yaml       | 124 ++++++++++++++++++
>  2 files changed, 125 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

Please fix sashiko issues.

> 
> diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
> index 69d88a9b1925..619c389d8838 100644
> --- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
> +++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
> @@ -120,6 +120,7 @@ properties:
>          - sophgo,sg2044-dwmac
>          - starfive,jh7100-dwmac
>          - starfive,jh7110-dwmac
> +        - syna,sl2610-dwmac
>          - tesla,fsd-ethqos
>          - thead,th1520-gmac
>          - ultrarisc,dp1000-gmac
> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 000000000000..37f91fdfddb1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> @@ -0,0 +1,124 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/syna,sl2610-dwmac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Synaptics SL2610 DesignWare Ethernet MAC
> +
> +maintainers:
> +  - Jisheng Zhang <jszhang@kernel.org>
> +
> +description: |

Don't need '|'.

> +  The Ethernet controllers share one external MDC/MDIO interface. Only
> +  one controller may contain an enabled MDIO child node, describing all
> +  devices on the shared bus. Other controllers reference those devices
> +  through phy-handle and omit or disable their MDIO child nodes.
> +
> +select:
> +  properties:
> +    compatible:
> +      contains:
> +        const: syna,sl2610-dwmac
> +  required:
> +    - compatible
> +
> +allOf:
> +  - $ref: snps,dwmac.yaml#
> +
> +properties:
> +  compatible:
> +    items:
> +      - const: syna,sl2610-dwmac
> +      - const: snps,dwmac-5.20
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-names:
> +    const: macirq
> +
> +  clocks:
> +    items:
> +      - description: MAC clock
> +      - description: Peripheral register interface clock
> +      - description: PTP reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref
> +
> +  resets:
> +    maxItems: 1
> +
> +  reset-names:
> +    const: stmmaceth
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  syna,syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to the SL2610 system controller.
> +          - description: Offset of the Ethernet interface control register.
> +    description:
> +      Phandle and register offset used to configure the Ethernet PHY
> +      interface mode.
> +
> +  phy-mode:
> +    enum:
> +      - rmii
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +
> +required:
> +  - compatible
> +  - clocks
> +  - clock-names
> +  - syna,syscon
> +  - phy-mode
> +
> +dependencies:
> +  resets: [reset-names]

It's a bit odd the reset is optional. Either the SoC has resets or it 
doesn't.

> +  reset-names: [resets]

The core schemas cover this dependency.

Rob
