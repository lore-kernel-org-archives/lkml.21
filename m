Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178035;
	b=oaDA2d3M0KWRXFEY9R8jIp2boiWVH4x8Cjiv2OGfDyFeX0zbkLcijruG9wBQcNnCb8Il
	 VSrexTOgRQcrXBu8POV1BBEi3Quzh52NK7YeuJm7Y/ZDr3hL9PX0iWXafd5v1xbZWNmhr
	 SJRHnuri/oJLHkvmVD7ceEONMMVeIca1hoC4VgZ3t8QpOdpEdfuQcoxdtQEBL8/1pUBG9
	 MS4SifXQsojwsKClb5oi8def1j7qRTHudXoJn+2W/aM7f6h9ltE2OYiINiwcRaPAFBfKE
	 DwnBFjd8xiZsngEanSnHbe0MVhOGjN85OsiNDfPw0qJKEOWKt/uv1tVlCDO9gXvCHEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178035;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+IT2qrpsBu6XCbvuX9c2XB2+oK2k1RrOS0VDhwrdD5k=;
	b=a1UEC3KwBj1+LgU/QjEBl35YajjyCZqmQXJka+rBgnO5jexnEd+FLj64rh4ZXaj5T+aS
	 NuqY1TXbjTOwddjdVCYBwwEgNES1E/aWCOYQLHQnneWNN5uUrZYP8tu7VISolLvsJlZ9z
	 O9yJl3GBcVDVLa4ZakF/0nm6RmKNnnsI1VivGEfzWNwbCjU8oJxsWcnxrk3deE39mX1bJ
	 rw28tzuSacjO/85AvFTifPhz3noHn7+PDSQJaOnl9MPKkEiR4XA7ceeK8yQGwFiTBsy1S
	 Ol6bnDDCBJ7/VrXmDsbMb4QpeBZcKwMZuxDnDksa/ADAGp4dqRETTAx2keQdb5iE7rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b="Nge/v8QA";
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27C860A262B;
	Wed,  2 Dec 2026 02:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27C860A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=Nge/v8QA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796178033;
	bh=+IT2qrpsBu6XCbvuX9c2XB2+oK2k1RrOS0VDhwrdD5k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=Nge/v8QA2k3PkI6Er7Uekx+OzgnkoaF/5oD+HKlbexLvt4MzxFeL67F8WpQUuqs8g
	 HjZELU6NSCtCrSlIKXyePW5A/FJ6s5aP3bY9t5kwOg+bhrK06boIyIvYTKB6/EoEAL
	 DGK4NA1AmNBmoo84oIfCBNg3zxgPtye8jIJ11pvM0ODEF4YQCfE4EQfHqctlbkSlB8
	 c5X8qWRzGX/pUa+00guMPvIoldlYjHBcrze56oLQWRyuYL2hKLrnhDj15SEKBZhpTV
	 rCNSKfqs9ONVYiwq+MeaI9cefhmgr545wXc5Lm0GFcXAhlBzJm23ACv/0BR1LoQpXf
	 NEXcAzu3N+ZKQ==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id EB61F81B3F; Wed,  2 Dec 2026 02:20:33 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: netdev-bot+sashiko@kernel.org
Cc: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 2/2] net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5
Date: Tue,  1 Dec 2026 23:20:14 -0300
Message-ID: <20261202022014.2055591-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179612030337.3146.5561100766700468211@kernel.org>
References: <20261130101700.1715598-3-magnusleatti@kernelriot.com> <179612030337.3146.5561100766700468211@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:18:23AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can the value of wake go stale between rtnl_unlock() and the netdev
> teardown?
[...]
> [Severity: Medium]
> What happens here on boards whose eFuse holds no MAC address?

Both were asked on v2, and so was the Low one about the delay. No code
change since, so same answers [1].

> [Severity: Medium]
> Does the self-arm sequence started by motorcomm_reset() have time to
> finish before power is removed?

No, and it doesn't have to. I read the registers at the end of the hook
on a test build: the chip hasn't armed yet, PMT is still 0 and the MAC
filter is all-ones. "Power down" comes about 0.3 s later and the chip
finishes on standby power. It woke 9 of 9 here, one of them after 15
min off, and it woke on Giuseppe's laptop too.

[1] https://lore.kernel.org/netdev/20261124131805.3303833-1-magnusleatti@kernelriot.com/

Magnus
