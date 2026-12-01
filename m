Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122847;
	b=2UPiFTh7Ujb4lbNjLGcppR9XswXkhCH2CjhBuv3VlLy5MRx6kkV/IfoBP0ySvAWXTGjl
	 FhSm5XXuMrA52W1s9XQAoF07iMHwQ1n8W0W69wAGL6HM2rjHF/d54SK6jX5I5x4bxFkN/
	 OCaS4E29LswpNSS1nyzQv2t/3W4dTSwkIbSs2X2RxZbPi0a3TBQDIb/O1OHlkfbvNqeiV
	 wJbRQPSTBSuMVPIwvA7IXnSg95nIC80yK2AqU7aKJxdFYmW80HW7mb+dpMj6y/Vso/fdc
	 23uz8fCXeuNIQ6FwISlxJBthdAXVJD4XdXIc/ZhP6S87IGpEAKGJwuBVlTbIlLh3zVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122847;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n8/X3CLaldl1KDni/bEHiG8K4eNkdW0lT86aituUvsM=;
	b=Voq9NX/a17wa6jaugHvI/WvT7XxfAcJwp2dNCB6DVxTax8+fXA6VQfNPIchz5gxHfG13
	 Ml1E7NswZcv6jLUa+tmjv3akISdT9R5AaZS3NTjuukw4tVTvsAvdHu6bPX25mgOi5DKbb
	 anu093vByDlnd8Pf3+r5ojy7QGqPQcerCRz7wyHln58/d16wZ2u8Z39qcRj/DpLhxVeoU
	 GUVur1ubqHS5DPcHBJ84rHWEylfqa5hku5d4Umb/8aZ9Bb88K7SlQb7VPizb+a6NoonbA
	 PWr99rfldiyzPEmv+TVNx7GZogGU1A54vWaANJJbK7E50mm2KVeyJFusnVybA/JdGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTOGg7Lr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68ADF606A320;
	Tue,  1 Dec 2026 11:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTOGg7Lr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D394F1F000C1;
	Tue,  1 Dec 2026 11:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122847;
	bh=n8/X3CLaldl1KDni/bEHiG8K4eNkdW0lT86aituUvsM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MTOGg7LrYbWGFy1faloAMfTK3dsd2/TY4TEt0SKkoVl8IlAHgA3wK1Vgx6Uvcg+PN
	 e2lWiBXasDm7ZFAd92G88Lr2NmyxE62s0iIBBIvM/aDdDLDfOpwhOTUYEZ/iSGj6G7
	 COmcb6ynZXYlzbsZe1nVtgZQiMV/FruI5n4+nWWpTbtMUo37NF9/qy6DiicpLGU8St
	 UGyybIduPDjaz+3s5iyhKdn/kYEJy4aAU9Ts2M99DIoeWPj4WBEbzEJAb3FgaZ4fRq
	 ohFOh7t0oCRysdrrRQdqJVJLqIwqmzeEEhzLxmTtMkFJZQnYOPBho5K7d5zOrPZv7I
	 kJHwIZnk+/MjA==
Date: Tue, 1 Dec 2026 11:00:41 +0000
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
Subject: Re: [PATCH net v4 04/10] net: au1000: report MDIO transaction
 timeouts
Message-ID: <20261201110041.GR804035@horms.kernel.org>
References: <20261121004809.1690280-1-f.fainelli@gmail.com>
 <20261121004809.1690280-5-f.fainelli@gmail.com>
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
In-Reply-To: <20261121004809.1690280-5-f.fainelli@gmail.com>

On Fri, Nov 20, 2026 at 04:48:03PM -0800, Florian Fainelli wrote:
> The MDIO write callback reports success even if the controller stays
> busy and no write is issued. Propagate timeout errors and wait for write
> completion so failure of the final transaction is reported to phylib as
> well. Return ETIMEDOUT for read timeouts too.
> 
> Use readl_poll_timeout() for write completion with a 20 microsecond sleep
> interval and a 20 millisecond timeout. The MDIO callback runs in sleepable
> context, so avoid adding millisecond busy-waits for completion.
> 
> Fixes: 0638dec01e89 ("[PATCH] net: au1000_eth: PHY framework conversion")
> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>

Reviewed-by: Simon Horman <horms@kernel.org>

