Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354804;
	b=SJPSCUIsIrxeUO4Ps4bLatYZ81Y7/perU9yqBAFmREo5+VmiTyvzwNdvWp8yv0RxpSbP
	 pp0vNn7V+Y5w/GsHS3EdLGNqm35M9ufA7QFsCv1CgZEOF2bfXvtQTwG4iV3AKEYNNyMIN
	 r7jJJ5t4fpXi04ovQ8KZQjnnbd/6s/SJ9nDrOcGr7Ezwa+p0s8hh0JGv6DD0o9mj3uPfs
	 2/UTNol8J+M4G81QjluYS48l7dd2P7YpzQph72zKZDbCsEgWhd2R2MA+RcOmRxZsuoUkJ
	 cklki5DhVte6ObrbugW7GsyNQPrmSGpCio4ncajtYQcFN7ep3e4B1GR8oQjnAicOsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354804;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=s3nD5ycDXYvg2sN1qJvWNu4WQ3r5sjQUL7Zl2ZJJVUQ=;
	b=xPmPe33x2klPH8v4USh5va43nZwmvm9ATeegrij2tFhcTiGdAk2iG8Dg0puS/gaUPRTv
	 cfNQ9AbW9r2oc/cE4Jq2gcR9bC/9uGIsjGnbwtD/UwokAzdYzrdu70e3b1ySocVLzHO8w
	 VmV+AM6O4pZDb4d4YjvEjLXqpndCBYn4+grB1VBh+n/rIQ+l4zK9CEgKht3FOM5K7uEJi
	 XshuWevuL6dMzRN9fUrLKajyLZIULxHfXX97QmyQuu65I/ZPFa4mBXnXSfbbMSUei5aLA
	 7qKMz1EgV0fhArph8xk9oBDI5WRdVuBlZB/AQ73jahUkpGN0DDMPYElvUMRDcPlzKZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=meih9IPZ;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD6A606A31F;
	Tue, 15 Dec 2026 17:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=meih9IPZ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1D539C08CBF;
	Tue, 15 Dec 2026 17:13:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4BF0C60498;
	Tue, 15 Dec 2026 17:13:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 62866103C1C06;
	Tue, 15 Dec 2026 18:13:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797354796; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=s3nD5ycDXYvg2sN1qJvWNu4WQ3r5sjQUL7Zl2ZJJVUQ=;
	b=meih9IPZzagPqyHtM+AdgSCCm5sB3EXrQzwMqlyzPqnti6JYQ56ZYtzIKN9N7TXzIcp3pP
	/nyTEdnPsyUDT8PAtxjIdowgst9htD0cBfciaUwI0CwxJRE0RE3OZUIPcpGozB1zFLdjbo
	iVHxEaJAohByupn43i+R9lpHBLSIqHn8jjYb4SEh0s76TBnPzHth7LwaCqLVr6vyr9oImY
	3mvsKFIyMr5DimrZjlYhJFSTtG2RUO3BDd0mCe/aV7wTLrjRYlG+aRFmPUXoyLXoP1Eptc
	U7Ehyq2vsNa/b3B8tuTfte4OGTRkAaekvjv9lkWzxRNC+bDt58MeyCghZ/+/9g==
Message-ID: <69183c0a-f326-4f94-ac74-5a91af0f4985@bootlin.com>
Date: Tue, 15 Dec 2026 18:13:02 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v3 4/5] net: ethernet: add HPE GXP UMAC driver
To: Michal Gorlas <michal.gorlas@9elements.com>,
 Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Heiner Kallweit <hkallweit1@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 Georg Hackel <georg.hackel@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-4-8197af91cffb@9elements.com>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-umac-v3-4-8197af91cffb@9elements.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 14:56, Michal Gorlas wrote:
> Add the Ethernet MAC driver for the HPE GXP BMC SoC used in ProLiant
> Gen10/Gen11 servers. The GXP includes two UMAC instances: one for
> dedicated BMC management connected to an external PHY, and one for
> NC-SI communication. The UMAC driver supports:
> 
> - SGMII via internal SGMII PHY modelled as phylink PCS
> - NC-SI support for sideband management through host NIC
> - NAPI with page_pool based RX ring
> - Multicast hash filtering and promiscuous mode
> - Standard ethtool operations
> 
> Co-developed-by: Jean-Marie Verdun <verdun@hpe.com>
> Signed-off-by: Jean-Marie Verdun <verdun@hpe.com>
> Co-developed-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> Signed-off-by: Georg Hackel <georg.hackel@9elements.com>
> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>

I mostly focused on the phylink part that looks good besides a
small nit:

> ---
>  drivers/net/ethernet/Kconfig        |    1 +
>  drivers/net/ethernet/Makefile       |    1 +
>  drivers/net/ethernet/hpe/Kconfig    |   37 +
>  drivers/net/ethernet/hpe/Makefile   |    6 +
>  drivers/net/ethernet/hpe/gxp_umac.c | 1407 +++++++++++++++++++++++++++++++++++
>  drivers/net/ethernet/hpe/gxp_umac.h |  117 +++
>  6 files changed, 1569 insertions(+)

[...]

> +static int umac_open(struct net_device *ndev)
> +{
> +	struct umac_priv *umac = netdev_priv(ndev);
> +	int err;
> +
> +	err = request_irq(ndev->irq, umac_interrupt, 0, ndev->name, ndev);
> +	if (err) {
> +		netdev_err(ndev, "failed to register irq\n");
> +		return err;
> +	}
> +
> +	err = umac_create_page_pool(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	err = umac_alloc_rx_pages(umac);
> +	if (err) {
> +		umac_destroy_page_pool(umac);
> +		free_irq(ndev->irq, ndev);
> +		return err;
> +	}
> +
> +	umac_init_ring_descriptors(ndev);
> +	err = umac_init_hw(ndev);
> +	if (!err && umac->link)
> +		err = umac_set_link(umac);
> +	if (err) {
> +		free_irq(ndev->irq, ndev);
> +		umac_drop_tx(umac);
> +		umac_destroy_page_pool(umac);
> +		return err;
> +	}
> +
> +	napi_enable(&umac->napi);
> +	umac_irq_enable(umac);
> +	napi_schedule(&umac->napi);
> +
> +	netif_start_queue(ndev);
> +
> +	if (!umac->use_ncsi) {
> +		err = phylink_of_phy_connect(umac->phylink,
> +					     umac->pdev->dev.of_node, 0);
> +		if (err)
> +			goto cleanup;
> +		phylink_start(umac->phylink);
> +		return 0;
> +	}
> +
> +	netif_carrier_on(ndev);

If you use phylink, let phylink handle the carrier state, you
should only call that in the non-phylink state.

> +
> +	err = ncsi_start_dev(umac->ncsidev);
> +	if (err) {
> +		netdev_err(ndev, "failed to start ncsi\n");
> +		goto cleanup;
> +	}
> +
> +	return 0;
> +
> +cleanup:
> +	netif_tx_disable(ndev);
> +	netif_carrier_off(ndev);
> +	umac_channel_disable(umac);
> +	napi_disable(&umac->napi);
> +	umac_irq_disable(umac);
> +	free_irq(ndev->irq, ndev);
> +
> +	umac_drop_tx(umac);
> +	umac_destroy_page_pool(umac);
> +
> +	return err;
> +}
Maxime
