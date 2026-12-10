Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910087;
	b=s614oPmt4YrLw+nskE+p9IJ2mWzL09B+u/OLRnXA09WeTMkmqM+OyToZsNT/S6+0dJMW
	 bFWuViPz1HTo49N6eMaTrNp3Gth3mW6pMQPMF3tUrzLiSlKe+fwZuYnvxH3enPFltPvrY
	 S/RwvKBPsMe4/3DmsjzObkKpqHdIdfbOd0zo3rbde88KhttkTsxPJzhSmj9qvl0RuZDGS
	 OLorYJmKZ8YkbJGxXIg+jmfPzphFw5zRiGUYlAQqcl2vGFFGx19ao/jfJUOXcnGKwcZfz
	 7b4lkRh4T19UUVZ3LP+AFBF2k53np+FBq9mgUH/Gi2soD/iUyV8HPNMIeI11f3BTXVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910087;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=k/Bcondi9h1MH/rKmqjaZ0LFmSmCVDj2QhjgmdQQaOw=;
	b=XFrc2a424550UI7rZKJRJDo2AFFXUfMpDFrXRImUbHC7mTQOKGmjIxy3OANEokZNxOfJ
	 c/HCl6LWUkGt106odgRjZi/SLS5GR4iUn29Eao9JhFXR+KJ8EDxygjsEr3DFLEWm7dxHE
	 9IhU8XasG62xTC7Flz0Rtl47OHujbx36Z+z/wsONgeuStl84M77gaUG673rkBtzIeFIk3
	 FlJmv5VEJ7fehhvdMTJ1T0ouQc110eaumhqsdz53SJfnEU5S46XoGcGOZmpFvaeTBmqvz
	 yuLDriRoZTTlN5gSb0cFTR4MEfHWM2vfhSj189dCArGVAwPcdU9A4oSGDIWAcoylgQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lubt+l7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E330C606A31A;
	Thu, 10 Dec 2026 13:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lubt+l7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A34B41F0092B;
	Thu, 10 Dec 2026 13:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910086;
	bh=k/Bcondi9h1MH/rKmqjaZ0LFmSmCVDj2QhjgmdQQaOw=;
	h=Date:From:To:Cc:Subject;
	b=lubt+l7y+JqeOBxuClsTkvObveS9HPx9kGW6BdqJSvscijVdc+75mAelsg4v2bkA1
	 31tXSETPlH3idZ955wjwG6nmNmDlGs4l3L08+AjWXcPIH+9oXNFKYLXRRmFu3lb1te
	 ezp4RnN0CkcrVTlkLbhBPS45ZEHjqmHZlKO8HxADB0c+BwMRJRLHPIGzC0DhMMNZ/r
	 7mHutCDkBtldJD1eSRfSbCq/KhHj7SrfhGsC/egmnQaNRFJyLYAONOeN6nj9Tab8Ze
	 dJ3NvqviBKlhfMswrl3/uUnpBIWA/KsonY1txWEsFZJttP96w0avmQ6LUdbQKTd9qt
	 BY0h+VhQdUQvA==
Date: Thu, 10 Dec 2026 13:41:23 +0000
From: Mark Brown <broonie@kernel.org>
To: Richard Weinberger <richard.weinberger@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the mtd tree
Message-ID: <axqsAycJnfFxLHqS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="aR5Y7e/MmPtkkt50"
Content-Disposition: inline


--aR5Y7e/MmPtkkt50
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commits

  d80191f4b4f68 ("mtd: docg3: report the maximum bitflip count across read pages")
  f972a5c9e6e4b ("mtd: docg3: return the requested spare bytes in the selected OOB mode")
  017b11217b58e ("mtd: docg3: correct BCH errors in the buffer holding the affected byte")
  f04ea8352684b ("mtd: docg3: invalidate staged OOB on page write and block erase")
  2136066eb6c26 ("mtd: docg3: check whole-page OOB writes in the selected mode")

are missing a Signed-off-by from their committers

--aR5Y7e/MmPtkkt50
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsarAIACgkQJNaLcl1U
h9CPGwf/bI4zpOUciIxhk+Wx6CV/paItxBJnvJOmHExDAttidoLafdET4N4MgQdH
r5jeQ7bqwuJQ0KPrQ7Sx+yisR9O5nYjkQzql9O0hdWxDQ1zt6Wv1KIsqlMFX8p4b
79Fu9uAyXXfWjKosufWrZVf65HR8UZ6owcwaw7wEEQ+mwzWBUPpm8E7MnA1NG9pJ
11l0vtGXePvQ/VFXQfSbugCdoU9fGEx5NFAB90nDLkjUpWW61stGO5SiNe1jt3R6
QOZLH4XrchydvyVeb2UvW4yzszL+O62eCdp9a75ijC6KSPAA7C3ZdXcUK4L9RIH0
nWaIJKkCoyhc2vFRmsxBGYB0gXNseg==
=Dnit
-----END PGP SIGNATURE-----

--aR5Y7e/MmPtkkt50--
