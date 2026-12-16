Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427435;
	b=ilNkJTUr+8phU2hU0UG7HuHNfr6A1X83oFXj/J2YktkGaq6Mp0jR96PspaSKLG4yfLYg
	 eICCe9q0b4+LR5Yjmqg/MO23WopRKhi+5aoolEPbcPefZaSK5fASAViTeUjWOqnHNRVfk
	 1JKxOXlZ3uBE1/kYbTbtixdptbg8dtIAZiS3NBCaQQYliZZOecMKrD5OWoqiKLyR3vSqr
	 LK1LS+mhQmm3FPwUoQZm2WtY6E5eXTXLHES/tx/cDnrvaWRyboVc1ZvOkNcXcSgEAP02V
	 IsLCEPVuz+6R6HLJ5WtOnMoktGrAcMUcMWU92LCd1s3b8moUbSlikzRV5M7bwmUvSjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427435;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=73vcGw30uxYA7jGcu5cGkWN7hPP9OD6jnQNQ+HRHDVA=;
	b=VaP54B1yMomnnx94YPmLblw4+pGA+UVtTe+1TE6TdQlEtVZNHcZgmmT/d2GwIDGJOX/o
	 gQ5N3JeS9w+moupwTLYwAXHnT6vPcO3Q9IDvqLLcZ1AnmnFVFbDknwmCGkInGOmbDit45
	 cPQMJ+bDrwJ3G2kTxSc60ds8VP3kbbp5QUlOVJ2bnNClso/lFh83j8v8aU1LEiGvjMER2
	 gtGXEO5/s+I2g3/B2T+ZF7RXAIP5udC06BPBwxtx21Mk+NhcmJmiEV11JHuxmfBakxxfo
	 Af+i8N3fC1HQ7vNcjYjL//4E/XEa89C3IbQ9EldisQnTZ1iOiT/Xyc9nkKRbIahUqUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=gF1+ZFGy;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0295B606A320;
	Wed, 16 Dec 2026 13:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0295B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=gF1+ZFGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=73vcGw30uxYA7jGcu5cGkWN7hPP9OD6jnQNQ+HRHDVA=; b=gF1+ZFGy6+uDW0gL1SvOFNr6XS
	5zsWbkttn4chFXcXHEUFaHbK7MkIFTAeeJP8a8eS+6Z0jkezCtR7I0g+QxGmtERvbV+3mADM+v/W3
	YblPG7qhqfHdMhC2ks7pfGBfZZ3Fb/fZSTtYVG/QjlT107Ma/gb/s56FIC3S6yg7aW8Y=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdoyl-005UjY-4r; Wed, 16 Dec 2026 14:23:35 +0100
Date: Wed, 16 Dec 2026 14:23:35 +0100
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
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
Message-ID: <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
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
In-Reply-To: <20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>

On Thu, Dec 10, 2026 at 05:17:56PM -0700, James Hilliard wrote:
> A PHY can count a frame with a bad FCS in its receive frame, byte and
> error counters. In particular, a frame error count does not tell us how
> many bytes were in the damaged frames. Describing both rx_packets and
> rx_bytes as successful traffic implies a guarantee that these hardware
> counters cannot provide directly.
> 
> Document that RxFrames and RxOctets may include errored traffic and that
> RxErrors can overlap RxFrames. This also covers PHYs that count only
> successful frames, without changing the values their drivers report.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
