Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587925;
	b=MA3xmnX540yBrROo8QQYMx4QTBzsbakCFPYYkJvhEz6QeBROKqDslEoVsqABq2aZFSkk
	 +9RykzLXju/T0GvEoZyPl+By26vhUBgGkzGi6NRe8bTSuvb7FHRwzTL9zbpkt5gBquW3p
	 szmgNLTXU3NlCtMP8KH83oNczGpqhIPYyhKFWkCIrwEy8Pe/mVvPKGPWEpMUtUkHcJXdN
	 qzo3vWSAnhiJb/xg9x5Kcr3gJ25MdmKJYFBmLv6l0R6g/wLSSwXibIilMp7D9nVRgLR7i
	 00B/rGmm9H1ot3XuQ9RDY2BmQFiC3XLjyzolJ1szaty8LsyX5OQcWC3lWf5XTXj85Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587925;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pqU/toqY6XUzhCUkzVpZsaBnFa7ihBrEXicfV5NLQGs=;
	b=TM910QBy8YWc7+hPm3feYkCifxkY+BVKVt5djy16P0ey2YgSu2YVmiiqN6wQPLkwyq7L
	 6WFTepyGIb8ajEv/4CnpUMHut7B9KoxXLg9vgz6QGOU6lHSSYKgkllV+kv8cnR7NeZv/J
	 smFeUJWDMaZJBmQ3ac1LH/7b2McR7OSn2Nf3u7nyKzwQ4LUA7b4ZSzRpL1PFxQOXA0i49
	 zlc6ztYKuCbYZnrSIkuhciwIXrn5Yb+cx80h8TAntx1WqnpA57Ww/qyZuBskQTzjmuwY/
	 eDfGyEw96H3oSAhFHTR+KCeUq9gidFkVW+V6PxZ5eve4sXdnlynwBshjLHm9O0zINoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vdzJdMKG;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4737606A32D;
	Fri, 18 Dec 2026 09:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4737606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vdzJdMKG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=pqU/toqY6XUzhCUkzVpZsaBnFa7ihBrEXicfV5NLQGs=; b=vdzJdMKGxKsYJUYg7H4Tt2MfHd
	5MmykTh1fKtffIKI/5X5v9gAEP6jJLgTblXbaMlWjGTfz6EfoBy4QnckNYJ2I6S+oCpoBxrhRgXFo
	DHNyM5vrgx3fv5BhB7a3MEIZH3ym9g/U1nH37ApPB/YieCJ8k+dlXhTz1tZVAwwOtwls=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xeUjI-005rig-Gr; Fri, 18 Dec 2026 10:58:24 +0100
Date: Fri, 18 Dec 2026 10:58:24 +0100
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
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 3/6] dt-bindings: net: ethernet-controller:
 Add use-ncsi
Message-ID: <adb31403-048b-4c32-843f-f0e66797e63a@lunn.ch>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-3-5b09ed224277@9elements.com>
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
In-Reply-To: <20261217-umac-v4-3-5b09ed224277@9elements.com>

On Thu, Dec 17, 2026 at 06:23:38PM +0100, Michal Gorlas wrote:
> The use-ncsi property is used by faraday,ftgmac100. Add it
> to ethernet-controller so that future bindings do not have
> to redefine it, and drop its definition from faraday,ftgmac100.
> 
> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>

Thanks for moving this.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
