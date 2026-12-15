Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363767;
	b=belX48yWtPVqZWBtDNOY/T9iN/bwLzwDftyEX0jpLkwed5PQ0mcQeoyuMhCme0Lgv4UB
	 wgrgeDvI+KtHG7x1aRdcw5RJEhu1k9kIvOcnHNMwCs1ijD1SxLDjm09ZfCq31O2cdP9Qg
	 BwbjzjT5wGdCZiA3V+g74al9ReSrCbzGjpx7Jmi0TGYtC1jlaeHcyj67mpvpEkItnceu3
	 ZVp1Rpwp6+LRzbZD8n4hhKlbzPSgook/sMuaNwbYocweN5C9+KToCuLJ+Cu5YiSySq1jp
	 xMM5ArswIYhE805DQVi07fr5L4AihMAVJI463wPWlljjr1oLcIooFqP+1rbooicgECw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363767;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KeswLI3zJUHmL5v+f0v5FEVgG18Tg+XuRpDL4iZfGr0=;
	b=qqDyt73iy1/e/t6WdHpwrJddAnVKpc2tFy07xWl2w0AkMFb4ncEZMvvArviWh8RsJ7aT
	 5IrHCxZgEY6irlCWOwPq/AVy8iPeqeRtXWdDT2o+mzeB0idD7506aqlPwATsJjQ29AKEK
	 o7wHtTYOCx5ft9znT1DQw0CNxaYgPjfqRNsFqobw8IW+c93i3mC56Kn/HBBoaZJSHLD7+
	 C6yUZKcAk7jeft93RJrDUJF3yrm/RtPgFG13Xia4WdZSMvY9PO6WL0hIP5yCJloJVCkDO
	 xbF6V+vlSiGoB+NQ7aYlzP/BWrM7ey4YcMOkCKU/3MtvaFsfeQ55kls46VO3FKlAGng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sleeoIMY;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EBF606A31D;
	Tue, 15 Dec 2026 19:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5EBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sleeoIMY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=KeswLI3zJUHmL5v+f0v5FEVgG18Tg+XuRpDL4iZfGr0=; b=sleeoIMYRS2uOOMu7ApYKyl8dD
	FaQlmAq+g6/jKDjeGgYqkySDI4d4OON3XrcKdYkdQtW8W4kDuisRCaEjF1rMsY5/BOZdXICHfab0m
	lAPK0hm0VPzNYmw3Sbp0m91O+JrrwgbWlWbufPuMz//iUMIXW/LzhpAQa6rhaMUchJRo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdYPy-005LcK-Br; Tue, 15 Dec 2026 20:42:34 +0100
Date: Tue, 15 Dec 2026 20:42:34 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Conor Dooley <conor@kernel.org>, Jean-Marie Verdun <verdun@hpe.com>,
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
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <8e0a21fd-bbf5-4c33-8d7c-a8463dbd29e8@lunn.ch>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
 <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
 <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>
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
In-Reply-To: <DNLK8K325Z2Y.2H94BB2EA7IWM@9elements.com>

On Tue, Dec 15, 2026 at 08:40:45PM +0100, Michal Gorlas wrote:
> On Tue Dec 15, 2026 at 8:28 PM CET, Andrew Lunn wrote:
> >> > +  use-ncsi:
> >> 
> >> Missing a vendor prefix.
> >
> > The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
> > BMC chipsets using the faraday MAC.
> >
> > It should probably be made generic within the DT bindings, added to
> > ethernet-controller.yaml.
> 
> About that, should I move it up to the ethernet-controller.yaml as a part
> of this series? My initial thought after the bot mentioned it was to do
> that as a separate one (which then also adjust ftgmac100 bindings).

It can be part of this patch series, just make it a patch of its own.

   Andrew
