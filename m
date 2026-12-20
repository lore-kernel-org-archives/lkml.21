Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728009;
	b=BE28CzlpSAlYcJudymapGWjw++Av1WmE1nTw/T571bbZ2mrRC8tZ8Ljm2Oc8ppxBwf72
	 ntL0K9Z5b4ybD6/3Z3Faaz7jZ1qatdqt1eY9lr2EEfXQgVSnMOdSfGxmTvaNaUTqWfiFk
	 UntsPqSQ4UPtqHtSabWTbAkxeNFYnr/tNImi/C5milvHMKrTT4PThTBWNIe+QuHOpXbhV
	 V3zDEDoEuZaMyL/GIKgkA0cwkDodsMEeQh8mVQpr4hI6uCmxPtlUzS3K8GNjRYAisAchX
	 sCiiwm0SiPMwTIWrZb0z89urDvIPFtmsWHp2gUeqOdyAGjGFRIP0aXsXs95rp7UK4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728009;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=9Z2TeeROHpRcbdMOMXCvYwYgtgOX7RQJFyfqr3DWJQ8=;
	b=pod0dQ2uIs7sxcEYhBKE4g7abWn2oaICR+zYKI/LCcQ8QmMC+Ok/q3sGvM2TZnkbqJC2
	 8KchFDMevMXzG4XyeR+sORSFYQRbjY9qvKOa04Ar5Rh/RCnQc1G6gpBxTb5/qdhfSjmmi
	 I9iC4g22SNz+LsBiTMx5osKL8kUK5DnYwbtKg+QOqwRt9SrUuxA8d+GflGAyxwQbUoMEu
	 2RGciTjsBbmLA7Vb+fJCSAXYy3fD3dMOcCeqRhj0MnjJl1TEPcmW1lroGiSKm9jwG6Q/z
	 3Ucic1ag17qnFr69Lyn3S1PP7BOcasnebAqgiZZYYsl5x+CNfBydxuDzK6cDdoWKpwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrSu6iH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8A7606A33A;
	Sun, 20 Dec 2026 00:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrSu6iH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30DE21F000D9;
	Sun, 20 Dec 2026 00:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728009;
	bh=9Z2TeeROHpRcbdMOMXCvYwYgtgOX7RQJFyfqr3DWJQ8=;
	h=Date:From:To:Cc:Subject;
	b=JrSu6iH1baoblyRZYmCIqpm4bpvRRBMNiDWYLJBO7JR0fT386FUnpQYvB+/ga2Oxb
	 TzA9aBnSdGuR19l2M354YS6A690pSwwPzYawWiGkyeD+QNoRbqJqJFVeyaULoF4fEV
	 4Sa/cnlgipNE2fNKCgtujvBmiTR4sB4DCw2dgd9iqpkqoafQDedaNMb35AtQcxiFS+
	 esuhF+32KnxSwWPjJrbLrJ0N7e4dRueXgPHeRN1HN+KkyZd1/uptxV8PbSAA7vzImV
	 RNfPcbcapfSF50xG9eT5fUf/OMuwg9wM8P0A8/1OYC5YejrqdD7JXu5l3jwSdLl/oR
	 jSROe//7WO4aw==
Date: Sun, 20 Dec 2026 01:53:16 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, libc-alpha@sourceware.org
Subject: man-pages-6.21 released
Message-ID: <ayckpORvJkLy9Pdh@devuan>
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
	protocol="application/pgp-signature"; boundary="jaenor734shkoujq"
Content-Disposition: inline


--jaenor734shkoujq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, libc-alpha@sourceware.org
Subject: man-pages-6.21 released
Message-ID: <ayckpORvJkLy9Pdh@devuan>
MIME-Version: 1.0

Gidday!

I'm proud to announce:

	man-pages-6.21 - manual pages for GNU+Linux


Tarball download:
<https://www.kernel.org/pub/linux/docs/man-pages/>
Git repository:
<https://git.kernel.org/cgit/docs/man-pages/man-pages.git/>
Online PDF book:
<https://www.kernel.org/pub/linux/docs/man-pages/book/>

Thanks to all the contributors to this release (in BCC)!
And thanks to our sponsors!

	Google               <https://opensource.google/>


You are receiving this message either because:

        a)  (BCC) You contributed to this release.

        b)  You are subscribed to <linux-man@vger.kernel.org>,
            <linux-kernel@vger.kernel.org>, or
            <libc-alpha@sourceware.org>.

        c)  (BCC) I have information (possibly inaccurate) that you are
            the maintainer of a translation of the manual pages, or are
            the maintainer of the manual pages set in a particular
            distribution, or have expressed interest in helping with
            man-pages maintenance, or have otherwise expressed interest
            in being notified about man-pages releases.
            If you don't want to receive such messages from me, or you
            know of some other translator or maintainer who may want to
            receive such notifications, send me a message.
            If you want to be added to this list (which I store
            encrypted), send me a message.


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D NEWS =3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Something interesting in this release is the addition of an --onto=3D
option to git-bisect-rebase(1).  I've used it to backport patches to
very old branches in other projects, and it was very useful.  If you do
any backporting work, I recommend that you give it a try.

We've also fixed some copyright issues reported by Fedora.


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Linux Software=
 Map =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D

Begin4
Title:          Linux man-pages
Version:        6.21
Entered-date:   2026-12-20
Description:    Manual pages for GNU+Linux.  This package contains
                manual pages for sections 2, 3, 4, 5, and 7, and
                subsections of those.  Only a few pages are provided in
                sections 1, 6, and 8, and none in 9.
Keywords:       man pages
Maintained-by:  Alejandro Colomar <alx@kernel.org>
Primary-site:   http://www.kernel.org/pub/linux/docs/man-pages
                2.7M  man-pages-6.21.tar.gz
Copying-policy: several; the pages are all freely distributable as long as
                nroff source is provided
End


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Changes in man=
-pages-6.21 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Released: 2026-12-20, Aldaya


New and rewritten pages
-----------------------

man1/
	lman.1

man2/
	file_getattr.2
	file_setattr.2

man2const/
	F_CREATED_QUERY.2const
	F_DUPFD_QUERY.2const


Newly documented interfaces in existing pages
---------------------------------------------

man1/
	git-bisect-rebase.1
		--onto=3D


Global changes
--------------

-  share/mk/
   -  Swap effects of the 'build' and 'build-all' targets.
   -  Add target 'dist-sign' (part of 'dist').
   -  Add target 'dist-push'.
-  man/
   -  Address copyright issues reported by Fedora.
   -  Prepare for migration to MR macro.


Changes to individual files
---------------------------

-  scripts/
   -  Add colorful_papers.

The manual pages and other files in the repository have been improved
beyond what this changelog covers.  To learn more about changes applied
to individual pages, or the authors of changes, use git(1).


--=20
<https://www.alejandro-colomar.es>

--jaenor734shkoujq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsnJvsACgkQ64mZXMKQ
wqmp2xAAlxdy45ULU1hub7klselOFYY4ScUdGo8QWn8zqE7KGTAhPLzgcevLBXeH
eo4PSRawtV8M9hDvJ3C9npSLzcnub/GwcyBrg29eu48GvaJZIWPdmb64Par0dRcb
3Z0rAb2hNTFNarPwQTVcIbv+LvUcCbFE8BBYmHq1IX50Ju84hCO1dIMO3nkpdgmr
TdsAxpd6za7BeedKfzVmYkY6SJi/CXpWu3qgEuKNOnhRmesPG/OmK0y/CAT+Z4Iw
GLfeq5cNzR7Iievs93OALJtMyX6cSySXja97OD6OstDeQhOL3jyPkpoGC3xWDeZy
1AJ3x3iO0o83+z905eXerUI/wRLU51f9h1DX9eJS2yRNBn0E7Wx2svH4U1hBMgaO
tBjypPXx0IoiilRmYupjaci/pRVOp8z7lQbJB+rBLs+hf3sS8pMnq9c4ivldP2gB
R/bACcxxX0EHsV9ZHyqcCO77ZgkgS7nX/U6Ia4Prk/pfJO22EEjKXEYOusHGcKKb
TvSjGyegqP/W+zbhxMHREoQWkqzx7cLwl2MzKTNqtOww5t52522PFEUPmZYPNQE7
u+3yZohMdNvm0DnLaCUmWCvZXMZfUFdy4zeJOnAGtrHGtIcxFXPr+VPMtANo/IFv
/P/PSCQxKbvjiQYu+hCBXEmMBCMv2lXmsUDhf8inAcWVCa+ZmoU=
=1YOM
-----END PGP SIGNATURE-----

--jaenor734shkoujq--
