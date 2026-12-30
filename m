Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641600;
	b=KR2rF6a6pU62yRo1U150AaotRz8hQE2QEUz2iczkeu8dd5qQ38bENccolKiJl8SrqVBQ
	 S8j1jpt/rSiQqPh5dsI6Cq6SKdEaq8hYMiiGdGrXskXwzXXkBOT5Gc6A2dEJs8XfQ6wej
	 O+866xo/0Ub5QBYWPJYU2SxxF+NUhHBPGwItiKyJcUY6fDZhhCG2gkFSFzNh1GUiIYJyo
	 fI1JHqCq60/d2EhMmPAEikCmYwFF2IxqAl+6JUxJAINGelAXafhoP/Y1FnZYO9aE6enJx
	 L6J6C7utJqd3msyqi4V1Kbrg5LTtMC/eu1IcJz+ApacDMi4or/Ut0/TF3OOEQShp+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641600;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nKsYYU30k35o259+BgetDbudW4oTzVaq5kNKpqVTdkg=;
	b=i7RojdNucEcrIvqCxgRtGV0Xk09jaSZ1wu7RI+6H4GDVMPMz1YGbaBcZZC/+BR+N3DRU
	 0+O9xD2xz/hAplc/asKROc2CUJZutU4Fexnn6LkjTJXH/tpWwh1M5VrQxoy7EOMM1zZ+5
	 7Kczd/qpapgRj1zDtbF+0OQB/aGWymp1WuIHt2voldcxfc2NItrNkRIoy82QyM+ravyhg
	 kNzkhvRwY9E2gmplptZGbiElfLB8x0WSt+QjZQgLc4HKkkDCJKbinXuqTq1NeKvz8vPAW
	 KekgShlLOrrIDfo2zMhxikTku05lzuh+Vjv1S0PW9Ced4Fyl95tJZVmeVplsdOZkxyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUHEdF3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0FC606A687;
	Wed, 30 Dec 2026 14:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUHEdF3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6228F1F000DB;
	Wed, 30 Dec 2026 14:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641600;
	bh=nKsYYU30k35o259+BgetDbudW4oTzVaq5kNKpqVTdkg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUHEdF3mnatZfI3VkbLxz57dZVXlKW2KZB0nF+S3t9QsYXJ1ngHjmOfNS29UUoYQF
	 eFcPuImPQ4HEeNqYqgCnlHg6Tz+rcVTaN1WuSTnSojPfwAN0jATNIiXqd5ORuI283H
	 /JULE9W0e7C+LF36p6L8gClFrMtrdZr5P7h9m3x7rM2xqsq5s53LGjkyPHaI169ki7
	 cn7otLdm5V53fgKSdqGq0g6psQYq93rJGF2hKBo/Le/snwGNZ9aB2J00GykuLtgAlW
	 M+Aqp2QtH7hpqyfdXiZvkImdcOwIjEbjIQNDQSly5R1ayPxvqQ1X/+JEKKNDvonKPK
	 vwc8Iw/nFIkFA==
Date: Wed, 30 Dec 2026 15:39:57 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, libc-alpha@sourceware.org, lwn@lwn.net
Subject: Re: man-pages-6.21 released
Message-ID: <azUWHJtN6SNh4Anj@devuan>
References: <ayckpORvJkLy9Pdh@devuan>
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
	protocol="application/pgp-signature"; boundary="ecqq2pq2l6fifgda"
Content-Disposition: inline
In-Reply-To: <ayckpORvJkLy9Pdh@devuan>


--ecqq2pq2l6fifgda
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: linux-man@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, libc-alpha@sourceware.org, lwn@lwn.net
Subject: Re: man-pages-6.21 released
Message-ID: <azUWHJtN6SNh4Anj@devuan>
References: <ayckpORvJkLy9Pdh@devuan>
MIME-Version: 1.0
In-Reply-To: <ayckpORvJkLy9Pdh@devuan>

Gidday!

I'm proud to announce:

	man-pages-6.21.1 - manual pages for GNU+Linux


Tarball download:
<https://www.kernel.org/pub/linux/docs/man-pages/>
Git repository:
<https://git.kernel.org/cgit/docs/man-pages/man-pages.git/>
Online PDF book:
<https://www.kernel.org/pub/linux/docs/man-pages/book/>


I've issued this release quickly, just to fix one regression introduced
in man-pages-6.21, which I needed fixed.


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

As you'll have read by now, I stopped working on the project until we
find funds, hopefully enough of them to get not only myself back, but
also a co-maintainer.
<https://lwn.net/Articles/1116771/>

Even though I'm issuing this bug-fix release, we haven't yet found
sponsors, and I have not returned.  This is just a bug I needed fixed
for myself.


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Linux Software=
 Map =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D

Begin4
Title:          Linux man-pages
Version:        6.21.1
Entered-date:   2026-12-30
Description:    Manual pages for GNU+Linux.  This package contains
                manual pages for sections 2, 3, 4, 5, and 7, and
                subsections of those.  Only a few pages are provided in
                sections 1, 6, and 8, and none in 9.
Keywords:       man pages
Maintained-by:  Alejandro Colomar <alx@kernel.org>
Primary-site:   http://www.kernel.org/pub/linux/docs/man-pages
                2.7M  man-pages-6.21.1.tar.gz
Copying-policy: several; the pages are all freely distributable as long as
                nroff source is provided
End


=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Changes in man=
-pages-6.21.1 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Released: 2026-12-30, Aldaya


Changes to individual files
---------------------------

-  src/bin/
   -  Fix a regression in git-bisect-rebase(1), which was introduced
      accidentally when adding the --onto=3D option.


--=20
Alejandro Colomar
PGP fingerprint: A9348594CE31283A826FBDD8D57633D441E25BB5

--ecqq2pq2l6fifgda
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAms1F70ACgkQ64mZXMKQ
wqkjUBAAlIQL4vUJH72bgfnhCjYNf11ixl7TxpBHVxW7lrnc41NEnfc/6dr46Pvp
UDZsCoK4woybrDQI4QXN+8WDoG9FvLuX+2aJdyHri08g8dygYIdSgZAAPQcCL1yz
t7Z8xkytC7SRoGT7CYXGcXROXx5FJB3LithThLAbwwW72KtLdsyz8mkRJfMZFKCa
x+bIk05fnubxmGWLEa6hIeDjz8fP1e0CXLbCAL9eRDCmJh7KGNYl6j9lLxF13QKm
7VY4TGtf4RnfRSjOScE93eVPqgTw4AA3/EUSf+ISHewjXF5xHjETuiwnTTLnVoKK
7kIGE8p9AMbFfg0+j0tZIWGX0AYj1TPNqd7cxioaLbWLuZeG5Y9N34FesEGMWdnl
7QShUAx1lLt+EpxLirnDPBAVcsOOAYCM2am8ZISBuxW+MknkxUwXXlqEFPUwNovS
wdxmop4YKIKVlI0gnYyrtFlVybH13sNvqGp40whgNLPo3v40elI69jOmWobQi+wr
joidEfjRhU2p4Y1MHELCRNenbSrIQ8RcDRIDbjKcIOewivsAlvNDSQjTD+1sO6PG
7bm65FGbP+v9qa2Vy4eNd+34iwuDTlavNXWm+Fei3isMYfGBr2xg1NJDN98DSGg4
SvZFOrrQk56qrNaayLF9HrtQsAXvAf8UTtviwLU8noYg1ka7T+E=
=V7uO
-----END PGP SIGNATURE-----

--ecqq2pq2l6fifgda--
