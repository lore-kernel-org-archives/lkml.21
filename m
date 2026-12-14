Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271994;
	b=bxu5LeRkSpLBWIDzpHd78LCOcbN37Dwc6TYeQ4hB+y3LkCIeQ0nRQmqeE+wu0GM5zBBf
	 91ryRhmOMSESB1KxQYRcuS+/sg4JJN69PCIQrNyiJ92EqixPRha+uMPwJx9VOTCpryLg4
	 v3/L9DlKwzqpbIivJr58+e6WBNCsjGxcNPhyLF7m6DoM89T1Fz9Cf+R8o6JQCrw6VEm8P
	 OFZeK2Xy7mSLFVHc6qy/V78RbYkNPSU446+VbcVf2wIOqlwdgi6JgGo+iEYQhZpw0zdMs
	 nnxZdqACtA0FBX12cYAeeCk2w/joawDYy7IlbO/vfZEmuNP9JLgZs5SAogeF5ZnH3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271994;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=C3GlT4t3PfiTS3hEoEq2pallLomN7SRo3Ne7RuAjzFU=;
	b=fjqx9tjoCRaOWD1Xh1zLh4q9JaTM76Pc8BOXtRknEQJwm3rkIuTF/X0ANLlJcwLDCQ7H
	 XqpbsD46K2j3TEg5LebV1ygsmuvP1qJxI82vnosqYWeon8ZIox+mabz0NDswDpy9TMJcC
	 VL0HG6silKKlL0KGoUm/y/m3UKVXCXJoI7X2fxE5l7YXG5qLt+6GDOVAQwbj3X0FtWBDF
	 1u2JpGKeDV/kquDC+XaTLC8+w3h1KZ5hEi6Aeu3ehCBO9uaPx4wajmST3CaUVDiUkU/RD
	 9PjFiJMgvU4NcTr4fwfboi4uWeOZrtWes6+QUqvYvUEu7sqwP3k0jPFDtitSRcOFxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cVgKJZMa;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A4A606A31D;
	Mon, 14 Dec 2026 18:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=cVgKJZMa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Transfer-Encoding:Content-Disposition:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:From:
	Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Content-Disposition:
	In-Reply-To:References; bh=C3GlT4t3PfiTS3hEoEq2pallLomN7SRo3Ne7RuAjzFU=; b=cV
	gKJZMaINs32d0mAAeXDtc5noRNMjhWd7dHNWswVkvOyu/Por2G9eXPZxGe1LcSjolW8lQGbzty5Ny
	jZ8Wzcpp6EcKfDhuGuppApOdqNAdNmEKw3seW3OFYLGhvFA/vI0yzgxT3lPcKrnXetn6qpChGymKq
	3RSIFNIdlb4iAGo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdAXo-0058UJ-0f; Mon, 14 Dec 2026 19:13:04 +0100
Date: Mon, 14 Dec 2026 19:13:04 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rustam Adilov <adilov@disroot.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support
 for RTL9607C tag variant
Message-ID: <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213174812.54542-2-adilov@disroot.org>

On Sun, Dec 13, 2026 at 10:47:12PM +0500, Rustam Adilov wrote:
> The RTL9607C family of SoCs have an embedded switch that utilizes
> the same Realtek CPU Tag protocol 4 with 8 bytes in size but have
> a bit different of a layout. And that layout is also different for
> TX versus RX sides and introduces new fields not seen by RTL8_4.
> 
> The fields PORT, RX_PORTMASK, PRI, PRI_EN, KEEP, LEARN_DIS, PSEL
> share the same semantics as in RTL8_4 tag. The REASON is the same
> 8 bit field at byte 3 but numbering seem to be very different.
> 
> Add basic necessities for this cpu tag variant to function.
> 
> Tested-by: Taiga Ogawa <zectaiga@gmail.com>
> Signed-off-by: Rustam Adilov <adilov@disroot.org>

This has some build problems:

> +	if (unlikely(proto != RTL8_4_PROTOCOL_RTL9607C)) {

../net/dsa/tag_rtl8_4.c:365:31: error: ‘RTL8_4_PROTOCOL_RTL9607C’ undeclared (first use in this function); did you mean ‘RTL8_4_PROTOCOL_RTL8365MB’?

	Andrew
