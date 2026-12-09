Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856965;
	b=F0BcFdh6JsCpHfTB1DMSciYZL9I+U4MkAOAJNlSdRh4VLdgMVAU04ZfRiLoXGmpZmnKR
	 Ui8V0zO0NqHlkA3BwW8bzpTbsGCqLjM2mS/t5072NN59mXEwU13jsGVmkr+5x26dVF51R
	 xHAMIuGgn/5D6eEMV0Yv48PsFmrJXHRJCYuusEbRJPLgmiKRZEfSBAj8DvnqsiiWrzr7o
	 JG7J72sU12Pt8R0mYesWsrxlR5caMfZPWP7vXIbP128lFWpcVC30EoUp9vvdk+YgSmvfh
	 nFEqazsCKCe6vwvQsj7Mvh4N358UpV+BCdWWlxP0EZ4/aD+PILqdbmxjTl5uoEnHPzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856965;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=s+hn9s5tNuQnd/OZ3A3edcHSgt3/s/6UFiLn5yF7Pwk=;
	b=EpY6LOXXET1KHw0rq61z5jj0KkeQmL9Ak+c8xT5PyNedlpzP8Pw4x2BSYx6IB+0sShI0
	 SpxlcOsLcFdv2/0Cc2TJ7cCJ9axi7tq8nU1czOWeaPgMJ+9N7Rm7NgSDE5vYpKgTwNs+e
	 iUPYQ8oAgA6K6ZFzDByK5hlJx9AsyrtfzhIi4pC4CF7cH7A1zTRQknd7mEFr9/Rd5N6Gq
	 MdDLd8cCvPN0fxYSSWxSk0fN7wBh5QhN3a7d2bVCiVAFE4NEZgQDKR1uttfxAc5toIN71
	 ixng4ul63bLMGJaWP73tXM3J40hG5NNFrqVngOV6642+bzb8M2yDck3Z8aifUTKnGJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FWdjT8xR;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ECB606A31A;
	Wed,  9 Dec 2026 22:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18ECB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=FWdjT8xR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=s+hn9s5tNuQnd/OZ3A3edcHSgt3/s/6UFiLn5yF7Pwk=; b=FWdjT8xRHnxbCkjRvbQGSMHMwW
	9s7mZSBfJJYQOKWR0aXU8azUxIQoqOLFsGl2e5v7A8pVDSHAR47Pa+a+zWr0OzCepCYz7s9yTeCsk
	KWAXTCaXeJGdajm/x8M+xukoe8nr1GbknbNN8W5qkElDNaZYhiNRv2KABLIjr1jmVgCg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQZp-004EJy-V6; Wed, 09 Dec 2026 23:55:57 +0100
Date: Wed, 9 Dec 2026 23:55:57 +0100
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
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Message-ID: <96af4cef-4028-4681-b7d1-f7874af9c272@lunn.ch>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-1-d94db449281a@gmail.com>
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
In-Reply-To: <20261209-b4-cs7542-mdio-v8-1-d94db449281a@gmail.com>

> +  clock-frequency:
> +    minimum: 1

Why minimum 1?

Looking at the code, this property appears to be optional?

What is not clear is what happens if it is not specified in DT. It
does not appear to default to 2.5Mhz. It would be good to document the
actual behaviour here.

       Andrew
