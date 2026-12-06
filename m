Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595385;
	b=FfxXuH8EfSoYkaG7S8vfLVtJVHCn5TWPnX4NWFB2IM8AjdN5h9FvEHaIYf/Juj63M8Kw
	 0TdvcvtRmRMAlvfvqpx4JUm6dM8QKPlqiLy13La/bIPqBj8Ojfs+wY/J9NJvpvdm21mZy
	 M5bIY55rDeAImMrOc8KbpTCM7KuFNYsrt2o7o3oKM752DndpJewhrSqEhpWqxer7Un84g
	 f/DQHhvflNgtE2215ycYpw9ilCSjrIInvzQIpOUwl/UgSrboGoMpnBiP+3Y/GtkHjVlQd
	 FdJhsv95N6/nffK7PzEW6ASadtOIV2lHRn2SaB6sf05vxpzJJPc10vaXMoK6JU4Q0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595385;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ih+COR18a7xixHLDNVTS5wpd3PmgARI97P3LRu9Kclo=;
	b=l+/PVSaGKeETibqNnLkuViTUo8wnvokQbXVCUEjK3OyC90Qc/JGgF/E/ALJ5uD04M8VO
	 0oQ48BpZQ8B/ICXFg+9vmezAkEIxRUl+ht+BIkv/d3NN2MvAbZF/uLtWouV6PFhrFmsSt
	 sTJlBs0IFmnKGTg0+lc8eyrtoszzqxsjqRix+oqrbvEc872d0co3B7qIu/nPZrvy9TfK9
	 QD5Zz4VhC+fsB9gvBXZRiQ+LeYkRt/WqEmuVZuPkRQcwT+ZoBKhiAZ0IlvJ1yJWi4cswj
	 Zts1t7pMXZJXq1+sNlyx/133aY7CzuowAN3Dggqp9He8LjVpwHWG7xkOYnTBVwCMAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OTjKgvWg;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F86606A321;
	Sun,  6 Dec 2026 22:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F86606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OTjKgvWg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=ih+COR18a7xixHLDNVTS5wpd3PmgARI97P3LRu9Kclo=; b=OTjKgvWgn/LGvlttcZrWr/V1kJ
	WfdEVwnc+Qbt56J2pQ0W20Hx+kGkWtsi8apCLwTFw5EADJhmGvP/Al28EgtwJMADb8Hg7h/74cEGP
	l9weuaWpPvOOXYsKOPVYMTfVeIlTSlsLoBiT3cbOWKtAaJlKuVXEOBlrkL1X/9fwvxRw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaKWo-003ZaT-49; Sun, 06 Dec 2026 23:16:18 +0100
Date: Sun, 6 Dec 2026 23:16:18 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: filipp.dunsky@gmail.com
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net-next v6 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Message-ID: <2049d255-3438-4862-90ba-af4fb93b50df@lunn.ch>
References: <20261205-b4-cs7542-mdio-v6-0-228e312ff14b@gmail.com>
 <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>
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
In-Reply-To: <20261205-b4-cs7542-mdio-v6-2-228e312ff14b@gmail.com>

On Sat, Dec 05, 2026 at 05:37:01PM +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
> 
> Support Clause 22 reads and writes through the CS7542 management
> interface. Retain the firmware-configured prescaler and unrelated
> configuration bits while enabling manual operation.
> 
> Use sleepable polling for the bounded wait in the MDIO bus callbacks.
> Report timeout errors directly without tracking a pending transaction.
> Use managed bus allocation and registration to cover probe failures
> and removal.
> 
> Acquire and enable the required APB input before accessing registers,
> and retain it for the lifetime of the registered bus. Managed bus teardown
> runs before the managed clock is disabled. The firmware MDC prescaler is
> preserved; no clock-rate or divisor programming is introduced.
> 
> Allow a 6 to 20 us timer window between register checks instead of
> requesting usleep_range(1, 1). The first check remains immediate
> and the transaction timeout remains 10 ms.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-251027@kernel.org/

These tags are generally used to when fixing bugs reported by real
live people. If a person has reported them, they are much more likely
to bother somebody, so we might consider back porting.

This is however new code, and the current trend is, all new code is
broken to some degree or other when looked at by an LLM. But nobody is
actually bother by the bugs because this code is not in use yet.

So please don't dilute the meaning of these tags by placing them on
new code.

	Andrew
