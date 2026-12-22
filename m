Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935810;
	b=nkeof9Tzfk0GMa7fB1d4t2wdHgPYYAqdyOQYf4M074+QlCGQ2F1maWr5iqJvzSMrLmbT
	 UpwZCOP7/PczEY9vQD7EJ7KdpLcbKb+Lmck8MFZ9aT45jE6OtvEwdmaroOfUONKXp/WuY
	 nXmmf33fXhwx6Uo1CmcraY25JeA0z4BMM51t0WcFIUvtrDb19NHNZHXGOdjeUqxjp0OuE
	 qCVPIyoqqq5UyuuiNGMprhGm9GIRJyR9DZU1+SHtsI/WXGaV6NeHrcYF0pa5Br0GnaEs6
	 R4slmoy2agIG47bllib0K41BHhr8CZkwsiu4W+Ir5BNuSGOCIdBa1WWrk3uBax8YPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935810;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=uM3/h89xmcicf9RiPAzNNLfqczF661ICUZv8J0/OHzo=;
	b=HhhMncI+7h+FUAKe1qRwcCCoXk0T/N0RYeFhfiddjq8qDyJ92G87mgBkNq+FkJhtjh5P
	 RVtXGekJoDv0vCnsKqeGpNFGIpVajXGt4TSR453FEX+zjgdRRJfrd2XL9a4dsJGYyspyM
	 bsJyfWXoXajOxZQmU6Yah08spxIG5yjFLWMp4s/DyNjBIhi8VKo5IUiTjWasoQFpQVXRa
	 2BqxE2w/rIq1ZKgXOOdXeMqatloxpqJ6lUAHuKoBBVEF7K6VXN3PEtAGJ8CzJEu1Ypw0I
	 SuM+YY+QqyV9D1NdaUb6MoPUIpyIN53FiF7VLA/5CUthUq26rS9dHZXmE7GG91Rh2TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="ZerX+/Rc";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3498A606A333;
	Tue, 22 Dec 2026 10:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3498A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZerX+/Rc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=uM3/h89xmcicf9RiPAzNNLfqczF661ICUZv8J0/OHzo=; b=ZerX+/RcqjA2WKM3Zel3ID5CuQ
	TOK4Ke7788FNbcrleyujv9ah08fAegRhuMRuKoiY5pPcBmwG7i/D7OEW4SIEwU/VblFF9G0EXG9nm
	nKiC2RFkHU2dQdBf6gXqmi0WsVgEAtKAhNVi+7hQ1JWIbNJk+UOqu5UoSUxGsS2TrqYg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfxEG-006Y1f-54; Tue, 22 Dec 2026 11:36:24 +0100
Date: Tue, 22 Dec 2026 11:36:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tan Siewert <tan.siewert@9elements.com>
Cc: William A Kennington III <william@wkennington.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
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
Message-ID: <523a940c-8412-412e-af43-1da3edc949fd@lunn.ch>
References: <20261220104733.891104-1-william@wkennington.com>
 <0355be12-dbe8-4e98-ba5e-60222a4f92f7@lunn.ch>
 <20261220211440.2427036-1-william@wkennington.com>
 <ce5c4497-1fbf-48db-895a-484b9f5995f7@lunn.ch>
 <77b9edb7-86f9-4947-a6f1-0bf2918c1e04@wkennington.com>
 <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>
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
In-Reply-To: <dba3052f-66d0-45f9-a80d-509a59a64fe4@9elements.com>

On Tue, Dec 22, 2026 at 12:01:01AM +0100, Tan Siewert wrote:
> On 12/21/26 11:50 PM, William A Kennington III wrote:
> > 
> > On 12/21/26 4:07 AM, Andrew Lunn wrote:
> > > > One step ahead of you :) I posted an RFC conversion to phylink (along
> > > > with locking, page_pool, and 64-bit stats) for net-next here:
> > > > https://lore.kernel.org/netdev/20261220083900.1-1-
> > > > william@wkennington.com/
> > > Cool. I will try to find time to look at this over the next couple of
> > > weeks. There are some interesting corner cases in the driver with the
> > > aspeed hardware. What variants have you been able to test it on?
> > Right now it is tested in the 2600 and 2750. I don't have easy access to
> > 2400 and 2500 unfortunately, though I might be able to find 2500 in a
> > lab somewhere...
> 
> I should have an 2400 board somewhere laying around in my lab (A 2500 system
> is right on my desk).
> 
> If you need hardware test assistance let me know!

I had a quick look at the patch, and the phy interface mode and fixed
link handling changes don't look obviously correct. Anything you can
test in this area would be great.

But i also think the patch needs breaking up to try to make it more
obvious it is actually correct. A lot of the code around interface
mode and fixed link should not be dependent on the choice of phylib or
phylink, so it should be possible to split these changes out.

	 Andrew
