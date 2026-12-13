Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162760;
	b=0MMQCE3KE4Y8CMOKVv7LIu7FImUTF4c6UJY+pIh6AXiUJP43+tUp7DWphaZj9ZFscWcR
	 MzG2j8AXozzKSWZZWUly6qqrHK/wrivI3miC3Ri+qv/qpGNUA7DcnUmKh4askWgu/oCB6
	 JPSFH9a5xppzRsjQqtEQMyi+On/MBaGU97bmeRW88dSq6DDnjQ7MH/joqpwSoCMwVmfqU
	 C7aivbb9tame55FCii+Pv9YlAB0athYdgrAGTmOW+BFpNrY+QwHajtwmC+Sdo5ShsGw71
	 K0X/UtXm6VphrgDpurtueUrdnTLEJ49qTT94H45ESsRdWb/EYWX6tDmvfGLoD/Z867g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162760;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jbW15Kz1ae0s+OSzwaEuePXB1/S8+BrOuovXwj5OE/w=;
	b=dbW1Fh5J0c3EoyGYg5oXVuJZzPdNiapaxcKm0ZJ+qIStRzEVtmSmNSATazDIr2C6Z90z
	 aS3joiJ0iv2OcBlnEOigu2BMxKS7YI9cCr5GE42iXt1QRff8stf/iNALNPvg4DDYBHtaB
	 AQMW0coDVFxUZsDxEBPlv8z7mdwzVCsTC4xeBTWpoFtQMAHaEr5zbz8bfJ3ksUCXb6maa
	 HmNuLiBWUVuU1FI8uqy3VlWYCc3xJR5ZgECsdCypQrZiu2n2Q6UdXEVFGB5ltunY0jPUu
	 QHzDTu3Ls/YB6lRe7g39KusWSyHk+ME+j+xSWD8CvibMTgyBLkmQxKTxPIXnaAAY/9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYH2d0fV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC72606A31D;
	Sun, 13 Dec 2026 11:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYH2d0fV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689B61F01562;
	Sun, 13 Dec 2026 11:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162760;
	bh=jbW15Kz1ae0s+OSzwaEuePXB1/S8+BrOuovXwj5OE/w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JYH2d0fV9RRog03w/tXwHD5wYP12Jh4mbIZp9Dru4h2VSJ2KfbP7F/q5GoJ1II69g
	 XM449lAqhMe0FzRfGabgKOSoN0I+U8Dv6G2aTRPWwT7tbpWkd9PdizbWAyEEiW288b
	 vcpiL0RYBvV7IolUduQYXrLu1iVz7rFktmKZ5Cw5YXVbRoRcB4tgKPo2w2RmCaUQ62
	 EvXH/rNXcVTbort0XBLskhsV9k/i4kmOC6y8yeZCWLbTE476jsUF5kgrRDIGtErW59
	 bz4TgkjxYXdoO9HP6Q1x6hs71ugoiF0IrBBgWbRwhGxH1HviSCstY8kvZQ691yrjF6
	 KisVGbXz9YnQA==
Subject: Re: [PATCH net-next v23 04/15] net: dsa: realtek: rtl8365mb: set
 speed for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Sun, 13 Dec 2026 11:52:38 +0000
Message-ID: <179716275895.3136.14962612602911311570@kernel.org>
In-Reply-To: <e73c39d2-c998-45b7-9f3b-787d9aba0a19@yahoo.com>
References: <e73c39d2-c998-45b7-9f3b-787d9aba0a19@yahoo.com>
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

- [Low] net: dsa: realtek: rtl8365mb_d_ext_config_forcemode() duplicates
  family C logic

--

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
> @@ -1729,6 +1751,92 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
>  	return 0;
>  }
>  
> +int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
> +				     bool link, int speed, int duplex,
> +				     bool tx_pause, bool rx_pause)
> +{
> +	u32 r_tx_pause;
> +	u32 r_rx_pause;
> +	u32 r_duplex;
> +	u32 r_speed;
> +	u32 r_link;
> +	int val;
> +	int ret;
> +
> +	if (!rtl8365mb_get_port_extint(priv, port))
> +		return -ENODEV;
> +
> +	if (link) {
> +		/* Force the link up with the desired configuration */
> +		r_link = 1;
> +		r_rx_pause = rx_pause ? 1 : 0;
> +		r_tx_pause = tx_pause ? 1 : 0;
> +
> +		if (speed == SPEED_2500) {
> +			r_speed = RTL8365MB_D_PORT_SPEED_2500M;
> +		} else if (speed == SPEED_1000) {
> +			r_speed = RTL8365MB_PORT_SPEED_1000M;
> +		} else if (speed == SPEED_100) {
> +			r_speed = RTL8365MB_PORT_SPEED_100M;
> +		} else if (speed == SPEED_10) {
> +			r_speed = RTL8365MB_PORT_SPEED_10M;
> +		} else {
> +			dev_err(priv->dev, "unsupported port speed %s\n",
> +				phy_speed_to_str(speed));
> +			return -EINVAL;
> +		}
> +
> +		if (duplex == DUPLEX_FULL) {
> +			r_duplex = 1;
> +		} else if (duplex == DUPLEX_HALF) {
> +			r_duplex = 0;
> +		} else {
> +			dev_err(priv->dev, "unsupported duplex %s\n",
> +				phy_duplex_to_str(duplex));
> +			return -EINVAL;
> +		}
> +	} else {
> +		/* Force the link down and reset any programmed configuration */
> +		r_link = 0;
> +		r_tx_pause = 0;
> +		r_rx_pause = 0;
> +		r_speed = 0;
> +		r_duplex = 0;
> +	}
> +
> +	val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
> +			 r_tx_pause) |
> +	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
> +			 r_rx_pause) |
> +	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_LINK_MASK, r_link) |
> +	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK,
> +			 r_duplex) |
> +	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK,
> +			 r_speed &
> +			 RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK);
> +
> +	/* Speed is 3 bits on family D: bits[1:0] go into FORCE_SPEED,
> +	 * bit[2] goes into FORCE_SPEED2 (register bit 12); only 2500M
> +	 * sets it. Register bit 13 is reserved.
> +	 */
> +	val |= FIELD_PREP(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK,
> +			  FIELD_GET(RTL8365MB_D_PORT_SPEED_MSB_MASK,
> +				    r_speed));
> +	ret = regmap_write(priv->map,
> +			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(port),
> +			   val);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_write(priv->map,
> +			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(port),
> +			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}
> +
>  static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
>  				       struct phylink_config *config)
>  {

[Severity: Low]
Most of this function repeats rtl8365mb_c_ext_config_forcemode()
right above it. The repeated parts are the rtl8365mb_get_port_extint()
check, the link and pause translation, the SPEED_1000/100/10 and
DUPLEX_FULL/HALF decoding with the same dev_err() messages, zeroing
everything on link down, and the FIELD_PREP() packing of TXPAUSE,
RXPAUSE, LINK, DUPLEX and the low speed bits.

As far as I can tell, the two functions differ in only three ways:

- SPEED_2500 encoding: 1000M on family C, value 5 on family D with
  bit 2 routed to FORCE_SPEED2.
- Force enable: FORCE_EN in bit 12 on family C, the separate
  0x12c8 + port register on family D.
- Force register index: extint->id on family C, port on family D.

Nothing is broken today. However, any future fix to the parameter
handling will have to be made twice, and the two copies can easily
drift apart.

Could the common validation and bitfield packing move into a shared
static helper that returns the encoded speed and the common register
value? The per-family callbacks would then keep only the register
layout and the enable write. That would still dispatch through
ext_config_forcemode without any rtl8365mb_is_d() checks.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/c445d2af-893b-4249-ae28-765837afb33f%40yahoo.com
