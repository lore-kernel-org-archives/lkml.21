Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517494;
	b=pO8Z0JmyzyS2ZsfLRcb1xQs1C0/uV7qfWqoXLZU7RLevk+gqDXPB1+w5FfhGphVcbV1h
	 L4Vn/fRyac7OqKgvaRC375AjldxGzgWPP9+RORsE0yXdcEwwCSs+Q9x/fcu+cGUj6zugZ
	 ZV0uKF4Ae4/FR6S1BHPOGIPXolHaDndJ06CEKzzbwOMJu6W3LcQayxGbj0S8IAFaoWTxN
	 64F9F4iPPqY7JTIov/6B0NEaH1MmVWwSe9x+kQilkzyyjrHjibiIlifNeqa76JBrQ32/l
	 VUdYsVCJ1tfo2M4xbhKDtEkNhVlW3ThHDMIBr6ZkrB++k5IR+HgwNYr2gV/9Y3dJt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=CQUOpVPueZnju2e53/1BRYf3GprnFXhrz9Topcds71c=;
	b=P7dHvEwknD/FBJ3gDfXU7pU5eOW+Vav/uaLtl0akDdXUJJXB7n8Ra4fTgOcGRnASdGjK
	 kHWH1UQDDW7Rp4EipDs7LuQqrlVEHH+Ux1nisTb7jbrN56hmeFAQmozU10R7WgXo8E5t4
	 KWif6mnqw1aaQEA3oA5wEpRnD2IZ80fL9Alb26enx1uxaGAlHU8NHHRrAthP+p4ICXW4z
	 I59rzs5vxfjYffIY5gk6Xo2TV+I/wUfmRfd4vhqMrHzyusa2cybjk78UZHnLyaDIEx8b0
	 u+gdf/N0WKS4AKw/+Mlm78EhVhrFp7p1WJ9NjNvehneIliS1bbrf+666z+HB+8DPw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcU+kFFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021D7606A31D;
	Thu, 17 Dec 2026 14:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcU+kFFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B8B1F00936;
	Thu, 17 Dec 2026 14:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517493;
	bh=CQUOpVPueZnju2e53/1BRYf3GprnFXhrz9Topcds71c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jcU+kFFSOljLrjloN86GXxRp+3gH5brhxsiGWHCHcVZc4jQMzdsA83RrmjLNeTTLL
	 zwVF9x2yUZmPqxlcPuocFxAorVepcfxq5YTWkQeMvjqWvy1LzuSavG5ocwT55f1IWP
	 hxodLrHZI02ePJvroQctBc5vH+c7MAfMY41EYiyuX0WhjH5AsdPRqf8PRSM5KQS+FN
	 xyQ2INk9YnMn8tHd78OWehcjhfvUC/c56y/aSeQ4Zvs/1TPbSMTRD9Mt6LJwo1DEO3
	 DLKc9wFSKplMtzgrCX+7N2FNjcGdPhGowxKLCko0WU09flZi2w2jsjrEIC/fdIIncI
	 er9iPV6fd6YIw==
Date: Thu, 17 Dec 2026 14:24:49 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>, soc@lists.linux.dev
Subject: Re: linux-next: manual merge of the net-next tree with the arm-soc
 tree
Message-ID: <aa0d8569-193e-4b85-a058-b7bb017cf3b9@sirena.org.uk>
References: <ayFIqFBEUi3CuW-j@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="u+OTgFNc4l+b3Edq"
Content-Disposition: inline
In-Reply-To: <ayFIqFBEUi3CuW-j@sirena.org.uk>
X-Cookie: Oh, Aunty Em, it's so good to be home!


--u+OTgFNc4l+b3Edq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 02:03:20PM +0000, Mark Brown wrote:
> Hi all,
>=20
> Today's linux-next merge of the net-next tree got conflicts in:
>=20
>   arch/arm/configs/footbridge_defconfig
>   arch/arm/configs/h3600_defconfig
>   arch/arm/configs/spitz_defconfig
>=20
> between commits:
>=20
>   71a0ba7b39ad4 ("ARM: remove legacy pxa board files")
>   e6f3817ff3caf ("ARM: remove footbridge")
>   aed54038a668c ("ARM: remove sa1100 platform")
>=20
> from the arm-soc tree and commit:
>=20
>   8bfefbc8a6569 ("ppp: retire BSD-Compress")
>=20
> from the net-next tree.

This conflict is now between arm-soc and mainline.

--u+OTgFNc4l+b3Edq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEyBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj8LAACgkQJNaLcl1U
h9Dhuwf4ipczuA3MHKrfWG9qZFRUc0mm2fQBYBlYV39FfNYG/LxcLqkMLRscXsdw
/PpUJnP30xw89Sa2x7ztLt82S/fb8nvtF6Wgmeeok4+Rzm3bhc8p/a8Gkl9CMsjm
LXWkID+ki0SIheowtZl+Z4kCWzWfPMadRt9bHuTvc1H6VpiYQrRBMOP0qypa2Dkf
4n95k51HAJyBhGumEtZNFNTyaetxYYlVKG9nYQQlm7Hc0T9zwRZp2NCxoG18caEl
Z3ZQ8+ycInF9vRIidRlqp8aX7+EBZLYTLXyPjcy+isRkIlv3QzyCywcuKM/Dm/8Q
k26REfdVgzY15AJM7CU+u31Fr8H+
=+S6b
-----END PGP SIGNATURE-----

--u+OTgFNc4l+b3Edq--
