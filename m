Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428009;
	b=cZbo/t79eA8xBQrjAnmGj0ME9sK0Rv6h2Ah961Aqj2Ksf9eoAWxuocNEVzdXKBXkuvJI
	 JZSWUhps4Pa0WCqKxAGu2L7jYY/1Ys1zv2dQWwxU7VeefiMsZhGEEQtoFmjtwSpAIKzi0
	 4p7yeIptBIsCLFcT+vfigAXaJ9P419naoNGrjwy5NwWz1dByLdRswp4oopTAcQ4tJEb1r
	 avITnjcYf3inXcNBgbnVoJhk420KFFvlggW70J6uUIyGlJc5zeHANqPEqed3cPq1J/MNS
	 ncpbXYFvVPuCXJtrcwA89L6PXJlJrbwBXK/gQS8ec0kV++G37B8UetpMDbtTSM8r/8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428009;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=d60Kv1Oniivt2tpMlBep6HnNAlRRrtac/WZ5WjMuhmA=;
	b=scWfGFiD4rprrhTizqWEFu4dUGIsJ0/4x4IgWlq4/K+nrWhkmb3m9HPtQSUNKI6h4Vzt
	 1yDd4BBOf2dGq/1eBgTHkO8WDMVgc3gdR9yAXsj4pA+qk9V4Yiuq7rtVraymj2T60nKyc
	 3SmamVegeql4r+Y+mdKgacUmcSf0k8I9WaDdf1hqz4keZClFR/38V/82xzUWFsywtXKuB
	 9mOrELX4jFLGdMJATH9tHXt4/qsmlZ0+q99by24RMp9meK3pbQCWOO3dfXHuFr5EmUD1U
	 OabPXXM/0JdhRJ28e3cqDySnr0Jy4W6Q8rscaVlol9+Ts4JfjIBzbv5psUrMLwt0HBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=scnBXLRg;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AF4606A31D;
	Wed, 16 Dec 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=scnBXLRg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=d60Kv1Oniivt2tpMlBep6HnNAlRRrtac/WZ5WjMuhmA=; b=scnBXLRgpTft8haeMB/nEqXJzg
	5EkcRFJZUYATbDA2vOZygP2+F0oRbJe0j24pT3hU+1qeP23gkCFz528515sAR8ePKSKPGCE3e7+5h
	h5uMg0KoFnRQr+J7s5824bwCDbsg07VL6h6882+BlIg9nSIjjv4vUS+ED8zcO1rPNmCo=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdp89-005Us0-8B; Wed, 16 Dec 2026 14:33:17 +0100
Date: Wed, 16 Dec 2026 14:33:17 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v7 3/3] net: phy: acx00: report receive
 statistics
Message-ID: <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com>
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
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com>

> +static int __acx00_ephy_update_stats(struct phy_device *phydev)
> +{
> +	struct acx00_ephy_priv *priv = phydev->priv;
> +	u32 counts[ACX00_NUM_STATS];
> +	ktime_t start;
> +	ktime_t now;
> +	int oldpage;
> +	int valid;
> +	int i;
> +
> +	lockdep_assert_held(&priv->state_lock);
> +
> +	if (!priv->stats_active)
> +		return 0;
> +
> +	start = ktime_get_boottime();
> +	oldpage = phy_select_page(phydev, ACX00_PAGE_9);
> +	if (oldpage < 0)
> +		return phy_restore_page(phydev, oldpage, oldpage);

I guess this is LLM induced. You should consider that
phy_select_page() either works, or it does not. In general in Linux,
if a function fails, it should clean up before returning. So either
the new page is selected, or the old page is selected and there is an
error. Just return the error.

The LLM currently does not understand fatal errors, there is no
recovery, the hardware is dead, which if phy_select_page() fails is
what has happened.

In general, don't make the code more complex trying to read with
phy/mdio read/write errors. If it happens, the hardware is dead, there
is nothing you can do other than return the error.

>  {
>  	lockdep_assert_held(&priv->state_lock);
>  
> +	/* Even a failed power-off can have reset the hardware counter. */
> +	priv->stats_active = false;
> +	priv->stats_valid = 0;

How can a power off fail, in a non fatal way?

	Andrew
