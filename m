Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775631;
	b=4+QY6krVahaf5jw0zHmc82iFp/wVpV3tdzss2RfQK4cNfesbYYxLgWMaGaYFUgcI1zOY
	 57xS0f8mEhTS5P8G396GjaGN49s2bc4raHZwYdGgSqEE2H8Uve/bi8L856eiQO4YzqqKe
	 RwKBACnQzLXj3a6HAMy2RbYQf+E84mT64kG5UqVxS1bGAH+Z2nn2zi9LAOIs11+OBI4Zt
	 yy1wxrWhZxNRNZF6fhOuZvUQV3bGgTx+HKk/kVsZDZVt4QabOeGtQpmGDdByyKWnv7fbM
	 mr6r/pN7vVJuiA97Bwm0yGEXeqK3gvMlYm3smsqt3yZq8HsKMFAEHwUBPY+Xhs8uN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775631;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=euKy8FUVcYS20xMmZolASH649o7btuJkxK5nGwiMD7A=;
	b=ZHDGKQiBtNf2tkgieVy46es4GsqNohESHi+owmfbQ4dcqO2fctN0u1cUmT/clBan3KEX
	 fnG0XpU6eNroxdwKWMi9XRSxzd+HAeK5rw3cJoTVJ7jvEl/hLyU5zTwnrE0WWgy2Cl0Ri
	 YlLG5qmigaE/dkl6CPXHdE5zwOjEbk1Up8+gRP/14OlmztugJwqDO1eeuc1V+jN2CmdhH
	 aFzz4/durtgwuqrp3VYZOsN/9LHYU7y5pHelO6aTpPv7SzZ1it1Xw5H+Yl5MYNjfsN3zV
	 7zGYWwEU6SXAUU0D7oflUx2xrWL14q7Wg0twi+pb4CWzVMl8NlxATkFC7EC5L6UY5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Tr2ehxs8;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5046A606A31D;
	Wed,  9 Dec 2026 00:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5046A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Tr2ehxs8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=euKy8FUVcYS20xMmZolASH649o7btuJkxK5nGwiMD7A=; b=Tr2ehxs80HPyyIc6ubJn31YZy0
	tLFT8aLkU75ZtfzrJba/2NgnD8zaFhz0EhyDnupxXdBicAf9fPQDa7C9gqH25ybgyL+BIThe6W8DJ
	LgLSsa2qTB+qjAz/rpsEyYlavWwUSoJOcRt5efVElebH0YKpXGZNjUFA4eDS5cuWbXIg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xb5Pb-0041rg-72; Wed, 09 Dec 2026 01:19:59 +0100
Date: Wed, 9 Dec 2026 01:19:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	"Chester A. Unal" <chester.a.unal@arinc9.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
Message-ID: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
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
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>

>  MEDIATEK I2C CONTROLLER DRIVER
> diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> index 30e9d22c8d1a..c52a25c98993 100644
> --- a/drivers/net/phy/Kconfig
> +++ b/drivers/net/phy/Kconfig
> @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
>  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
>  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
>  
> +config MT7620_EPHY
> +	tristate "MediaTek MT7620 Fast Ethernet PHYs"

When you move this into the mediatek directory, watch out for the
sorting. It should be based on the tristate string.

> +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> +{
> +	static const struct {
> +		u16 page;
> +		u8 reg;
> +		u16 bga;
> +		u16 qfn;
> +	} tuning[] = {

Strictly speaking, this break reverse Christmas tree.  You might want
to move the table out of the function.

> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
> +
> +	/* The integrated MDIO bus uses the hardware's base address zero. */
> +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> +		return -EINVAL;

Normally, we would not hard code knowledge like that here. If probe
has been reached then one of two things have happened:

ID registers are address 2 and 3 have been read, and match this device
driver. That means there really is hardware here which this driver can
drive.

There is a node in DT, with the compatible set to indicate this
driver. Now, that node could well be wrong, and all reads which this
driver does will return 0xffff. Bad things will happen eventually.

We might put checks in the MDIO bus driver. That is a step closer to
the switch, and it allows the PHY driver to be reused by a number of
different switches which might have different numbers of PHYs.

	Andrew
