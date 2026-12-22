Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933222;
	b=C8+iCIj/7j7aaK/CeGlZo/JMvdBZulH0Upc0h9u+PMlGy+awNddKidDdq9T76wU/pV8g
	 dLCXhp1oncmLV8KU0j699AR25EOSKo25AijPkul7NFBlwV//43o19lfta/jfVmhx/5hMm
	 lfTeSXlpBUMHw2A3v3VCYc0LCmq0MqyBvd+dZhhhgmlR3mUkufvoNyGw8rh89OtTfYDhq
	 ahGigJG/3fHrIIFqFWTpDLcfoXsfDZ/yWwoRhW6QkDUBU+WcKW15mSMHNp5DuCG23dlWD
	 AbbR3lwnSU5vVn2AZvFfPSCfd+Qc81MU78m6LK04Cee/9ggAb3znAVRjvC1LpDO8bUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933222;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=dvQ1CQL6ws+EQAsUsXny4A/z9XY+Ql4ShK6D6kFS7IY=;
	b=eYOJQ5wO5yxdczknRB4Y/1qnKzZffU4osl7NuqLwICdO3SukCL4AbXo64MKkw0DIwpFS
	 Wzrd/J5GepQY9ybLyWLvzP7yv/LEkz/+4VkhJlhKSJTiOnI9rf5HLmXVovR6cexVoZK8Q
	 QazJaoMWd/Qw828xLRGprH2KxQhBWSBx6g6RLMETI99UGKmdJRbhi9WHpX1B5b+yngvoo
	 aP38EpEQXXiZXt2xSM+EOmjWE0IZJ0rafm6mR8gUsE6IFoSjyAuPCsUUTEHFb2iL6I6As
	 Z8+crsf1POhLjVBfHTC/GtGzJFjxcgPKes2c4Y1Ku6l3n2LzR5/hJxemy5Q83j7GYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XDBMh8dv;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42A8606A31A;
	Tue, 22 Dec 2026 09:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D42A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=XDBMh8dv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=dvQ1CQL6ws+EQAsUsXny4A/z9XY+Ql4ShK6D6kFS7IY=; b=XDBMh8dvBoO+72niSx2CpJs8nx
	aFK903Ej3Hr1lCPNZMddhk1NBzSUbxTMwzOxg7PjCWVq5JlaAsyFe0Nl/dVtO2u5B1eZ3WTCXnf0H
	1Xm7RY4C7Bkf2RymMg+QTxFWDHSwYp/oLy05cspJLSqjSUOFuL0Imf2zzLOwVKmtuqfI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfwYU-006XlF-7A; Tue, 22 Dec 2026 10:53:14 +0100
Date: Tue, 22 Dec 2026 10:53:14 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Wen Yang <wen.yang@linux.dev>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Kurt Kanzenbach <kurt@linutronix.de>,
	"Nazle Asmade, Muhammad Nazim Amirul" <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: Re: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
Message-ID: <7049d3db-f515-4ccc-bf5d-f83115911142@lunn.ch>
References: <20261220194515.141565-1-wen.yang@linux.dev>
 <4b41a35a-adbd-44a0-91af-45807bd401c9@bootlin.com>
 <5103b715-19e7-4746-a9fd-2b242cf9f296@linux.dev>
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
In-Reply-To: <5103b715-19e7-4746-a9fd-2b242cf9f296@linux.dev>

> On the Fixes tag, I looked through the history again and I think
> ac746c8520d9 is the more accurate one.  My understanding is that
> 77711683a504 was an incomplete fix for the missing TX quiesce in
> stmmac_xdp_release() (it added netif_tx_disable() back, but at the top
> of the function).  The regression came from ac746c8520d9, which switched
> stmmac_xdp_set_prog() to the new stmmac_xdp_release()/stmmac_xdp_open()
> without keeping the netif_tx_disable() that the reload path had in v5.16
> (added to stmmac_release() by b270bfe69736 for this same XDP reload
> panic).  The bug has been present since v5.17, while a Fixes on
> 77711683a504 would only cover v6.1+ for stable.

You might want to include some of this under the --- to help
backporters understand the dependencies.

> There are no new sashiko reports

It will take a few days to come through. The netdev instance of
Sashiko is rate limited to avoid abuse and to encourage human
thinking.

	Andrew
