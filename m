Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702512;
	b=zZIDqW7J7tP84F8H6YSVwOtqaiXWGYGSYmSM+yx2bCUtPNWRl6Ew8oJc/rAo1wKmyfN/
	 cG+00FCQZXNOULgLqZfb7G01l/lnYULyqDdZqDk4vgMIH7Voxn9woS5egMMJLoZnnYKyD
	 I2icfbqHi16Sq0pDDy/DG8AdDZgXqK3DitcAuGrUb2/5pR55L0ZMX90d2XONun056zZLV
	 qsSBudz1XvNRm79TKZUKlx6efrpI3PYIN7rab35UvoKyb3zuQJljcF2YR6L6w8cveRcQC
	 VVGqURH1e5x/XhLZobpmToInBHKQtvYsyp6xRGDvkb3oOrE2GW6ZYOZvy+LQhQiNEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702512;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yFi2T8KQ1fhGHvDGrzbMHQYGLVktuDSjLCSVPs94LL4=;
	b=g+BkCBEZKKc3QGQX+p3/3+oqNsQwDQ1WXdatsN3YCLuXKu6tFixyXKW0WQI3RejQtGx0
	 Eu6Pr618jenOEe4MGCAUbLiqC+olrXyzRmHEQL0+62dN4Lgb7YQgdvGk+sBmZKmLZQdjl
	 qxwfR92jwR7gVpKwip3cc4RJGr+XsDgj+w5lOSwpP2nIe6Xz9gDpJUlsAAbWXWyMpJxqu
	 Zbp7ul6H7PA2mcXJ4OGoH6ecR4Hb0LOIf6m9orbQBoP/tnkjRSxL8DC+LWiGhy+R56zFg
	 G7a155i818t6dsFKvXnSpOAAyYxFOVVTujjuKYAaWvEqJ2N+FNksigC9XRLzon9HmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=M9wjI14t;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F020E606A32F;
	Sat, 19 Dec 2026 17:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F020E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=M9wjI14t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=yFi2T8KQ1fhGHvDGrzbMHQYGLVktuDSjLCSVPs94LL4=; b=M9wjI14tJmoCeOmbVAUIXDkaEE
	yGw/Pk3cXLaKnJZ3mdLHOOOdtUas/isWp1HxgqJrlKBiwNbVaXI2TDx3QdZKu+j2I2wEujrA3QxYk
	DPa3+w8TnfjTheeXMQTdqej6glpzhRDgjihxLWTfEabaVdNwrF0JWO0Vk8CBxapyUcZY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeyXj-0066aj-2L; Sat, 19 Dec 2026 18:48:27 +0100
Date: Sat, 19 Dec 2026 18:48:27 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike
 BeikeYun P1
Message-ID: <960cf106-46b5-46a0-9be2-92dbdaff4bcf@lunn.ch>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
 <20261212082629.81478-4-jerrysteve1101@gmail.com>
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
In-Reply-To: <20261212082629.81478-4-jerrysteve1101@gmail.com>

> +&gmac2io {
> +	assigned-clocks = <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
> +	assigned-clock-parents = <&gmac_clkin>, <&gmac_clkin>;
> +	clock_in_out = "input";
> +	phy-handle = <&rtl8211f>;
> +	phy-supply = <&vccio_3v3>;
> +	/* TX and RX delays are applied by the MAC, see tx_delay/rx_delay. */
> +	phy-mode = "rgmii";

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287


> +	pinctrl-names = "default";
> +	pinctrl-0 = <&rgmiim1_pins>;
> +	tx_delay = <0x26>;
> +	rx_delay = <0x11>;

Try removing these two properties and use rgmii-id.

	Andrew
