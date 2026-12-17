Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523846;
	b=jwHjroLZO0+4qjrJI+13a6nm90W+27r+ajiqCKAbA6VVthLnAHx8cOcCiN4Dts9MJuhl
	 3HJgUiUlKtGLV8OzA49jh/EphJaljOJo18wHn82ujFsBF553LihQ4RU78vGczDVOjTUct
	 JMqr4X2rtA4oxbUQSt9o4PskaXFKs0sCcvOQ1Y+PK9Xulz0R4Wjt1cFagF2O/H4GkLP03
	 f0zpmzdgesQs+9X+Q+GHU7Vl8wWydDPH1ZgncVH/Ik0C4wYQFl1bjfbi7yRtyqTrkdDSn
	 rIinCa5Ks7F02xPThfvGT086iX+QrRFdSQgaBY0qmG0fUfqXrRw5TmCbCCcnr4qs7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523846;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=atttRnn8Lp6RYaZYoXaQtnqklO1YtFD1Qa4r6rK2dvQ=;
	b=WFkIHqJ8wQUIRkteF4+LLWMYdZwAAfKDNof2woC8shnRZaeFLw/+Vaf5FcUxmB6WHSjx
	 +NklKG7H6GWI3nhSR9pKF/OA1KuMLvsNIwqyKxrcFscYmkVdRVcGTVrjOZPfL1ewgfWcT
	 +oEPuNCdkH+Dyt2khp6bHijNI5BDialjNmgjYB046jGXdtROqM2UTwBa8Js1NuLFSu0j1
	 ayvXJ+wFwklB3KYRmwS32WhWsVp49nQRXn9FB+fNniLmIvhxIoLWybFEtr3pOpfjZBIdS
	 qMTMw+Uf1WYQ1aNuEsCABht6W/aAktL6FijlxgZ3IBV09c1vXu51aRZfk/JAGP5rXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmEunoUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE7B606A32F;
	Thu, 17 Dec 2026 16:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmEunoUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42B421F031E0;
	Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523511;
	bh=atttRnn8Lp6RYaZYoXaQtnqklO1YtFD1Qa4r6rK2dvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DmEunoUVyYt2NgJeufAYGuV40cujwDUwPRlqWPadGl7lUK91VGUSegwjvOKAWyDON
	 dM/ThMk2RTL6lgatehjMHhdm4P6NsIqur0TefFUkS+fE0VQo1WxAOmToeV47GihLTx
	 +ffcYXJp6LWtILsXmBl96thvDQMPD5t3xbGnCyVdqBAM70Ye4CMuUlx5qUfu/HMyIM
	 RiKykbapiZCJhOeNkz16r9oDTtTLhrRduKczI8Z90udB+YNn2KRtnKI3sqph5Ed+RN
	 Yf8899j2CR+OzR5ZA3Z34l/aWv9Bv4gRRhpAnG4kfr+IDA6b+YQDZeyO1wWAMbcL3W
	 QYeeT6D8hZazA==
Date: Thu, 17 Dec 2026 16:05:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org,
	Yu Kuai <yukuai@kernel.org>
Subject: Re: Missing signoff in the block tree
Message-ID: <cdbe54cd-c892-4a30-bd55-d5739953dd46@sirena.org.uk>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
 <0c19f319-d299-4fdc-af24-3ae40a4ef9c9@kernel.dk>
 <ae85c1e6-aca2-404a-8254-515aae883294@sirena.org.uk>
 <3ae72851-1df9-406a-86e2-4edb35ef5645@kernel.dk>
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
	protocol="application/pgp-signature"; boundary="UOGdfcV6n+qYYTnI"
Content-Disposition: inline
In-Reply-To: <3ae72851-1df9-406a-86e2-4edb35ef5645@kernel.dk>
X-Cookie: You are magnetic in your bearing.


--UOGdfcV6n+qYYTnI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 17, 2026 at 08:49:38AM -0700, Jens Axboe wrote:
> On 12/17/26 8:45 AM, Mark Brown wrote:

> > The expectation is that anyone who can commit to a tree should be in the
> > -next contacts list for the tree, that's who gets these mails - if
> > there's people missing for block let me know and I can update it (or
> > send a patch for:

> >    https://git.kernel.org/pub/scm/utils/next-utils/etc.git main

> > in control).

> That seems odd - so if I add all the sub-trees that get pulled, they'd
> all get notified, whether or not it's relevant to them at all? Seems
> like a much better idea would be to:

Well, hopefully the subtrees are in -next themselves and already knew
about the problematic commits before they send a pull request.  I'm not
saying I won't try to figure out adding committers, just that that's the
theory behind the current stuff and I'll need to find the time to poke
at the relevant scripts.  The contact list gets used for all sorts of
notifications for issues relating to a tree, not just this, so it's good
to ensure that if we're missing people that gets sorted.

> 1) CC whoever pulled that tree (that'd be me, you did)
> 2) CC whoever committed that patch and messed it up. That'd be Yu.

> Then people don't get unrelated noise, of which there's PLENTY of these
> days in general... Your scheme either sends extra emails to people that
> need not care about them, they will just delete them or be puzzled why
> they received it in the first place. Or it creates extra work for
> maintainers, which also seems like a terrible idea.

We want to copy everyone who owns the tree because they should all be
able to deal with any issues in the tree, plus it's a lot more robust to
do that than trying to mine the history of the branch to work out who
did an individual update to the tree or if they did something like push
an update then go on holiday or whatever.

--UOGdfcV6n+qYYTnI
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmskCDMACgkQJNaLcl1U
h9A2RAf/U6U/5MfRDJLnMV+quY/KCUq8wDRxG+EtX+45aIiYe7lR92/rlDoFHA2C
c2oeCLKUN6I1/iKj9ESx2IO6TeBhbs5zFILK6qNN0hHXnZCAX9Rym9WqgwGX2Jbz
wqUOmyBUAqLWHeyawqKWA5Lni+CkIUT0qiOoCh8zT0jD0/8cC1fTxAgQpbrRtfBy
y9PXhk/L2xusplfoxOSyl93/oHrl7hddUSi2FpunCjI277x25hWZ1qjcT4DzEDZ8
D0h9fxCbuupOlRpsiG1hB89B9hQ+6KtVdbpJbd0b7chj0Xjqfk7gJeTxVCMmRIuB
wLqpWcPg9HFQSVGu57VJmGlLXPRgZw==
=aYhx
-----END PGP SIGNATURE-----

--UOGdfcV6n+qYYTnI--
