Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157328;
	b=B+hwHCiQyQLwegY0EXsxRQ9vqXcaC8yDJTefP3DXakQA6b2akFSVnEu+XgIGkUzmGpf6
	 nfNiQfpU5FIS1OIpXLmegpNMLWYwU4HTsAeaAYiagBf9ap8F2f1CKUGnoPQO6VAxT2RKT
	 81GcfD3T5YzoSd4ui62ixgxCL8hof4f+a1DFGyumYVXQRf8Iv6UHaP+D3fszFJ5f84iLa
	 LDZ+8+r4PJsOchvap5jqPNd3dMiTFmAhtuIl0fDLLgSXVzW0B9xK/HRqqMrKeoWbpIfX+
	 JAEPvmicY87qEE/UAKC+eHN9ZyXOg5Td7DgrjL3URLQdD02pLIvtzwKQhcmWbOR5iMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157328;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=cK0X84ZlogtVkalSAXISCFyqweRml0NzLLy70nMzp9M=;
	b=EW+QbRZamWrfILN6KfR7/soUARElW4aS1XH721yZNGijoAxdJ2OickmSceQMq7FRzWsU
	 NHQhdii/0C8BTil7lRUFqOk8Hjn8R8QUjGj8voc9cGm0mOKwJND/W5o6Y6aS89OdVzsFV
	 k0VC18zTYe2U5liLBwWVYiwRlyWXPGQrIs9D9SL0g35o/LKlirNFiGwy7P/Sz2SnkiA9S
	 udlJ6kYlIkPGVE6Jd07zzJiWwd8/YRoAde0UcgsmzVJ8z9onen4V6wQYZH5xM87duMdXd
	 V5Hu7ShOFj8s4g+jeslcmeKO+ejylOKMbB3PoLFC0YQFdcfCtvG9743c6wI4W7DbMQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVKfKlvO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F886606A321;
	Fri, 25 Dec 2026 00:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVKfKlvO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A91C1F000D9;
	Fri, 25 Dec 2026 00:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157328;
	bh=cK0X84ZlogtVkalSAXISCFyqweRml0NzLLy70nMzp9M=;
	h=Date:From:To:Cc:Subject;
	b=JVKfKlvOgQgFSoKqCvwX5MD2Ytlir9yRVBy7b08fmj3kIxbbVwoRn111wCWk6x2DZ
	 PSV6EC1Wma5zAeWjMpeKXVo04/qb7ucX7XXMRHANHJoFC5SmcpU1y1Wc32CKuK6RWv
	 hiQlCXi7Ygst32YcdBwuMQe+ryIr5alVHA4qKNEARz9f7Tq4jX/JiBmzavdirY/rak
	 0HD/mOSH1KXDxw4eZWqIQCjAl11pl5llS7XAELiIunkLSM4rI6pscWBg9SmRJ8c28p
	 nTjc+WhQpYIIcP9v6ZZVFwNQoKTbYWmw0OCGPewMj63dMAdZy44ulB74fu+RhHivZK
	 OQ1650iJipNjA==
Date: Fri, 25 Dec 2026 01:08:42 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org, shadow@lists.linux.dev
Cc: libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Linux man-pages project maintenance
Message-ID: <ay2sbs7hA4yy04_x@devuan>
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
	protocol="application/pgp-signature"; boundary="z3y5mhwzelj34uc2"
Content-Disposition: inline


--z3y5mhwzelj34uc2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org, shadow@lists.linux.dev
Cc: libc-alpha@sourceware.org, linux-kernel@vger.kernel.org, lwn@lwn.net
Subject: Linux man-pages project maintenance
Message-ID: <ay2sbs7hA4yy04_x@devuan>
MIME-Version: 1.0

Hi all,

As you may know, I've been maintaining the Linux man-pages project
thanks to an agreement with several sponsors that paid me for working on
them, for the last 2 years.  That sponsorship agreement came after
<https://lwn.net/Articles/989215/>.

That sponsorship started with a quantity on the low end of what I had
proposed them, on the idea that companies didn't have time to look for
more money, and that it would be increased in the future.  However, not
only it has not increased, but it has stayed the same, and inflation has
certainly not stayed exactly flag.  Moreover, we've lost some sponsors
(from 5 to 3), which results in the total quantity having significantly
dropped below reasonable levels.

On top of that, the renewal process takes several months, and I remain
uncertain of whether the agreement will be renewed each year.

I was also getting some money from Google (thanks for that!) for
improving the safety of the shadow project under the program at
<https://bughunters.google.com/about/rules/open-source/patch-rewards-progra=
m-rules#open-source-patch-rewards>,
but that also seems to have stopped (Google doesn't consider the project
in scope for that program anymore).

I thank all of the sponsors for these two years of agreement!  It's been
a pleasure to be able to do this work during this time!  Even those who
dropped from the agreement, I understand the situation might not be easy
for them, so thanks for what they've done!

I'm sorry, but I cannot sustain this work economically any more, and
will temporarily and indefinitely stop working on both the Linux
man-pages project and the shadow project.

The Sovereign Tech Agency and other entities have ignored so far my
requests to get sponsorship for this work.  The Linux Foundation itself
has also not been part of the sponsorship (even thought they've helped
deal with the sponsors).

As I did a bit more than 2 years ago, I'll ask again: If any company has
interests in the future of the Linux man-pages and/or my work in the
shadow project, I'd welcome an offer to sponsor my work here; if so,
please let me know.


Merry Christmas!
Alex

--=20
<https://www.alejandro-colomar.es>

--z3y5mhwzelj34uc2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsttAQACgkQ64mZXMKQ
wqkYDw/8CfHdQqXaQZBDaetXJhD+nUKrmUnA1eiViygLhF7Ldgnx+x26D+uG/mRZ
hjW6vZaaucBJkKegh0bqrGNCQ+J7Tv7FkISpAshdVve+wXLbPlD5NYd1k/GksnTL
oIdaYNtyj7bt+gYawRQVvMIn7wBUjl0cm5NSq8FDjIr19xwZYZIiBV3AP5B8CZVF
c68Wb8qZhwE3vCz/Ht6QP9/S3JNgbYtuRQd0nIZDuuLyW8vmwWvqCRZOmXM2MZTo
6LW/c18U0knR8ZPjBXRn5iTue9Jjpj7JKmcN68qUVoUDVQfuf7/0cEgCdi1OtQJx
CEqVNZB0LsYkMW4a7cg+h4PiG8nYpjv15RBrn1h9htv5noPyE1v82H575j81taPu
6X0pljQg13tugh1OOGGG+hrKkPLNhgr0XU6+V9RzqupE1W84/xfwmBLPLLON8flG
TbrlJwBbSv4cxcsqzaUBqbcaQUPPYf2nZzh7CWGl0p0oBgV1waImoNhQnHGd8tio
tVIp5AjutAwDWYb3NR6aYIwrlrIkYB0lI2cKztZPBvh8gdrsJTaRhpU+Wz11qKok
2i9ppH0shQnzpy8wXWQrbXpOqQ/spbnh4Z6pseVNAdSANTcy3b8WddeYoASOAf4b
v7/bfFq+/T6t6rl5vrQHAuB5XtQItp2eVVrjvsYsR23n5/DzCfo=
=7sRM
-----END PGP SIGNATURE-----

--z3y5mhwzelj34uc2--
