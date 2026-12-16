Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440533;
	b=0nbaulMQ7bX0Nojbmtu200MiNv7Lg22enLf4OwWLgzIyESo0f4Wc1JMq3tTey0Jf4C5M
	 Xnj/Y20K6FKk5V8rgB685G1JtJCIX65gAao2xP8rEHv2tK5WT7CUzEDk2LTA27pZgOQ29
	 FuRmX6QmxEqZ0Ebu3anyuQuIUD+XZ6EAAaNBk8GPSr6s8UQnDPBCMIu0oSrLWCEH0BaFo
	 vemNhvr4qrMFZTx1UBI1qCI/Wk9El+trnCC5N+/qJ3HrIIXWa2btzb2XuQndZTBQz3rcN
	 fwmwAsTv96EG6nh3idqTOy8sc0UHpx7F0DpHEfE1/TC3nxQY88kNAHyyV6k9je1phMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440533;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dna2jSvG7UsyVRAmu6caaB0n+pjF4xnlLe3LSZRUubc=;
	b=MODfW2y4Hh6tPcuMo9XCx8TVW5h2nbX6CklelJlG7WAHGHkAnYiadxmQ+tbI6QlNumB7
	 i/odny0LgmBzkQqajnFeHnSBqwNHnXn5rAGfqE0LnmYMZUQcvJrT8Ymg31SYbZnWwh0wx
	 cN4L8cXD9QRY/q7w6ipoFKpATSjOWBMaDDgJEnIR/lViWOdcanB/Nhee2MU5FGUha4CyV
	 N0YP2if1u7f4I3H0MChbBJKgwiuBR9180GJw3oVeYJZp04mfER6a/5DT1rexbWQJ5oYkk
	 2GrnBDaEmK9+UNBCMqJqyXXBk3PNpm6hQlZF7FUDjlXxxMJqEAOpefnnvrV++mXEtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeDv6yhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71658606A31D;
	Wed, 16 Dec 2026 17:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeDv6yhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 169061F01562;
	Wed, 16 Dec 2026 17:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440533;
	bh=dna2jSvG7UsyVRAmu6caaB0n+pjF4xnlLe3LSZRUubc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OeDv6yhY/ZSJZsabbN+J7YwMPksuL7eRyj68pMWlTbIek4eo2Kz1BJTzAbZ6jgrRE
	 Z08v0WDl+ipEj4g9sLTc2Fw6VvL94FB/KtQVpDkCh5pWMc4vwupACXoEq6j3fsbgGe
	 BM1h4fBH87S7/EOl0eDEQwhXC54n7Hxytl4Qt/ZWXGPD90QuHAmN03Ab0dGQtwgY91
	 kpBTT/ga+LSsBfsbjEEpcwsU8xUX9lX8rrgWZaKXI9k9vqBZuoYoX+L3y5kyghJoag
	 SjZsUB6JlFfCiJpUC3Xdf+U1Jm9N98XbrZ/3efymUCPcuI0DJhuuSOgvlGWfNPKARP
	 jepnaYTTt3pBw==
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
From: netdev-bot+sashiko@kernel.org
To: weiting.lee@airoha.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, kuba@kernel.org,
 edumazet@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 bjorn@mork.no, ericwouds@gmail.com, frank-w@public-files.de,
 joseph.lin@airoha.com, wenshin.chung@airoha.com, lucien.jheng@airoha.com,
 albert-al.lee@airoha.com
Date: Wed, 16 Dec 2026 17:02:11 +0000
Message-ID: <179744053160.3136.16064484241230019335@kernel.org>
In-Reply-To: <20261214015912.4000720-2-weiting.lee@airoha.com>
References: <20261214015912.4000720-2-weiting.lee@airoha.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new AN8811HB compatible (ethernet-phy-idc0ff.04a0) does
  not limit `reg` to the range the hardware supports, and the new…
- [Low] The new `airoha,surge-5r` property reads as a software mode
  switch, not a description of board hardware.
- [Low] The new AN8811HB compatible picks up the deprecated
  `airoha,pnswap-rx` and `airoha,pnswap-tx` properties, but the AN8811HB…

--

dt-bindings: net: airoha,en8811h: add AN8811HB and airoha,surge-5r

This adds the AN8811HB PHY ID (ethernet-phy-idc0ff.04a0) as a compatible
to the airoha,en8811h binding. It also documents a new boolean property,
airoha,surge-5r, which enables the 5R surge protection mode. The property
is allowed only for AN8811HB.

> diff --git a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml b/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> index 0de6e9284fbc4..e5ecca0a8e6e3 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en8811h.yaml
> @@ -17,11 +17,21 @@ description:
>  allOf:
>    - $ref: ethernet-phy.yaml#
>    - $ref: /schemas/phy/phy-common-props.yaml#
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: ethernet-phy-idc0ff.04a0
> +    then:
> +      properties:
> +        airoha,surge-5r: false

[Severity: Low]
Should the binding also forbid airoha,pnswap-rx and airoha,pnswap-tx for
ethernet-phy-idc0ff.04a0?

The new compatible can still use those deprecated properties. However,
only en8811h_config_serdes_polarity() reads them, as a fallback default:

	default_pol = PHY_POL_NORMAL;
	if (device_property_read_bool(dev, "airoha,pnswap-rx"))
		default_pol = PHY_POL_INVERT;

an8811hb_config_serdes_polarity() only calls
phy_get_manual_rx_polarity() and phy_get_manual_tx_polarity(). It has no
legacy fallback.

An AN8811HB node with airoha,pnswap-rx or airoha,pnswap-tx therefore
passes schema validation. At most it gets a deprecation warning. The
SerDes polarity is left unchanged and no error is reported.

The new compatible has no legacy device trees to support. Could a
separate conditional set airoha,pnswap-rx: false and
airoha,pnswap-tx: false when the compatible is ethernet-phy-idc0ff.04a0?

[ ... ]

> @@ -44,6 +54,11 @@ properties:
>        Documentation/devicetree/bindings/phy/phy-common-props.yaml
>      deprecated: true
>  
> +  airoha,surge-5r:
> +    type: boolean
> +    description:
> +      Enable the 5R surge protection mode of the AN8811HB PHY.
> +

[Severity: Low]
This isn't a bug, but the description reads like a software mode switch
rather than a description of the board hardware. What board-level
condition makes this property correct, and when would a board leave it
off?

Documentation/devicetree/bindings/writing-bindings.rst says: "Bindings
should be based on what the hardware has, not what an OS and driver
currently support."

The later driver patch in this series ("net: phy: air_en8811h: add surge
protection 5R option for AN8811HB") sets AIR_PHY_CONTROL_SURGE_5R
whenever the property is present. Perhaps "5R" refers to something like
the MDI series-resistor population. If so, could the description say
that, so board authors know when to set it?

Separately, the allOf conditional above forbids this property for
ethernet-phy-id03a2.a411 without saying why. Does the EN8811H silicon
lack this mode?

>  required:
>    - reg
>  
> @@ -62,4 +77,9 @@ examples:
>              reg = <1>;
>              rx-polarity = <PHY_POL_INVERT>;
>          };
> +        ethernet-phy@2 {
> +            compatible = "ethernet-phy-idc0ff.04a0";
> +            reg = <2>;

[Severity: Medium]
Is reg = <2> a valid address for an AN8811HB? The comment in
an8811hb_probe() in drivers/net/phy/air_en8811h.c says the strapping
only allows 8-15:

	/*
	 * The AN8811HB PHY address is restricted to 8-15 (decimal),
	 * depending on the board hardware strapping.
	 * This means the PBUS address is only in the range 16-21 (decimal),
	 * so we do not need to handle the case
	 * where the PBUS address exceeds 31 (decimal).
	 */
	mdiodev = mdio_device_create(phydev->mdio.bus,
				     phydev->mdio.addr + EN8811H_PBUS_ADDR_OFFS);

The binding has no reg constraint for ethernet-phy-idc0ff.04a0, so only
the 0-31 range from ethernet-phy.yaml applies. A reg value of 24-31
passes dt_binding_check.

The compatible carries an explicit PHY ID, so
fwnode_mdiobus_register_phy() creates the phy_device without reading
the ID from the hardware, and the AN8811HB driver binds. With reg >= 24,
the call chain is:

an8811hb_probe()
  mdio_device_create(bus, addr + 8)    /* 32..39 */
  mdio_device_register()
    mdiobus_register_device()
      mdiodev->bus->mdio_map[mdiodev->addr] = mdiodev;

mdio_map[] has PHY_MAX_ADDR (32) entries. Wouldn't this write past the
end of mdio_map[] into the following struct mii_bus fields, such as
phy_mask, phy_ignore_ta_mask and irq[]?

Could the AN8811HB compatible get a reg constraint of minimum: 8 and
maximum: 15, with the example using an address in that range? Another
option is for the driver to check the computed PBUS address against
PHY_MAX_ADDR.

The driver comment's arithmetic also looks off: 8-15 plus an offset of
8 gives 16-23, not 16-21.

> +            airoha,surge-5r;
> +        };
>      };

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214015912.4000720-1-weiting.lee%40airoha.com
