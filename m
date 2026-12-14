Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255517;
	b=XF2zWp5mX2DCetUm5xFBs8uNON6/yg6vgxHGx0JcaBnwKPRYbuLYidyvRr0y3QpEQGLy
	 sJQlZmeWt7k8SboDSr52+v1/5kwN9j6h7D/fxVOPMifNr8aEXm8B0zlxiRCu6zr+ASum5
	 TOZXkWaB+MJ9j5pHBzGoMisorJaH9LpWSrBZFXwqdhLqkczaMsa8RPFUE9mHqHfJ+g3/S
	 xXI36YgO2uvllqFGo2XvP3kap+kmifrak8oo2W1nZG8+nLYMxB3/Y7MVY3VXjd1wuq6O6
	 RBnYuCIUSeTtZkD4BNnT6SBdB5UkqN0ee43nDpuC5VLWRYCIJsEPSTV9ZMFnBaHq0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=nYkCeMYcISmL4mq9NJhCzSr/nrF9i6GUUjBcJkA1fGw=;
	b=tEFtBMxXSR2illpVOIiMpcREqZZRnlpWHwS6pVJgBPyHwTzfXz0oA4LeLY29TNRVrSwQ
	 fZNdyOvJzGkbo3RrjM39cJsfCbHwMvYPjwPtm/ZtCM4KcA77Rsg9OIJhlimuhEcm7KS0j
	 wRAZ/4LH692BkPPmcyx+cwHtJy9EDBKZSZdbKAVTvfXINrfKQ+Yhc+jIZeDjLoMjO1g2S
	 2iQfj7tpjElpHtqHHk+S8v9dRa1TKMKkN1nVnaYrqi55gawQ+b/uq9fZiaLUeo7Lo9lwL
	 8euluzZtM4T5OdzY/VcYUkOfjiyE8ZeHGRc1rBrh7TU+TNTfegiNpFZKT9NUtljYkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOLVYKsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25C7606A329;
	Mon, 14 Dec 2026 13:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOLVYKsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC441F01565;
	Mon, 14 Dec 2026 13:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255516;
	bh=nYkCeMYcISmL4mq9NJhCzSr/nrF9i6GUUjBcJkA1fGw=;
	h=Date:From:To:Cc:Subject;
	b=cOLVYKsxHgfRL0oiza/+p5HR1381K2fus80C1z8gMUth10hAS9D8ti6ahAs7zQUkC
	 YBy+GJ2e/HtIfwHn/fs0DLbLQTRJ2F9Ze+pwM+dglb6uxcs+/UjRUGBdclfuapsMar
	 FzjCv4R/DRTiulb+J9eiz0uTPWxnKnk/h++JiRp3eQ+YZOVeq9FDCVeYMZXg2awZkh
	 NGz/tfubSOnqru5xwzf5jAsEbTjshxgbJkdXyQKnB1b+ef8A6M1xlCLtv3nF+DmGI8
	 4hXN8w8GD9oEFzvjfPaHDju4hzRnIYd9hWDWkeGuCzRPlm8KjwOpeXqXlPtQa4xxJF
	 fSRrkYWr+BV9w==
Date: Mon, 14 Dec 2026 13:38:33 +0000
From: Mark Brown <broonie@kernel.org>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the f2fs tree
Message-ID: <ax_xWcseQtuPmdyG@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="ooq0v5PdRROCPeed"
Content-Disposition: inline


--ooq0v5PdRROCPeed
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  306a4363f5933 ("f2fs: cache: mark cached block allocations as __GFP_RECLAIMABLE")

is missing a Signed-off-by from its author

--ooq0v5PdRROCPeed
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8VgACgkQJNaLcl1U
h9DHVwf/QZt3DRmNVk6uzSh42X9knJjA9vucKMXuUT++A0YzKmTFuQZitFKrwbVk
VYAQy4Z6kJ0xBt44yDyn9OlmFLqO2vxRj1EST2aNgycb0fUiFUF1qwN05GOglUi+
H12Wxzb+2nh8fKx56dodjQCz9hup5WoAFi6LhoyBN93nLMLArlhreOZfG1zDiKD2
rIvSju1d9kHSBnMbk/wpdFcmJ84g+hZ6Dwf12/U1dTRouWXrFsEE0BEvnK+pebIs
hzhxGQtrP3AX2OU8Dl0J7pY0N9Ezqp/Qh6r4Om5SGc7RYM/ASkM9+Br2vSLBm+dW
jjw3E2GMLpxyYU7uha/kBE1IsxPdzQ==
=8tMc
-----END PGP SIGNATURE-----

--ooq0v5PdRROCPeed--
