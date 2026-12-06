Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524531;
	b=sRm6do7Sm/lD6LpzhSBT20UtUVgYELIprLeb7P34Gb+KRrGfqIgknpb7JOTX9uz19B8f
	 XVx2vJlKpIem133g1fMvKWiGoGlVKaPXTZm63hihCH7RfdYGPxSHI5yZhkSSa1GkXpLOM
	 w4WDkf6F1GXW+ARfrOLndmqJcqpP7C57R+UxyPX5gDCK+/4rFJTL43sVQbsw2NBKY4v4c
	 oy0zAU7EBx88bMPs3XqTCEH9jUpCo/yUpiJlgHzu9xCsuMMX9y8JO6U0xTtFo0vRezDX1
	 vsi6sp+Cu79H2s3/cP25r6/MlKiz4LzKqLWDE3oujLGecwr+j+rzQhF7y+QvujzSUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524531;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2MHKQgTeBUHa2nj5kjxZ0ZXsrqMB2XhBeTn12p4+04c=;
	b=e7XfyDT8Ew+pXGHBI1PxVxSVadZ/OLJ130aKZDXEAKUbSYq3SBuJxWgxlJiT31dAlCy9
	 LutX7bGv2Mx+XTF1d2nO7lNrsqTnzPD1UJPwgVlNt18GgRKTfQXuoxmxVoB9D7+eEc3l3
	 wkPRNUVbP5Sgrj5FPRWs7sPIgbqX9Hd2XXU4EbVEjSU9ewFzAxPrqcdgulpkHUImjE6xW
	 +HBKT248KL/XoadA7uCXuCNRNYtSQV+4IfVkydADbSXMC4r2MYabVt8N4jRIA9nR29GSw
	 lA2CkDiRHJ6kSPSO+1M4XKfsbbgBpZbPi51m6CWeuGcJfo8On2bhpFIkUQFWJqKm3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=z4iR9vJ5;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699EE606A31F;
	Sun,  6 Dec 2026 02:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=z4iR9vJ5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=2MHKQgTeBUHa2nj5kjxZ0ZXsrqMB2XhBeTn12p4+04c=; b=z4iR9vJ57cIWHDzOdaoIsZsmUI
	5J7aSWgoP8J2u/F0+ijLGDMcDcKqfjCquyW2Cin79BWfmakLGjZ6zAw1v2z9wrd1cVbsLasKJHGd0
	trBDXHo4nD9X1U+mzYakjnHy0tbNu+WrtwDtwoDm8rvFeHX2lbzlNzPlNBWVN/vdC8WI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xa25X-003Tow-D1; Sun, 06 Dec 2026 03:34:55 +0100
Date: Sun, 6 Dec 2026 03:34:55 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Hee-Suk Kim <hskim@dilluti0n.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	netdev@vger.kernel.org, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org,
	javen <javen_xu@realsil.com.cn>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
Subject: Re: [PATCH net-next v2 1/4] net: ethtool: add 500baseT2 link mode
Message-ID: <c7081f74-9e08-4fc2-936b-0219bcbd3b4a@lunn.ch>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
 <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
 <31418f01-3ec4-413e-8842-2717e04fefe7@bootlin.com>
 <87qzfvzofl.fsf@dilluti0n.com>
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
In-Reply-To: <87qzfvzofl.fsf@dilluti0n.com>

> A third option would be to switch the Giga Lite capable chips in r8169
> to PHY_INTERFACE_MODE_INTERNAL, but I couldn't find what the GMII/MII
> labeling there is for, so I'm hesitant to drop it. Heiner or Javen may
> know more.

Since it is internal to the SoC, and magical,
PHY_INTERFACE_MODE_INTERNAL would be appropriate. That also allows us
to postpone the decision if a dedicated PHY interface mode is needed,
until an external PHY with this capability is found.

	Andrew
