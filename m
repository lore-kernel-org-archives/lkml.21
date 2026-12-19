Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797641807;
	b=evpjfhVmUZpknWr2//tbCWBcOYb6w3cWIterAXdjzDiqt1a2b3cUPPkxXJ3PZ0NYLrwM
	 KabAYaU4+/ho4jGjbZADggDZM64WJl/+vhjPUPAJuYIhGGZsgQD182eBLKeb4SlQB25Cm
	 5/CjosecI7fJmUZld4OuIPBDLpi7IkxA8TePKVl1ntG+FXTjP9/MF3DbY7ec7u88+9D5/
	 La8dAykr5koSJruTUtb2tjFyyqgWIvQ/6CFUhOuE/NG74MD1x4R2JtO/o0fkjE6DHTDo8
	 yQinC6y+7e5YqQ/kRDMbWMmgcFYVTQeSIWdE+KJjrAnGYsS09hg4A76BHsFxpiyEjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797641807;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cvr46CsQVfyVWmhsjxrRH7k+f65NHa6XdN8rUbI4zuw=;
	b=fIExXjZ3SYOHky6xH19EJT11xlIHjqHrKaB/uCUjN2B2Ip+wBOTftSuh2Z0ObTTezru9
	 gl+pcE9raynxxQcBb9R/UoeeGPRnDPbAYcNFWx5CsyYKEqBeXUa9lOj5nD1fzr0lATP5X
	 wyTRKr7xg5LAkOHtNw48uzNXYqpDD0YYwNbrkGtOn2EIZLyUB3X5m4WmefE75hvAYv1M4
	 Yht0zJDKk5y5JtzlFIGMdem/6miWE/Y7Hq9YZePHw41Tgsomv4SXhExfVRXru/10i1MKx
	 LtNpUd/85dPGnJOt2ThUUkFE59NuyB3/4VcZ+vTtBPnQGYyS+17TE0HUkj9vysKnd+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvQskaBi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDA8606A32D;
	Sat, 19 Dec 2026 00:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvQskaBi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBBD1F000D9;
	Sat, 19 Dec 2026 00:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797641806;
	bh=cvr46CsQVfyVWmhsjxrRH7k+f65NHa6XdN8rUbI4zuw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BvQskaBiDvuHuEbhjSiaQGky5AvTWhAgxGYgQ7U6NI+NGCMvcuYiCJz2OHxFiOaHT
	 AHzh3Dox8s2kzENPBYQawbcNuy5O1ml8/O/JM96j1WOJBW88SyJ+gj17P9kvGWMvw5
	 HTOuJG4ZvkaYE6spSd9RsVR6TDDuALNjUGaS9dTUL4T0ikbp6gl3JNj+HJ+QfZN705
	 IL95uPAZ+gtk0xW95HfcYaRAnZD9QwUoogBzowv90RHyNKDhnN9AN5pkmGo6WEQNEq
	 P4z6GR7TtOPnlHGHtcxMAJvfzfIB7BIVLq3993zCcW9EF8FNuV9V60vpQatSRjFigE
	 EZ6mCqRhGenDA==
Date: Fri, 18 Dec 2026 16:56:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: James Hilliard <james.hilliard1@gmail.com>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, Willem de
 Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Oleksij
 Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/3] ethtool: document PHY-dependent receive
 counter coverage
Message-ID: <20261218165645.3d0311dc@kernel.org>
In-Reply-To: <2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
	<20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
	<2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch>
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

On Wed, 16 Dec 2026 14:23:35 +0100 Andrew Lunn wrote:
> On Thu, Dec 10, 2026 at 05:17:56PM -0700, James Hilliard wrote:
> > A PHY can count a frame with a bad FCS in its receive frame, byte and
> > error counters. In particular, a frame error count does not tell us how
> > many bytes were in the damaged frames. Describing both rx_packets and
> > rx_bytes as successful traffic implies a guarantee that these hardware
> > counters cannot provide directly.
> > 
> > Document that RxFrames and RxOctets may include errored traffic and that
> > RxErrors can overlap RxFrames. This also covers PHYs that count only
> > successful frames, without changing the values their drivers report.
> > 
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>  
> 
> Reviewed-by: Andrew Lunn <andrew@lunn.ch>

"may or may not" sort of definitions are pretty useless for the
consumers IMHO. The commit message talks about how hard it
is to subtract bad bytes, but the documentation now adds:

  +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.

So frames.. AFAICT there was some back and forth on this topic (why not
subtract errors in drivers which need it), but I think we swung too far
back.

In my mind the definition of "success packets/bytes" should 
be what was passed to the next layer. If we truly can't do the
math that's fine, let's add a small asterisk. But let's _try_
to have consistent definition across the devices.
