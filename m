Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797038832;
	b=PGYnXREPTPzHwwhUi0RzelZscK7TrifGCBJvJzZmtACGSvOsfZGcFTHrSmvm3mqbobEv
	 RsdJwzLw310w9fmWPG4bk6ZKsNReDMDfyaf80o7PPmUFfn7ys0W5uddyEtNph3nP4LRAy
	 UIqf7EXzW8BlRVHf992v9oKsPuVvsDvdZWpeTlv5am/UWxLfvuQP2Fj0/rHK2ofLxbySl
	 27/WjXoRE0molLgv44wM/V7ch+X5fQkS4h7hw/j6OX0hZoFqATeF4aQrO0P0BUdDgjCKA
	 efay3q1hvbQ5+8P50atJdzIee81vVNtjMpcu0KtSAHzzyMPn0Vf5OoZYhw1Pyl3D4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797038832;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3Oiubv9Irtm768q/0M2x8Nw0PizJ2gj487FurqiI6sg=;
	b=DXe/cLTbwracTxbyeO/oG5yCgUapF3jlXAokicbH5uzUO4EaAK3ygGRVMirZ+rsWaouJ
	 VBYsMMeQ7NFDdL33jz/m4Z/O1s3cT7EMDHYp6zAYmyjDoIdcUHafN9ai+VwVRBz9ZU3Ay
	 teePaRfQcggol+4e4QHR9HXotwjaQ1dhhPQJNwSxJboiHQ4/S4eoj06bna3c8WhJLXjLD
	 hbESYK+14eb5pRZLC45v0Qd6pWCM+/QZrpZJPdJSObYdfG2q0yXsyDmxJaqhUFBR7sVQe
	 iU1k5L6AqGVK1NG0ZeP/rckxAcvS3jPn2tRgiURbII7f9xMKi+Wvm3Bjn8HiJmC0J3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bNuBGIad;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5808A606A31A;
	Sat, 12 Dec 2026 01:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5808A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bNuBGIad
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=3Oiubv9Irtm768q/0M2x8Nw0PizJ2gj487FurqiI6sg=; b=bNuBGIadiJl1xF0GILBPv81sdT
	PdhvLl/ozsBddwszQ6PnqbNMW5XHgvLVO0hV5yIW2pZTwbTbxVlKeNgzlFATh1UQ4aiU7YA/rG6U6
	pur0Vf1PUm64fa53EmNFwYsOg9RGkcwJtR4T1/u2H6AYy5kmlRK14nZ1s05vk0ngXBs0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcBt5-004iLJ-72; Sat, 12 Dec 2026 02:26:59 +0100
Date: Sat, 12 Dec 2026 02:26:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Luo Jie <jie.luo@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
	quic_linchen@quicinc.com
Subject: Re: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
Message-ID: <275f6ecb-e9e8-48d4-8390-67bdbb7753fa@lunn.ch>
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
 <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>

> +static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
> +				   int reg)
> +{
> +	unsigned int offset;
> +	u32 index;
> +
> +	switch (mmd) {
> +	case MDIO_MMD_PMAPMD:
> +		index = IPQ5210_AHB_MMD1;
> +		break;
> +	case MDIO_MMD_PCS:
> +		index = IPQ5210_AHB_MMD3;
> +		break;
> +	case MDIO_MMD_AN:
> +		index = IPQ5210_AHB_MMD7;
> +		break;
> +	case MDIO_MMD_VEND2:
> +		index = IPQ5210_AHB_MMD31;
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
> +		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
> +	if (offset + sizeof(u32) > priv->size)
> +		return -EINVAL;

Can that happen? Is the window not sized to allow all 65536 addresses
in MMD31?

> +static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
> +					   struct ipq5210_ahb_mdio *priv)
> +{
> +	unsigned int count = 0;
> +	int addr = -ENODEV;
> +
> +	for_each_available_child_of_node_scoped(dev->of_node, child) {
> +		addr = of_mdio_parse_addr(dev, child);
> +		if (addr < 0)
> +			return addr;
> +		count++;
> +	}
> +
> +	if (!count)
> +		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
> +
> +	if (count > 1)
> +		return dev_err_probe(dev, -EINVAL,
> +				     "only one PHY node is supported\n");
> +
> +	priv->phy_addr = addr;

The binding says only 0 is allowed. There should be a check that addr
is actually 0. And since only 0 is allowed, you don't need to store it
in priv.

> +static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct ipq5210_ahb_mdio *priv;
> +	struct reset_control *rst;
> +	struct resource *res;
> +	struct mii_bus *bus;
> +	struct clk *clk;
> +	int ret;
> +
> +	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
> +	if (!bus)
> +		return -ENOMEM;
> +
> +	priv = bus->priv;
> +
> +	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
> +	if (IS_ERR(priv->base))
> +		return PTR_ERR(priv->base);
> +
> +	priv->size = resource_size(res);

You know how big the window should be. So validate it here, return
-EINVAL if it is not the expected size, and then you can simplify read
and write.

	Andrew
