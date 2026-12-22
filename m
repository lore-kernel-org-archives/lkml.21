Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975985;
	b=uNfTxyfa035X8YQwfJS60qZrK+iYdbQaJLZv2NBGdlqgRt6g6Oq2cC6E3yLPfwUTbwwi
	 qC41/8mnzU43HgqwB2uOb00oXvPj0jVtJwC5Xx/5R1ej/2F47uWiygtYMsJ69yF3/NvOP
	 kRCKbgEBSvkrHlXrTKE11N/5eWgZ4YMcyqJh/wmdfFx9sqF8VERpqcHJkQd02mUIuFS1H
	 Yn4Hg07XP5LSs6aKa9uuTf648xn1kA11Y10si+fM7EeWC/Toc7NbJ1Z1qaGd0yw/P+xsg
	 AokPCaFI6i342bzyKkea0/3KWOAFARYc1a17jAWIXrfLk16rkWtVF86NS9UlacHkQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975985;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=KWwg9mVy9mKuerprlfZbPdr36G/wXsOrUQZTjUb3098=;
	b=EbySnRsYNw/Dd3icgf3OL1X1QNoA9Dpodcc6ZSh6h9wMWyDQMkDtgO9Kr2iY8AmrUrYE
	 D7/EnpQqsbd+p/ocs6mooFyynAC9s+1GisMsxsbMXy8rHuiIxnOoI1QMUXU3Jb3/cKhrV
	 ujDyeCSVOfECD5WVpwDTa/LQiBRy7wwxa+BFWGC7n+tUfZKPj7K7jfUDcuw7jfKAJPhWG
	 8vfSPVETkM0FmKAP3IkTqQuFJYDRu3oN/eUkDanl+hvEJbDPa6eFMnCnz8PWImEI3fAlc
	 wOzqCmSOnrmkESv4G90eT7U+KmuR93N0dTXazwzfXM+l2hXs1hst7ppb7GoAkaIFsgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OEcCOJzS;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E7C606A31A;
	Tue, 22 Dec 2026 21:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=OEcCOJzS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=KWwg9mVy9mKuerprlfZbPdr36G/wXsOrUQZTjUb3098=; b=OEcCOJzSARRnFFU5vtOQzKxtyM
	u9j32qXN9fz4MaGtN8TeO1uJCVWZlLnegirdnAAUXzue8hppE15c0XmNHkD85H4F0ZwxijeOlDLrD
	JTSDtpDz3cdTj5LbjD3Blpvvr+6Lo+M2n9W3FVF/ycZ333bBIMPpaJlcnSIHrVNKSXCI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xg7gL-006de2-Mp; Tue, 22 Dec 2026 22:46:05 +0100
Date: Tue, 22 Dec 2026 22:46:05 +0100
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
Message-ID: <d47172c8-6f0d-4c63-9c08-65e42ec20eae@lunn.ch>
References: <20261217-umac-v4-4-5b09ed224277@9elements.com>
 <179787964602.3147.1865819792049186051@kernel.org>
 <DNQS97RVBW38.2T8Y0GJN7PB7Q@9elements.com>
 <e10fb559-4ef5-43d2-a1c4-c69caa7fe58e@lunn.ch>
 <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>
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
In-Reply-To: <DNRDFFK56LWU.3USPL92JU0SUK@9elements.com>

> The MDIO as independent dev was how HPE's fork modelled these. Tho, the
> reset line that is used for the umac also covers MDIO buses, thus I modelled
> them as child nodes of UMAC.

So it is not clear one way or the another. But a shared reset line is
always a bad idea, and often forces you to make two otherwise
independent blocks of hardware one logical device.

[You should go talk to the hardware design crew and get it fixed for
the next generation of the hardware.]

> What I *believe* could silence the LLM is to allow
> the nsci block to yield only the MDIO bus. Not sure if its good idea (my gut
> tells me its kinda dirty). Do you think it makes sense? Or leaving it as is
> woudl be fine with you?

I would leave it as it is. As i said, there are other SoCs out there
with one MAC providing a shared MDIO bus for two MACs. They do tend to
be symmetrical, both MACs offer the same features, so if you ever only
need one, you pick the one with the MDIO bus. I would leave it to the
poor sole who has to support a board with the wrong MAC in uses.

[I would also again go talk to the hardware design crew, tell them to
stop penny pinching gates and make the two MACs identical in the next
generation. The saved software NRE will probably be cheaper than the
grains of sand needed for the silicon.]

> > however extend the commit message, to try to give it more information,
> > to avoid the comments. It is just a tool, so don't get
> 
> Sure, I just didnt want to make the commit msg overly verbose. 

We have an interesting problem here. LLM generated commit messages
tend to be way too verbose for a human and we ask for them to be
shorter. Human written ones are sometimes too short, missing important
details answering questions human reviewers have. And if the commit
message is to keep an LLM happy, they often need to be more verbose
due to the lack of context between reviews.

The happy balance is hard to find.

    Andrew
