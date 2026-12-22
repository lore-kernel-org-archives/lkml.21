Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934845;
	b=K2Xt5cKWOjJ8ZdOIjwn4umISQR+dCWbrOTPjeMvAqTOENgJIJNAU8Eh5Cj1erUVRJ4TP
	 /Tb/ZzvwbP1m2t9z3MfUVLA6O86Z78MFL1J0MvuOwef5Bky6cC9LU0MBZ70zFkkYusDAu
	 U3VuBDWkFL8iTgyA1XR597wm/wHC3lC8NIbDMvlxC1Q/ZlZvxnsSZVsbzZSqtqd6m8iwx
	 QspStb+kbGXEMdC9SSBq2hNbjGU9xGpT9hlspUgrpzsQ8YY5FMvKxrGUGSEdltIWGua4Z
	 AKVEgtqTIfXqMeietPKAsv2YOffRVKbg5iHHhsE96zuzc/03Y+DGdX8MOQ8qBcx0E0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934845;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hLPKkTalqkWxJuFKfpF/kUKZCzlr/1GCfYqDOtbtia0=;
	b=WDdyj6ipN7g/64+GJvko0hXemt3bYWPEkufaJNNYBlmrPW/LT3nQWzOVEqoE5O+NVQ39
	 bPe+VpG4w+Qzj0baVMQqIvtbxedgS8n8toVLSHF+QrhNiGMte6HslWpRHa9rCxEah8WdN
	 XHv8xqvr1uQmS+6B4PpiAVs9cuG4ds2rBGw4ynbn1EZ6yRsL53df+lplznBVc5FaA6hg9
	 Q5oYMZILBAq0zK6p7qeNGg/toaCO0DYt9g7j/ZLA4NOFkXg60NqZbCP2OjuaIl+0xS4t0
	 Ze1tKSBl03H05Hi3ZEZA7klubiNtVb8rKK2ht4wHu3GTpQNZUiASBVVbJXNPEvAVTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sLUD+KMH;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63AA606A334;
	Tue, 22 Dec 2026 10:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D63AA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sLUD+KMH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=hLPKkTalqkWxJuFKfpF/kUKZCzlr/1GCfYqDOtbtia0=; b=sLUD+KMHfzTG3bequeS0dD3ZCU
	4HKv2Sg4yyl17X0aPp9nb3HfvRITkIU+H4gAGsIjOJ0ooEJmqwNdUUEc7+LlvtOYGvIojo9biTcdg
	JefaDQir/4J22py2GdawGn2OWdz0UG6srYcDFOAjjIDHY1UBluGOXS8x2lUPC+vQ4Fq0=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfwyo-006Xug-KY; Tue, 22 Dec 2026 11:20:26 +0100
Date: Tue, 22 Dec 2026 11:20:26 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: netdev-bot+sashiko@kernel.org, verdun@hpe.com, nick.hawkins@hpe.com,
	p.zabel@pengutronix.de, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	hkallweit1@gmail.com, ratbert@faraday-tech.com,
	marcello.bauer@9elements.com, linux@armlinux.org.uk,
	tan.siewert@9elements.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	georg.hackel@9elements.com
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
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
In-Reply-To: <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>

> > [Severity: Medium]
> > How would this binding describe a board that uses only the dedicated-PHY
> > UMAC and has no NC-SI wiring?
> 
> Already answered in the previous revision, there exists no such board.

The review bot tends to consider what is possible, and is not limited
to what has been done so far. Are there BMCs without NC-SI? Would the
magic smoke escape from this BMC is such a board were to be built?

> > The PCS for the PHY-connected UMAC can only be described as an
> > ethernet-pcs@N child of the other UMAC's mdio subnode. The MDIO bus has no
> > node of its own.
> >
> > The if/else above also requires every enabled UMAC node to either set
> > use-ncsi or provide phy-mode, phy-handle and pcs-handle.
> >
> > Suppose such a board sets status = "disabled" on ethernet@c0005000. Its
> > mdio child and int_pcs0 are then never populated.
> 
> *If* such board would exists then, this assumption makes sense. I believe that
> I have described in cover that this layout is a consequence of the "weirdness"
> of hardware design, i.e. the internal SGMII PCS instances are both reachable
> only through the MDIO controller of the second UMAC block. 

I'm not unhappy with this, there are some FEC based systems which have
two MACs sharing one MDIO bus etc.

But what i think it wants is something like having the MDIO bus as a
totally independent device, so it can be instantiated without the
MAC. All Linux requires is a phandle pointing to the PCS or PHY. It
does not care how the MDIO bus was instantiated. That could give you a
cleaner architecture for the oddness of the hardware.

The LLM does not keep context from one review to another. So don't be
surprised if it brings the same points up again and again. You can
however extend the commit message, to try to give it more information,
to avoid the comments. It is just a tool, so don't get
upset/frustrated by it.

	Andrew
