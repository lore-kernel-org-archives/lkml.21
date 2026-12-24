Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123299;
	b=oV1Ma0wJShsbHzShmMMctMxVkn0mfUScGZju1m0AUlMS8st8VQ6yjQB7F5jd9dwRokfD
	 ADz743yonzyL3b/RkiX8oFkZc2Ndi5VDeCVo5iB0KpiVDFg4+0R6lRHuCecge+lMNHj0l
	 H1XiyMewOkvaAzFX1KeH5GNjpZLbHdRdnRbAaqaEh7c7O/GuoDCJIYV3Z5HZxtdQxDvwi
	 tUONTvmsIV/p7cJiel1fE5Ts3FDULN8DD00mFF+/6OZcXGM2q+sbHhIICMDY/qurTTLIL
	 P2k4CmF/X7hzT2syI3R2y5sLPaOWvut/QcqRM9bJlLiTN3r9M2lndjs5ZL+SUopOOSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123299;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s4mTTOdRQUnSoaLM9vcFkXXkbjiEqe9RXfgutrbSGuU=;
	b=Yviase4H9r1f9JrmPCN3BsVC3lxTgRBJn6ptbVDoKQa6JqkMnjeju8VDbaqWJ7GZBxFE
	 lmBeorA90UkcU/h4btdz1FNbVqE8TE2lTAnLT6wmIj6NHBVlbfOOd8CQ0YXzNY/mpfjR0
	 /KVjQhaRZdy7X71FXyBw0mvQ7dqUnjwYlXNx7Mu4Gvd4kDq5xXn7oDvbLsLZUdThY7fYB
	 Cb9XXiqaZm83ugmwo78GGeGhaagGJDyocgdEukIgbIcONsQsoxVR1oxz19cO7vB9KY/MI
	 GeH2nUKoVr6FNiMwAuIjsQ4teuFGUclemRTlXzKxrRypE//0lRvmPw0j17MhNmhpYfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IPDJ70MQ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85511606A31A;
	Thu, 24 Dec 2026 14:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85511606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=IPDJ70MQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=s4mTTOdRQUnSoaLM9vcFkXXkbjiEqe9RXfgutrbSGuU=; b=IPDJ70MQFsI7wAelpXYrMoSI0I
	rT8h2XVPy7GMNN60RUAAYV1zqSpQf3+6wpGnVCHFdGRfSizD9Ozn9HTIoMEtjWxrfJn3MhPXz8Nzt
	xvaRT6JLbrlCLaaeesBYITZhOjaqhEF3LOUg8eKkSIiJ0u4izD5SfQYg+Lt98YGrJkJw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgk0U-006v99-Gx; Thu, 24 Dec 2026 15:41:26 +0100
Date: Thu, 24 Dec 2026 15:41:26 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: netdev-bot+sashiko@kernel.org, verdun@hpe.com, nick.hawkins@hpe.com,
	p.zabel@pengutronix.de, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	hkallweit1@gmail.com, ratbert@faraday-tech.com,
	marcello.bauer@9elements.com, linux@armlinux.org.uk,
	tan.siewert@9elements.com, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	georg.hackel@9elements.com
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <4b3adb9c-97de-41b9-88b5-d069f19d2afe@lunn.ch>
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
 <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
 <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>
 <DNSFADI4LFRO.2EAN29JTKISY4@9elements.com>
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
In-Reply-To: <DNSFADI4LFRO.2EAN29JTKISY4@9elements.com>

On Wed, Dec 23, 2026 at 10:16:42PM +0100, Michal Gorlas wrote:
> On Tue Dec 22, 2026 at 10:46 PM CET, Andrew Lunn wrote:
> >> The MDIO as independent dev was how HPE's fork modelled these. Tho, the
> >> reset line that is used for the umac also covers MDIO buses, thus I modelled
> >> them as child nodes of UMAC.
> >
> > So it is not clear one way or the another. But a shared reset line is
> > always a bad idea, and often forces you to make two otherwise
> > independent blocks of hardware one logical device.
> >
> > [You should go talk to the hardware design crew and get it fixed for
> > the next generation of the hardware.]
> 
> I wish I had influence on how vendors design their hw :D After all, me 
> and my peers are just doing OpenBMC enablements on whatever vendors 
> provide. 

Well, you can point your support person at this thread. Some vendors
like feedback, some don't.

	Andrew
