Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229308;
	b=nYVkoUHR1TEw6Ug2YiuG9pEmh6ELs1pKyR1FDzGX1wUZnlYFdySOGrlTPluvNA9o66x/
	 Zyf7jEFNEZxfZiDY3bziNJzEKRgQ4s/7cIQkdSxGxbB5hMDKV4g02rRVlq/ilT5An2dLr
	 2MtderTklEodnd23wlHhnLRHcRLxsh5SSTqfufH9gPAyIRY+CVABJkQKpOOW+KbpKsbfT
	 p8XO4onfVl5r8tmBwJuNXgPA5DqSp2tgC3STRo/RN0W6vQWUpoqyU9CrTCjwLeWEHVw96
	 wvNnLB5P4LmkVFiljs4VoxIKrytgzVQLNogGNGi6AL4jun21Y4D9qIDwiSjxPveWZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229308;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2syMH7bFRHwnjjVLDiFDmtcYmRqjoZrnAYA0LL3rvoM=;
	b=f44beufBQtytj8Eu5dfPQbOcebnly09hmy/Cg+b0oozPqFLoY/wvT8FWm+cGCo2ozsLL
	 1uDadES54pKHZQ3ojtd/Hgn/tmmGZu4cEc1XhfNdYvAaR0msGTBV7GxeQplWtlISGShIa
	 KFdWMKfp+rDqxYg034ZEF1b/PqZnZKRmDV787LxX/itYogVXSXMuvhasIYIjHSA5VQnO5
	 Nncv7qymbAj2PPaGIEAzoktNHvM6DuUvjxqGvGyUigdajCF6N5GmxEmP4xP4ss9vihO+a
	 hBvV1jCUOnpnZQSphbYIJwTCJcTSA9f+52Wm+tsMPAsLE5DpiS8KpILctXOMIUculAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=j6HWHCrl;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC96D606A322;
	Wed,  2 Dec 2026 16:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC96D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=j6HWHCrl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=2syMH7bFRHwnjjVLDiFDmtcYmRqjoZrnAYA0LL3rvoM=; b=j6HWHCrlWZAxc1Q6VvlwLjx2Fe
	7a5p0vBKMwHhvHgt1bP/0AexzSs+aj01z/X+Chdp9Y7rJeoxkRt03FIcdtqO/D3ZTfbN5IZzSaDEd
	IheFg4R20NyOhQZQku8VgpRGZ0Yu8oNDMppmEZuuwnmSneQfv+C2lNnAlkoqNE5ENn4g=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYnIG-002rUQ-2b; Wed, 02 Dec 2026 17:34:56 +0100
Date: Wed, 2 Dec 2026 17:34:56 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: Re: [RFC net-next 1/2] net: ethernet: add MEN Z87 driver
Message-ID: <7d5834f9-d67c-4849-9310-2cb3507af141@lunn.ch>
References: <20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com>
 <20261201154009.83819-2-dev-josejavier.rodriguez@duagon.com>
 <0ea1ef07-4296-4ca9-b963-996e514f03c1@lunn.ch>
 <axAujKD53Aqv1u96@MNI-190>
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
In-Reply-To: <axAujKD53Aqv1u96@MNI-190>

> > > +static int z87_probe(struct mcb_device *mdev,
> > > +		     const struct mcb_device_id *id)
> > > +{
> > > +	const struct board_config *cfg = NULL;
> > > +	struct net_device *dev = NULL;
> > > +	struct z87_private *np = NULL;
> > > +	void *mem_virt_dma = NULL;
> > > +	dma_addr_t mem_hw_dma;
> > > +	struct resource *mem;
> > > +	int res = -ENXIO;
> > > +
> > > +	cfg = z87_get_board_config(mdev);
> > > +	if (!cfg)
> > > +		return -EOPNOTSUPP;
> > > +
> > > +	/**
> > > +	 * mdev->inst is defined in a per-board basis, so lets check
> > > +	 * if there are more devices that defined for the board. In that
> > > +	 * case, something is wrong.
> > > +	 */
> > > +	if (mdev->inst >= cfg->num_devs) {
> > > +		return dev_err_probe(&mdev->dev, -EINVAL,
> > > +				     "detected more devices than configured for board: %s",
> > > +				     cfg->board_name);
> > > +	}
> > 
> > Does something actually go wrong if there are more?
> 
> Yes, It could crash as it tries to access to an array index that does not exist. However
> I am pretty sure this condition hardly could happens so I just could remove it.

You generally try to write drivers so you can instantiate them an
arbitrary number of times. That means not having any global state.

> > Sorry, but no. The PHY driver should export the LEDs via
> > /sys/class/leds.
> 
> Understood. I would like to agree on this approach. 
> 
> PHY driver dp83822 already implements the mechanism to handle LEDs
> in the correct way using DT nodes. My hardware (FPGA) is a PCI device
> that typically runs on x86 so there is DT node for the PCI function,
> the MCB devices or the PHYs yet.
> 
> Another solution could be transforming of_phy_led()/of_phy_leds()
> functions on phy_device to fwnodes thus my driver just could create
> a subnode describing leds.
> 
> Please could you help me with that? which could be the best approach?

There are a few possible solutions.

It is possible to use DT with X86. drivers/misc/lan966x_pci.dtso gets
loaded as a DT overlay on top of the PCIe node, instantiating various
devices the DT way.

You can also at runtime create fwnode entries and associate them to
the device. I don't know if anybody has done this if LEDs yet, bit it
has been used for SFP sockets and phylink. wangxun/txgbe/txgbe_phy.c

And lastly, you could consider adding an ACPI binding. ACPI and
complex network hardware configurations generally don't go together.
PCIe devices tend to hide all there internal details in firmware,
rather than have Linux drive the hardware. So there has not been any
real need to describe networking hardware in ACPI. But maybe LEDs do
have some sort of standard way of being described in ACPI?

	Andrew
