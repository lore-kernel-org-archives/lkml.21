Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031352;
	b=JoqZeJE1i+aKZa6kKFXZqa5X7e8Ve3zShQkHNKjactwybv/qKLPTeccN3wNjKzIpgIuK
	 hXZdklEY7RzTj4KisFghFN4/kJTzZjkMddpVsUP4tthypLSeopADhgmoW1fuDy9Tqef3B
	 EbiIf6+nsDu9PkQVmNrYBmMJMcVdjzHZDApuhCnCwpGSftPayrbSCgD1bGM8VuHSGzL0Q
	 CIJSKf2E56OJO6JThCgIyDOrqUdUbtBauVbjmcOG7Ctoobe4oqUT8giW+82izmh2UFQJp
	 Gj73G/eB2rZ8+Tr/C6y1oVHI2N/ueDE8FzfBmKd2aeZNWfbdZ5CsxtYa9yxi9ngbeZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031352;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=oru4jDh8MTLsW4g9eVQYrXYIeMqd0xq3buBpLiXlweg=;
	b=SPDg1TUV9QpKwye7nCxG+Ry9BxWZVp6sUgn+SdlIWLzdJPEnutRlxqvw83ahf+4dys74
	 BI4NY0sBNaijgZK3kdfz+tfQQzPZBI8NC2V+eN+Yo3VuogOz2wdAp5JrdXHfQSGNAIhpS
	 aH6/c/kawpc8vpDWykpScn9NWsw1+x5SkOFeXsxfbZmmxFAmmRvhbCAi5ZggEFHan2V8i
	 sHHadHzJCgwguuPJtgxB1LLJ1jIF2vIjtqzbPrGbT9BM9WGcGnCYt4qNYg58gIaiYWoln
	 c3MdJ8L+Mg9gXEYe9v2L1SW/57tH3aVH6lSB3NZvkV/TMOHkSduTxgQa5fBUQ+nkwKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bQ9r41hO;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65612606A329;
	Fri, 11 Dec 2026 23:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65612606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bQ9r41hO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=oru4jDh8MTLsW4g9eVQYrXYIeMqd0xq3buBpLiXlweg=; b=bQ9r41hOns+qwHla+sRL6EkRiT
	ZMq2ad9ahlkWyrcMzgEiRLRGvQs4qUkdufBTWltB5sOcm8XtHq9R7N0P9kQth5OX7bcLMcIBzUnr4
	fIN4y+NA8w8OEvqwFaqqGNXJDagr2XTPaxUZi0fgIYqjNsDUVJoJP1+mgADiCyXuu4j4=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xc9wO-004h3c-M2; Sat, 12 Dec 2026 00:22:16 +0100
Date: Sat, 12 Dec 2026 00:22:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
Cc: Joseph Telaak <joseph@telaak.dev>,
	"Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through
 phylink
Message-ID: <e9718c7b-56f7-4cef-adcd-982bad7eec1a@lunn.ch>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
 <CH3PR11MB5668955961397114D2AD64E567E5542@CH3PR11MB566895.namprd11.prod.outlook.com>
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
In-Reply-To: <CH3PR11MB5668955961397114D2AD64E567E5542@CH3PR11MB566895.namprd11.prod.outlook.com>

> > +int e1000_ce4100_mdio_read(struct e1000_hw *hw, int addr, int reg) {
> Shifting signed integer value is UB in C.
> Please fix.

The API states that addr is in the range 0-31. Reg has to be
0-65535.

> > +	ret = e1000_ce4100_mdio_cmd(hw, (reg << E1000_MDIC_REG_SHIFT) |
> > +				    (addr << E1000_MDIC_PHY_SHIFT) |
> > +				    INTEL_CE_GBE_MDIC_OP_READ);

Given the range of these values, none of these shifts will overflow.
So i don't see anything to worry about. You don't see any other MDIO
driver first casting to unsigned before shifting.

FIELD_PREP could be used here.

	Andrew
