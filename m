Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334745;
	b=EJl7/3ToAnSEaJjOKLetIzwUZ32uinUTOZvhavQPI3JtkaoTPE8WMjR91cXBQxokK00P
	 7uAgLTmQZcjIPyH1VDGjmFiqzEms0V5rTZtxUblaeh32oPTqyFuBtPg2NPr7RpQjpOSAd
	 ytyvqUZsQe0smRs1iwhOm49XCXaTIi0SCk0JTbKv3K3n4vrPpN6ZBxwVcxHTUJf0luxfM
	 6oQbnRBA654texbNJ8fUy1vHahnxxHUwiO7nE7B7XzTc7snb+F73sgjERt/Vejb8BwQL/
	 yr8gFi4yc96m/WPvOLq4zlwQCBts2qFBuE4JBGeMCLBJDaxdBovTBsyviW2TLGUphSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334745;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=FN20d9h9n2mAPTVUIW8I3qzHadD51r2DXkL0IvQbpYg=;
	b=qZI/wL6geabw+rdcOWGOf2pO/LcX5HZADinoVdKNJXC89lhtPTZmjkWEifxE2UJxdnq5
	 Gauhnugy8540gSBbzTbFNKtvtx2X96hqXJnVWp9d+hshr8lcc1PV1Gb6WsbPE6Huhtcpx
	 srwUys9noK5WI0KHxhUxeFLJEq/f1WBc7uzmSvc5GhuHlFeY9RrW+WVc8l6uNHllLvzMq
	 ewPiekzem7K7c7xX2JOhr6igHQ5RE9TlPpFamGn9oWuXF3tH3H3nEFYJI+O2r1BsX81UU
	 0dW3HzO1PjSLNBkPouvLYqKsJsNbf9X6Y4LPtrBmNaWFtiaOb9+tGncYGFiIDw6+VIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0c1HPlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE6D606A331;
	Tue, 15 Dec 2026 11:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0c1HPlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ABE1F01564;
	Tue, 15 Dec 2026 11:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797334744;
	bh=FN20d9h9n2mAPTVUIW8I3qzHadD51r2DXkL0IvQbpYg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L0c1HPlfhBkVCjnwlM1sV4wV/QPRSOq8Rf2bTgNJcn7cwNQvJPuREqMB+aKbRsasc
	 H/OgJC8OL39oHUULvsKuOnLuN5dIJOqZkmmvIufQI6r1n4vaatLdC3U1dmnx3k/RrF
	 hGPN3SMALTsXOVau6geBBpKSLMmgXWAqKRnex7tgXHaxXzHTUoWId0D0cN9Kpifhl+
	 nUuHXU1S7fMkRXoC/8jH+ATqNwsQHduWrCQ3Kefq8Vl3TOdYhnj8cpdfei1/qIFCZ0
	 aqFw++hwddLSBVWq1oZ77S2Qtkr4YHbLSi8JOyqlFuUdAA7FsrXpG80LYzMbEhtZCR
	 XqKPnW/q/9rZg==
Date: Tue, 15 Dec 2026 11:39:01 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the watchdog-fixes tree
Message-ID: <43c17c6b-7f14-43fd-baf7-71abfafa370f@sirena.org.uk>
References: <axvqj0RbSsk9Qh9o@sirena.org.uk>
 <a402b8b8-c442-4db7-a199-deaedd1e350a@sirena.org.uk>
 <fc60c4b6-f6a1-455d-8357-606a44f82695@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="bWxORqLRP6CiZoLl"
Content-Disposition: inline
In-Reply-To: <fc60c4b6-f6a1-455d-8357-606a44f82695@roeck-us.net>
X-Cookie: Slow day.  Practice crawling.


--bWxORqLRP6CiZoLl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 12:25:48PM -0800, Guenter Roeck wrote:
> On 12/14/26 11:26, Mark Brown wrote:
> > On Fri, Dec 11, 2026 at 12:20:31PM +0000, Mark Brown wrote:
> > > Commit

> > >    3ecc88fe847a0 ("watchdog: dw_wdt: Guard shared IRQ handler during system suspend and resume")

> > > is missing a Signed-off-by from its committer

> > This is still present today.

> Puzzled. The patch is upstream by now, as commit dbece9ccb781,
> and it has both Lee's and my Signed-off-by:.

When did you do the update, these reports are based on when I fetched
the tree which is at the start of the day rather than the end of the day
when I send things.

--bWxORqLRP6CiZoLl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshJtQACgkQJNaLcl1U
h9Ci0Qf/aEknQAQHbksZr5aJ/fKqgRjXVHXCoVXEz5kqq4BUO/FvEIkgCFuepRqd
r47Ur+rUi3vWDoJq1BHIjIZEumUtTrd0sl5eEe41w0Cs9Nkrw2CU6swijH67p5NN
SrdQciW7F8XPzP1sO/SuTVu0orB+RbZN2mT6P78yOdQRX/1di90B9dD6VCtN/iHU
x76C1YC1qWLXEQIokWiyhA79IKCqH68DWhJ/b4MmFdfLzehTPCowq/iAFK7Ccpkt
jaD2yN9zbs6Q80Ve2XSYxQJpPMOSTY5esOv0HYIaIublUCKzT5HwjKW9YiXwVJgs
J0N2dfTe+8xogONYFh5wSWyYXu+mkA==
=/QHh
-----END PGP SIGNATURE-----

--bWxORqLRP6CiZoLl--
