Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702279;
	b=K/mz6jmOg3HOwmHdJcvEnSjflsE0/jrEoneNtcgbLnqYa76KNh9aEEa+DWbudTc6hVbc
	 JU3ylK3z8DOT2MSIaveKTPRvyY1C6REmPb9ofMU7VGSLGT14G7a130KgI7yHMlNiRiXuo
	 yiSVqqq8A57+rDnZkzOQf31Pz9jsWaVjFh67kiVWzoV8L8beVq7IWTxpa8VVbEC+J5J8Q
	 l6jUs0SVoTIg+1sVpEJUtAew0HJHRrskyNqQWj+TVj+/pUknrQcyCY3vR5/fW4uN62sQ9
	 I9cHmuP1xGEPLm0fhAy3ggC6NZe75zwUl8p2B9yBkzPGxLNKr0/IOR9cN5UUzGbx6+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702279;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=;
	b=uZgWsu/4oJdqQDXj3L8rZj5yQLq4LzGsqbzKeMRP2oa+cvuc8mMQb8rpVcjK3qFodRag
	 ZA9pqqPt+wVJb914FwH/51wuFpu0vnk4ZjSy4rvUrgSzLSCVyHASzhRd8VnT+5BxDI+rA
	 0XuNIr7scTbKeH4aAlGVyxY2hpH87k6fOBcS/YThOfdPV2NZRux0a9qgDKi0vXSE/qjUH
	 Q+lV94zGdjj4BSeoee/TwJ9FpNPvukqVthCqL4Jkqy4drj2uPSi3Un/xtHkVLcQ00Y2qC
	 FXn1TF1cjiqQqKchpk4EeO6u9+UTj+ZlrWg8e9xhwFrL4dS52JkYHdYkdVo4ssT3woA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EE1606A32F;
	Sat, 19 Dec 2026 17:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EE1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Ag1fihgq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=R55EVXyTjPh4Qp3UxCejYr1s7PYB0tDAI9V7s7PChj4=; b=Ag1fihgqbmV85Q+BLcMw242AhZ
	5JItJBWqqZAUMp4+Uzw1QvCrJiggE5FM0K7ySSfELedn4t2FX4bOpJ9WnW1hEu3xhuXh+ErfqWEFB
	/Qc8erlnU6i/w/G59SmbL8s63jmdfFrTL8ZHtnwjFco/c0WFR0pbV3RNTOP+jh+ztR2E=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeyTY-0066ZK-GR; Sat, 19 Dec 2026 18:44:08 +0100
Date: Sat, 19 Dec 2026 18:44:08 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Peter Yin <peteryin.openbmc@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ARM: dts: aspeed: baliisland: add Facebook
 Baliisland BMC
Message-ID: <546834d9-25dc-4ed6-a0ae-2d679e5fa050@lunn.ch>
References: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
 <20261211102821.1874867-3-peteryin.openbmc@gmail.com>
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
In-Reply-To: <20261211102821.1874867-3-peteryin.openbmc@gmail.com>

> +&mac0 {
> +	status = "okay";
> +	pinctrl-names = "default";
> +	/* TX delay is handled by MAC/PCB; RX delay is enabled on RTL8211F PHY */

Could you expand on that:

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

> +	phy-mode = "rgmii-rxid";
> +	max-speed = <1000>;

RGMII is limited to 1000, so while correct, it is pointless.

> +	phy-handle = <&ethphy0>;
> +	pinctrl-0 = <&pinctrl_rgmii1_default>;
> +};

  Andrew
