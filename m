Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376093;
	b=D+Kc0jXfMV7VBoA9aTCnFkQ++eukFHDBUbThvOCXcDBNmo5hMEJfloNxQWUYu0G+c3us
	 xnWKlzf3MX23NYcypsNxcdOePeFKlwC+156MM7SHACgiR8FHy1b7z2TQbjbV6O+6LAUO9
	 YUW6h6i2vc52d3Ukhdk777TTkDZMsoM99UwcpKCiVSHQIZTAmS2+PL9M0aw5IWem1t0Tb
	 o5S5rbWoE1GQ1EjkRC6W/ANVSKDrFRcldpEkC1a6NpUctfNpfL21Jeh/xe0/MH4qirjKX
	 y/lgekRj26LdNwKk2wM14H21RS4e7Zfqz25o0SerNGevBjEwrMGx5H7jrF1zsda/Tzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376093;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KSNJnIp3X7Puk/fZgZ6gZFlswCnGWRTc6YHxzLYpaXI=;
	b=zipL+8YLymnCmwuu5gsC4rm0WaBGbfVqRCBjGJRt3XLsYfJvLMplq0/fuI//XpNw5GXt
	 4BRaLAWjUxT9iDuAFxof9a6TLsUozZxTWOO/lavb689U4QKz8xi4nXqr0sSs+OdXTKRPu
	 hFBxcsDfRWWoAWFOVOMkT09YKa944aCx1TUGQgzoa2k+Cy4hhjWiLgh44hhrUJkABvp0z
	 FJ50re9SUlnZXjFfh1qTE/CHKqEDR/2OhR6rfzN558EoZ2flHnGnnTO4wBrGI14qDtecH
	 Bbc8i0X0kf7vsmsq3Oj+JjbqKKt+T2AAlOjLGUxsHMe4fnrKJy3wuICmvA7MSNEgSMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5WlP7iAn;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BFA606A31D;
	Tue, 15 Dec 2026 23:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46BFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=5WlP7iAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=KSNJnIp3X7Puk/fZgZ6gZFlswCnGWRTc6YHxzLYpaXI=; b=5WlP7iAnCLkeyEa2YsXOkSFOsC
	Fm1q8O1FBO0Bl7hlulWeqj2GYxqX4weTFXeXHh9wsrmLvPjRYdRX3mebUJtz5XPItaTm54oNx9J66
	eosjgCccPbPG58ChXztpMA1U94FlcCSEJgGX9bo6ui5FJUIWDrMZ+PGV6d16x6lygIYQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdbci-005Mek-LR; Wed, 16 Dec 2026 00:07:56 +0100
Date: Wed, 16 Dec 2026 00:07:56 +0100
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
Message-ID: <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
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
In-Reply-To: <18f875f55868396d0849392ec30c5b47@disroot.org>

> Oh yes... i found about this soon after from sashiko review. Clearly i
> shouldn't have blindly trusted myself to spot all build issues without
> compile testing it first. I spent some time yesterday trying to make
> backporting this patch series work on OpenWrt so i can actually build
> instead going back and forth with local files like it was originally.

Ideally, you should be testing net-next. Are there other things
missing from the kernel which stops you running OpenWrt with net-next?

	Andrew
