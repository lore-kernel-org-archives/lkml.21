Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122809;
	b=Rhw93xsHm6+7o6riJ4ar8ht+TkzFsazBMQLH72ZMxPu5EXy6Ui8VIh1r1/FhZYssjrJA
	 0RYYfic0/uA/KgBltCFm2h9a6odTIyty702lEBMVRe05k84jFdotWzCCgzifY++62+J96
	 4+uX4kyWWtOIGU+R2dazgu/gHj/fnL8TO8V5h4P4rpWHZQglCSGYq2L5WqTmY9TTzbadw
	 5yAUd5TREFxKtzjNU57JDJ2p1Bg/CuAbSuz2/GnNNDomPzA+pxBfjxVTpI3XsEtrIKPLi
	 qAx9/AGqbwCHbIU+KyJnLOb8P5rfZyFKoMOrGsSE3BjiEuQk2i60tYcGyDOQdBVSxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122809;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9Tv3XcVnst3hPII9+wmfI+Vj3IvzBXGn4rcJM79wsM4=;
	b=md+3j79LuwhKRFNXVSfHWpYrZ6jWOjUHcaDQ9IzRbrNofw7tBNCMdaKqcJdSFsLZJ/8E
	 Gbac/vOxpfl4xg8ebBfYWSObVHLIbpkMbID+Duawh7op69n+DokYYzBsAbdG3DLuY/HVJ
	 gjQjmao1TuIoH24UDzi/84wqNa7KGisyZ2jOjjcwGRkHIglc+/x7eOayf7vza5FBzzBAF
	 wh/LpWw3U1DhH1kUeMmLbdKt+CifKSHbY7KwSZCTu6K6vowg/IkmcBZpMa0QNbaYnNKDP
	 J02hR2na98IMgUbeFzSEGt0RqS8nJThITG3QNsgxXG69e62bWYROdpA9GEXT7UH+DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBJj6ypz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D34606A327;
	Tue,  1 Dec 2026 11:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBJj6ypz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6BC1F00893;
	Tue,  1 Dec 2026 11:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122809;
	bh=9Tv3XcVnst3hPII9+wmfI+Vj3IvzBXGn4rcJM79wsM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hBJj6ypzCqluEGXgLD5FXVvtR8kJItAGMVDH8WxXki8PodcpAl2afrzltxs5/6UD1
	 gMHpBEjCclgN114VjZSI5SdZlhIi2EQlmwRs/KhSN6JQzrLMKJMRgJSxieN7XZioJO
	 dcW8N9YCZ8CgiNT4ilpt7YgVgBqqkHB9jWzABVhNKQG8c1xuJd60Jcm654hWqLMLU1
	 YfF3ipIk78xELRijacZr7Q6/5BAUBhwJjItURf0OogeVK3F5M0P1Aq7xuKR90B/rHh
	 HbSoLDUaQ044suAR58qbL7uQJVECVINcy5VPCy8z0hk/aNChSpFMKsLX+lXACkbSeF
	 wjy1kICEL78Qw==
Date: Tue, 1 Dec 2026 11:00:04 +0000
From: Simon Horman <horms@kernel.org>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>, David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	open list <linux-kernel@vger.kernel.org>,
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: Re: [PATCH net v4 03/10] net: au1000: disconnect the PHY before
 freeing the MDIO bus
Message-ID: <20261201110004.GQ804035@horms.kernel.org>
References: <20261121004809.1690280-1-f.fainelli@gmail.com>
 <20261121004809.1690280-4-f.fainelli@gmail.com>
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
In-Reply-To: <20261121004809.1690280-4-f.fainelli@gmail.com>

On Fri, Nov 20, 2026 at 04:48:02PM -0800, Florian Fainelli wrote:
> Balance phy_connect() on probe failure and removal. Otherwise device
> and module references taken during PHY attachment leak, and the PHY
> retains an attached_dev pointer to the freed netdev. The attachment path
> uses PHY polling, so there is no PHY interrupt to release. Disconnect
> before unregistering the bus while its MDIO callbacks and MAC registers
> remain usable.
> 
> PHY teardown can re-enable the MAC for MDIO even if the interface was
> never opened. Reset the MAC after PHY and MDIO bus teardown, before
> releasing descriptors and register mappings. Skip MAC control accesses
> when mac_enabled is clear, since stopping an already clock-gated MAC
> hangs MTX-1. This guard also covers the existing probe failure path:
> au1000_probe() resets and gates the MAC before register_netdev(), and
> registration failure reaches another reset in err_out. If no intervening
> MDIO access has re-enabled the MAC, that second reset must not touch its
> control register. Always clear the DMA descriptor control bits and TX
> state.
> 
> Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

