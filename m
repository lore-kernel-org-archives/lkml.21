Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877608;
	b=NzZYTtMxQZ2agXU0cGdAVmYYe8T5uP5sqzHo8OtxwhuSI2ITQA01SoVgbIo3tpTiMPoY
	 gHg/AI1FlGHRYM9alB+E//yxcrBfbrEhgr5paSzqWjlG0pbPYBU7vW0eQSG+cqswwGEpv
	 w+lEC+Bp5PzZu9iOPzimDaX8OFCRSZii3lef80yKoTYR5sl0CIN+ejyUq0RAPh/yhHljD
	 QL7FPAjw0uzYkzeHJq7upOKeo8FEcIwfXfM1e6pvXLIOBNx4Zsb3QbbaUwmQ0fAT0WKkI
	 Fyc85s8DTfTBLwskMrekmN3eyVx4We6zzaJYdAatlGy0sFM525mNqHpC3XzCAPeBPCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877608;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=l1MpTQnNQKD1pZdLBCzjpe9zbvatX+8MM1Q4fojrInU=;
	b=cvpc/c+FwBstzoeT63u89OFXcqOVUeFKJj17cexodJOmZSYC3yp7UqJcCRPBJ5qA6CFZ
	 8n3PwMDosB9kVU/tCzvjYjWNT1NcX2exczQmJf02tIILQlgObR+wQNCBuMZwZqZ639aqn
	 gC6w3XV0hXAWaDri2UJtq0EzBBWvf8FaD/C1lt1dHiaK+YTURaTjXSRuQpc6cri2Bn7LK
	 1wl/cE176rjzAE/onY6bUbqWid7xuUVNmJdnjFdMVO5HG0HUxSwRosY2Hhq3QQQho/s4C
	 PBy9JymTiphTrOh0xytaPZXqfu+EdFkojFjpkT8U28Y2O824EcaGOsqvVkC+1x21kyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hsz/qa/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3524606B85B;
	Mon, 21 Dec 2026 18:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hsz/qa/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7471F000D9;
	Mon, 21 Dec 2026 18:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877607;
	bh=l1MpTQnNQKD1pZdLBCzjpe9zbvatX+8MM1Q4fojrInU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hsz/qa/ifKzm5HcP3G+vYrUwSQsY3ilSrwJ99QijRZBJ8sZ/8JFc2bYKcE1TAMkN0
	 H+HxL8V67TJEDlESd5ksGoD16aRAAdWQ3yFqatsyg/y879ITjc8BFZU1vpSvXBH6Oe
	 XjnGBQfML63s4TMY9mLMp8m9ws+lZvJipmUTnbUCvBkfe/SmSBEM0Ko0Ns3usz0oEr
	 YVxG1+0xVw2GNEmGGIfMRV2EvIRSb8XsbEdVTx0+IdyDYFmAolD37OQmfRrLZBwoYv
	 qvj1489InLg3rJCSAniRtg/eUbMethwGfexHicIZDTWz8gYbGRj+Ha1q4m1LtdfOqR
	 qz7onOTiiTKFw==
Date: Mon, 21 Dec 2026 18:26:42 +0000
From: Mark Brown <broonie@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Shivank Garg <shivankg@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Ankur Arora <ankur.a.arora@oracle.com>, Greg KH <greg@kroah.com>,
	Arnd Bergmann <arnd@arndb.de>, Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the char-misc tree
Message-ID: <b9fa8b25-862a-4ce2-b91c-30c7b762b966@sirena.org.uk>
References: <aylRLzGVXHE_k7th@sirena.org.uk>
 <c23ece04-ba9f-4937-9342-91056c189bb8@kernel.org>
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
	protocol="application/pgp-signature"; boundary="iM4NRbX07cyxO/fq"
Content-Disposition: inline
In-Reply-To: <c23ece04-ba9f-4937-9342-91056c189bb8@kernel.org>
X-Cookie: Love IS what it's cracked up to be.


--iM4NRbX07cyxO/fq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 21, 2026 at 07:00:01PM +0100, David Hildenbrand (Arm) wrote:
> On 12/21/26 17:17, Mark Brown wrote:

> > After merging the char-misc tree, today's linux-next build (x86_64
> > allmodconfig) failed like this:

> > /tmp/next/build/drivers/virt/nitro_enclaves/ne_misc_dev.c:4500:8: error: use of undeclared identifier 'PROCESS_PAGES_NON_PREEMPT_BATCH'
> >  4500 |                      PROCESS_PAGES_NON_PREEMPT_BATCH);
> >       |                      ^

> > Caused by commit

> >   2dba97359cd78 (nitro_enclaves: Add NE_ALLOC_MEMORY ioctl)

> > interacting with commit

> >   ba9ec212f5839 (mm/memory: drop PROCESS_PAGES_NON_PREEMPT_BATCH)

> The merge window just opened. Why are we getting new material into -next that
> causes trouble?

Probably worth pointing out that this includes everything people added
between whenever I fetched the trees on Friday and when the merge window
opened on Sunday.  For -next stats I tend to count the start of the
merge window from the run after the merge window opens.  It is a bit
late, but not unreasonable for leaf stuff.

--iM4NRbX07cyxO/fq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspb2EACgkQJNaLcl1U
h9C4dAf/aNBtK6Vg8UsyoYtJLigPNxmyuHjDpDq6jaFgXEXKIKD6HuEzfAFHU/mw
ug3ibVGwJd9niObUlx1aDynhtLqmS++CYo7RzwmtBL3gyrVbE+uNZvmjRPsCIYMG
6VNc8nsi7RHVA8lA+OpziupXVpZ6vGKS92h7U/wxRgYhNGB4YwV8RvTFFs9oeNyB
vNj3hL5gZrOmCS4eSEza+N4JAN0XHo9sIm16bq89V5ql5yoHNlrXeeb2c1pyqgVP
gzbxuTjUdvWwO1OFr4iu/HIlLGI1ec6DWPncx1PTzwDHd+8++DK3xgLvNiIvHh+q
5E1dYvY4ekWdCKn+ngg5vJaS8pMpgA==
=MbVD
-----END PGP SIGNATURE-----

--iM4NRbX07cyxO/fq--
