Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362147;
	b=acGoMXoW6upjNhJcFfSo4g5nnrYXiNUNe8916Oo/JcTOH8rNfQQytD1svjRBaJzEC+kg
	 8GmKcoW6GwASLcj0hgrPkCHBe9BoulQ81md45VJZyNVv/fCofpoA83/odZCVd44nNCLKV
	 +jlur2Iolzs5z1qWYOb4YmNkmlnaIHEUCrtAWm/ASVavhryzF8fgZjRndy5eCXir/XM5S
	 aFg0fw8vuxOyrq1GfKqJqq8taRd9XoJmJ1jhCgcl3gdw+PMD17zHtNaKSfTtCT/MJ6yax
	 54xlfu8jPIgdHdYG5H4GXAAayo/I03m/XAbdMDOUbRPE8umSMw6To3sN2k5PO1+xxxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362147;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6zQpXH5I+9JCx2Bz5XXBLf3l2pVTsH1phdROLrkDet4=;
	b=aYdO4CShFYt21TRiQjly9w77ceh0xFBZDyy9xXF6p4atHIiB6bjRNjl8GM1ZmI88X6PX
	 Pifu/LEA07EDu0bFMl61olSF68BWshRmNZ1eJkcepGzchK0Fpj23yEEFyEUCAnXkx2KE5
	 ywOrhQyw8nhnSzAMqzAhfNQ6C7UwQzcK+ArvH1IJVaoE6eeYHryLG4O232pobUZ8LcUc4
	 dHE39aJVfB3/8MPNsVI3uESVJHFUG/su7moO25t/75F6VLjyEOqV9C3+p/zF+CBjwU+7T
	 5fPsZCUmIAOLQtPO0gdU+HU+m90r2werbc/WhvbXnbIUZ2GUYrC8hML0Ej89FfMdmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sDi1NKKF;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A13E606A31D;
	Tue, 15 Dec 2026 19:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A13E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sDi1NKKF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=6zQpXH5I+9JCx2Bz5XXBLf3l2pVTsH1phdROLrkDet4=; b=sDi1NKKFNsOSE4HXSL6Pai1/eg
	6/mizMjrpV8e0MYgMfBs1zWlrYX/r/JrQl7uOkFpWTZZwej674APVTq3lHEM6IrMJ5oDV4XoH6qwI
	gvcRiIZllaY3TGHIhuKVKDEsVNtEfJ87e1ceqnwL0AIJTuWxY0jYXe24+GcNnzqXFjxU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdXzp-005LMi-PL; Tue, 15 Dec 2026 20:15:33 +0100
Date: Tue, 15 Dec 2026 20:15:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: David Laight <david.laight.linux@gmail.com>
Cc: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, git@amd.com,
	vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
Message-ID: <2c83f753-3d0a-4c1d-8821-8ba9eddc4b81@lunn.ch>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
 <a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
 <20261215184047.700c7496@pumpkin>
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
In-Reply-To: <20261215184047.700c7496@pumpkin>

On Tue, Dec 15, 2026 at 06:40:47PM +0000, David Laight wrote:
> On Tue, 15 Dec 2026 15:50:20 +0100
> Andrew Lunn <andrew@lunn.ch> wrote:
> 
> > On Tue, Dec 15, 2026 at 04:01:15PM +0530, Tarun Maddipatla wrote:
> > > The driver does not support automatic transmission
> > > of IEEE 802.3 pause frames for GEM. Some GEM platforms provide
> > > an rx_water_mark register that triggers automatic generation of
> > > IEEE 802.3 pause frames when the RX DPRAM fill level crosses
> > > the thresholds programmed in rx_water_mark register.  
> > 
> > In patch #1 you unconditionally enable symmetric pause, yet here you
> > say not all devices have the ability to generate pause frames?
> > 
> > What about acting on received pause frames?
> 
> Isn't that sometimes entirely broken because some ethernet switches
> propagate received pause frames to their other ports.
> If that happens one system sending pause frames can completely stop
> transmissions.
> 
> But if a switch doesn't propagate them they are pretty pointless.
> A switch can send them if it is overloaded, or change the discard point
> when it receives them - but that is all unlikely to make a difference.
> 
> Pause frames can be useful on a point-to-point link, but not really
> otherwise.

A lot depends on the architecture. If you have multiple output queues
with different QoS profiles, you at least get the dropping happening
for the low priority frames, rather then the overloaded system
dropping frames at random.

Some switches do propagate pause to other ports, but most don't
because as you say, it can effect other flows.

There is also a completely different use for pause. It is not
applicable here, but some multigigabit PHYs run their host side at a
fixed speed, e.g. 10Gbps. The media side does autoneg and could be
running at a lower speed. The PHY takes the bit stream from the MAC
and reconstructs the frames and buffers them, before sending them out
at media speed. It uses pause frames to slow down the MAC to the media
speed to try to prevent its own buffers from overflowing.

	Andrew
