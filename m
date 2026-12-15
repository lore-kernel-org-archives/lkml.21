Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342495;
	b=f+gUM9CKGIiJzp/2yRJBFZHnPRm4hJa455le3CqKXSOYdTZp9tqNrxQdB7xK2xhFNdJB
	 qM71lfiwkMIUdPHN44UDI2MX89x0QhDCkMkXwS5ElAwefGnyv/iV7mce2cD299Vd+QbwP
	 6V4ypylqwN1FGVov63uzxsIqQ7LgqSAgynu8hJ5kIqLXK+FUJpQM0adFu43YIadeu387k
	 2fNaN6ni6cEEEV39PmeXo4UWqAN93W6d3I+UOMQnz1Lsiq0y1puBKEQX7ryAr2T3nabJc
	 nHnFlz7UiLIGw4drUaIVcP8C58gEZrAeEsLOqYRoJVFGOX+zEa2Soy5bKQ9VmVdDpjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342495;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6z7a2k/AilSOkSgkkrKQQy49sNTQ2WFGY85mvf6EWTk=;
	b=4lsUDt8NDTwJyQwpR2HZm0GM4W9KlsVxrUinUGhEi5/YdsRTduUcafroSHC14SUDKhZy
	 kpTDAMq7VtfrlPmYw5tOR6lKzhTlNv59Syu/TUW9JzUA7WEXQwSU6rZfXKXFWaJUUeC73
	 wwgu7VH6RFmpEZyfDz0deRTnbRLjDdyZ7ICgZbnFCSxafTLAgjmpBIXspbN8jSMi3AFUS
	 esDHeOrmDb7+n2JIAhbfkt3UkkAyRbY1iu4zXH9wECPzTeAXnuHt8vzPaGZ00q25uq9po
	 cV0RJCMFDHhZFinrsbD5ubkPNYL9nZTwqYYhRKxq+1yb9xPqMUl7ZjdGkQdDXGmut5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ABlhl9Pn;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42580606A31D;
	Tue, 15 Dec 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42580606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ABlhl9Pn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6z7a2k/AilSOkSgkkrKQQy49sNTQ2WFGY85mvf6EWTk=; b=ABlhl9PnEwEuEs1AiX6YbPcKJ+
	UWrqIlpU+TRsUSgDC2OW7fuTNIUfeo8I/BIdP6MKtw+px+koMKj0yBs+M70nCUC1gfU78DKvOFzK9
	355eNaKrKHZ/oEGbC+aOIl/inxoLw068kl5adk+0xIg7s0lb0EYyuR9WaYgCifYUuVdM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdSsu-005ILn-6G; Tue, 15 Dec 2026 14:48:04 +0100
Date: Tue, 15 Dec 2026 14:48:04 +0100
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
Subject: Re: [PATCH net-next 0/2] selftests: drv-net: Add a EEE kselftest
Message-ID: <e05fc5d9-0bda-487f-bc25-8d70f0a0f599@lunn.ch>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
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
In-Reply-To: <20261210155631.149671-1-maxime.chevallier@bootlin.com>

> 8: eee_test_forced_link
>   Needs : local EEE, peer, an EEE mode supported by both ends at the
>   current speed (else skip). Skip if the link can't be forced, or doesn't
>   come up when forced.
>   Steps and checks :
>    1. Set 'eee on', 'tx-lpi on', advertise all the supported EEE modes
>       -> EEE is active
>    2. Set link autoneg off on both ends, at the current speed and duplex
>       -> EEE isn't active
>       -> 'eee', 'tx-lpi', tx-timer and the advertised EEE modes are
>          unchanged
>    3. Set link autoneg on on both ends
>       -> EEE is active
> 
> This test (test 8) currently fails on all devices that use phylink, as
> when we use forced link settings (so, disable aneg), EEE stays active.
> This may be a misunderstanding of 802.3 C78 from my side, but to me with
> aneg off, we shouldn't be able to do EEE.

I will find some time to read 802.3 C78.

I suppose tx-lpi on|off could be interpreted has how EEE should be
configured if autoneg is off, same as how pause [rx on|off] [tx
on|off] is used when autoneg is off?

	Andrew
