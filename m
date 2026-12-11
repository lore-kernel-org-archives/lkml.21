Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003426;
	b=u4s6sEZRO30M6mJW8Q4ZTHVO/eJYspEWSXvKhFkI0Tn4iGdPJjz3HnGNZUdhhno4vg5v
	 fJxRB5hDl0Ia9USddLnPfriGi1XRvw9JUiM9EGszVmQXSM4/c9jwkCDxExUTKaqatYohf
	 L0bldQCKcF9w1ILOR9q/ulmysEFBjA6BVzIashwX1MRDsgAUGIpGbnFcE+ROFqp6q3LcM
	 i90dn2NtvLgcfKnSWf0JLwvqFA7q9JeDgiA4QfYBNBsxUv8eUL2CivL2oUY8cx1RqekQl
	 Agz8JkUDzEnR+fRZbJVMXlC2L6QZMBypxV3Cwj4XzmKi8VM2N/a8hLTe1vO6TftAyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4+rwViq0sNhmuYHw4djvTZWhE6Us/q4BADeRPamPJiM=;
	b=xei58ppL/fX7niCBJTYQUlAop3A/gE4uMFTIo1Ixt8zXvpQ9lbWsZHA17ZX+c4K82lOA
	 SSYQTTx4M4pPvGHoELazstfuWKB7j9y4cv0DcZ0eGjT6+P8xfGbAsKVoJsdE1X5hjlrdH
	 z2PMzbXXRfiKjjR1najtBDoZ2/HHfhhK2B5Qqb+o1Csw3NYLv1b5/md/PeZeE30K3MMX4
	 mMhOpAtW+vu/04MStTeK3xtn49O9l2EaKSp+GC9W2NqHNJmT7x3f7GY4ggI58nnZMgNEE
	 3H/T92cEeIl3k7YD2k2RLlfLpG7mXKacZk/lWDum5tRwdvB/waXJqNbikZs46n2YxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlkoioH8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01250606A325;
	Fri, 11 Dec 2026 15:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlkoioH8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9561F01562;
	Fri, 11 Dec 2026 15:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003425;
	bh=4+rwViq0sNhmuYHw4djvTZWhE6Us/q4BADeRPamPJiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KlkoioH8Z9FWPS+4dcgS/f/MPyqPv93glfTFwO1fUDeCPrC3YaOitNtxB+EZYA85j
	 JgKX8OySQkSkWyGieArNWJ94duqQ/bph22a8k22gCyBoYahC+HVOzrNlSGLhYUw+OQ
	 0lmhZ3Q3D6ser8AWGo1+lkRUrl32orx9QL6FYDmf4x9cobpm17a6oT1iLQrH7yIIes
	 G/W0sgVb9Uag/7ShdeinLcn79aVJtjgjdDLKdzIrxc82df0HjB2wT8pfloR86TwH2M
	 nxgUX8gQHD6H11YL8kqmwqClSV2y+urANPt7Pm1BuKU57MbM0lCZZLuUAWy3V/56P/
	 RXcj3jWshvloQ==
Date: Fri, 11 Dec 2026 23:16:37 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, sebastian.hesselbarth@gmail.com,
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <axwT1enJRP8PjtmG@xhacker>
References: <20261210004105.7311-2-jszhang@kernel.org>
 <179695103180.3148.891121779832331365@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179695103180.3148.891121779832331365@kernel.org>

On Fri, Dec 11, 2026 at 01:03:51AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The SL2610 binding accepts phy-mode values rmii, rgmii, rgmii-id,
>   rgmii-rxid and rgmii-txid (syna,sl2610-dwmac.yaml lines 67-73).
> 
> --
> 
> dt-bindings: net: Add Synaptics SL2610 DWMAC
> 
> This adds a binding for the Synaptics SL2610 integration of DWMAC 5.20.
> It also adds the compatible to the common snps,dwmac.yaml schema. The PHY
> interface mode and the shared MDC/MDIO routing are set through
> system-controller registers referenced by syna,syscon.
> 
> > diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > new file mode 100644
> > index 0000000000000..1d81f4934b7ea
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > @@ -0,0 +1,128 @@
> 
> [ ... ]
> 
> > +  clocks:
> > +    items:
> > +      - description: MAC clock
> > +      - description: Peripheral register interface clock
> > +      - description: PTP reference clock
> > +
> > +  clock-names:
> > +    items:
> > +      - const: stmmaceth
> > +      - const: pclk
> > +      - const: ptp_ref
> 
> [ ... ]
> 
> > +  phy-mode:
> > +    enum:
> > +      - rmii
> > +      - rgmii
> > +      - rgmii-id
> > +      - rgmii-rxid
> > +      - rgmii-txid
> > +
> > +  syna,syscon:
> > +    $ref: /schemas/types.yaml#/definitions/phandle-array
> > +    items:
> > +      - items:
> > +          - description: Phandle to the SL2610 system controller.
> > +          - description: Offset of the Ethernet interface control register.
> > +            enum: [0xa18, 0xa3c]
> > +    description:
> > +      Phandle and register offset used to configure the Ethernet PHY
> > +      interface mode. The offset also identifies the Ethernet controller,
> > +      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
> > +      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
> > +      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.
> 
> [Severity: Low]
> 
> The phy-mode enum allows rmii and all of the rgmii variants. The clocks
> list, though, is fixed at exactly stmmaceth, pclk and ptp_ref.
> 
> How does this SoC produce the speed-dependent RGMII TX clock (125/25/2.5
> MHz for 1000/100/10 Mb/s)? Where does the 50 MHz RMII reference clock
> come from, and which way is it driven?
> 
> The syna,syscon description gives the interface control register only one
> role, setting the PHY interface mode. The only other register it mentions
> is the MDIO routing bit in TW_PORT_CTRL.
> 
> The glue driver later in the series has the same gap. syna_dwmac_probe()
> in drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c only sets:
> 
> 	plat->init = syna_dwmac_init;
> 	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
> 
> It never fills in plat->clk_tx_i or plat->set_clk_tx_rate. As a result,
> stmmac_mac_link_up() leaves the TX clock alone when the link speed
> changes. syna_dwmac_set_phy_intf_sel() only programs CTL_PHY_INTF_SEL and
> has no speed field.
> 
> If the SoC does not adjust the RGMII TX clock in hardware, would RGMII
> links at 10 or 100 Mb/s fail to pass traffic? The tree has no SL2610 DTS,

From dwmac 5.40a, the adjust is automatically handled by HW.

> clock header or SoC documentation, so this could not be checked against
> the hardware.
> 
> If a TX clock or an RMII REF_CLK does need to be described, an optional
> fourth clock (with minItems: 3) could be added without breaking
> compatibility. Could the binding at least say how these clocks are
> provided on SL2610?
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210004105.7311-1-jszhang%40kernel.org
