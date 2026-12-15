Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362916;
	b=qlmvqqaeGmPAVmDbwDPTUY1dfjaYN4SsJMKHyBHIFV9xDOcwSNV2fmx0tGXrgZEUYhHE
	 hwrO48zbCIdEVtaR0IRzOC3i180hRi885c8DEhlHAmfgvGWXFDxH/J7cw/9bZI2Ly87jm
	 ctmJnvkVTCKbGHJtVFmKSCJWzgTTWI4zkjLjSglfeoTt/+thfrciIS/dIrB4kR8furaN/
	 jNMddb4wIV8hhLiOe5b6/1LtbSmXvXeBD7gzyS75aFj1EQydBwfUvMlXHaw8SOoLxrkga
	 ng5NWTueWYzX4YxleFDRoKhnrjK5wYEYTz87liMMhdyO8kejrFI/bjm51E8wFm5VMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362916;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DAUEPfbxJeyU+agIe6Nvhr6Ai5T8BM2Vnm2e/DEiA+E=;
	b=XljdLISYcZn4w2XJyAVAht2mlIM6gZ8243t5kxYZNijPtiRbA+MwfKQXW4wPxv7pFaWC
	 pXnpLc4WQ3NcTe5c5Zpl2/+92WTOfktt+RanfY1RvslySxJ7utEnHVobubc22i3wSdQkI
	 JAhY29qIjOVmx/R0NxptCxg0e7hWjruuEHpv7fhH4nqvLDL3Hsdu3hAgN0TRvZIye3Ffh
	 wrAVl3q7DxUwHiP5foK91tqlOQPNMC+2PpZR+ebX6YiYDMmbg4yr6itxAyqopOhmg4vOn
	 542JYu2jgf7cRGeDv/u3A2EHpKxO9hTowoQv3baJ/OtK2votRScKViWRZsskXVnNYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=BH0rhod9;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA1B606A31D;
	Tue, 15 Dec 2026 19:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=BH0rhod9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=DAUEPfbxJeyU+agIe6Nvhr6Ai5T8BM2Vnm2e/DEiA+E=; b=BH0rhod9fHhFGcJSCISihRllDw
	7+43mG57ofJHPUr96FxM+HOzsHbMGWQmLQvN/LtBcoV+ixmjdR2fJA5UJ6Mzd3SGQ7ukSpaFDRA77
	jKyOMFGTNIfYWoWMrVKUTdQA6KgNS9YLxeAz1ey74yGpCV17UK/TxguRJQOrPwvEgsVQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdYCG-005LVS-F8; Tue, 15 Dec 2026 20:28:24 +0100
Date: Tue, 15 Dec 2026 20:28:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Conor Dooley <conor@kernel.org>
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
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <f8685bf0-0e88-443e-968d-7097119e8139@lunn.ch>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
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
In-Reply-To: <20261215-hardened-wilt-936ef44e4a49@spud>

> > +  use-ncsi:
> 
> Missing a vendor prefix.

The concept is generic. faraday,ftgmac100 also has it, due to aspeed's
BMC chipsets using the faraday MAC.

It should probably be made generic within the DT bindings, added to
ethernet-controller.yaml.

	Andrew
