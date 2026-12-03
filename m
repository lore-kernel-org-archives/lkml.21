Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302468;
	b=pNtWQcX2yyjTEO/3IJ0C65dZgugbqtikcI2xRRCq9IBFBysulecUkiYRQS1y5OwhC9gK
	 +v1Ov44qo4yEqnOonG6Dh44qyZO5ht7sb86kWlTPt1Ol+bDVn7p8VvplYYWOFuBLBwOG/
	 XOqDhXcIlRGys3KaENDmSRxaq5sgaE97oGW7DQDsPe+NEwnJTNoWQvwC1qO4yCNan9ZHy
	 bdagJxLTGqXM9z0bje/xz4j8WzdVtTQEtYTRM692XugpsIjWB8sYk7I+Pc1qzfaNnaf+w
	 OZpfUgSj6nJJI2JsidUyHCdIY//3lg66wiWgkqot5E/FFWP1miCWC037ygoKIh7Lppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302468;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Rd7yx3lK07QFJgypMHz0q06cdkYGFC56cpZOWAEwdiU=;
	b=OWKrh5P3J/EPp+BhwQGxuPchf4cfQCTTmoVbj1gZezNF6nqS+vY/3uhSnDN3m2yuQB10
	 w/TCIGYEyysoq2DlqvveiwuVMSZV9FifW7Yk5DwFJUjHESVWEcJYvKYrt6riP9xy15ajZ
	 zo0/umHRrPkxI4eM9/WLzj/xaAUweniMyftzJ4VfoDxG1G00UdjZbEwCGCZ1wkE443l8R
	 kIwV1kVEOSpuhIHxm/UlOPgDWJYjkKnAXFJFlitIEnhtRUpii0kmVgLYJGcrLGzMqN0BV
	 YYdEdRYMGOtviQIwLTUYKtaoOZzqKOUAJ6GLNwfFBdUSBFL02xbOOnMFplUvgLiZavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YkSNIjCs;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD1B606A32C;
	Thu,  3 Dec 2026 12:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD1B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=YkSNIjCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Rd7yx3lK07QFJgypMHz0q06cdkYGFC56cpZOWAEwdiU=; b=YkSNIjCsrm6rCMQb2RXsCaQZBp
	EsP+jltxjzeMVYvGeOtvHKuRAgURWOUfQlLwkSjLkCmQXFo/tIBZa0nb74YqKlSqAnAYPYXl2POgF
	iEjyc9MSwA1d2XbMb8LdnooGuDflWP9+IshHfolUuE2+qhKB3h/tvSza+8ZaugGPXhFI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZ6KE-0031cS-7q; Thu, 03 Dec 2026 13:54:14 +0100
Date: Thu, 3 Dec 2026 13:54:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: muhammad.nazim.amirul.nazle.asmade@altera.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: dwmac-socfpga: Add support
 for Agilex5 TSN GMAC with FPGA converter
Message-ID: <00ad16f9-7460-4473-8073-3bd09fb4ee03@lunn.ch>
References: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
 <20261203050900.32211-3-muhammad.nazim.amirul.nazle.asmade@altera.com>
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
In-Reply-To: <20261203050900.32211-3-muhammad.nazim.amirul.nazle.asmade@altera.com>

> +static void socfpga_agilex5_tsn_gmac_setup_plat_dat(struct socfpga_dwmac *dwmac)
> +{
> +	struct plat_stmmacenet_data *plat_dat = dwmac->plat_dat;
> +
> +	socfpga_agilex5_setup_plat_dat(dwmac);
> +
> +	/* The FPGA GMII-to-RGMII converter is only in the RGMII path. It
> +	 * presents GMII to the MAC and adds both RGMII delays, so only
> +	 * phy-mode "rgmii-id" describes the board correctly.
> +	 */
> +	if (!phy_interface_mode_is_rgmii(plat_dat->phy_interface))
> +		return;

Maybe add another check here. If it is one of the four rgmii but not
RGMII_ID, you know it will not work, so can return EINVAL.

	Andrew
