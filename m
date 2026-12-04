Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392069;
	b=qLvvEY0p5WSa19yw+EcGFWEDvNr8jHXq06MBoP691sbcumJItwnJjsH921LA/4Hrn+oy
	 yBD4pWVEtz7nAU6BVnVSBfV9HRD10x2IilHSICo+xalbcjTAsNkuYbiWGtmlVTx0i8+ey
	 4QIbSBn3hrGTGd83T5+O4h7KU2b/r1KPIakqtnPNkE4WsETo9vTqP6S6P1Y5VR/h4LJGH
	 Vr80qqjEPT3VIlwHoF08546Ip/H9cxuYRd0oG3tbrwYz8/32sxH7nZyPmVae9TKnUKGTT
	 /BXRvIWTCC2qs6peUw5qnwV8sMwbJA2Ad8eWi7oWQgMN0z4erIBByIq43Q5cDddCo+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392069;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IfTefVtKo++ZZOc/76J0s+2mzhdhztCWpvHe31W1W3o=;
	b=DkIu6Y0rUxR733BLppT5oOSog6XO40Woo3ZfKcXJm59E/Eo1VhaG2jURQhE6sC38eWYb
	 aBv7nxYStG9YLf00UILP/wbEqIAFSYatsA/QMytOPOc/CIaxTrOrBwucZTyagOhFlks6Y
	 ddXNs7FjdpMUVgN1ZxnVVuaNhcvJGnAL98KDnv5OKKaADTAHKGSnH0EwfvHvLHvELytF+
	 JzvT2/y8Kp0P2r5wZBLnaQh/BIOFj9Cz9/jGmdIboxB0tQ7erBQWio7nlL+njaFmMmyjy
	 0k1PvapwR4TOrqdLqKzXsq6tU4hbb12fh6lgJfgEwpI74RgpzcCQkH3Puq7tFdw9uPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw6snWEC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB907606A336;
	Fri,  4 Dec 2026 13:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fw6snWEC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A431F00935;
	Fri,  4 Dec 2026 13:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392069;
	bh=IfTefVtKo++ZZOc/76J0s+2mzhdhztCWpvHe31W1W3o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fw6snWEC2loc92OMnz01CIcgOUC/lqXub+hwJGSTdziBOolosFJwU3bkz9EGsuEP2
	 +zr3rGezA5NLpATeoQzVcfrdPsjLpIT0YMMYSpvjelhWfoa/Oh52HGQXD2FlDpqWRX
	 F86Psu2CQPLY03ONZwes6SJgJ04PxV5dqbIFN/iA7o1FTkioJCIjL1pd/spPcdxxDn
	 i6OEurn9Zg6cF/zbyyCcUV9Dq4w64QttzUXeXFk1mwupsc5vyGIdNfBejJYR7YE8md
	 D7NCDpP8aRcSHF8YNTHzwoA6TbM4g1W1hIFTF7RnCgnxJdkSQZyCVan7uhH+/cV4qx
	 zBAgimwQDr9rA==
Date: Fri, 4 Dec 2026 07:47:47 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Iustin Stolniceanu <iustin.stolniceanu@analog.com>
Cc: Jakub Kicinski <kuba@kernel.org>, linux-kernel@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Ciprian Regus <ciprian.regus@analog.com>,
	Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>, devicetree@vger.kernel.org,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>
Subject: Re: [PATCH net-next v3 6/7] dt-bindings: net: adi,adin1110: Add
 adi,spi-oa-tc6
Message-ID: <179639206673.2768089.12622443179220981880.robh@kernel.org>
References: <20261123115743.29523-1-iustin.stolniceanu@analog.com>
 <20261123115743.29523-7-iustin.stolniceanu@analog.com>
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
In-Reply-To: <20261123115743.29523-7-iustin.stolniceanu@analog.com>


On Mon, 23 Nov 2026 13:57:42 +0200, Iustin Stolniceanu wrote:
> From: Ciprian Regus <ciprian.regus@analog.com>
> 
> The ADIN1110 and ADIN2111 support two SPI host interface protocols:
> the generic SPI protocol and the OPEN Alliance TC6 protocol. The
> protocol is selected by the state of the SPI_CFG1 pin, which the device
> latches when it comes out of reset, together with SPI_CFG0, which
> selects CRC (generic SPI) or protection (OPEN Alliance) mode.
> 
> The protocol is set by the board hardware, so the driver must know it
> in advance. Add a boolean property to describe a device configured for
> the OPEN Alliance TC6 protocol. Without it, the generic SPI protocol is
> assumed, as before.
> 
> adi,spi-crc enables the CRC of the generic SPI protocol, so it is not
> allowed together with adi,spi-oa-tc6. The OPEN Alliance protection mode
> needs no property, as the driver reads it from the PROTE bit in CONFIG0.
> 
> Signed-off-by: Ciprian Regus <ciprian.regus@analog.com>
> Signed-off-by: Iustin Stolniceanu <iustin.stolniceanu@analog.com>
> ---
>  .../devicetree/bindings/net/adi,adin1110.yaml | 20 +++++++++++++++----
>  1 file changed, 16 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

