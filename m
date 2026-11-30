Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067881;
	b=4Osv1I3Gp1nALKjEw3mIltpoDWeIx1tDrGxxTwB5riHvnKQtJ2dy6vIjN8+T/dgkggiQ
	 5R8BU36tuJTudQXOM7lZM6VM1C5iXsuhdSQYjwC6AnOJcyHxEsVfvA25mlmeJX8EUKp/x
	 ImPz3DxALDw9OtCaSLWeDN3vA/VbLOVvKBotusGhMIDc2L96RDYlvEW1CgAksn9FfGz37
	 FL8sS5H0skS5MKgLljlbAXl+ulUj/zghyMAqttF5eDTUVpxU6ISgnDH36SPZWaZURZ/Mj
	 KUYtGcTC6KSi11YFu1tJziLC2xtA3yLRKKVoR6e7eOrhsIXFWdwkfDu+KXXLG4ty3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=gYopIIvaiZdh2LSkDzSVCw4h5KfG++S8HHokZhHbMWo=;
	b=n0iTKrDOtDwzoiAYjEsk9i+lvx2DWivsmR3UPYTK+A7bsh86VHhzUgesM+tunDhQkxXB
	 FDJjdJDsam76CtGPfwSLt8AmxGTXMzQVKc2jgeSffxuNwQuhu3wGcBzYadBlLZZoESf6t
	 B0/nj4BiUjbXqqO+0sFbucHKusqKtydMKdVbzZ9fK0IR9cH12lRn6CDCVXw2I+BC5/Ov4
	 UOidH42pFWHzMaU8NWOm6I26vfCluoX/DXM60y2WqFZ7YtKZAcwk8PRjcBPdBtmyn/1H3
	 Qve5vSnB/Pa+IwZx9lx9aKFgAbd8YnB7Tw9hE4ORU0kIxNu3oSUzkrX5GVgCY+Z4yDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxLcA8vz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812A7606A320;
	Mon, 30 Nov 2026 19:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nxLcA8vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0033D1F00897;
	Mon, 30 Nov 2026 19:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067881;
	bh=gYopIIvaiZdh2LSkDzSVCw4h5KfG++S8HHokZhHbMWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nxLcA8vzdbwK8ku81LBQtFzG/24OQN63GTESdaW952GwK2fHpUyVv5JkLEsjnt89G
	 KywS7Wha4MBeg+7vDS8ACeVTmyZiDaNtOum6tDuw2QUS8xNGln5/T1b31abVcciGFW
	 PsyQ5y6nkVz2+/jAlVLEnP+PPo/dD1F2jXmXajI+djCt9WqlmUKKYAyYAxWs1Z1QPC
	 0iFzYfXrH9ah0Yk2dkv3LyVpZHg7/2twGBEoDYSb1XvYlIQIPW3JDH15XDb7Az+F0S
	 vY+tnZU4i+P0Oegq/KMDbWv88Hp3vUv3WeVxx3vaip0RgUYOFZ6HfnM0Mid1StjZ0s
	 YqZY+1Q610HDw==
Date: Mon, 30 Nov 2026 19:44:37 +0000
From: Mark Brown <broonie@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the pmdomain tree
Message-ID: <f1e66350-b2dd-4b6e-9133-5f397086a56c@sirena.org.uk>
References: <awg6ABOt_8dO_WHU@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="RRa78HRpRdy5MGC3"
Content-Disposition: inline
In-Reply-To: <awg6ABOt_8dO_WHU@sirena.org.uk>
X-Cookie: The Moral Majority is neither.


--RRa78HRpRdy5MGC3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 01:54:08PM +0000, Mark Brown wrote:
> Commits
>=20
>   070c5d79917e5 ("pmdomain: core: Remove unused generic_pm_domain_data.da=
ta")
>   050f9c1b2717f ("pmdomain: ti: omap_prm: Remove dummy generic_pm_domain_=
data handling")
>   38bf1aeea3bbb ("pmdomain: ti: omap_prm: Use pm_clk_no_clocks()")
>=20
> are missing a Signed-off-by from their committers

This issue is still present today.

--RRa78HRpRdy5MGC3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsN0iQACgkQJNaLcl1U
h9CrlAf9GIp0S9k6DQJ9bPMLM3WkKY6uMt0Q3Nisje+yG4+xTTr71kSD+6ZXyVPn
RgD1lQetkwg9aBm/lCc46LxsKycxd28SZjqb+2W/87y9Cc/HBU7ivqKvMMiCaQ6B
C7OfIHOEdw4xDY8+ZSdByzvhst3mqp8UV4g2Rvha9VOU/RiLlExVultVJbFatKl+
5Ybx8z0OOVZ8AZNhMGh6N164k9HIFB8E9aqrX0HZUrR0tL0BCZB/+UbCKDtPEF6d
6PPizA10NEg9GUevgNaG2Iee8bX6yi623oBXo7pE5SbONuf9FD1maU/HQ5d+528g
Xozc2iDu3KBaaAoy21HeLI8sqgkMBg==
=vQwH
-----END PGP SIGNATURE-----

--RRa78HRpRdy5MGC3--
