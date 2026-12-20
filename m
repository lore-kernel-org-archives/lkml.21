Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797731117;
	b=R5OxreNOI+PD78Wb74sF5v3gXMPzE5FAs4tNFKzKa2rCoPiZSbp5phvMDagiDY1NPNot
	 6VISSz+iFg8+VpX/JVPNrsHwlQnH33tgqlWEi5gQcKUx+6NbW2lDdTXzBZos5CuNpx/zW
	 hpNUNDenE7Fm05A37PuyhRmHHJ2lO7+dSfp8htoINP9wnvuiFdRQ9geAc1GaVZ9zas5W8
	 78p/duzaO4ICBhKgw9AkPGfM2fHnzrc7rf/Kvp8Fit0O5knB58pKP8Gq9G/OPFvuZ0M9R
	 GqwYhdU/f7xjI10JUn5X7CG9G2J+U/siw3kEsRwzYGCnHHF66k5idti2uvaz3xj4CHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B+XsT3UAzT6Pk8QPGs4e/BHLkRo38989+RGk6lcv++E=;
	b=GBY2vEEuzrNptxps8AylyYKO4Y5x71xQgZMHSme+vFwzBvnINq+Wj6r/4aKNo+pGBGNN
	 fxDXkHiKLRfwPf3mohZbjzn8OXbNbnHYSmDYfB0rxLUJH1yxSBw/F42C6h/GOxT+590Tp
	 FTGOMxIgXbzTnXjkCSJ1WnswVq8+usJOqLuCYZMrOB8a2cxlDBU37e7CnPkQxs4TiuLVt
	 8vd77jdg5BFyu7V7Be45G8SWNulyi1XC03U+MTNqFRZI1afutvwT4YmWptTydmwWKKl43
	 qrTTdYAxtQ1nmwNWJa8sItVTsIhHy4mAg+pVs8i7ir2dcaONOJMcZxS8FBP+cNUqXbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLI6Dosq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4271F606A32F;
	Sun, 20 Dec 2026 01:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLI6Dosq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE721F000D9;
	Sun, 20 Dec 2026 01:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797731116;
	bh=B+XsT3UAzT6Pk8QPGs4e/BHLkRo38989+RGk6lcv++E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=bLI6DosqJ77qWIKnaNXHckGIGj2A7gwMhVk7XR591eE6oS+IYp0JBR276bunjsszJ
	 wdpw9G77de8r4qFb6S18LcQe+01+aISgklCknSpjE3sbBFNBKgUe058oK3MMf3JhWw
	 +QBWoECoAtDpV0ZzJ62uQhct1x5LcKaZn10lGyWjABrGIuo+vtwnGSN5Ed0LMVOj9v
	 dT7JrbnzPCQVwtfVkY5LjGOfjIg8aABvqajchRKyGW8cTCRxPABemt5LnuNymzx+Iu
	 R1QdGhk0KaiwPv70+djcUNCPlmTZj6MUAWxu4nnczsPOZA39JRQ39+3pKq0PSRMK1u
	 +rbfvPhiOloyQ==
Date: Sat, 19 Dec 2026 17:45:15 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Pawel
 Dembicki <paweldembicki@gmail.com>, Joris Vaisvila <joey@tinyisr.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v4 0/2] net: dsa: tag_8021q: undo failed VLAN
 adds and a failed register
Message-ID: <20261219174515.5eba631e@kernel.org>
In-Reply-To: <20261218102258.3270851-1-julius@bairaktaris.de>
References: <20261218102258.3270851-1-julius@bairaktaris.de>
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

On Fri, 18 Dec 2026 11:22:56 +0100 Julius Bairaktaris wrote:
> dsa_tag_8021q_register() leaves ds->tag_8021q_ctx pointing at a freed
> context when setting up a port fails, and keeps the VLANs of the ports
> set up before that one. Patch 2 fixes this.

Looks low value, no time now to review given the merge window
Please repost in 3 weeks if necessary
-- 
pw-bot: defer
