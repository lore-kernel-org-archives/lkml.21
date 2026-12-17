Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492851;
	b=kXTjb70a79EUgQz+JQKB5CrJfIkZTHhHXoeX+MqiIVL6vWsOH/twdsezJv1xDCKqWrVO
	 RHBrQxaUNJm8ygFiuQVkedg7sH/hzp8TvlxzCq/7ZgYfawYgi9tl6QcvTiY0iHcSBzxRk
	 v/PQBm4wughkiy/OmsHSOHqu9mYXdL2fpb9QopnPLk5P/7pK8L+itpfF7Fvz8G3jkNPfh
	 rGFdaYId9R2g4Obcb2HIGtSnRs2SJmDatXTbMfX9tvf2B6IeMXya0rkEZ2tQlUY3yFSZy
	 zuShmn/TE88gIfTHnsxUuIr6XFWTEyh2lcPKNZxcwow0q8oDnJ7qPDxjQk/TkTW8Xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492851;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=td1Cgr+WK5QH0+Zw7OJPGfAk1nB1ys5d9pVMHlpmViY=;
	b=zcotFu59GEcCJNG/741MeW04eEUl/SOt8v/2h2WXUWMUwCZRYynKAP1wWI5erOXIlULe
	 gqVi5CN4saCTBSKajKsOWQyPMeEI8i5kefeoInfi6qAzy6orVHjBFURXSVoNWzwFmHKgS
	 qN5Mzb+gjZsGNtYjKB368ED1AFU03atXl+DiNd01nCR8LmwA3kI4DPbOx9wLjhSkgjcC5
	 //MkaJbqVf6ShrtFrTIi/miTVic8tZVUKR7RJWULNOQjG7SXqMvdfU27B8jEeJfVXPhOw
	 34WL1mA/anekwlJ6x0EdFGSXcsRYDa6QZAqi74ul0cE8xoyl2bowimAamZFHQsZbD9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=re4Bge9v;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345D0606A31D;
	Thu, 17 Dec 2026 07:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 345D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=re4Bge9v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=td1Cgr+WK5QH0+Zw7OJPGfAk1nB1ys5d9pVMHlpmViY=; b=re4Bge9vGux1rOR3detkR3RaWT
	sORZ46nAI1/ehT2HfDVthb7/93bhpttX43ReQ8igoIYxnW53UG++iTE4vm/7WoBFtSYCGoXFQbzXQ
	I4sZ+kh23D1qWb161nLps2kYvNZY2pJ5isBDCWDT9VCeN9lfzLrgyWkdq0sqbzslGJoY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xe5zw-005cyc-U2; Thu, 17 Dec 2026 08:33:56 +0100
Date: Thu, 17 Dec 2026 08:33:56 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Jakub Kicinski <kuba@kernel.org>, davem@davemloft.net,
	Willem de Bruijn <willemb@google.com>,
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: drv-net: Introduce a selftest
 for ethtool EEE
Message-ID: <81eff0ba-ec42-47a5-92dd-5f8aca93cfd7@lunn.ch>
References: <20261210155631.149671-1-maxime.chevallier@bootlin.com>
 <20261210155631.149671-3-maxime.chevallier@bootlin.com>
 <37e6bb37-9cd5-42e7-ae37-541fc4c451e8@lunn.ch>
 <5ceb7e9f-6423-4ce7-ae22-2154cd241db9@bootlin.com>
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
In-Reply-To: <5ceb7e9f-6423-4ce7-ae22-2154cd241db9@bootlin.com>

> I was also wondering if we should throw-in some tests that would actually
> run traffic through the interfaces with LPI on/off on each end, as a poorly
> configured EEE can also create instabilities, but that would also substantially
> increase the tests's runtime...

Is it possible to actually determine if LPI is being signalled? I
don't think there are any standardised counters we can use.  It seems
to me actually testing EEE is working is pretty hard. I ideally wanted
these tests to find the issues being pointed out by review. Review
cannot actually say EEE works, just that the negotiation looks O.K.

       Andrew
