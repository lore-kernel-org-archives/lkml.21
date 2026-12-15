Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342960;
	b=qcWsdSk5Q3D5qEGISykjjciQj5MBn+d3iHRLfEZkttXNsXLjwnNZtaRudDDoPsUo0Ml0
	 bYxwZekuqmiWd4tDhetzpgBDqJVeSJt6lwAUNaIaA+rQYQypNn0FufLnQTlpciBnmu8su
	 M5IPVwqpIXG18moDIjVB0MWCCIkg/9zTnTaT2P6u0ZJRKrNsJYqED0yOs9jKGXkj21WqL
	 BBNErcN5YAkc9HTedD/2zT9W/syKKUYKeBy7KTw1WzUSo54JjKbjQyTbGp0583OadCbe/
	 aQzKhifVCL6MUNh1DoEDdNlLbp5S7Z8QlJPrxMQuVmwXkh2wwyI4yVSulgkaQQje/cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342960;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=qRhL8nsQjzoCw82N9q/6QuGnU7aDbf011pDXNpOrke4=;
	b=CyUdgDKjA6UIHAYP4nk9/BWr/RRnwlBpGcZ5hlUC33dY3hsV0CV1FCd/YMc18MKiFSjv
	 Dopq98ODLJ2CUaUUWmtOHqaMPrE0zP/fhqXmUayP8JBMzNcIgTaXuWR8ONukH/BugOvMT
	 cgtscsS/pDca72VbjfP90s9fWB516jZLZeGLjahstCYL3QPRuA5WLks7DGAKjcsIt1XBe
	 rw+2JI4eQ0W7TZfyK+2p+tmlMtgOTsSAUcCEPAjty+IWzDcylr6ro5A5KvkRJ7ySJ6yA/
	 ubYkxEEGj/wXTKZSJNgZtKMCdH8BAP45guzXnPNAhsvswdVhNRNNkRAtGZQNOjaKZCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bnOBHnyL;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC80F606A31D;
	Tue, 15 Dec 2026 13:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC80F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bnOBHnyL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=qRhL8nsQjzoCw82N9q/6QuGnU7aDbf011pDXNpOrke4=; b=bnOBHnyLCkl0MRM3vCtkhkbEhN
	397p+qUG7g4D/cbdYQtJbxfgnfPs9qT8m+oAZxnhpN0yE5qlzbp/zSv/bv7vEP7MyXCINX/eYHZ9O
	2yi50f8g+C5YttnRQvrU++zZQ07CPU8GUDUmlxXrzKJtM9yQlPMJJejaFZoCTXP+QBpU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdT0D-005IQF-Jf; Tue, 15 Dec 2026 14:55:37 +0100
Date: Tue, 15 Dec 2026 14:55:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: "Maxime Chevallier (Netdev Foundation)" <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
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
Message-ID: <9a634fe9-5233-48b2-b57a-ee12ef176602@lunn.ch>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <42f689bd014de61d349801679a9509b8@tipi-net.de>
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
In-Reply-To: <42f689bd014de61d349801679a9509b8@tipi-net.de>

> > This may be a misunderstanding of 802.3 C78 from my side, but to me with
> > aneg off, we shouldn't be able to do EEE.
> 
> Which speed? AFAIU forced 1000 still negotiates inside the PHY.
> Maybe only test 10/100?

Yes, Russell King took a hard look at 802.3 and came to the same
conclusion, 1G always requires negotiation. In order to not introduce
regressions, as you say, user space can request force configuration,
but the PHY continues to do autoneg. So EEE could work at 1G in forced
mode.

    Andrew
