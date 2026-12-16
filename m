Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428759;
	b=DAUYL690lW/BWZX4X7DjQVXbfk0HLOWmepzXG8tVZ/0wL/prCMmH7ifxLUOr10CuSMGj
	 5gnhq447zZRd0/ANfgqd0nR/iQXTXFINThzJTdNKEQABfG7WuB7i+7pD8MyBCUDXo7TkG
	 LNwJpTHL17QFhVqV6WkEyOIVO+PC2xf7OdF0QJW7uOqJoQBWYFK3qUIjphHlCsJE9capP
	 28R24ioplhWmXZML09JrcMUNkzXuE7sNkKS2A5ikcTFoC7TGshstI04cPhHY6bsT8U8P2
	 0WxPKQExbFF6JrRFnAMt/aMdFZbuVDchdwoawIHrBmpVBXpf+vA6udZ+pUjbKTVZWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bTjvHu2SiwcM8UhGm2UsJ5Pf/TQW2F+KaW2A+wgAOdM=;
	b=wzlvOXJJW0WXgMYEJy1Wj9soq0RHUGOHLtBZsDfVp+tXVoV4FdbNtvA2G82RnRxrprPC
	 rGlHIkwTzzX6WmvgCujHhIdJfRBLv4h6xSJRM2berl8tgkKKM8IGCAjvtWTD8vOtMKsDK
	 UALdb4ts19e28LlnPZuTPwOvHLe9q3eGYgJm2QWiCSG1mgZlztqmCcUofn/rWTTD9xFnp
	 hWmU42vT994KjorEtetLz4N9U65mgo/YpKT9/R79wXEQG8XE+m3AN6Cx+M8qnxn6p4KTj
	 iSHXNdsCz6sLefunbwu24PEDtf/XS/cNHy/EtuzaGAUMRJZppi8r2isq4U2NRL9B23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RALHfvJb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A4D606A31D;
	Wed, 16 Dec 2026 13:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RALHfvJb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0413B1F01569;
	Wed, 16 Dec 2026 13:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428758;
	bh=bTjvHu2SiwcM8UhGm2UsJ5Pf/TQW2F+KaW2A+wgAOdM=;
	h=Date:From:To:Cc:Subject;
	b=RALHfvJbgtnrS5nD0HvgKSXcfd76LxWD+m2WHstarJGhZeCbug82qeXmAdmKujN5W
	 RWK+6crufscMW5sPgkiXYhYVWu37ut09XWFzruZVhtURDGk/3gih5+J1ih/LoI4BCc
	 aHcA9T7y65RbrZkEMgOd1BYlPqL8Bqos3BPEiYp2lp2x5vIoAOOE3mql0Mnt+acfQm
	 4xGNgnCKBJo836T1IcSZ6g8ke/kdK0Jd0PbVIJnM8cgOxCu8JQRge8DYJW7/ILJlw6
	 1rhVy0EStQ15ePK/V/phq3ZnBdPMuk3Do8ZYF1sGSupRxrpytMfJ7SrmmmO90oZgvd
	 mVqrjGn/EbZ2Q==
Date: Wed, 16 Dec 2026 13:45:54 +0000
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: linux-next: manual merge of the devicetree tree with the mm tree
Message-ID: <ayKWEqbkfnSlIyLx@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Nkc/FlLKajXxD/LA"
Content-Disposition: inline


--Nkc/FlLKajXxD/LA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the devicetree tree got a conflict in:

  .mailmap

between commit:

  a1a23fafd3f83 ("mailmap: map old mail addresses of active MM contributors=
")

=66rom the mm tree and commit:

  a184e7930279b ("MAINTAINERS, mailmap: update Hugo Villeneuve's email addr=
ess")

=66rom the devicetree tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc .mailmap
index 71e6e05cd62b2,2c56f64b34e29..0000000000000
--- a/.mailmap
+++ b/.mailmap
@@@ -440,18 -383,8 +440,19 @@@ Henrik Rydberg <rydberg@bitmath.org
  Herbert Xu <herbert@gondor.apana.org.au>
  Huacai Chen <chenhuacai@kernel.org> <chenhc@lemote.com>
  Huacai Chen <chenhuacai@kernel.org> <chenhuacai@loongson.cn>
 +Hugh Dickins <hughd@google.com> <hugh.dickins@tiscali.co.uk>
 +Hugh Dickins <hughd@google.com> <hugh@veritas.com>
+ Hugo Villeneuve <hugo@hugovil.com> <hvilleneuve@dimonoff.com>
 +Hui Zhu <zhuhui@kylinos.cn> <teawater@gmail.com>
 +Hui Zhu <zhuhui@kylinos.cn> <zhuhui@xiaomi.com>
 +Hui Zhu <zhuhui@kylinos.cn> <hui.zhu@windriver.com>
 +Hui Zhu <zhuhui@kylinos.cn> <teawaterz@linux.alibaba.com>
 +Hui Zhu <zhuhui@kylinos.cn> <teawater@antgroup.com>
  Ian Ray <ian.ray@gehealthcare.com> <ian.ray@ge.com>
 +Icenowy Zheng <uwu@icenowy.me> <zhengxingda@iscas.ac.cn>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.io>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@aosc.xyz>
 +Icenowy Zheng <uwu@icenowy.me> <icenowy@sipeed.com>
  Ignat Korchagin <ignat@linux.win> <ignat@cloudflare.com>
  Igor Korotin <igor.korotin@linux.dev> <igor.korotin.linux@gmail.com>
  Ike Panhc <ikepanhc@gmail.com> <ike.pan@canonical.com>

--Nkc/FlLKajXxD/LA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsilhEACgkQJNaLcl1U
h9Cn+wf/feUXCUwasAKzoza15RLfzT9xE2QV1hdWxeMMgv546G9gqpDjlvNl3r4B
BFRHgpycE7n6IK3ymtECYYpJP1lLsvtXogq4C/S1Bp0ddiTAtdM7/BL3d8ex10QO
H+D3DOyGvZk5gnuGuGa1E9w14CDocCb29KwUwTm50A4E4Mpef+YJXPYNxDm2zkMD
3xPf1cJXedazbQ4poZ641a6hFSUkFV3Mnnm3QpgsgGK5vUUldEI75oZtfFXrzJHG
0x5aVwstAViaDPOLXxfVoPodWrkLtslmlxABr93SZfeyGCZ/0XMwT02x3V/XALyH
ht/9f65+dYoIkhjvOGeiMWQCgqnshQ==
=2NsD
-----END PGP SIGNATURE-----

--Nkc/FlLKajXxD/LA--
