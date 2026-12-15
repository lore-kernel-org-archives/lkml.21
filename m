Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345706;
	b=fcBiPlI3w9cB779lGAqGQyI7DYs8/DC7UAm0Pxtuzk8Nec5wIm6tnhe7lrgYK0LmIFwr
	 3n9wuXzjHGPSAdypCnBcEZT3ecaFb65ElHBakbMCR44wItCoYN/59S+zWyB4mbtLXZ1SF
	 8o1uWqNa06Hl/79Dmv47bh3+6+e/9Lep09KzV7FFatB0ba+Az5Iv5d2yx2RE+eqfu/3XJ
	 zRSw0LbDDZZTBWt7SVymKMo4rYSbEoYf74LUx4sxMg5WY6vJNbIfXeQqbX+H7KPErFAw9
	 H9mFydJlZUAVmJHQBp8StOrH3IPVuFCbF1RHfY9n84OaOMcl9x20hwWgn6LHbGrnjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345706;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=B0uTB80WAzIuXTM/jNf646S/PTkE8YN0+2CnfgAAP1k=;
	b=P+8igydoVGLHvdbIXq7BLhO6dsGkPFGZMF114tmgZ3qB/bOm/Jl3XeLr9RxlE2h+ayag
	 Jnjg6UilqDYp2RHHEJZ/5TPQx+fctqNbbgmA8JKhH9/6NMTXVJs0Dl3b6aFHTh48tG++X
	 sGp1EiaBGtQD1lLviecT7BKfKlc1Map4oHdzdJU3ljARrxNHlBjOC6SzkU8d78VUkwvQZ
	 +VV7sKg1/aDeq8KMZpohVadLHDDGwRo7kLppW4xRR/PurR3S/9vCsTMuPBA6XGSupypB1
	 gwdssaMpjqDHDgYM3UTfgyH6ch41I4sSVGTCDE8SDtctqubuPMmV2eDBb6SRcKZaZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1piQSFNr;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C5606A31F;
	Tue, 15 Dec 2026 14:41:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1piQSFNr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=B0uTB80WAzIuXTM/jNf646S/PTkE8YN0+2CnfgAAP1k=; b=1piQSFNrln1pxjnU8pQN4pZ4EA
	nuFlWoFffdJ1XwpQqBUMKFI/xBUf2AO9YiP53u1jliH68EgjEH/nUoLsrVb+4EksRsLj/Ymz7imvW
	5WY6zak1qKoLFuhQmnX8R5HEM0+GoMF7MtACD3tm9WK8FPEOvWRYeoDJ4agH7Xdz0t1M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdTig-005IqY-4u; Tue, 15 Dec 2026 15:41:34 +0100
Date: Tue, 15 Dec 2026 15:41:34 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>
Cc: =?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, git@amd.com,
	vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 0/3] Add IEEE 802.3 pause frame support and
 ethtool pause control for GEM
Message-ID: <9b7aeada-7158-4b0a-8675-de8add7cf558@lunn.ch>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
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
In-Reply-To: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>

On Tue, Dec 15, 2026 at 04:01:12PM +0530, Tarun Maddipatla wrote:
> This series adds IEEE 802.3 pause frame support for Cadence GEM 
> in three parts:
> 
> 1. Add ethtool pause parameter support via phylink
>    - Route ethtool pause parameter operations through phylink.
>    - Advertise symmetric pause capability for GEM.
>    - Allow pause settings to be configured and queried
>      via ethtool.

Since phylink is doing all the real kAPI work, it probably is not an
issue. But please could you run the recently added self tests Maxime
added for flow control/pause and make sure they pass.

      Andrew
