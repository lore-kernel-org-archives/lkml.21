Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362624;
	b=SJNQket+E1ekhsWNkGoQgfTNk/qsfv4mydaQR+64S968PAH5vI1RIDHBL+b2CMRMB0va
	 1gU8WGwCcnoiiHBFBS4sCs0UqJvkHi+IWJS8bLi2bL/uiamEQuro9iNJqz0h3Ots0oEsh
	 E2BnStaNTFUP2kX21VYYREjvKM+EXKh+0ApfdcY2K7k8KKm3KXepaJ7To163+28ItTh/H
	 kOm93Ii96YqzZvouX0Mmdu0myVphQ+4Ym7sV4bpgRRPAfcH74fUwvAMoZ+lBOXvBAST/B
	 RKtsaGSObrfYYSyDdGwkQww2rdu6bosoeeOTR7eGILy9gtCp+WeoGKn48JUs+jNpVng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362624;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vJabf+fiPzAdjb5gRVQFllsZi7T4O5Mouk7sCmElpJw=;
	b=dfaWTBwKLnT9nGaVZCWy5jxzGY87RHAAaMMU6mTE1n5xGco6CV+cM64gO4UcbJkfJveL
	 vv/mNXl+N9XYomQQsKFZN3TbcqQ4suHNEXGeXuQXmEzpj4e0cmKWJrYDW/XLHf160TwgZ
	 Ej8i0DuOz1p0RlkLlWGPNRxXSG2ukrRPBqmfS2/FReremLDnfNJxUVfkyIcaYYaOEbsb8
	 sV6RpSYqYFk1JxJYFNkdwviJhq/m1kSfaW27BK1xv0RR7n3caZX596px3tcwV0bT8BM/g
	 Y8vrMMIX1f//arFxzoBJYnTe8zt9vLLkR/Gzki8STiSnqlg1FWHzg0hdVYVFjzisCwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zpl0myPH;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5531606A339;
	Tue, 15 Dec 2026 19:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5531606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=zpl0myPH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=vJabf+fiPzAdjb5gRVQFllsZi7T4O5Mouk7sCmElpJw=; b=zpl0myPHS9XP47FJLM4r3lw2WK
	Ze7zsM5eQupfPgsnjty4EON6+PcyLfHhwsyL3jTDAdVpiCkOIkb9uKtCUzNJn+CruX6E6U/J1pwac
	xNUHnbt7xzAjkx6c6gRcp9JLAV9/fWUGZFLD65Hu/dEY+cdo24XYcJyArwX2tco8Hg1A=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdY7V-005LSY-Rs; Tue, 15 Dec 2026 20:23:29 +0100
Date: Tue, 15 Dec 2026 20:23:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Michal Gorlas <michal.gorlas@9elements.com>,
	Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	Georg Hackel <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
Message-ID: <e8f0db77-a7ea-4282-8b98-4b8864be90ce@lunn.ch>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
 <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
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
In-Reply-To: <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>

> > +	if (!umac->use_ncsi) {
> > +		err = phylink_of_phy_connect(umac->phylink,
> > +					     umac->pdev->dev.of_node, 0);
> > +		if (err)
> > +			goto cleanup;
> > +		phylink_start(umac->phylink);
> > +		return 0;
> > +	}
> > +
> > +	netif_carrier_on(ndev);
> 
> If you use phylink, let phylink handle the carrier state, you
> should only call that in the non-phylink state.

I fell over this as well. But take a second look:

!umac->use_ncsi

If we are not using NCSI, we are using phylink. And that block ends
with a return.

So if you hit the netif_carrier_on(), it is NCSI, not phylink.

Thinking about this again, it might be simpler if the NCSI case used a
fixed-link. You then would not need to special case it, phylink can
handle both and carrier management.

       Andrew
