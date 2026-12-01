Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145165;
	b=C9yJ+ygVbRB487TB0vn5G3xbmtNxjyIpWrkY2gkXNAtUWfDZOiERfnL9ZJ1rleBX9dAt
	 EbbNS+KCJYJM570tGoSDrnvDRh5RA62smzp9E9E3EA6VDdWotbRl27k9D6Oa2dqCSm+fW
	 UqBfQlbHtN/2rwqzNj/dj7Ne8M6aLlHVIUMJ/R6TRl+HJuRujAyymmGAgI9vRdwbIW72w
	 Dqcl85eLT8+Sl2dlfOZL+nPI2VKNndQQtm1Xu+wMcQJC5vRVeCO4WvDSYhWm4aeo6XPGG
	 AadxlfAGiIz5t6NrTL15z4KFE6iJVFBq6pOSQWt5lLNqGvFRjJHH25ciKBdY8OXZVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145165;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=sccY8kjVoy+7pVqmgggoBjCYq2qiFhIsg8xkREvCZ9E=;
	b=0N0BeJP+tpcmgBx+gsZgRtOm8qBfcZORhAqSuYZXI4rFZcbSWoqvq6FJ+AP4lEA28jgX
	 Xf56pRaCGH2iS7+ckBtX6qQYy4LuFSgVA3oz2wuDKMCXetY0B/lrAopzplQw9e0683lN1
	 IdRmBS3zQpcQMd9ByICsnmXEs3UVR3PA6VGL3phZin/zc4S4KXkhrpmA3m+gXLyuG3VLT
	 ahJRz41atew06KP+M7rFRt95khrpKDRw+RF+H2P79L9yZEOWDbSFbbgEUkxTfheS11B34
	 f2c1Dm2StGjTMRyRZ+/Tz2nDZ+k7g7nK1zXns/e6QLbq6Vctdoe9R2byrqMVFHBQe7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLOsRsoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39749606A31A;
	Tue,  1 Dec 2026 17:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLOsRsoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20C491F000C1;
	Tue,  1 Dec 2026 17:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145165;
	bh=sccY8kjVoy+7pVqmgggoBjCYq2qiFhIsg8xkREvCZ9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OLOsRsoj4gc8CLSYBRO4+0fA7KZ3a0mYf8HtJLXPrF5jP8QrjPQU8YG0MGvc8Nuww
	 O9G3SdcdhflFpJEq6UOm3WOUw8aKFN/6eaT3xW/0q0ya8qrJ5j+3/TCrOJydz+M8v2
	 W+EUv/oJsUw1wSLudZhfgAl5s+VuZ16W25bVrO2w2OqiWuTUBk5P1U00fOF4vGdFBW
	 dQiONrCCyVVfKS4pUCJEoO6Ps7n1iv/XSSNwkzpT8C3waMhdDsVAYOCB4LWaVV9KQ0
	 5iec0VDvBlM0mcftTEUZeQ4yWRxgbyOL7rO7rvn7bPCfdCORmwEUuKjB2VYqA/ZloR
	 u/OLqMHfQ7sPQ==
Date: Tue, 1 Dec 2026 17:12:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Ted Ts'o <tytso@mit.edu>, linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: -next status as at v7.4-rc5
Message-ID: <4e0c91be-8a77-4e4a-a0fb-5c330666c866@sirena.org.uk>
References: <ad35bf0e-4a8a-4ba5-bde8-a79c7235b12c@sirena.org.uk>
 <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="DTpHf+SkS+rAjewZ"
Content-Disposition: inline
In-Reply-To: <CAHk-=wi0CgFPc6SJrqEadLBq8Z8XFCbp=_G=fnS6AUrC3+wtFg@mail.gmail.com>
X-Cookie: Teutonic:


--DTpHf+SkS+rAjewZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 09:06:25AM -0800, Linus Torvalds wrote:
> On Mon, 30 Nov 2026 at 11:57, Mark Brown <broonie@kernel.org> wrote:

> > Nothing especially stands out other than
> > the test failure in your tree

> Is this some new test failure? Or are you talking about the ext4 one?

> I thought that was fixed by merge df99e82b36ff ("Merge tag
> 'ext4_for-linus-7.4-rc5-postmerge...")

That's the one - it is indeed fixed.  I was just mentioning it as the
only really non-routine thing that had happened all week.  Sorry for the
confusion there.

--DTpHf+SkS+rAjewZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsPAAgACgkQJNaLcl1U
h9Dvfwf/WCPCQU5BEVWeGOe1MiTGU0TW5ACxBdw9ULPsmSWHn/58VaEbrX/DOB4q
mOcmaiUhU6X+LsY4Ju0eN4XFDFg641BFy+w7iYsewsHn5T3gB1i8Skf6YdUZV3gj
J83hy019No0ORp0ka7oEEaa6I5KHJ+FvllzIRIwuJZmDy2wJx6givWzmD/+5OKNM
NAxi1sCJOm4VbDJzBg9b7BSjbQ6+4w11vz+zLrb2xK3eR+7Fjcxh4XQs+TighU4Z
t1yaosmNGAQExYDrqPCN58L2fWbMuJ9ZUihprfkBGx170QzO9ebrqiI6ovcTH4uY
iV2kojUaGM4ah6g6HVThQMJnu/U5/g==
=v7lN
-----END PGP SIGNATURE-----

--DTpHf+SkS+rAjewZ--
