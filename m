Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334796;
	b=fXvmG7Moi5VwI9CeZO4Ldk8m32mmbCQcB8f1MoibkFxU77Y8vbj+z6xpAvdEd+7meain
	 VOqnMsCk4ZSgyw0P9M2ZObzEeGgEyaMnAKl+VAE2HW/pWfDnSm899RWcB97VvYHI5msUG
	 iSdZOp8oNouQDzQATquJO3In7UpelnEj7BVIrRh+IU4J0YTd5hqGmPgg1HrvDhNiVVzdV
	 ChnViL+Xrp7AaQ8XohkeE8qCXSVoucWEV0BWtxIb5aAPFNpNaO+CzaZ9b73cUEr76EH+E
	 U13aQSvsEXyAVafeEfMASTeIIEeeyxu8tQR1WYrjWO8W1T/lpTi+N6vwPs5s0msRxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334796;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=wTbDxxzuFKWP9A/HJ/1heTylyXYKljiuYOqP4gRUw6g=;
	b=iqEtqkrYHZ8XnIQO6jwYBcZY5xF7zmsZTQWlGKhfPnJ5Nn5vnioh0st9Kdq86XA/0JjO
	 ksduBeSon917tuWQ39aYPnVFsNgVnLoJhXwT7PN4eSao6kpf1sKUi0LrdnPuQUlLfHPa+
	 K6RBLLz6ilPDcOXRLcPEuNpMm248qi7GoUlCOHMEmp0ED9eAQsx8DER/lwJ2oCfzmvIN/
	 mlLtnUFM5cj1w5ZnCJTYpI6Jv0VxktY1E1NOjIdYtmuCRszHVlPOpLHKhr3CvmMIEC58b
	 BuocJslB9XiCBMa7TmQaX1hy/GpKnii8T7Ue+bAMIjYXPLceW8PZXcqkmuLYdRLYXgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O77zk9Qv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F0C606A31D;
	Tue, 15 Dec 2026 11:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O77zk9Qv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CBF31F00936;
	Tue, 15 Dec 2026 11:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334796;
	bh=wTbDxxzuFKWP9A/HJ/1heTylyXYKljiuYOqP4gRUw6g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O77zk9QvoHLaFKUBRGUgVbegtF+I04opj5duOWkP3D8yEDFMS/83kyMOOEi6uTMwc
	 8UaG+JPit6IFQ0+gsfmy9T1mK1K+Nzc9B6zHQR7avIArq4x8jGoacSXeWTy0v1RmYW
	 bwEojFNxs0CcN2VMPMdJH187WkNsufXkRFxnJ3EclgsxJp30/jpT/Jy74o7qaOHaTS
	 UYcwv1ij2YH9XUD9XmVqg3JrvosI99e2rCGOxlHuN9x6ik7vNa0+76Im4y9lp5EGUw
	 jXqKtf1UkOPk3wOAFSaGGIsNL+Pnq7jexQbbe5zgLWHQi5TPQzzf/PHnzdohQTzuhb
	 /891jewcs1NrQ==
Date: Tue, 15 Dec 2026 11:39:52 +0000
From: Mark Brown <broonie@kernel.org>
To: devopenm@proton.me
Cc: Liam Girdwood <lgirdwood@gmail.com>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] regulator: qcom-labibb: disable OCP IRQ while regulator
 is disabled
Message-ID: <2c40814c-ba76-4073-9f5c-7998c8bb8d1b@sirena.org.uk>
References: <20261215-b4-labibb-ocp-irq-v1-1-93a9922dada2@proton.me>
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
	protocol="application/pgp-signature"; boundary="wFEk87uiY0QHi1ai"
Content-Disposition: inline
In-Reply-To: <20261215-b4-labibb-ocp-irq-v1-1-93a9922dada2@proton.me>
X-Cookie: Slow day.  Practice crawling.


--wFEk87uiY0QHi1ai
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 08:36:39AM +0100, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
>=20
> On PMI8950/PMI8998, the LAB over-current protection (OCP) interrupt is
> configured as a level-low interrupt on VREG_OK (REG_LABIBB_STATUS1 bit 7).
> Because qcom_labibb_set_ocp() leaves the OCP IRQ enabled across regulator
> disable/enable transitions, VREG_OK drops to 0 whenever LAB is disabled
> (for example when the display blanks) and the PMIC continuously asserts
> the level-low OCP interrupt.

This doesn't apply against current code, please check and resend.

--wFEk87uiY0QHi1ai
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshJwcACgkQJNaLcl1U
h9BxFQgAgBwgDM1y7XiEUqjuCxFaVrEf4PYM0FH3xRcRybuHC/397+ojFlpX0Dsk
u6lKG0zSHDL2Uk6R8mHKCM/BUsJGBVrtIYOn8PSHrZH4Z8BJSflSSRZS2O9RMT9b
B7BXIlTuZgMW/eSITjNBSb7d7g11XovolWTSWUOzfTP+8wWVbwXTvrVTYYaXR+lq
oiE9T5QPR1damvCaqUi/yhWW0rTGpEwD3CrWDgU733+qdCO4W+lSzGiGQi3bXU8T
2M40kWJC6QfxVfg2OXmPNp30Y35tQEzTlLGl68nMWwaqW23cijJjVGFpUe5fgOMq
QKJa1yfIRaaM39k4Mfgz1+Wne5aUtg==
=0eJR
-----END PGP SIGNATURE-----

--wFEk87uiY0QHi1ai--
