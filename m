Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854894;
	b=u54omSvjX3RJFBc7CnqZBRomhDdhoZn6dlQAGUSZJhIkvmMhjwgEY4hOcTvBnuDpmtHo
	 ZmP7jNhoz2CiAzfplCfln00RU3TKDp1DcAqDCnvj81StnM/smoZ8hRKLzT6LFFp1WbkgT
	 oyLcCV59eW7A6OcF6KRRtf2WWCT0DiM+SBR62LCGIBvta0N0s8m22btDCmO234oR7O7pT
	 XCYwj1d+sSLU/M9BKtMircn9F0C8/EVI8LmCXQqTaVI/NtY7UjjWM64/5BiXF6YgRwa4q
	 +cjIRUrzflAhTn6d57mhFyPjPXq9XmaF9r9ZpLiN7lOp0b37QpbdlF5KEEbkapOzWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854894;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=mg73oJRy9fE596GYf3VSg9DEv2EIVDfJ5V8WPQQOXus=;
	b=BhxJQVchz2d5rOvkBQ6JSmaieo11uIEvgiytEGSKKy1ct/YMY/2SSSTfUTfx2nGvaEdH
	 yEjJeupTA+lPqZgfQXMEJcmgh7FmRnkH9To3rh1g7U5UYAel0QvUO8SfsrKkCHP+n0zlS
	 ZKP347qE9XuTH8Tvbou0nDFnUb4ynqrjh4wEtfrhjzhPAAWsVlICGeeXrIhuLbiyvvVRU
	 GZhkdUX3RZ267AU+rEnHU7oAoFE8WNoM7hyvZRpiZjqeUX6U/7HdJFgL1ZLLyytDwYRTF
	 CBVWY6NjgO/mJ2//sC4Ux3uDMhAp3gBn13tKJyJ9riAyeWXvQ2XQvDHnMh+/SBVXFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yln3Tvau;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231BD606A33A;
	Mon, 21 Dec 2026 12:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231BD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yln3Tvau
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=mg73oJRy9fE596GYf3VSg9DEv2EIVDfJ5V8WPQQOXus=; b=yln3TvaukhmOmWmXJtPwQztxQe
	thQuM8E+WcKKrXClOuLSubTQpnTKa96VY4UeIJqEMh2A6ua/Hx6q8O/NXGxs4sPdYZuAx86f/3npp
	nK64m3zDbrMEchqKiQqa6nidCjzLF4vvwcyys1MaooeOmM1yPbSPV6MFAfGf5N5/5QwU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfcB4-006NuQ-Ra; Mon, 21 Dec 2026 13:07:42 +0100
Date: Mon, 21 Dec 2026 13:07:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: ftgmac100: Use phy_get_pause() to resolve
 negotiated pause
Message-ID: <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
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
In-Reply-To: <20261220211440.2427036-1-william@wkennington.com>

> One step ahead of you :) I posted an RFC conversion to phylink (along
> with locking, page_pool, and 64-bit stats) for net-next here:
> https://lore.kernel.org/netdev/20261220083900.1-1-william@wkennington.com/

Cool. I will try to find time to look at this over the next couple of
weeks. There are some interesting corner cases in the driver with the
aspeed hardware. What variants have you been able to test it on?

	Andrew
