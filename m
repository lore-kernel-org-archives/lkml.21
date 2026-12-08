Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768104;
	b=YXDOy5Dal6x9BKPYk30b89lqVh25k+T6h31ZfDuYX5r+DBRrKABMylfbF2h7iUXE7Nkz
	 +Z4RkqdQFupZvh4AEAzTNE1db2P4T4dXKfA8cKZHSM97tFhAY48eaa4IghPEaER/g634T
	 VU7OJro8nomsKKw5Rpm7VNMV9R348vwnJAinBYvHi2dUj8CNHznAwy/5SSzOz1oXH2wpt
	 vkzIUqwr07MBhSMRSJLO6p5GyZeD8qVqouMrLi7zjSm9X83/hx4mBGSVOs0/BajhdT292
	 7suefTcBH2WxgIMoFKKdG+MzdWixxiUmC4KFmoSjsEkkm1h1VDucHxtX/gLf1+9TAgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768104;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6O9kT9gS630LmiEQ87skzprLwl741hACEIAkZ2VdfyY=;
	b=b2HvSdp8qfxBmp8xj4C59DDcLIJyZE4qjfcB3KnzZhPzidHl8J6BXJ61WE9NrLeQMCRo
	 uT5m2D02G6Ct44FWRx+kOIT1mg9mP1PSmk0yIV0j5XNMn2/LAxpb1nbWEH5FSm+cesHZp
	 Kse/crfNgxaHTXa5hwR/xxK8ljmKC7vieGlljhv2ZCXj/JBOzVW/VSa6CbErACy+j7+WB
	 i9NCQwqrQ18CerUciCNRUo13g+WkSRBoohmud+V0OVUA/rGC5LTuMu2D34CRxCBUBW5x3
	 JKCLMsgcV9Iw/tl5rgmuXpF/350pFji5Zp9H1tFXNytgSA2U8+Rzu3o7/Gq346TSICA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=c4OFinaS;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCB3606A31D;
	Tue,  8 Dec 2026 22:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=c4OFinaS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6O9kT9gS630LmiEQ87skzprLwl741hACEIAkZ2VdfyY=; b=c4OFinaSsAC/LgVtxwEV+9GGJ4
	AvYSIOd6kOV9wlUyPyBT7YDVNb/JgOzkok7uAS13+ur24DBV65cxdTlc7kSiQP1oap3t/0RUGTITI
	HLq9En6/NssloowQp78NVW4pRCo7KY+Pru9D7UOrSp70Dq4aG08kClqrgmep0rkPNAcI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xb3SR-0041JH-KM; Tue, 08 Dec 2026 23:14:47 +0100
Date: Tue, 8 Dec 2026 23:14:47 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	Georg Hackel <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 4/5] net: ethernet: add HPE GXP UMAC driver
Message-ID: <facbff24-b14d-4561-80a9-a14e3926d0ad@lunn.ch>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
 <20261205-umac-v1-4-0796aa6e51c7@9elements.com>
 <d5596001-c5b5-4862-b42a-4e5abd3d8a02@lunn.ch>
 <DNEJBBJAD3BQ.36602C0D95YF9@9elements.com>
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
In-Reply-To: <DNEJBBJAD3BQ.36602C0D95YF9@9elements.com>

On Mon, Dec 07, 2026 at 02:28:41PM +0100, Michal Gorlas wrote:
> On Sun Dec 6, 2026 at 4:26 AM CET, Andrew Lunn wrote:
> >> +	/* For phylink ops */
> >> +	struct mutex cfg_lock;
> >
> > phylink does its own locking. What is this actually protecting.
> >
> 
> Thte MAC configuration itself.

So please correct the comment. I _guess_ this comment is here because
of checkpatch? It want the locks documented. You can list the
registers which are being protected for example.

	  Andrew
