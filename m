Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068367;
	b=y7u1CVDIqStWjK13VGqMPD9pQO5Vml3Jj7FlqQhuf8Lt0i71r/uLgmAAwDlwxzElR8C7
	 H2N+NLitcDVf/sraM+5jEVwXAuYi33yHIhZjwL9GmVaw6CpBY0SQjz6MP2d4gIgWAZmRw
	 KMYudbqKXWHqFHoSR3QNP71xn8k1mr3x9Rz50yjt1McHGrhefWEOTD39tQglugkKndmJB
	 f+9mt2A4Hq+hIEFnjNjQ4B/cjgrX6KQ53APIbgNRmCYMCp7rLObDbxltPpx/eZDLo00re
	 Z0MJNiXSED4R0axRfUvecRQsqm2L/elBuK6trvuExAe/0WDqR9mZAY5jV5prfc3qN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068367;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5Az5yT74T3lhg2Uaw+0pJWaVz30+ky/yAQuIU9A2JOw=;
	b=WnXOHNFQgBshpy1ySZfOcjOXUaq/+IbouYaVxFex2a0HtNi1AobSsRd6d5FdiiTUkt3x
	 rndCmIyiuo4cZjvCqzD0TjEztaQgBctC4HVUj7Dg0gHDmYVtnQR2ymZCtjbwkT6ZZhkRH
	 HudUy7Bc/NMrSCr1lW8I72LQRiQdtw8rTv+pAd+eiNWkRJvzy6bek/Jay4j23u9FBnaBD
	 UiiGMGjmMIw5UBF6E/UolH4pUsgVh1p2f3KRxCMceCUC2JuPqERq5LDiGlhPdhcMWHsyw
	 vFElG+2tcXM36zjcHyunGlQJdeZ/kkzgZoERu4qTk445KslfEzSK35TD00uhmADDFxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="DaY/7Gg6";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BDB606A336;
	Mon, 30 Nov 2026 19:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BDB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=DaY/7Gg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=5Az5yT74T3lhg2Uaw+0pJWaVz30+ky/yAQuIU9A2JOw=; b=DaY/7Gg61s/hfHtjZ/IcdaLtqF
	WNLc19NgaX7JTG44NqR2SR81ZWxCHcfKAIRV495KoEAY8/pqa6v8XPkrv6K0OoQxPwC0pdVnpPgxq
	2+lSF9Bate2WXA86GvdZvtOIuUxZNqwa7AUZYSaeMjrbYjAUGvdKZSjNhDuJceUv8cQg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY7QE-002Qzs-0d; Mon, 30 Nov 2026 20:52:22 +0100
Date: Mon, 30 Nov 2026 20:52:21 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <c007f9cc-be2d-49d6-ab1b-44fc45b78d25@lunn.ch>
References: <20261130165639.12839-1-jszhang@kernel.org>
 <20261130165639.12839-3-jszhang@kernel.org>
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
In-Reply-To: <20261130165639.12839-3-jszhang@kernel.org>

> +static int syna_dwmac_init(struct device *dev, void *priv)
> +{
> +	struct syna_dwmac *dwmac = priv;
> +	u32 mdio_sel;
> +
> +	/* Only the MAC providing the shared MDIO bus selects its master. */
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;

I think it would be good to have some sort of validation here, that if
both MACs have an available mdio node, the probe of the second one
fails with EINVAL and an error messages.

      Andrew
