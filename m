Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333555;
	b=5gzVbxIPFJJaay0rZr1IeTAezA4ff4DV/B2r3KKuLCZrfFCHKt1wdJO5vUTV/uTjnKll
	 H0nUAIjEWU/JRMH1F5VAhtZ4PROM/Xd3AV4O++QYaALUvx59C8F1VfiK+xnZYaU99KF3K
	 WipeviK9zQBPTGdEFR+90+Y72lVIWvyppGpTTOv0lH+pKI93U6f54hTK7QdgLDxSLY9HW
	 fa6pr8PTDO7LlF86J4++BH6BFZzgYkUiN8CBOMjVHfmcUD3iymlA4suAyC3eGxwl8WSwd
	 EHDCQXTygVHMTBaK5zkvy6X2sPZbFPf0U6v9kcluOeBkyGpzNVuiFs8D/3IJOu+7BhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333555;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=SBreJBDATH7hV1klTKq+4WpzohvK3zTXe2Fq9RrZrC8=;
	b=lZ8wPKuwyr0lmNIM6f0OIcfITohNov+w+1XnS99rdB4aCLzOlLvMJFsSZjfKQKB2uQYz
	 o8rSMSdwaBvT+8XOoOcXbnZ3VeAj4tXc5D7rxNZHAUnSw2gq5hHlkyF8LG9mlk3NFMzr7
	 GMA2r9AqEuTN4aSSBRWbayy+1A9h122/DrFvLjAHzE9KLxzpjhcVA4+fk13dcttaujHhF
	 Ozo6FfzBAyplHwVr6QBKO9jFulMvBK4wYn7iarDsgDzkmRuchidO1FZfRB0J60k+xZASI
	 xyryW+j+LqhPTDCr8Rm2iG4Ex4yapeinvrQp16ba8NkGW2PbgCi+wlvQAtFK4MdYOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loKUg4rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61949606A31D;
	Tue, 15 Dec 2026 11:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loKUg4rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E616F1F00936;
	Tue, 15 Dec 2026 11:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333555;
	bh=SBreJBDATH7hV1klTKq+4WpzohvK3zTXe2Fq9RrZrC8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=loKUg4rg9D9h8zczF1RVucYsR8/oH7PHk792UZ6sCWcXBL0BhmUPHkxKjHm98tdWZ
	 SwAjx9Nbhqoz7o5ovX+zIQJhdQeFkZOso4Ogx/0ZUwFWMKc3meD6KjI7ZaVo8XjVU6
	 sIJPLtWROIMpUP91p6tUVr1w7bd86nKhWfEPSZxoc1pA9ruyBdJ+snWT7ATLPMZxLl
	 12caGFQlD8om6e1J+oHj1UIva7428mh4p/PGZP1wxSMODg+ckrk0lPBJXg+on/jUe/
	 JoZPwWbNRW9i10jUhJXHEHuicwdw1Q/RHwZjYWhSW266RKazGNR5vI0hEuzoCdjFzG
	 9V61FjaWBAX/A==
Date: Tue, 15 Dec 2026 11:19:10 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Mimi Zohar <zohar@linux.vnet.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: linux-next: manual merge of the liveupdate tree with the
 integrity tree
Message-ID: <0227b711-ed2f-46d4-8941-c134704b6813@sirena.org.uk>
References: <ayAg5CjfVGTRC7lg@sirena.org.uk>
 <ayDrENj259IjFFqB@kernel.org>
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
	protocol="application/pgp-signature"; boundary="69oK0bDD2vgVA6KE"
Content-Disposition: inline
In-Reply-To: <ayDrENj259IjFFqB@kernel.org>
X-Cookie: Slow day.  Practice crawling.


--69oK0bDD2vgVA6KE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 09:24:00AM +0200, Mike Rapoport wrote:

> It seems that diff shows a lot of unrelated changes here :/

It's a full context diff since otherwise the diff is empty which people
complain about.

--69oK0bDD2vgVA6KE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshIi0ACgkQJNaLcl1U
h9CF+gf+MsnfTGw2YpW9sLdH7bKRfwE7AlPCAVvBi81aCzKGDT9G1piavdEEUYG9
8yB2cmQ8DQZYvKNvPmLhJVjPxslI36zHHBBftWbQ3Y83KY4HjZfHj2ilWi52rZoH
idfwPvODzyJmbD8nV0DZ4170z3hLpqnX3MPuoULxDdaDzu7YHiLmgnjlrBhzWnm2
C8P21pLHFkVH0UuX2pWF3WE5l379YbxDgyN0ST0RJG/57cM2li7+FQ1RFFbPRmFm
ZtEs2YVJHUtz620oLHJktjPPVawiOPHfknX3EaHoHRoHGFVqSFLFbIjgAYWPPDgR
LUOJv5YAlrU3TqewmcnxHjZInaPs8g==
=+/Mr
-----END PGP SIGNATURE-----

--69oK0bDD2vgVA6KE--
