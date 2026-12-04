Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410908;
	b=TFakuYu6uku5nSylj5D5+R8Tuxkyp1z9qYUvTSJIOwtXqPHlw4ynwe7BplnfUc9wvXff
	 IvNG63E22vN6QTwK4VJlXmo0a7zI0IvLiLQFMFPEPmssWN7cjaAZ03RDQEokhbJKBI+JY
	 SQ6g63g/jWfVPlcyEx/JVC88dfdUbbYggzWTQwU7io/qCRaK05BqBmfam1xwEk8paSfqB
	 XeK/c+4AffKClQi3m49+xLTr63a416I4ErCE2Z/AUpTtHFAnfayPUtLeAZ7gp4x7rwN33
	 +D0ZtjE2QNWoKYBx7H1cCIDQFRYvKB0L9PTg/Rba4ASERH00StpONsKyFC0DnIEws9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410908;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8nXwX3mqGOzx/1oqBqdZcj/YJHwuAbZrKnBOmsi4XJg=;
	b=E6XVrX9YagE+gGohJ846sJeAyFNQgFMv3yhh5J1eiu9+unlBXLWOvvU/g8tG/S4lgnqa
	 7umiSgA/EC+KtUJ3dLJOvDqhvniud+wyZdTsWI6yp5M6MjHezoYkO/dU37R79S33vSUV4
	 2Ou2zcIOhcLuAm1+sUrArBlOF8V28adgCzp/ZbTNEWi4faVPgKtOqZF5WyB6VJr6ZmeMv
	 cPM6EULNqk09qb/h/0stPuGAGqas0XOMJ+JZXmVAVW4KwFFCMbi5B/u8nspkDKRMM8fIR
	 GdLzciP5+0chCOSBHrPCyvQtLgQv4aphhnrqRtHfpu/Gi7TwzaZw70dlghSAiVPW92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FLB2uIG7;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2753606A32D;
	Fri,  4 Dec 2026 19:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2753606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FLB2uIG7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=8nXwX3mqGOzx/1oqBqdZcj/YJHwuAbZrKnBOmsi4XJg=; b=FLB2uIG7N2i+ub6dPZIbN4mK6w
	yz+eAbLbLkCfjmfCvLrFBA3O60MI8iQRXARBQRNBC5eJGJxuzW6aimaknolaUaamUtUgKDRMdjRuP
	nGK5taR2QqLC5R9p+2xU2if3dGgk6EtlFYYKCigUZ+9uSxxAecnGnydWuju5xulrvfag=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZYXE-003IAr-JT; Fri, 04 Dec 2026 20:01:32 +0100
Date: Fri, 4 Dec 2026 20:01:32 +0100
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
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v5 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <3d4433fb-b9a7-4f1c-ade1-374efe73e350@lunn.ch>
References: <20261204152836.31432-1-jszhang@kernel.org>
 <20261204152836.31432-3-jszhang@kernel.org>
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
In-Reply-To: <20261204152836.31432-3-jszhang@kernel.org>

> +/* Only one MAC can provide the shared external MDIO bus. */
> +static unsigned long syna_mdio_claimed;
> +
> +static void syna_dwmac_release_mdio(void *data)
> +{
> +	clear_bit(0, &syna_mdio_claimed);
> +}
> +
> +static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
> +{
> +	if (!dwmac->plat->mdio_node ||
> +	    !of_device_is_available(dwmac->plat->mdio_node))
> +		return 0;
> +
> +	if (test_and_set_bit(0, &syna_mdio_claimed))
> +		return dev_err_probe(dwmac->dev, -EINVAL,
> +				     "Shared MDIO bus already claimed\n");

Much simpler. Thanks.

I've seen the LLM review bot mention code like this recently needing
barriers. Lets see what it says. But:

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
