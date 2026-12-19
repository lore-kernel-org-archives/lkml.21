Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694109;
	b=dcRObE5TkaUFouJ7i8CvTmQCZ/uh86LJmMItejRxRqbHTeE35NicRySE5JYkZQbN7AWR
	 D3lontmU7CO7nQMlXTk4GAUUaJcz7D2xwXbMmzL/QWXkW3Ty/PRiKBWVwWdHnzB36YdeY
	 s2/P4W1Z2cA3czS3hfLWCt3uxd+cVo1nsmWIWkTX1sqPu+54cnIOQs+L80yvc7Fpzl6Md
	 b7kaWogVkJNdx/LF3VDrMlo+qsDY0Svcuj9Jq6jaHqFz48GhCXksPPckci4Jxa3b5/4sg
	 DjNlLKfrTIBj2SXOe+z//3+xTC9hR5M7BrN+KTPFcuHoiuqp0bMZTtkcpU/zoHaKFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CkjlQDF2GsmU2kkXdpTt373WHsKvuN9RdMWKvpahNBA=;
	b=qzjoE1JjS7lx5OGUJxGmbLzFM1VSr+/oWfMIJ+ICgGdDr3HFw2kTGUTqYfI6ILhMBIz4
	 k8DwmXSLPorzUyJKmXEu2lJzKWPVuktb1VgP8SIeeqGKA0wy2c2kTaJp7n/mma7j4zIr4
	 DGTn1FpIXZKZzKoT78jGcaTjWiBe+04rNoq5xAg2OFQuid3jsn/xOuY3XwnGVtym8670k
	 z7dLuxzdaZE4/mgL1KhZOY9EfncY+YwxCzvsla8aXgtFzggIOvrXRAMYIS+++pFpukAbR
	 uuNNXlfGEQT7NoXIsNRkzVSQJ7/euJjyS1TxO8vzwyc5pc/XpjGnjkPkZ4x+nBLJ60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HslQ7GaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465E8606A32F;
	Sat, 19 Dec 2026 15:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HslQ7GaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA361F000D9;
	Sat, 19 Dec 2026 15:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694109;
	bh=CkjlQDF2GsmU2kkXdpTt373WHsKvuN9RdMWKvpahNBA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HslQ7GaVZODRxxx8AiWfVKIrSVteykgsZNn8fkXsAxR6WJVpGiVtiIg6kfMvKhShW
	 xV4POuFPFiPCNgS3pmUu4D6wbjWuBxWjJy2AQujQpyY0xbkuC7Q0pDHATw0j/CIzen
	 ZajwhQebiaw7rdRr8J0uWPatYLSRLAa9uk6nuYwOxut6oJj9bozwlhKni54RJAkuKi
	 OfV5nZ3np7j460iMui3azezhleRNoU5of2cIrX+d2i2F3didPnsgH4LOrAHWfrF9oR
	 XrTFnBM8omco5tvbsyweKl3nPq/iEj3RL0elBVNl6BDCo9rNk+KN72OUNIaghHM5pE
	 ngg7LhA/+8nYQ==
Date: Sat, 19 Dec 2026 07:28:28 -0800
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
Message-ID: <20261219072828.10d2e8bb@kernel.org>
In-Reply-To: <CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
	<20261210-submit-acx00-phy-stats-v1-v7-2-d32bb6de5669@gmail.com>
	<2d96ae6c-8e91-43b0-9a20-1d5887273737@lunn.ch>
	<20261218165645.3d0311dc@kernel.org>
	<CADvTj4oP5Qn2OBghSo2B9+3hQvXqLGc48r=BUSWfzinY61M=xQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 18:13:54 -0700 James Hilliard wrote:
> On Fri, Dec 18, 2026 at 5:56=E2=80=AFPM Jakub Kicinski <kuba@kernel.org> =
wrote:
> > "may or may not" sort of definitions are pretty useless for the
> > consumers IMHO. The commit message talks about how hard it
> > is to subtract bad bytes, but the documentation now adds:
> >
> >   +Do not assume that adding ``RxErrors`` to ``RxFrames`` gives a total.
> >
> > So frames.. AFAICT there was some back and forth on this topic (why not
> > subtract errors in drivers which need it), but I think we swung too far
> > back. =20
>=20
> So, doing subtraction like this is somewhat complicated when
> it comes to correctly handling edge cases, the values are polled
> separately which makes things somewhat complex as you don't
> really get an atomic snapshot of both values at the same time.
>=20
> We can do subtractions for frame counters but not byte counters,
> in fact it's AFAIU entirely impossible to do for the byte counters
> since the hardware does not report error bytes.

I already complained that you're making an argument about bytes
and then broadening it to frames.

> Since these are likely rarely used diagnostics I think it's probably
> good enough to just report them more or less as-is from the PHY
> registers.
>=20
> > In my mind the definition of "success packets/bytes" should
> > be what was passed to the next layer. =20
>=20
> From my analysis, that isn't possible with this hardware as there
> are frames which affect the PHY counters but appear impossible
> to forward to the MAC.

You're saying that the counters of the device do not unambiguously
express number of _frames_ that come out of the upstream interface?
If that's the case the HW is garbage, and the stats will be garbage.
IOW it's not a Linux bug to report the wrong thing.

> > If we truly can't do the
> > math that's fine, let's add a small asterisk. But let's _try_
> > to have consistent definition across the devices. =20
>=20
> I mean, we can't do it with bytes on this hardware since the PHY
> hardware does not report error byte counts, and we know the
> bytes it counts include frames that increment the error frame
> counter.
>=20
> I'm guessing precise behavior will vary a bit in practice between
> hardware so a looser definition is probably the most practical
> option.

Again, I already told you that loose definitions are useless.
Please focus on reading and understanding what people say.
We don't have time to argue with 100s of LLM generators on the list.
