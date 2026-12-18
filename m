Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591517;
	b=4BFiJOQI3CyONXTWQLDMBa6lpoiA4MervHEWAd6aSf4aGOi1B1lcY4VdeMdIgK17Vf3b
	 5v7X5nEu66g+bEAvJYwIKhvzqHESlbsCT1g0df7HUagq7DDV9lOPEMb9bK9sdPnKQ4RsI
	 Yo4JFfJFxhe/HtDP5BTxx36eEYR6tuANnU2RPSC16U8GACe7/OC+gMtuLx/32rPGmF4O9
	 2jm6XBrOOSFTJP1MUzIN53gMJRLM0pZUr8K+OnzSYmcw77HmapQMFabID3slisGpdsXbE
	 LhpnALHlM05pYRKJs2dfh4YT36PVpUKeepM49kN3DN4AGdc7Wt/Km7+nFDfm813VDtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591517;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dGSnJDtv0mw09BXMD+e4noBkSBBZ1nDryLx2VUnhBeI=;
	b=LdaBVq0LdSVxVpdBS3AAn5TdZB0zPydEjo2VmdRZbFOgcmYGM+/eTJ+q1bExubPhtzYU
	 PmBgohSlF1FCbkDVJGke6Mv00QtHIUjPGSZ2AfQxldLctUx2trr1DcBFhWzIYDlioowcL
	 6Biua/8s7pw/oWrvPdmMrwf6lydePmta9WWIYpbRdAiJRqGsE7bQ+Mw8y66TYaE74mohz
	 WFDwzHvKBWwgaD5PFWU9rCLs3UVA8A6NBgXmUSDAtqwKAwP6nXfpAk2gpDyHBzLWExsCa
	 gE03FH5uDdN3yOlyFQZSHaUNMzgfv54QIJLFAPJ3SwUA3ZRae+AGClTu938qmWIPdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="CDPA/I5+";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C387F606A32D;
	Fri, 18 Dec 2026 10:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C387F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=CDPA/I5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dGSnJDtv0mw09BXMD+e4noBkSBBZ1nDryLx2VUnhBeI=; b=CDPA/I5+mquVCbAFDItrwuWw1e
	g8u2fIv+TSscoSgMDE1Uhbo0eKRLvX/HUw6tGMdEfz5C7pbuQF/WnT/4ZoDH1PilwAf7+NyWIcHQe
	Z8V5l2/3kl4p1UQzbRIzc6ayTcocm2YqoFjcRPyWpyGNIffQP5uo9+YUURt4DLh1Jk9Y=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeVfH-005sO4-TF; Fri, 18 Dec 2026 11:58:19 +0100
Date: Fri, 18 Dec 2026 11:58:19 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alex Elder <elder@riscstar.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, hkallweit1@gmail.com,
	linux@armlinux.org.uk, richardcochran@gmail.com,
	p.zabel@pengutronix.de, peppe.cavallaro@st.com,
	joabreu@synopsys.com, mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com, daniel@riscstar.com,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
Message-ID: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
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
In-Reply-To: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>

> Anyway, should I simply omit specifying what's supported in *our*
> binding and just inherit phy-mode from "snps,dwmac.yaml"?

Seems reasonable. Make the C code fail the probe if an unsupported
value is found.
 
> Otherwise, I think something more like this:
> 
>     phy-mode:
>       enum:
>         - 10gbase-r
>         - usxgmii
>         - 2500base-x
>         - sgmii
>         - rgmii
> 
> (Should the rgmii option be constrained somehow?)

Can your support all four rgmii modes? Or does this MAC have hard
coded delays you cannot turn off?

https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

      Andrew
