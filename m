Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102897;
	b=46LGiCMzaiYNl4KfeLhTHqJZmWPmQyHBr8G+LdGzA2zRjJI0Cvj4qPczhQvwiU0Q5YiV
	 9HUGVmpY1SSpIBS3xC0G1hJpAGRt0mCrCU7nOYLjYPgUpJivjPiYJIY7K793cUy7c97N/
	 pfW6WMOzo99F0AxVeFuGtTGb0HjEKVeTut1fYYAVRXrahBvX/DNfprdHniN91rCi12i7s
	 DPS2fO4FZOA3G2QjX46tCD34JF4OZaQMOZJ0W1TkaQFK1ZiJVcZIYga+mAeLLoeGbMBBd
	 hIWTNhLjYyHlfCUB+yPH4V14LvsKCtj2QRWFymp9I0UxOaMIysUGhvY91cmkP5D3pqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102897;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cOT6MI3beTrTZ25csm57I+85+2M3+Aq27dn9RJJU0BE=;
	b=M+sa9cklrEjMcNdSnUohnrgGE1M2HJx8McuLxI74Q+VqbWFDG7+lkERsg2+HIP5Mh4kC
	 Hz+76wEG7iYHbUAtJBlDdiwl6TnhJ099qaqaGl8tXLzGL5ljwBHZ7Vcw8q+M8dP+14ptD
	 WlWw6nwyQkPbSGowNqTY2NNSS/QqudeLcw7tjLLyt9VSxqfw8LautHTRhEypjS9n/U2Kn
	 yFq7VNOeAZkOYrbV3CT+Y8z+FYb1xDnoZN0jCrvCmbmtyiTFW0UeelbTVl38E2djjjOAe
	 9NkECGOTz2VmTAZiLrrzLGuZ9LUDqT4CEAwVyrzOsFRzbJuoaCMwcGBziOeRUTuzCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=VFSYBx0U;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F95D606A31A;
	Thu, 24 Dec 2026 09:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F95D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=VFSYBx0U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=cOT6MI3beTrTZ25csm57I+85+2M3+Aq27dn9RJJU0BE=; b=VFSYBx0U1889fvZ1YdRV84HWZU
	zyzxzSVyMQz62jaGmPwT4jT52kJ/DkpI/fnMG5cphdwwqJbVLQWzCyjDxcq6u5x7447GR9e/DR4qJ
	V2vKz0xRszg7ikJWviGtLTY0ItZxDrs+y9IjkqO8XJnInQ6YqQfBDWbYwvwk5eJGm5KA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgehO-006stB-7r; Thu, 24 Dec 2026 10:01:22 +0100
Date: Thu, 24 Dec 2026 10:01:22 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6] net: phy: aquantia: add get_features() for
 AQR113C
Message-ID: <4738a6ae-22c6-4535-b772-ad2829418726@lunn.ch>
References: <20261104-net-phy-aqr113c-fix-pma-capability-v6-1-d6d4718e45e3@oss.qualcomm.com>
 <ayvNBqAKpXgtSYtk@QCOM-aGQu4IUr3Y>
 <1a074978-c969-4c32-bc1d-f003a60d4cab@lunn.ch>
 <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <ayxzwjDX3_o5HUJD@QCOM-aGQu4IUr3Y>

> Out of curiosity, has a generic fallback in phylib ever been considered,
> e.g. a driver flag that says "this PHY has C45 MMDs, use the C45 abilities
> read even if found via C22"? Or is per-driver get_features() the preferred
> way?

A C45 PHY which is discovered by C22 is a bit of a hole in the current
design. The PHY driver can happily use C45 accesses, it knows they
exist, but the core thinks the device is a C22 device and limits its
accesses to just C22, except of probing for EEE via C45.

There is also a mixup between C22/C45/C45overC22 bus transactions, and
the two different address spaces, C22 registers and C45
registers. phydev->is_c45 represents both. It really should be at
least two different flags. The PHY driver can then say it has C45
registers, allowing the core to then probe them, independent of how it
accesses them. But the conversion is not simple, and nobody has taken
it on yet.

   Andrew
