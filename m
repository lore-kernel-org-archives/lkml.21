Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797692019;
	b=DZfOyWTgwxbFgPjuwLIUihSTWS7oTlTzn5WQJbvrcXFKq469uIVgWMOQiI6WuY3kRn5y
	 Yi0Lr7G2Ld+z/AZq421/wznesgXMXz1CAAM9ktw9O0/I/dhmrW4vnJNqjqbjudOEfT2Nl
	 i+dTLhrxAvxJksYJfBP3brA45gwo2PcyGuxvDc5k+4IjGgQyw1mxXgwgLWEiK1CytJcA9
	 8LWudLtpXQJKPSqmXmkETVilyX8f8o/8tEfaRIQqvOhrtkJOfMt/1pIxFNZKnNyQAId4U
	 cHK71YhggqAFvWnivqsVDi3mEJb1OxhnWY2XE5uW4EnuSrxcs3CE6rp/ppgb3BxSxzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797692019;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xl72hDYsWH1MetVUGtmP1ugweuOpp23j+HuRO6fYInc=;
	b=pDgTW6gtlEK0fQ4DWqqybvFfXT1s5nmqxw29Lz4T9G/I14Cy2zQB8P9wygUY9vA9E0eN
	 TzwW5oY7hJdmrifX6XUFZqew7mN4pLHRRoEMkowKqswQy5t6zBeg3iqCBqYl4oe15xHXP
	 iGUOPPpANHrNESsNFuh0epIx4am2Mn6MtspK3j9S8Db+3pLyIoF6JYImlST8KuyURvSB6
	 eecZ6AsSK9nTqgdIvUPy60qsJhyQ0ZEtw/0qqz6OmyjoZCrwrY167Sh9eWoeWnIkgEJdN
	 ruGMKFN5RpJWC+J5uJDOSuglLbFX7QS+ivFeHCPcu48HCK8OTR8WfuBdB8O7Bh9ahRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrN08CNW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B43C606A333;
	Sat, 19 Dec 2026 14:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrN08CNW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A8E1F000D9;
	Sat, 19 Dec 2026 14:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692018;
	bh=Xl72hDYsWH1MetVUGtmP1ugweuOpp23j+HuRO6fYInc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hrN08CNWdRiId6bvMnXhF7ZFCR8WGI75/ORj0oUfPHDsd4hVSTeL4U4Hv/Dp2/mXK
	 44jIrvxvmVJV3D75XayOzRCDU1TuASX03TmKibxVwGqLGoqb/PXFEGmu1f1owrnsf7
	 myra9lu+oWQzHMvjD7wJkANpn1m04zKO7l8G/hUrKoVo41z27Xpi3kd3M5tR31U4DQ
	 6WRL2ibFtW1d40Gmfaz5bYyBfZP9RCty1zeZRL0bx13KjO/Zo/UWLABBJWm1UlRpAO
	 OdeoiG0icT2jE7Ep8kVfFx7OggUKOev8hr2WRP7vx+ir/EdkXIhh2DDcLn2+rRDFT5
	 wxLZRuiDk9Qlw==
Date: Sat, 19 Dec 2026 06:53:37 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, Andrew Lunn <andrew+netdev@lunn.ch>, Conor
 Dooley <conor.dooley@microchip.com>, davem@davemloft.net, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Madalin Bucur
 <madalin.bucur@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Vladimir Oltean
 <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, Russell King <linux@armlinux.org.uk>,
 kernel-team@meta.com, Stanislav Fomichev <sdf.kernel@gmail.com>, Bobby
 Eshleman <bobbyeshleman@meta.com>, bjorn@kernel.org, Dimitri Daskalakis
 <dimitri.daskalakis1@gmail.com>, Daniel Zahka <daniel.zahka@gmail.com>,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 0/5] net: drop un-necessary carrier off for
 phylink users
Message-ID: <20261219065337.33bf40b0@kernel.org>
In-Reply-To: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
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

On Wed, 16 Dec 2026 11:50:09 +0100 Maxime Chevallier wrote:
> Feel free to defer this really, no rush with this one.

Let us celebrate the rare series which gets no AI comments on v1
by applying this :D thanks!
