Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992174;
	b=yOgOZB3E7rAuCCqTx7eTZbU7UL0KCP57pRMXFLJem46Ngn74dTUB1jHMb5+W8FtuHtD4
	 AD7H9wsK2cNMLugg8qpGgUDH6n4QbAL2g1bMh10l0g8nXc/Zho6X0TzYfkmQpZ8fyNnbH
	 QeMZ1ZP37ITj7rfXalapxHM7GFMoplQrAGz+zXAgZnyjT9N5bPN73tCc2skdz/R7j1uJP
	 Ho+AhBfgy+/guyF8mTLuU6rzdr/+ERfCwMaGu5XiU7PnzInZ674sh3Iya9QPq2vnMdsT6
	 dmzdfAZU9nQ8WUM5bfpk2HGCi0I+uHuQ1Ee4WIoMPFXebOZJn0bTcYz0SiRGux5t1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992174;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=rDiWsW/nDGRq2ABueMxVJwYsWaU0a2g8hLcchFqopqM=;
	b=XBhbQPsbOZKWbVtmojabhqHtXkmbogMNQNzIPxgsNXImqVl1KOAOkeNgPwqmW6I6jrAM
	 ykd0Hdv/ukn/ddF2UaR859V7oJ+TgeMeT34iJ/qnuhPKscIUBO9tFoy6zOvU/hH46y1ot
	 TEBvxl6H+0cy4yYgDs19/c95KiKRSjXHSIBoyLUc+cThJVQ2DW8Hpn2Yt4fOhYl+XeXZt
	 Rv8zOifStheFpBgphNg/4ey0luWCQNRoK+Eq7JF77DhCpN8MjVV0KsS/HSxS7EDxu1Yjq
	 kzjPG//fIVcYLC0KRHzA8LdRSRuVUUQdp/CyVL6o+mG+XW+nHQ/2lr2fOv9rBQaBWHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKWXLkqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B299606A680;
	Fri, 11 Dec 2026 12:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKWXLkqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27E541F00A07;
	Fri, 11 Dec 2026 12:29:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992174;
	bh=rDiWsW/nDGRq2ABueMxVJwYsWaU0a2g8hLcchFqopqM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jKWXLkqvFTX19DAS6XDyfuXyEaLJIsE89v+V7CaG+CFRoiF56LhHBcyPwKQiCTEC9
	 08WeSaa1KkXRsOL8ZE6c5HtrnwwwYHABXKjis51o02rtx3oVOB0yieGgPC/VMAo19r
	 hT0MAn8y5WPSc50yPoQtjAoVypq60mFWLY1PAsdcwgHIQmYsXVow8FkCzyxApjf5Mp
	 yIDEuB+1hyRvtz30Yn20JBkG4yfo9WBl7VXiqMREBZm8jK6MMG/shxU5bXaBgBKJEN
	 6KmuHB6MQZW3BOaF3Jv48I47+2ACrsiQDBZbpIG9RuEDFbNeajOCSWWcqT1yrAJhhi
	 utf47kRN/ZHdQ==
Date: Fri, 11 Dec 2026 12:29:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Dave Airlie <airlied@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
	Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Pengpeng Hou <hppiscas@163.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
Message-ID: <93950756-11c7-47c7-9704-ae769cc32b1e@sirena.org.uk>
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
 <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
 <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="B4KpvMwS1NeRVpxU"
Content-Disposition: inline
In-Reply-To: <CAPM=9tykPADTCJCrEDgiSM7xU=4-yyk0TRhCuh6GMtvcyssM8Q@mail.gmail.com>
X-Cookie: Never trust an operating system.


--B4KpvMwS1NeRVpxU
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 01:24:37PM +1000, Dave Airlie wrote:
> Ack for dropping the drm tree in favour of the drm-tip one.

Done.

--B4KpvMwS1NeRVpxU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb7KgACgkQJNaLcl1U
h9CbKwf8DQteV81QzLIJUFErcahAIy5WU+6RjieNKYxPwUAzZdS2Ds+LaJWOeZNi
FiIi3KmSHPn8lert+2kZ2UYoFXLeoH7p0aZLs2rnmz1qn5efTZo6jKcpctUYpOyQ
0qN/j/4AuDPtsX3O80s3OOU6whoGWUOT597L0sJZI+9R75I8gWHQvLcDMW/r6kr5
3lzwS47TX++VjKHwj+EvLk22cOdLYMXWXaLjtLuyIB19Fvx2ttMpE2Av21TJfbrX
GIDYKzfdiuG4bV7Sg6Nyif7xKY/iHoaRMrl1LNQ6Fodam1G2xtErkCbnVUchTMv1
fXpA0SfqG22vqmqPn+cMZl1dgWorCA==
=Fcog
-----END PGP SIGNATURE-----

--B4KpvMwS1NeRVpxU--
