Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341180;
	b=fNlQ8r18vYpUSGtYIlc5FAL6I6fiEATbYrfhj9RraSivfnx24raHNy6AIcYVkyhjHk32
	 WKHTMEZjrbRaFRDXzQ+dg3yn/7XKHCOh8b1WMPDnRXEpawr87zkymflwKEB2KqNqG4Wli
	 MtGlN5U2MoIrGzMSJtokO1MeWqLM0sxxVubGOSqFJ0sqJ41aoJJRak+W9hFMkuPpj+hOe
	 daHJhRy9mWFj55OgOVPagEubIW5AIX1SvYX929gFelQD5JsgshEi1LPv6igP1YivU+IxK
	 hB9wN87Yq4TJznVtSbRdSW2TrRAjCCyJ3ENJD3LyOYAeCPvAWRVqQeVOTWrl7FxWHMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341180;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=vQnrVSp0kmnMtZ15WmzTMijRGXVOtGnrit4rX698nAI=;
	b=eofE4WsGmAIXKnfPCD04F9OSnQsPL4mi4dSvXQvzEN9m/LqSpqBVuCJh8J3egGGM4A4c
	 kvtQqO5KmLHYLoKsxRjWf+bY2FASDQzdHpBr4qpEKoOxxnt7+idASZskua+xBpT+2jn8+
	 5xMHnQ1Tuk1r78Z259o7ecpfpSubjK5Nb5dL2c9BIMEw3KWrDQ8/sW4wAANG4ZDlLLwjM
	 x9sfIaQZkVzg/fB7O6UaQnbxdWYi+2tS4qqeB8iAd8EZaO1967gpL41G68Vpl4mnbIgRo
	 5lgY05cirstCiYXbaEvu0zS176WwofRirTpwWoPbIMyyq7LWbqQedkThevopFZN2sqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5LIcmlW7;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98022606A31D;
	Tue, 15 Dec 2026 13:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98022606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5LIcmlW7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=vQnrVSp0kmnMtZ15WmzTMijRGXVOtGnrit4rX698nAI=; b=5LIcmlW7O8JG7iGCYhAR1DTpwV
	8SyRN7l58kmDFRMofu9seLQv8JbQ6jgd/drm2+I81M/x5JPa/Kk9XUqNWe7Ed08KpP8ad0fEW9XM1
	JrMFmSGvDN1+uVgyd33R/dwfGG4v/IGo3363hiztu3MhjMMFR2CPS30JLNxkMD+SslK0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdSXc-005I52-LR; Tue, 15 Dec 2026 14:26:04 +0100
Date: Tue, 15 Dec 2026 14:26:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest
 for ethtool EEE
Message-ID: <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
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
In-Reply-To: <20261210155631.149671-3-maxime.chevallier@bootlin.com>

> +def eee_test_active(cfg):
> +    """ Validate that the EEE status matches what both ends advertise.
> +
> +    EEE is reported as active only when it's enabled, and when both the local
> +    device and the peer advertise it for the speed the link runs at.
> +
> +    Failing this test can happen if the MAC driver reports EEE as active
> +    without looking at the negotiation result.
> +    """
> +
> +    eee = eee_setup(cfg)
> +    link = ethtool(f"{cfg.ifname}", json=True)[0]
> +
> +    ret, lp_adv = get_local_eee_lp_advertising(cfg)
> +    if ret != 0:
> +        raise KsftSkipEx(f"{cfg.ifname} doesn't report the LP's advertising")

If we have got this far, we know the device under test has basic EEE
support. Rather than skip if LP is missing, maybe it should return a
failure, in order to encourage LP being provided?

> +@ksft_disruptive
> +def eee_test_advertise_disabled(cfg):
> +    """ Validate that we don't advertise EEE when it's disabled.
> +
> +    This runs with 'eee off', or as-is on devices that don't support EEE at
> +    all. In both cases the LP must not see any EEE mode from us.
> +
> +    Some PHYs advertise EEE out of reset. phylib clears the advertisement when
> +    EEE is disabled, which is also the case when the MAC driver never called
> +    phy_support_eee().
> +
> +    Failing this test likely means that the PHY keeps advertising EEE on its
> +    own, either because nothing clears its advertisement, or because the PHY
> +    driver uses the wrong register for it.

I can think of one more reason. The PHY device is doing EEE on its
own, without the help of the MAC, and without any controls. For
phylib, the PHY driver is missing the .disable_autonomous_eee callback
to turn this off.

EEE only works in full duplex modes. So you could check that:

1: Local supported/advertised/LP never lists Half link modes.

2: If both ends support a common Half link mode, start in a common
Full link mode with EEE enabled, and then cause the link to
renegotiate to the Half mode. Check that EEE is disabled. Then return
back to the Full mode and ensure EEE is enabled again and no settings
have changed.

	Andrew



