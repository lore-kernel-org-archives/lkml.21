Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935284;
	b=qh/067rIcJKw0I0lgxlCpyYfGHNy3n1OykibsBTZ55Ka9tqF7H7iL/U51AFEht8XzUXI
	 653XvRc9pkb5m0G9eKRTLbPxxpn0UL+s0kXnviRPj5o09OAXrMO6eTX8ODJqC31GO+JkJ
	 2BPM7fsLRF/zuaKxpEZ14bCJpHXgrgEgdMTdTIY8Gj3+HCK1TJfGWBNPxtFR+sO9+pUZl
	 WfQHm+CyWVanGl7TbShDYBmbA4S9yWnws7XtyPycGLnWLxiy6BXFE1Ws3+TSLcG7kIeni
	 brlep2G9pa8f6GXK7ZBV/EYb+JuLTbVV0Z+sc85ykJjBPdYqxG/OrIk/kXE+6BepYfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935284;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Ynw7MMxBp6Ku1k5OUU+CqR1oEuDFjrpg04ZZDqCCXqo=;
	b=CMjy3TIA9aICOBdab0EyVmH7Sj2f2hB5pBC48VP+rMZ30bsqxDGkIuLhxxkQVDH6+eIJ
	 9jPUGTBNHbzke3IRLbkK+PesLsi0WnalvUZHrzRGIND73ea2nV2BAWMmp5kQUrTU+w3n1
	 482MKeFTeVj5yJnj6iY7MWqOS1zjE65Xkp5VpvtEVhcKMAyTqHh/QIbjcXzls33Dx79cT
	 Gb/MlglEKN++oc7JwWFCt8LLDgK8k6pzSGQac7Ic3/9KY+ftZoLET1WJE3p5CiQpPJbg8
	 6Cdc6J9RayzPQzkpugDeXdf8Pa9u48guBk1vljqg1Oq+dGlQ7lf/6SJp1ps4Y7AeZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LrbuLk+n;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E688D606A31A;
	Tue, 22 Dec 2026 10:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E688D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=LrbuLk+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Ynw7MMxBp6Ku1k5OUU+CqR1oEuDFjrpg04ZZDqCCXqo=; b=LrbuLk+n0XiyKanX222K2bh2DM
	dW7uGUyw9FsFr9lK/7RpPI+mgHBubV4o/vvTZFQPzXtuj/PxWJ8vaNticiwgJLZeHjXSSVa39hba9
	+A81lJkzB9285GUw3n0KD2aDT2ofQBFBlCsgVs5zDP3pkYymvIhOAfbDQLDmsFM1mWyQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfx60-006XxV-4o; Tue, 22 Dec 2026 11:27:52 +0100
Date: Tue, 22 Dec 2026 11:27:52 +0100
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
Subject: Re: [PATCH net-next v4 5/6] net: ethernet: add HPE GXP UMAC driver
Message-ID: <51e8987c-a0a8-48ae-a938-044446d2270e@lunn.ch>
References: <20261217-umac-v4-5-5b09ed224277@9elements.com>
 <179787964766.3147.16663954144813611385@kernel.org>
 <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>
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
In-Reply-To: <DNQUBW9A0PT3.1JZ9BFTDCSHUJ@9elements.com>

> > If the reset also clears the PCS registers, would the management port
> > keep reporting carrier at the old speed? Its PCS would stay at reset
> > defaults until the external PHY link flaps.
> 
> It does not clear PCS regs. In the previous revision there was the same remark,
> and I have checked that case on the board.

Maybe add a comment to the code, if there is not one already. Knowing
the scope of a reset is something a human would also like to know when
debugging issues.

> Again, all boards "in the wild" are having two UMAC's (phy and ncsi).

That is not too strong an argument. Can you at least make a single
instance design fail in an obvious way, an error message and return
-EINVAL?  That should keep the LLM happy, if you care about that, but
also make it clear to whoever designs such a board that they have some
work to do to get it working correctly.

	Andrew
