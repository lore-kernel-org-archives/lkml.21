Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944490;
	b=u/kgHiK2oPPUaBcVjZCinwsP8h7G7QlUKadvWWQOq48qqZ83BlSXMIwh2EkL3jpb2Vu9
	 H9UUiL4VCKyqa/1vIhGWhrY96jmTbFq7SxIu0tKCk1B9G7tNclOBVGzd4JFSGwiMvKc71
	 UUAmwrKJCC6JV/lkCkhSCIv4NlU4gA5t/VFRXya97Uhd/wPfcwcz4Vmq1AcUXxdQaaUEs
	 N69eVlRM5DYbfIh2lzZ5qoGqMq3CsowA9sLgcyYdA6By0X+DFzgPoLVvU8KF/7oVrd3qL
	 ORC2gTd6QQddp5IwqPhrt6ImR5P5c3lw/nWrlyuS9meu8vqhzfvLxOIo0ewPQZP/wtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944490;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=fPQZj+6fT7CbBs3zIziFqIS+HNqxj9ozf946fGfNuAs=;
	b=zIiE4ETeecyIky/quqsUe+khbrJ6KiiIjkk5/vRTOoQy3ZZIuLF/h8PACR85hIZqoqn1
	 apWya0uzcc+ZzaS9UyqSqRhAuYEdxdHMavz5K7xreL+SO4SekES8czg9CDZoqbBSf/hl4
	 i5jGQdeup2jW+foc4Va/SufKk4mVfXPop7bC10l6v7/nDfEoih5VxtjXRJ8fzaM0BbdLu
	 yIm2IAsduBvHSsZy9iwD5SonadufSX3KtQzsCxEvSYBFZ/I2K9EDy83gP41J/HnjVR69y
	 0/dvF23FT2CwqZTGAzYHR6oN/sInqLr0/fT7ORVeN7/+ILOoJ5JfnfyPNzJ5lZEOZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAIGSvPj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5752A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QAIGSvPj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB7931F00936;
	Thu, 10 Dec 2026 23:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796944489;
	bh=fPQZj+6fT7CbBs3zIziFqIS+HNqxj9ozf946fGfNuAs=;
	h=Date:From:To:Cc:Subject;
	b=QAIGSvPjphyeErRQrn7BFnP+rYY9v4xnysksVielQpukY/lQOVCDo7w+8bGTuF+K/
	 sBdVLfT8IXYs39dleCZ9us5UjJ0i1BjqZ9Q7u34c3wJPhd/Vr6+lF6iHhRX/DzolOY
	 nVWN0RFfsEjzLapbPQrXV4Tc50tODsnjGybAOjuasehM0BAb0IBcwv+mzk1O0vjjSq
	 /RutU5fWhIjIUVoewqzAIerIBs8M2YKM0A9A/InfJ0P4vXaDrn3V9Abu6xwywwZsoN
	 08c47g1cF5sxYOQT6Meal41GhFK6XLwfeJViY0NLE3HfeVTcj4wvqZpa5T14fzzNLo
	 9Q6X0pXrJZ9+A==
Date: Thu, 10 Dec 2026 23:14:46 +0000
From: Conor Dooley <conor@kernel.org>
To: soc@kernel.org
Cc: conor@kernel.org, jic23@kernel.org, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL 2/5?] standalone cache drivers for v7.5
Message-ID: <20261210-copy-dizzy-4b95b571e308@spud>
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
	protocol="application/pgp-signature"; boundary="m42tVaf30HFejGnM"
Content-Disposition: inline

--m42tVaf30HFejGnM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hey folks,

I feel like I am constantly repeating myself every release, because I
seem to expect stuff to land that does not land and my PRs are tiny.
This time around, it's a "big" patchset for the ax45mp cache that I
thought would be ready but isn't, leaving us with just one patch..

Conor.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/conor/linux.git/ cache-for-v7.5

for you to fetch changes up to 4d61dc7a31fababc1cc19d147a6f0951ef5980be:

  cache: sifive_ccache: Enable all ways on EIC7700 (2026-11-05 18:44:26 +0000)

----------------------------------------------------------------
standalone cache drivers for v7.5

A solitary patch to enable all cache ways on the Eswin EIC7700,
because firmware does not do it.

Signed-off-by: Conor Dooley <conor.dooley@microchip.com>

----------------------------------------------------------------
Pinkesh Vaghela (1):
      cache: sifive_ccache: Enable all ways on EIC7700

 drivers/cache/sifive_ccache.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

--m42tVaf30HFejGnM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxsyZgAKCRB4tDGHoIJi
0o1qAQC+aZMlFBDIzVqvr1/ULjKHL1rgLE3B/sUIEmHur7+mKwD/Qa5aGQ8KDZwV
n91qedE+b+R+vXCWU8waQbwB1dkfAg0=
=B7Ta
-----END PGP SIGNATURE-----

--m42tVaf30HFejGnM--
