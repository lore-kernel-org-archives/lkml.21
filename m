Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400612;
	b=j2KF6LtQjJUTlcu5QtRTPSxIh5UjXR0Kbdc5MK8Ucg5hZgxEgU76tjQR+lq7fvaNIhTz
	 ukcIS0E/8z8B90E7IeFNG3GPyMbyYjqAjYF3Sul+JrX1HUu6hX3yfMQu2z/YLHh/q9Ea1
	 UU9ngiJF/2YXBRGhAq2aRPdb8/ViLUlH3ojo/n2jUr8YY42iBSojzns8QRmxFoWp8zOJJ
	 kLC+b8kJ8SzK0wWBfJpdZHHqKK83fcfwuitH7mGsQ5pGQPYq8U3bgyoTYv2ksC0LttL3d
	 +/KqOwJyQRvg79akQqlIChhWbi+6seMUfOb9D7gbeMfQRljzKD1HAq8qlkGRCi7Ospg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400612;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=7xg0F2Zdxo/f1qpeJ8WInw8QtOMfoNSfx9dH+nrSm6M=;
	b=aFsoC8Aos2PWcAsXAnm3fsszwNnFOiw2UUfH45LuIifdNyYS8zfbCBX4y0Ai36OV5fnX
	 QGDwCaBG3G6u+9wvP07XbCKtI2IXGOCoymj7AMcQarqF5emQ8NMicPUTeQkzoic8aNorL
	 ghQPBQJwUlu7Nke8T+b57SYemY8E0dZySU4hwZ0P/AHAjWvNNrLsFzLCNLey4HBL9+Aqf
	 0EmhIrCDJD3n5/5ylUaj7GOUHsZUlK0yBA5uPNqGHbvMOqDzlmcjHBTv8F1DQ/P3qThk2
	 lwJ9U7OyBs4nLpwoLg+EDVRaxdiM/v4XQfW0O8kMk+d5ZfqTJbL+7JeYyxCvKtJU4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AC1606A31D;
	Wed, 16 Dec 2026 05:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48AC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9005268D0D; Wed, 16 Dec 2026 06:56:46 +0100 (CET)
Date: Wed, 16 Dec 2026 06:56:46 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Pedro Falcato <pfalcato@suse.de>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	David Hildenbrand <david@kernel.org>, netdev@vger.kernel.org,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Simon Horman <horms@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] tcp: fall back to a copy at the folio refcount
 limit
Message-ID: <20261216055646.GA19945@lst.de>
References: <20261211172730.32051-1-mason@kernel.org> <ayEZoV8E4-V3V_J5@pedro-suse.tail5790ac.ts.net> <1797334866.1.33845.0@kernel.org>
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
In-Reply-To: <1797334866.1.33845.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 15, 2026 at 11:48:34AM -0500, Chris Mason wrote:
> > Perhaps what we want is MSG_ZEROCOPY_MAYFAIL, which users can then use.
> > (or the inverse semantic, but I don't think it's useful to switch semantics
> > for userspace consumers of zerocopy)
> 
> MSG_SPLICE_PAGES is already just a hint, so its callers shouldn't need to
> opt in?  The existing comment says "Splice in data if we can; copy if we can't."

Yes.  There's no point in yet another fragmenting interface..

