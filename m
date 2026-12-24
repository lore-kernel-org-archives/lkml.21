Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108307;
	b=skuT7tEasQrK+7v5jhLzTLywVwfwnZcOjqWxlNK4sXoYG0hZ5NklpyPKyPItJ57RQ8HH
	 cNIRL9NJ+g7TsXPrWcmFV7zeTENAlsKhKBS76yWRX7BbI8JmzNMkuooyTayoD9hJJgqkq
	 SxdphPmii1ftHJgi6aRU08LDeQjfn97sIGfwkSf3AwMwM4B6P76+dUtLZLPcylU0YXtD7
	 VyYO+JkGxp8Jsy6k48fDOypz+2+95qgKNrjDC/epwb5JiZFVnPqu2k55hQPE/Vue7ccZ7
	 Mw/EQEJhu+Yl7eWnlynRKcF1sblr9x7y4D6jJqdaK1biTuz43RgmdolXmNlGxDAHTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108307;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SQA3gazRJK1YDwXDn3xln0ctFReIrTOvaEbyNUx3Rio=;
	b=KxxndOcZw+R++VV5b4U8x7TllVVabkwdqdaOUC2SZK68RlsQuWk/Ok2VW4uJU2CF6qlz
	 F08TZ3oae+FXlKRPFJwazxcstq6L3wY8t7CnwgsI2hhqOL1rEgzgY3Op7l9/2IQFE3byv
	 cfR33/zyw13qVeAhDOY87BkRYBMNwMfakkSQMk5a0a4Nh/x02G198AHBneFJaPlTCyAp5
	 2E+4XQNVAAZfbjcY5DkZapgCq42C1XDvFAtjSzZbnQXXHIn8TAhJiCTcRrhXS3wx2OPoA
	 TMK7504rKnsLQD4/wz9u2jqyXk4eytH+/++ZuH49XTN/WIT6cYprefXrP9Jzumc21wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5laABkXG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4AB606A31A;
	Thu, 24 Dec 2026 10:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5laABkXG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=SQA3gazRJK1YDwXDn3xln0ctFReIrTOvaEbyNUx3Rio=; b=5laABkXGZ1hYAsjyEttjKf1lJf
	Ut7cOczwr7GkYGKByhNmY0EwOtotlH1+tDLLBdGghJ2T6G5UgpELm8+8b5T0kyIx9pN6KDeZJdDsK
	9Zrqh0uGnuU+n2RJRE7XrTwCaN0KNxL9J+Rnszrty0XKpm2GBt2x2CjA3KsF8z+7a4tY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgg6S-006tSr-VD; Thu, 24 Dec 2026 11:31:20 +0100
Date: Thu, 24 Dec 2026 11:31:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Javen <javen_xu@realsil.com.cn>,
	"hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@google.com" <edumazet@google.com>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"nb@tipi-net.de" <nb@tipi-net.de>,
	"maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"daniel@makrotopia.org" <daniel@makrotopia.org>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Message-ID: <3291a41b-d425-4548-b85d-c8a152492579@lunn.ch>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
 <20261214064136.617-2-javen_xu@realsil.com.cn>
 <20261219131934.7a36dbf3@kernel.org>
 <b72f392c972347e8a60937794e27545c@realsil.com.cn>
 <20261222120511.59be4527@kernel.org>
 <15b6faa82d134906b2ff17dfbd668c26@realsil.com.cn>
 <20261223152843.68c66669@kernel.org>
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
In-Reply-To: <20261223152843.68c66669@kernel.org>

On Wed, Dec 23, 2026 at 03:28:43PM -0800, Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 02:53:27 +0000 Javen wrote:
> > diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> > index b39e945..f8ecb67 100644
> > --- a/drivers/net/phy/phy_device.c
> > +++ b/drivers/net/phy/phy_device.c
> > @@ -1973,6 +1973,8 @@ int phy_attach_direct(struct net_device *dev, struct phy_device *phydev,
> >  	if (dev) {
> >  		phydev->attached_dev = dev;
> >  		dev->phydev = phydev;
> > +		phydev->mac_no_hwtstamp = dev->netdev_ops &&
> > +					  !dev->netdev_ops->ndo_hwtstamp_set;
> >  
> >  		if (phydev->sfp_bus_attached)
> >  			dev->sfp_bus = phydev->sfp_bus;
> > diff --git a/include/linux/phy.h b/include/linux/phy.h
> > index 21afc20..6ca8a4d 100644
> > --- a/include/linux/phy.h
> > +++ b/include/linux/phy.h
> > @@ -655,6 +655,7 @@ struct phy_oatc14_sqi_capability {
> >   *             requiring a rerun of the interrupt handler after resume
> >   * @default_timestamp: Flag indicating whether we are using the phy
> >   *		       timestamp as the default one
> > + * @mac_no_hwtstamp: The attached MAC has no hardware time stamping
> >   * @interface: enum phy_interface_t value
> >   * @possible_interfaces: bitmap if interface modes that the attached PHY
> >   *			 will switch between depending on media speed.
> > @@ -730,6 +731,7 @@ struct phy_device {
> >  	unsigned irq_rerun:1;
> >  
> >  	unsigned default_timestamp:1;
> > +	unsigned mac_no_hwtstamp:1;
> 
> I'm very far from being a PHY expert but why do we need this state?
> Can't we evaluate the condition that attach uses every time we need
> to know?
> 
> But in broad strokes - yes that's what I meant

It is history, and to work around issues with semi broken hardware.

If i remember correctly, the Marvell PHY hardware is partially
broken. The Marvell MAC PTP hardware works better. However, typically
a PHY PTP is more accurate than a MAC PTP because it knows more about
frame boundaries, delays etc. So when extending the kernel to support
multiple PTP engines on one path, the logical default policy would be
to use PHY PTP over MAC PTP. But that would break existing Marvell
setups where currently only MAC PTP exists, the PHY driver is missing
the needed code. That code is however lurking in the wings, ready to
come on stage.

So we have some complexity to avoid regressions for existing
systems.

It is also made more complex that ethtool/ioctl can know about the MAC
capabilities as soon as the MAC probe is complete. However, most MAC
drivers don't connect to the PHY until open, when a second PTP engine
might pop into existence.

I don't know if we can return ENETDOWN on all PTP ethtool/ioctl paths
until the interface is open. That might cause regressions in
configuration?

      Andrew
