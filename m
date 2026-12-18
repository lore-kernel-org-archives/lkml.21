Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588838;
	b=3a5cj4lCoOL9W6utHWCIiIxS3Ekm67/ZBX5PJM1mjKbLcIPJ/0mRIDgWbvp5hIXc9msX
	 bqfsvCrDynbn9UjlWwJuc8oJtsMYPdHDQuKCWUYRacp8Ps5dAJZ9KaDkR89CQagDplvff
	 yLR50k6O6pFHO8WhM73vwHcJtFD1Fn036hWmOXeJfpg8P41iZTypjRp5cnr4JvjM2k1KQ
	 +833KrfGsBC7UM+C3m6XwJnE4bN/PZC/0iefXLnLe3lP1l0D21s9QUZBkQJS5Gw3Hn08u
	 in8JhUDDrNoaDZq4MWpVlVdx/mLRGZpe2JZTsHeLJhtCh+pAzMC44SliO91xC94eQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588838;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=OzSG7F6SfCvpXhQ+oncZP1/TftPrld3QLpHQqSF9o4k=;
	b=xqq+m3D2BXMyroj/c+RArU8c4M35E+F2zuEmZ+4lUawxDWUkxjeGVPMoMmhvuqUo37uG
	 uQI5DMKZ1MW0JoQYJzdeU3pM2SAJinwd+7++C3BM9byup0T1CRqfPhVGm3/Jo9CHDVMVQ
	 b28WccERH/RYP/1sqY6GnQxtZiu5BhjvSzbUJkGzTMZs3XxqVHHqMiOCMN9HqeskDKUQb
	 kkd6mvSqbR66JejzsqTwRWQfyIunwLy3c1c1NryfCmXDtXL3MWdEMUVX4233kR+g/S3kF
	 PydS28MRK9py82Ky6JVFDt+gB9etXTfyjBv6sbnKH7ZjIVh8GbdHG7FG0ng5l9CAGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="tcw/B2Ul";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB7C606A32E;
	Fri, 18 Dec 2026 10:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB7C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=tcw/B2Ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=OzSG7F6SfCvpXhQ+oncZP1/TftPrld3QLpHQqSF9o4k=; b=tcw/B2UlreBt7u2D24uXwqVX4o
	VC8ZPERfaHZDJNVDJgaFJfQptQgurAP7uz2rS6nn2emmRB5sZR8SX7gZh6QCQPEEE+D0Yy9weCLBF
	FytIrO9ZT/wcrfkmFnX9vsttThRW5iAttiPi9Yzd6s+/iQzb7C5Gr1H6LS3AV6WK3iTM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeUy4-005rtw-Sn; Fri, 18 Dec 2026 11:13:40 +0100
Date: Fri, 18 Dec 2026 11:13:40 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	Georg Hackel <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
Message-ID: <3aa94eb9-14c9-426b-93dd-518b8c2dae88@lunn.ch>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-5-5b09ed224277@9elements.com>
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
In-Reply-To: <20261217-umac-v4-5-5b09ed224277@9elements.com>

> +	umac->phylink = phylink_create(&umac->phylink_config,
> +				       of_fwnode_handle(np), umac->phy_mode,
> +				       &umac_phylink_ops);
> +
> +	if (IS_ERR(umac->phylink)) {
> +		err = PTR_ERR(umac->phylink);
> +		umac->phylink = NULL;
> +		umac_cleanup_phys(umac);
> +		return err;
> +	}
> +
> +	if (umac->use_ncsi) {
> +		err = phylink_set_fixed_link(umac->phylink, &state);

With a fixed-link node in DT, you don't need this. phylink_create()
will parse it.

     Andrew
