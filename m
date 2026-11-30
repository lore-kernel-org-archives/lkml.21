Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063284;
	b=YwjNLtRMu1nFFoLlaGOk/U18KUY17esv2DO4TGy0SqsyFiGYB6qdRrXifoWspW7LbpeV
	 dPPCjBxROoWM81U8Cg6DhxtuepEqb92syEInQQ790hL2JBOi+iT0ILIQzXW4vRpSs3K5o
	 NEoPb/ezZnZsbme1NrakmcPko7oK+jHqo7qS7lRBovX6+lgcDLlwbzv8XuEHrLCSTaK+V
	 iFj5xZJCP2tZ/bzKgYEN9VWZrRI50qdOVq+dfNOTojb/t3cArlfNKIV6Iu0zU0WvhhUoj
	 MfNW36AFCnP4+5lC11awMrheQ0/TJWOzmFy8ow92MRdYWajkoUjNRXoELHGlRrE/o+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063284;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=iYPPl+UY/kpzepO5rcRiUWLMgynQwGBnfOMZuSBTAwU=;
	b=CB9UgRlEks41mg9RHWNFybNdb0sGpVOHZ5THZgRP6vbJ87XU0vvRSVpmDlrGuIWQ4Txd
	 vIb1Zy0uUrMM84J+6JgQo8u8vP/bnOvS2AMGc15nmv8j1jllrn3a6HpMl3Rww6/MIHamw
	 IZ8QWwabPI6PmeHfaRBPhXDoZQ3a3FkLOdSNE5Y+li/XvK7NkPvt67UUw/95E6cFIGM03
	 McFdRDyEA4iuZ/AowsyumL6dUexoeo+clTu/mRnihyADVL1jj1DOnQO6Y45AjhF8UTIge
	 NE0+ODRIu/5W93bT7cwOIU8ou42MESKNH6nmLIperWx6yqxlD3IszNSlpv3cGMZDUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz8b8q9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D03606A31C;
	Mon, 30 Nov 2026 18:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz8b8q9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDF931F000C1;
	Mon, 30 Nov 2026 18:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063284;
	bh=iYPPl+UY/kpzepO5rcRiUWLMgynQwGBnfOMZuSBTAwU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Dz8b8q9zdq7SxsUlY7pM+gfhzdU5srIrVrEFxupo+kUGuXQyLQB04utHEETk+zvCa
	 FPO3yAu4C7WWGqLr/kNACbTy09kTjuf3oCx5ypCzV/E87VSKy6lK8CRPNVHz9ZVSVK
	 SGOioDVfWsHFqcXxgHD+GE82geUsKM2xJIBbrrdjq/qgVZ/QJkOODlh6JoSUfZWFM5
	 x8tAoP+kr4rf00GYNxEVTrJb1J530Us7JleYYLgOz5cyz04PdOntG7nK2zJTR6EUnl
	 F/fBi45UIer17CCnptTRDnZix8ADefEHEL7BX4Qt8nIn36qJ/ee2yQBF2e31B1+Opk
	 YtISvLnOUtE/w==
Date: Mon, 30 Nov 2026 18:27:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Amir Goldstein <amir73il@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Message-ID: <861a2ab6-f483-4e77-a4f3-7caf91f5e0e1@sirena.org.uk>
References: <aw2P3X3XuwTCitGf@sirena.org.uk>
 <20261130102116.72bfca0eee160754db2dca70@linux-foundation.org>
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
	protocol="application/pgp-signature"; boundary="cIkW0Qppc2xgrvKr"
Content-Disposition: inline
In-Reply-To: <20261130102116.72bfca0eee160754db2dca70@linux-foundation.org>
X-Cookie: The Moral Majority is neither.


--cIkW0Qppc2xgrvKr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 10:21:16AM -0800, Andrew Morton wrote:
> On Mon, 30 Nov 2026 15:01:49 +0000 Mark Brown <broonie@kernel.org> wrote:

> > between commit:

> >   caa76be2dac5a ("mm: report all-zero cachestat for DAX mappings")

> > from the mm tree and commit:

> >   f9b088d910e88 ("fs: add ->f_real() file operation")

> > from the fs-next tree.

> OK, thanks.  "mm: report all-zero cachestat for DAX mappings"
> (https://patch.msgid.link/20261125030432.274396-1-bsdhenrymartin@gmail.com)
> fixes an oops so I have it lined up for 7.4-rcX, cc:stable.  Which is
> going to mess up fs-next :(

It's not a particularly nasty conflict - the changes are just adjacent,
they don't actually overlap.

--cIkW0Qppc2xgrvKr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNwC4ACgkQJNaLcl1U
h9CQ2wgAgmZCM3p6rePD0N45WvWdhRReb74N7IypQxZjcKcYIPh+egvf3Cohd0tz
VGreODYQCHlkgJPy3NJUtfxL0x4ruD9+oakqJKiCIeThBsbYkn/RlQwZ77TIQ4Vm
D07KJESrFA8bi36AXgoU8T4VyRtuOf5apLIVnE768zwLOkEVZRNUN4J42mexHrjm
CRMYhvdhcY1OydbMyw28fdSFrIJwIaUeaSYyFuXDBXtiFjE6cHwe4lTYfF5LxaAn
YmtrN3v0qHC5dqI+4MjwY8DEFCiyaFX1JoAuATgGAKqahFDOyjbu2GoAMvJk1cwb
MC/AO7GTcam8jc3vfZQwaNSemPKcDw==
=fgvu
-----END PGP SIGNATURE-----

--cIkW0Qppc2xgrvKr--
