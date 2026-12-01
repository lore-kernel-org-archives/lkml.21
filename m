Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163411;
	b=xhuYXabPx92F9KZUueGKSNXk1jgLcB3TcWR+JHb8Pg8PImtj6VRJ9qz2eFLeed3H4csa
	 YTQAxwAIrZit3kXyOcMfTIeHEqWuIlwY6u/oOSC+jbO+yw3Zd/QeSKjTBw1Nrw6h8XG8M
	 XRqM/xUza7R5HzVRiCMyYK7WIDL6OG9aklJPgL+gllNl//KpFqx/beHzZ+HBe8NozPW6w
	 oWwKcRjEJ+j9J0Bb0eLM8qO0I5N/EMFs3UqD4i51CTLhJS3JzU2RSLGIyQmjXHNIm8F09
	 12tAdiGYRwcsROdFl/Dv+D0+RVQIfBMdokk80/UQbbC0LV4bKlXFx7s656Jxr3hpJDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163411;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4zWqPwAxu3ZpLcSs1xEir5qo8JhPx5zMLF92VKJbZO4=;
	b=3nmva4H7MD7ZOKJRn5Vnxa9Xd4TEMNRNaht4BRy1vrQWlfgoGHxxAV84ElysvPHC+KaV
	 ewAOaHSdBho0JpRpg8v57KgHcrLqfNLsA0TGLrF2MMHU0/nbdG2qUZBNJ1ciJlRK8GtBA
	 LxkUZbDT4o1UeTrGvLSukLmBv/6KrFM2NjKK7ulVlVbWO5x5WSGNcRQt/h3XUsEdLIhG7
	 0MMPu4jFycQ6RFwaQ5VzRiiJREfJzJkShxdxOBDDwk77pnas9yhX0INCCHr/H8CwUDX18
	 qfxW3WgDUlfBYtmhX12r+nJCQVZJBZmUOAeeRM54vogZtfwIRiOSbQf0qMQFmBGfPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1coOxAvM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C440606A31A;
	Tue,  1 Dec 2026 22:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C440606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1coOxAvM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=4zWqPwAxu3ZpLcSs1xEir5qo8JhPx5zMLF92VKJbZO4=; b=1coOxAvM7Z55nU/DgHjYyKBbJZ
	47xwcJb6L1jMFZBw2zWMJSal9Et2KuI5l+jsHIgNF4L1ZCJ4Qem6YCe0o8ZITPBT4dsKxZs7SK2od
	d7de39QsFi9xKbsoIdzIKq2utpUT5yR2HUAw5ak6y47czw4w5NG9Yr5jg3idwERz4huU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xYW97-002hOX-CL; Tue, 01 Dec 2026 23:16:21 +0100
Date: Tue, 1 Dec 2026 23:16:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next 3/4] e1000: attach a CE4100 PHY through phylink
Message-ID: <0fce2af1-966b-4130-8325-646afb332961@lunn.ch>
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-3-21e6f1c816a0@telaak.dev>
 <80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.com>
 <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>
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
In-Reply-To: <CAPY4CJ4hsvoPCcRKewzNmLdZr0jY15_tPe-Qcq=Pdc2Xu+H+VQ@mail.gmail.com>

On Tue, Dec 01, 2026 at 04:32:14AM -0500, Joseph Telaak wrote:
> Hi Maxime,
> 
> On 12/1/26, Maxime Chevallier wrote:
> > Nothing mandates that the PHY you've attached to the MAC is driven by the
> > MAC's mdio bus. If you have an "mdio" node, register the bus and that's it
> > no ?
> 
> Right, the PHY can be on any bus. The one limit I would keep is
> registering it only with a fixed-link or phy-handle. Without either,
> e1000 still drives the MDIO registers itself, and the bus would have a
> second user. Does that sound right to you?

Normally you just register the mdio bus. It does not matter if there
is a fixed-phy, or a phy-handle. The hardware exists, so lets drive
it. It could be some other MAC has a phy-handle pointing to a device
on this bus. Or there is as switch on this MDIO bus, but the conduit
interface is some other MAC.

In general, register the building blocks, and then leave DT to
assemble those blocks in the shape of the hardware.

	 Andrew
