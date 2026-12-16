Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428982;
	b=l7Cxna+Gl6jy/UhlK7vcAsbFBDBf4HTM1Tr6f7akIjGn2LSFUdv1alvQz2qr3IXRfxIr
	 4AaGxwMmbEXMXGnLY/CCQCIYtnTqHlaslneartOzFXkGoyPmSSt76IPk6dGcFGB/LoCtw
	 rDNFyJeF0h63jy1IcYUEkzqKhxabB5B9EnhM05bpljk7ml0tXAs5DTtJTc7rfoeiundaq
	 mO6O7aSRD8oXnyEqI/8RtJ5dY6CBQLihl18zyjAnJmTH6rZVhVj+Wj5XZ7H2h201VX3QM
	 YerwSiwfzO6OCyUgTs19eBh+SuV0V9YJqT41hz2ZicJ+M/e0ZCa46PxGXGD0yCJ5osA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=clusNPhwuwR+jxzoTnzROi2kKZgjCQHQwepuvGuQA34=;
	b=uVDbQCdNCxHoI2ZkTOxWHVCfEYp++ne3AMxM/Jlb6OyEJzem9On1NumPq3E8Trbt7eLb
	 DyDih8VYbCunaGt6E2tcUqruyYTvEf7qOfF9TQrbvuMMBDb/bfydDRCFdNwdtC75hLbos
	 JdVwrG3SKBkILCW777kDWi32Ids3dwD1bkE7rolJAU/Hlian0aSry/j877Ak/ckc7KDJc
	 +BBIAc/7N2PS58fLMHPJgQKxVQw+V1wEiO+liBA0dO57SdC7/sVLxOQGm1h5KPt58p6Q/
	 Egy6i4s3prSdT5txbRGYSMKzknnUTu1uvkRrNEnYUEz29LTEc6rHznFXGt3Mo/tU/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIcjj9MN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ACAB606A324;
	Wed, 16 Dec 2026 13:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIcjj9MN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEE481F01568;
	Wed, 16 Dec 2026 13:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428982;
	bh=clusNPhwuwR+jxzoTnzROi2kKZgjCQHQwepuvGuQA34=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nIcjj9MNb+yalfhTgAPUpEygDtNe70CalWLm74zVEZbZ6TdMW/EMt0mODhu48uJ3J
	 bnb9iP1fFU4V4d6QfZbtckfm/4Hs+wwKEEqAwHgBbPyPraYsxktI+rt5wBT5drcYjM
	 dkRcxhPHRW4H/VALxHPDNCOispbc/nNZ3wDB8bHw9SeLGjDWfIMSlKopGl/FnpxVMJ
	 Om89m7S70/63S4juScgGKGxWolyrxqSFMYfr0VCljYsXpxKiJW+dNynJ3S7ADkhhy5
	 1wi2kKw8fdLwol7wSWlRFpGSnwFpztnB16kkbmQsB+zsCbd7iv5Ap1jSKJP9j4ztiW
	 gpiIByGvEO6rg==
Date: Wed, 16 Dec 2026 13:49:38 +0000
From: Mark Brown <broonie@kernel.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Richard Weinberger <richard@nod.at>,
	Richard Weinberger <richard.weinberger@gmail.com>,
	linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: AW: Missing signoff in the mtd tree
Message-ID: <e4c1765a-835b-4790-aa97-20ddaec0b625@sirena.org.uk>
References: <axqsAycJnfFxLHqS@sirena.org.uk>
 <8d8ca78e-ed07-42d6-93fe-2f26e7aa1206@sirena.org.uk>
 <mxnoz4nx.939ed6cc-e861-44bb-a29f-6e8246e1be7b@nod.at>
 <871p7hcp8p.fsf@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="ryGilzmKgUIbzU7S"
Content-Disposition: inline
In-Reply-To: <871p7hcp8p.fsf@bootlin.com>
X-Cookie: Auction:


--ryGilzmKgUIbzU7S
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 02:46:30PM +0100, Miquel Raynal wrote:
> On 14/12/2026 at 19:54:59 GMT, "Richard Weinberger" <richard@nod.at> wrote:

> > Adding Miquel.

> I didn't know about those 'next-utils', thanks Richard for updating them.

That's all very new, historically this just all lived on Stephen's
machine - there's not a direct mapping between trees and MAINTAINERS
entries so -next has maintained a separate list since forever.

--ryGilzmKgUIbzU7S
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsilvEACgkQJNaLcl1U
h9AsHwf+KOSEjdGER4swV4SKS8piB5bGsJFGq0+l81y3BN8vED5jeI4FLSBKCBJi
yyQSRQ76L46l/PA8c8+d7Gkr7cbvvYxKo3L3cCO2BQUoYEIHwMU+crAr/yTpshgv
1uUQYo5Xud31Ajopbr0255X/gZOGAYns91GxsS8NYWcE407iqwlHcgXTyfXO/0zL
b3gOPrQ8P6PKmdN0N789xwTfkWMB32iZ6XIblSmY6QywumUND+BOTZEsjnhmW1mH
Q57Pv2YFYT6eSH73CbQIrjbMDeCSrcfMhHv7DgTnE+cOTCLnpGbuVFJ7+V375sxi
SyLeIr0DxkGsx78xwPIV0vYzAXxU8Q==
=Y5ee
-----END PGP SIGNATURE-----

--ryGilzmKgUIbzU7S--
