Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310989;
	b=ESvMOKHbrhKdjvKnpnm1UgZnh+MGKJejxqtHlwT8bK6NkJWiy9myL6Q2T0+4jm610PaF
	 C3TVvrBnH65HXbgzOQxS2qjLMNKLVIQ+Ngj7Eh2upvHVGKgzx+YFTMjejBd5uH2RjFvS/
	 2LnpMXG4lFMbZZLZ4NDXIWz3qfsKSPxXB3eQ8A0/czj/jdAFPNPx/pXda3p4ppRitIZ5R
	 6b30Vb+twAm070iNAvw7Gckhc1PJDZffDcBAMdPF/xAYW6MIiCcWRG6E7O1I5NQ7kjR5k
	 3IOJ1apEvhmUEl49Q9zL70XRUL5O1ztU2LhK4fF8CwClLemJnV6EzvbFy6BqCCfcvWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310989;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k8dsw7Q7Ulwnb9z3iRZr5wGcPPG1IxOnPcY+mLGHMU4=;
	b=Cl1MleWdW4nCCBHbi5kGwIATZ9d/l8pRXXltxuO4O7UCZnuuavNgIZJTrw9TbEgV/fxJ
	 qbZPxcLXaL4rwSe/3ilv0ddoVLPvMkdv2o/rYwyL83oBt6eQjYLzxuo1+XAuOX2SKiXxE
	 TL04Zo1lYUKaMuKicUAogcxOjEiSAD+ThTmVeBFwBNkiCUgXuyjuNgO4SQyMpU6qwiVJn
	 1QSljvuMqhdXV3hmJE/EBiLP7xB3qm3ppsntpJJ4xaeB+y+IOX4xe7OZZMreouZBnJkJ6
	 am0N055qtIkSMzeZiTkfvqY3htJheGE4Ixxg2sNREIIIKKD7TLuTyOf95Ut4F0AIKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM1S84lG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86440606A31A;
	Sat, 26 Dec 2026 18:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iM1S84lG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF2A1F000DA;
	Sat, 26 Dec 2026 18:49:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310989;
	bh=k8dsw7Q7Ulwnb9z3iRZr5wGcPPG1IxOnPcY+mLGHMU4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iM1S84lG3zb90Q3AoqtHzk0kNsgXqGuH79EhZ4ao7xEStDuZpAYBrIjoYd+pp6QH5
	 ZksPFhtz9eDj6VWukAdJz59Z95LGldLmWc0x9qxHXhDMpsIuYvrWNeFnrz+TjDt5E9
	 Wo8mWQ6VkAu/kGAXD6DKdeDMTUiblDUG/0sxqxxIFUZq/BqkzjJzIudMNfJxE0VNul
	 49ManEqzA2dQlWXtX/ft91ljM/Kld6BrhKfsnXOIhLWfSy4NkkMRviBm4yIii6Gp/q
	 rm6IDhp/eUWfrVOaWqo1l31IZAaBOD/ZfL428li0B/OPrd4F/xA5VfaxJx17gpj25t
	 KUdz36BrXSxZw==
Date: Sat, 26 Dec 2026 10:49:48 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Javen <javen_xu@realsil.com.cn>, "hkallweit1@gmail.com"
 <hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
 "davem@davemloft.net" <davem@davemloft.net>, "edumazet@google.com"
 <edumazet@google.com>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "nb@tipi-net.de" <nb@tipi-net.de>, "maxime.chevallier@bootlin.com"
 <maxime.chevallier@bootlin.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "daniel@makrotopia.org"
 <daniel@makrotopia.org>, "vladimir.oltean@nxp.com"
 <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Message-ID: <20261226104948.4945d198@kernel.org>
In-Reply-To: <3291a41b-d425-4548-b85d-c8a152492579@lunn.ch>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
	<20261219131934.7a36dbf3@kernel.org>
	<b72f392c972347e8a60937794e27545c@realsil.com.cn>
	<20261222120511.59be4527@kernel.org>
	<15b6faa82d134906b2ff17dfbd668c26@realsil.com.cn>
	<20261223152843.68c66669@kernel.org>
	<3291a41b-d425-4548-b85d-c8a152492579@lunn.ch>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 24 Dec 2026 11:31:20 +0100 Andrew Lunn wrote:
> > I'm very far from being a PHY expert but why do we need this state?
> > Can't we evaluate the condition that attach uses every time we need
> > to know?
> > 
> > But in broad strokes - yes that's what I meant  
> 
> It is history, and to work around issues with semi broken hardware.
> 
> If i remember correctly, the Marvell PHY hardware is partially
> broken. The Marvell MAC PTP hardware works better. However, typically
> a PHY PTP is more accurate than a MAC PTP because it knows more about
> frame boundaries, delays etc. So when extending the kernel to support
> multiple PTP engines on one path, the logical default policy would be
> to use PHY PTP over MAC PTP. But that would break existing Marvell
> setups where currently only MAC PTP exists, the PHY driver is missing
> the needed code. That code is however lurking in the wings, ready to
> come on stage.
> 
> So we have some complexity to avoid regressions for existing
> systems.
> 
> It is also made more complex that ethtool/ioctl can know about the MAC
> capabilities as soon as the MAC probe is complete. However, most MAC
> drivers don't connect to the PHY until open, when a second PTP engine
> might pop into existence.
> 
> I don't know if we can return ENETDOWN on all PTP ethtool/ioctl paths
> until the interface is open. That might cause regressions in
> configuration?

Yes, my intuition is also that risk of regressions and complexity
outweighs the benefit for returning ENETDOWN.
