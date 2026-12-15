Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333781;
	b=nPIF6PXzHVApe3zI7J/GYw8oMjryo3pEyv2MxHWELjuQ5pUHb9bwg/71IDi5bDTlxr+V
	 hMwirQrZyG/za9dfWZdPWOPG7chXGoxGkSr4MBgF+Ysj3AEvxHtWpsuhViBz9muh/FitL
	 Q2Gpz0geLExiYJgM3t/AW6tQvMsbjALAzCQ21aGMqppONye+6ydjRmJzJpNefsZyZWi4Y
	 nLkxnCqM3Ff/pMMUqw4V9EssTNcsTuqD5m2gWUXgVqocl5neozZTSgr4lhy/BL4CrHG1f
	 Ml3VWs5L110EU3ZNcE5NRMcF6q1e/31wnHULIiChZbVZhXX4WWaRnU2lO+wZhGK+DTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=D8cKmqphdadvGG9hQgXtyCy0OZLoy1Y5MAtFr4LNx4Q=;
	b=wBWCeO1yUFNmm/ipwwRuPBRUE88ld+arAUFhk4917r8IV36n+R+fOpm1c2s4tQHddhRi
	 3rYnZFbk+/B0SJNRoCOKniiDX2g2VX+8L49Lpm+55+a+oBeuTdEyvTMBm8ZtLesmqIX6m
	 4LaHyHtyV/399CWsllcFx7nkpFzKjtGCbdKjT6L26Lxo8vQ3zVX4Faym2kQNYecmszkVe
	 hxpWdkDuX2n2Xn7v1//rFt6CCDW3j7TL6vSwBokcuM0mvqAsPy4HwXTYtA41ogxRXe9Hu
	 Y5FbkIkmSu6VUvKONjVjppTDkvLfqKHn3NSIjLXbhm3NS94tKykB9hd5b7TbdX/yKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxy3BBrf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0DA606A31F;
	Tue, 15 Dec 2026 11:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xxy3BBrf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776AB1F01564;
	Tue, 15 Dec 2026 11:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333780;
	bh=D8cKmqphdadvGG9hQgXtyCy0OZLoy1Y5MAtFr4LNx4Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xxy3BBrfb6FOru5xiiTBzNfLWMgY0HhQ7DcOex6XTIO6YYx0N0yMUMhanUFruy0Z6
	 o/bM0u/kt+ZDaoXqk2swHEk6sC2UAUnJORU5w5YmHOVoz4W2Qnobdcipy5Ads/ePI9
	 d8d9ixc9W69g0+YP4LlHs1siZdgH7Ui2PAtA9aAdlQPu9po4zYlwjLtSbFReXu+hQi
	 2+0hAuDWvhiLng30i+RplMP0aQbIpPbKF0ZkWFl1DTXy45w7y8myaQxnEUh++5Xn4X
	 gUWIC8iYwSYgGP+vzRXEno0mXeanHS9+py0VpiYMFj92ReXKvn5keN5bzpmYqJa4ho
	 U8gMJoqsmo+Cg==
Date: Tue, 15 Dec 2026 11:22:56 +0000
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Missing signoff in the mediatek tree
Message-ID: <c6d364f5-c9da-4a48-a45b-9bb98e512b74@sirena.org.uk>
References: <avw2yoxCfKfHK9Hv@sirena.org.uk>
 <a7337b3d-2621-4c68-b165-904f7b88e4dd@kernel.org>
 <4388067b-a139-4893-b5b6-e4604404d66e@sirena.org.uk>
 <5cb58689-7317-4e8b-8b0f-66f10ef4ce7a@sirena.org.uk>
 <a8c2b438-e07b-43e4-a215-8ba55e887f4f@sirena.org.uk>
 <cf7b3009-34dc-479a-b959-d80488810746@sirena.org.uk>
 <042ed13e-195e-4452-87a2-04f93ad5b10b@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="7pzFeL8YBfVCqdjP"
Content-Disposition: inline
In-Reply-To: <042ed13e-195e-4452-87a2-04f93ad5b10b@kernel.org>
X-Cookie: Slow day.  Practice crawling.


--7pzFeL8YBfVCqdjP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 10:16:16AM +0100, AngeloGioacchino Del Regno wrote:
> On 12/14/26 20:25, Mark Brown wrote:

> > Still there.

> I remember sending a new pull request as soon as I saw your message about this.

> https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git/log/?h=mtk-clk-for-v7.5-v2

> ...and Brian did pick it up: https://lore.kernel.org/all/axGV3Ed_D_VnzDbs@x1g10/

> Not sure what's going on here?

These commits are in the mediatek tree not the clock tree, have you
updated the mediatek tree?

--7pzFeL8YBfVCqdjP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshIxAACgkQJNaLcl1U
h9A2Gwf/QmcIxzbKzvR3pumfziFzZuEKWQbW4MFZYuGMuj/nbw0ekrVo6OetFRtE
WdEjDg6bDxZrs+hk57xLWFsA03JAWq6hRvzkrwBzWLwNx3d5rQAr9n8C9q0R4Atv
OHbHjGozXBRIfV5uD93ov1yoku3hR/rxeY6sXIXMYsMFJTO7UWB92Dsrwe2MKnMw
yjjrqnNNfLaSzj44B7R0oMquOxZ3DcSGaPcKxCAgnSfaoCY+t72qnSeWEWzVEWHE
opzHDqjsfuzX+P4ClnqvzMpp/0XKoSmsLVSF4v46UXS1bKIfuouh1sYS+Pql5wjy
0nWcHOZW+EmNzLF07EnnEKLZCcmAKw==
=plJK
-----END PGP SIGNATURE-----

--7pzFeL8YBfVCqdjP--
