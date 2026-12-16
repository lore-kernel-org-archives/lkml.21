Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425447;
	b=MLv/KPERCTy6s+9pgSmhZGLB7MUhDhdLoKF8MqmB+natNRNnRZKTvOyxnIaqAMZbQ0NN
	 0rdz7gCyGCMZGO9ZvalumbvA2WmBqmo9DdagmEtr/N38ebucCkcu5bDoJyJzQO3lrfN1i
	 9zssO+k1zJUPu6xq6w10WCXrBROtJEpTvMX/PISJ/eI1HfVWlJVJabFHscF8SDCeG9ndg
	 dA4a0tSJdSMwyxSPkILVzRzwvjSy8laO1y8VN/og/cbDO1lWt042ay6aTeW9z/8MHyKuA
	 QiCsFz/kgmyMgdejlhynve167WuKcv2/f0l2WR1MCtln7yrWwKjJ6oRXEY+SbJ5ADuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Sqllj4PA1j09S3z6gLfIo4S4lvqwJqkAX9wD9Q6TUtY=;
	b=A9gYaPnrwW6LmSZolsPLekQ29c79vguA8JZHTVyw565G6y0oiJ49jfNwwLMtEVJzFOAl
	 fu73qiIXP6ityGE10zE1+JX6G4zyNJM9wwld21R0Wpi65/PRxTmArvyLMhO3yh7NdC+i2
	 wKkg4uwAZPcRZooge3cP+P9U5gcPvPwMGbh/ucFD6MjkKDvVpSsnb64HE+1FYEdQSfzgo
	 mpPqw86viGAPhWsrCdsGEtrZxGqCpq9vDf6uVhrLbRxMZKwOES0IcpkgkJukzyHko4gHc
	 tOazB2vvUftorBaegk4o2q7yJ+Bblk5k9FNH8Gg0Z4b+oaC2ShhpXcrM1yjTJULimPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzoFVFe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7610F606A31D;
	Wed, 16 Dec 2026 12:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gzoFVFe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D511F00936;
	Wed, 16 Dec 2026 12:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425447;
	bh=Sqllj4PA1j09S3z6gLfIo4S4lvqwJqkAX9wD9Q6TUtY=;
	h=Date:From:To:Cc:Subject;
	b=gzoFVFe6Pyz+0ievj05rTvSeI0sZfmgnFAvUm5fgPBYQpel57uU1805OsMBhMLEB+
	 khbDvLdfYCBwjyk5OyTIkn7cbnlpeAhKd0TmGVi1BxR+sNYrBem/8Zb3rAV3VSBKfa
	 41tYAHwtX3TEsxhU3+BoNgEbqYsb0axoyhXE78wkex7DgRHX7JGEcxX+mFtZArMeLI
	 gdQkMy2elpyDgD63F48LE4xdh+FyIXnCcgUw3TXUMXvyLqTGmOqlPloHrIbTtMXybO
	 X57ci5LJ1M3Nt/4oyaISYTnoAJLFSpERrYEGBc4mQmrWKD67ujBRunw8CYFJNHhxU5
	 2VrhSikhoAUUQ==
Date: Wed, 16 Dec 2026 12:50:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Simona Vetter <simona.vetter@ffwll.ch>,
	Intel Graphics <intel-gfx@lists.freedesktop.org>,
	DRI <dri-devel@lists.freedesktop.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Fixes tags need work in the drm-misc tree
Message-ID: <ayKJI4vaHkgelah4@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="WjerFrNtujzQCKGr"
Content-Disposition: inline


--WjerFrNtujzQCKGr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

In commit

  d0fa875da6215 ("drm/msm/dp: validate modes against the trained link, not the sink's claim")

Fixes tag

  Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support"

has these problem(s):

  - Subject has leading but no trailing parentheses

--WjerFrNtujzQCKGr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiiSIACgkQJNaLcl1U
h9CqSgf/aOLiEx87YSmsUcLTAyUKxNvma2/659a8m2TaOxJTm05pq/efxhIR73Xg
waU92vvH0O6tkxSYSc/qI/JMMU9P/DtDDE0p4pHzw6/U3C5Z/fjZGlm6tfGZTr50
30mVvUEPpgwYft+r3Y3LRVGDusQQ/GVHEVQGgFssqlHcNnpig9DkJ9IStD/QP1ze
V2H46hZkM0PG+9kr5Xc2NZtx2mzGUqESPt9+QYrCvoQT6qg4f0Jepc+WuDU7cn5u
SgGxbEwq8YcqjbQKQvZcTo+BgC9umQNdrPS+MRyHtWyZ0LuVjPvqSec9O9X+UQTB
JnWOdHFTfXLuR6OuU2gB7pW30Wwtmg==
=PETr
-----END PGP SIGNATURE-----

--WjerFrNtujzQCKGr--
