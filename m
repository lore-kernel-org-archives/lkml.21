Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697857;
	b=ly+ThR7XK8iNxFrsVfjPB/OiBs3dlraV/cnEIPArLUzjWL2YBrg8P4KMY//jkR6/K2PH
	 J6xYQ/PYQgubCZfviOpHGrSjdgREXQxXgf4M8i6Gpbez343unNi/dTAytk1fB2mFbj5UY
	 8qCZjyeIGpwk5qaaEvA1+z+yT7GO1mGn4a1OBXaeDAGGyp4h3T7q2XMN0eZEo4uEKYaxS
	 cYJ+DkJ0CGaq8fEKcamilfjelatRMG8YxOhMh7w+MMH8tluPl1rU+jexOMYHBH3xQjf4n
	 /7eSU1EAYNoqpIrgLVItm8lTiyUGK3I4n5c9kk8+2pXuJBPyJ3tiqvDKWy3MNh4RLYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zPhMQZKveiLS9lzO3Ufl55kDlaxqU2E7qzJhkkD1+cI=;
	b=Q+Y42/PLvdHCqYbJVWfQNu/BEiW0Ch97W1D40aN6aWd2VpQFVVQWu287KjxbfDCNcbf+
	 yFjSh9NsEHazcMhbrDl/j9DMH79DaeK0pGp6CpEMcG3VbR/o56HPivDQV1C1TJWbkHyDN
	 vP9Pjs8J34Fpppd9GzbOgCA+BHYKSl/Z7VT5sqZ3SA8UJRxL8ai8+PX2d9cg5XfNr9C8N
	 J72lZLqQSTIdTu8C/qqBjRCGtKS/9EW3jkiL9B6q2rhw0UtDV9ZclWqwC1I+dhX3bmrjp
	 HlDEC2+XwWWuXt2IoE8tf1hMYdPQliic5M6wnDNe4yIRXMb0y2GIJlfU+rTWGfelPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQxHIGIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 357BE606A332;
	Sat, 19 Dec 2026 16:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQxHIGIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7161F000D9;
	Sat, 19 Dec 2026 16:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697857;
	bh=zPhMQZKveiLS9lzO3Ufl55kDlaxqU2E7qzJhkkD1+cI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EQxHIGImUXaHokCPzGw6CYL3KnXzb0Qzo8g8S2dnlRBOtYyt2m60nH14TJ6nzw7Nf
	 jSTjcaaqXblpFqGnHZ0l4j4gUiC8cbUS4nvL8rOZIJPBrX2CQBhO0X8ca1OvNivVfb
	 QcDiuhOp4UX8jXUzAE3oPs2JeNkbuWVzeLZdy4EZbDgCVx7/ZKM+u1b4aFSQ6L43kJ
	 hNzF8j2OHN0vzg1zKRWAZvkDkSvsugfJENRab+vuJUr77zC2LkRFoc0BtVM/0UvylK
	 gS5gi6Dm5dslNUHmVVT5JvYRqfthUmcaDCAxkLmwoa4oVX6/f7iks6pDHWBRlyk/mr
	 LYPf6I+5QOeig==
Date: Sat, 19 Dec 2026 08:30:55 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
 Russell King <linux@armlinux.org.uk>, Willem de Bruijn
 <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Oleksij
 Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
Message-ID: <20261219083055.7fe8f3c9@kernel.org>
In-Reply-To: <20261219072828.10d2e8bb@kernel.org>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
	<20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
	<2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch>
	<20261218165645.3d0311dc@kernel.org>
	<CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
	<20261219072828.10d2e8bb@kernel.org>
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

On Sat, 19 Dec 2026 07:28:28 -0800 Jakub Kicinski wrote:
> > > If we truly can't do the
> > > math that's fine, let's add a small asterisk. But let's _try_
> > > to have consistent definition across the devices.    
> > 
> > I mean, we can't do it with bytes on this hardware since the PHY
> > hardware does not report error byte counts, and we know the
> > bytes it counts include frames that increment the error frame
> > counter.
> > 
> > I'm guessing precise behavior will vary a bit in practice between
> > hardware so a looser definition is probably the most practical
> > option.  
> 
> Again, I already told you that loose definitions are useless.

One clarification to avoid a potential disconnect.
For "Linux stats" there's an implied level of uncertainty about 
the definition. Since we can't insert ourselves in the standards
the definitions are never very hard or precise. Our definitions
are what the implementation should aim for. That's what I mean
when I say that loose definitions are useless. A guidance which
says A || ~A is as good as no guidance at all.
