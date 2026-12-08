Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729025;
	b=A352K81xcFCyw+8XwiBdQubthCrnVkRA/hmmTPv/hKYKzflBtvSujuKVLjieVfExbojU
	 thN1G17tkx5vxsooPHk+sZbcLrtESyQccG+uUAnQ2GVLs+CNrDmP//T0U6/2LBEvgvBXk
	 XqEocBHVeQON8jHS8RtEz5+mvRV30Cp0P5hgGEAV2Sa4mpNAkaMH1U1G6bbe+BrOq7z4M
	 doft5I+UYIF+NiZsXDSvQ+atWG9TQcS96xM+TTKVc6XdfokWgu7z/FMw2ZPBVBbEqawBT
	 EVd4wmtFoTyQ2IIWXCPbauK2chiRXbgZJ97acbbgTRsB26s46DTsrmLVAsPD3/oV4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=WY/KcQJV2ogIhByfUVq6ww9P14xtoZsL0iGWLcVye84=;
	b=AboNouDBIrkpKu+9VefJSU+4yWDGn8e/7Vjtr1g0fYFDFniQZOSt8oVNB8tk+Pd6uRBH
	 eDAgqW5lAZulWN6tkvZcDL4375vEq90gn6OnMqXd2YqEvWpSrkO+F6YmPcTL1a4PBcVxh
	 pNSTUw48cDfATSPMSFJFL6qIgTMSkd6znPjFvqn9PZZtccsvR4eI06UjG0IZtrvffR+eR
	 dgOTtm3zxQs7Eykvb21mFvDes27EoxoO3CMgiuhhedWMShtW6Py2CMIBJbXcIxYUnIHI7
	 wJ3JUm3PW4e8iYnPKIMLXdk6xUOgWjnK/lzLLos6rDymZlWVVvFtnvu/LpDO4EakdLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el9TnMI6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C07606A31D;
	Tue,  8 Dec 2026 11:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=el9TnMI6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3391F0092B;
	Tue,  8 Dec 2026 11:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796729024;
	bh=WY/KcQJV2ogIhByfUVq6ww9P14xtoZsL0iGWLcVye84=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=el9TnMI6jhO/48k8auAVx7i6dpyt19ghAwU4S2BLNtsEE1UgWFOiT2RZsRvmZg5/E
	 fCFE5dJclSgJ89nARV/y5uoseOWzn7MrKf1Ywk3QUx82bDmaK19vo6LlYG0nWUCRJo
	 P1Cxk7Hl9/r6rjO7VxN+ZzeN4SX3gK0Y/8sc7O0vDHiHsKT6O2He8fiQPSUefwQsQS
	 SI31mBJI5QIVCEJa5up8xpC6E0iS0FiNVBteqz6tWnXamNDId59QI01LJV0f9fgfIh
	 xQnY3dDeJygKMYo2HH0xgZAV+rgtiNM3OcwqQYEqUXcbrVsYXscwV1E7JpL/Csihej
	 0RsdNrqFJT/Bw==
Date: Tue, 8 Dec 2026 11:23:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Clark <robdclark@gmail.com>, Sean Paul <seanpaul@chromium.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the drm-msm tree
Message-ID: <c7a118bf-fecd-4cd1-a19f-7ee4d6284d79@sirena.org.uk>
References: <axbbCNgsoaf8zFof@sirena.org.uk>
 <20261207205351.925398-1-sashal@kernel.org>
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
	protocol="application/pgp-signature"; boundary="8v2dBNZEGogVEK1S"
Content-Disposition: inline
In-Reply-To: <20261207205351.925398-1-sashal@kernel.org>
X-Cookie: Vax Vobiscum


--8v2dBNZEGogVEK1S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 03:53:51PM -0500, Sasha Levin wrote:
> On Mon, Dec 07, 2026 at 04:12:56PM +0000, Mark Brown wrote:
> >  	ret =3D drm_mode_config_create_initial_state(ddev);
> >  	if (ret)
> > -		goto err_msm_uninit;
> > +		goto err_destroy_event_threads;
>=20
> This leaves the irq installed. We're past msm_irq_install() here, and
> since cb59a53567c8 ("drm/msm: unwind msm_drm_kms_init() on failure")
> msm_drm_init() no longer calls msm_drm_kms_uninit() when this fails.
>=20
> I think it needs this on top (compile tested only), and the same when
> drm-msm gets merged into drm:

It looked like there was either a preexisting bug or some cleanup coming
in via some other path that wasn't immediately obvious from the context.

--8v2dBNZEGogVEK1S
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsX6LsACgkQJNaLcl1U
h9C4yQf+Loi4UiyGFmeEbon3LCuIKJk9usx4esGiDnwp6BuceguqUqJaMuY2mdDk
VhBVR1DgFs2FcdLg8OHsCaXfWoIrhNq7Nj4MmsNruOJAnwbhyIQPtS8C8VZzdVh0
rs2q9cbkvCYSCjzbT5Zv48kbfGWcGeYWfa+ZQ/dNLQutBI7xTKs6aENVtfg/6Cs4
cKuAk73UlzjvDrQyjbuacgUYwlmLNXoMLJ+bADFPVwt9Mdd6VyOU91Lo7Js2LWPj
JUnEJrzVd3Tr2Tq+LlPyDXuvRQ78pEBBpRC1pu17KxNyvB504gHA4IAg4lbRJRyI
oS8Q4XHBpIOws6xWhrDiKDWVWBKCSg==
=nLRq
-----END PGP SIGNATURE-----

--8v2dBNZEGogVEK1S--
