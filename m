Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951033;
	b=SfLRHgYUW+DJwLmjB9BFTqww5AVtiRcslTBxtQHciyOOxb0uDucdDMAJtj0iCM0EBEEX
	 OPfFT+RMH/ZwjIidksLHwNQV/h0snB+XY8EHOp5KFRM/kuZ3nRezqwB1sTj1debXC8VZy
	 2Cs3B9N37EdRPCJQgnX72vPdco1Ifa6LHsM0tzptKtEpSxT4eNYGRVU8EsLBAX92ll7Z0
	 uw6CHWAlTn9Jv8/poLWcBFOLzKolVOScWmI94xJdz9SCnP2M995yq/xKyaUQYgckbNkFQ
	 5TSXccy0BleXs5W8BAFMPK/FvP7fPtDXX1+s0KKL9dZQATe2vbNMIHNJyw2HAuosPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=F7sBaONW2Ldv/hCyeLhkOo3zrUcEpIzkLIdUxwCzYdY=;
	b=UUe01ZDa3WIjK+UELT+PdAYZGcU/Bbot+om9rLwQ7KRMtSJBOqP+D9aN32QNkJxNSOnv
	 wvPY8hET8FJIAnTGp1wacj8eGqGX7X50N7NhySZeE5/9ACtzaLXtJ9UAGyPQiGEG9gyhR
	 x/Y5ShRcUOiVYNTxqkK4oRt1OCggq1cMLRk0ev3dzzPkPjywqzRroLKpKGHa7CdhfTg+h
	 4zFAhjOUMTJO9OWTRpc23wegR6x6RG00w4/AfixHJPDCR9pCOERRBpJqaoU3zITtngPVU
	 vb0v8UsWpM3Apq4oDl9rVpY8FDAVLUwD6gmRQByE5MoTqnrl5Ejq8JazKVWcSxLvw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6h9zOBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B37606A31D;
	Fri, 11 Dec 2026 01:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6h9zOBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B6D1F0092B;
	Fri, 11 Dec 2026 01:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951033;
	bh=F7sBaONW2Ldv/hCyeLhkOo3zrUcEpIzkLIdUxwCzYdY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T6h9zOBk5VHfG2zfmYsbdgBamJOBulDJuxITfxUxiBTlHujx+0PeOLhdB4Hxw0hav
	 XShGY/JMSLMvdyugMUAPs9qvOmdwKHpZRAQYYFh5AS/1vvS4K+LA8T3qmeG66RN0wC
	 wxBfRG4Vouh0+LoHqVyKUhCq3R8tn63VdOH/EMho1WZl5mNBotVsJD2jeFOGKC0kIJ
	 iOp3o5ZKEAmG9e5MjPekEWT59wo7mU5U79jXRQvkVXH9/X+zHP2DI5c8YgEfEFvehy
	 ZUBOpf/mP/jfauFCCoaT0fNNVJelZvVtzKleAm7qUQhnCFBh95psn2rgmTLn8Oj9Qd
	 8/jVOSrW2YKoA==
Subject:
 Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
From: netdev-bot+sashiko@kernel.org
To: jszhang@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
Date: Fri, 11 Dec 2026 01:03:51 +0000
Message-ID: <179695103180.3148.891121779832331365@kernel.org>
In-Reply-To: <20261210004105.7311-2-jszhang@kernel.org>
References: <20261210004105.7311-2-jszhang@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The SL2610 binding accepts phy-mode values rmii, rgmii, rgmii-id,
  rgmii-rxid and rgmii-txid (syna,sl2610-dwmac.yaml lines 67-73).

--

dt-bindings: net: Add Synaptics SL2610 DWMAC

This adds a binding for the Synaptics SL2610 integration of DWMAC 5.20.
It also adds the compatible to the common snps,dwmac.yaml schema. The PHY
interface mode and the shared MDC/MDIO routing are set through
system-controller registers referenced by syna,syscon.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..1d81f4934b7ea
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> @@ -0,0 +1,128 @@

[ ... ]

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

[ ... ]

> +  phy-mode:
> +    enum:
> +      - rmii
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +
> +  syna,syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to the SL2610 system controller.
> +          - description: Offset of the Ethernet interface control register.
> +            enum: [0xa18, 0xa3c]
> +    description:
> +      Phandle and register offset used to configure the Ethernet PHY
> +      interface mode. The offset also identifies the Ethernet controller,
> +      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
> +      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
> +      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.

[Severity: Low]

The phy-mode enum allows rmii and all of the rgmii variants. The clocks
list, though, is fixed at exactly stmmaceth, pclk and ptp_ref.

How does this SoC produce the speed-dependent RGMII TX clock (125/25/2.5
MHz for 1000/100/10 Mb/s)? Where does the 50 MHz RMII reference clock
come from, and which way is it driven?

The syna,syscon description gives the interface control register only one
role, setting the PHY interface mode. The only other register it mentions
is the MDIO routing bit in TW_PORT_CTRL.

The glue driver later in the series has the same gap. syna_dwmac_probe()
in drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c only sets:

	plat->init = syna_dwmac_init;
	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;

It never fills in plat->clk_tx_i or plat->set_clk_tx_rate. As a result,
stmmac_mac_link_up() leaves the TX clock alone when the link speed
changes. syna_dwmac_set_phy_intf_sel() only programs CTL_PHY_INTF_SEL and
has no speed field.

If the SoC does not adjust the RGMII TX clock in hardware, would RGMII
links at 10 or 100 Mb/s fail to pass traffic? The tree has no SL2610 DTS,
clock header or SoC documentation, so this could not be checked against
the hardware.

If a TX clock or an RMII REF_CLK does need to be described, an optional
fourth clock (with minItems: 3) could be added without breaking
compatibility. Could the binding at least say how these clocks are
provided on SL2610?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210004105.7311-1-jszhang%40kernel.org
