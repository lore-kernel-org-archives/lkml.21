Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425523;
	b=QjH8Cxt5bmuG9MwuamxXXpLPJG0omE9LzHGwsEboF6WIBSLjfMjGmKPDI/pHZUdGPoto
	 Y5GjPdCFr9bpMmyK9blq3oXMyq/cRCSf9z2NV0MwVOs9Hmpi0OmOQpZoDhhWpXYcPkwYx
	 fcvRV7IlMKPShpdlrOqKrL65eCG0Y0yiab3VZqzYZ2aoBX6SK+LpwsK5eIqF2LVChD5bp
	 Vii8xg8MfsyRyeJ6mhQVRH0BYmOrqQljvp2fSmmyQPM20KCBgSKNk2/Atr6rnTH+uQXC5
	 WPkEKBaoEZO38a18Nb4mkEvJpe62yexfQmvbYzkNNMJF1l4w5FJubTpQbvXrw8gJfzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425523;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=g/we8SKSJuI0uqSjL6aBKke87rCCSu+X5sXnRT2yx4o=;
	b=5Xztksx1l3oNXC7EHo55KHJs1fQgvqs37zGhkPJVmS74Z4e9Fm2+pa/QgvYX5P99GBfE
	 uVpDqzxIfKghxf6lSXmZaOhtEBbzFPxHgMbvzoHuVRyGEN8jilwRDAi/t/qUVW6zQCFYf
	 I6oWOxkZJaEYGnT62BZHe2EyAm0q70q/z1nDYCo/tP+1LJFC+dxzZxZ0rAcJEtq9PgUvP
	 dkJnBKs5fOUolBnj1IqSiAerqqBjdXjwiOs2xcNe7rxW0QzGXGTQJxsA8qNNBvGdi1A6q
	 bhvRHqYiV0kRKZ0dM6ITcoWh/nmQBm8BRorcpmkD5yDfWdHeyx0O4cLOcqQ4v43GrtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mlx5ECLW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF11606A320;
	Wed, 16 Dec 2026 12:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mlx5ECLW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B71F1F00936;
	Wed, 16 Dec 2026 12:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425523;
	bh=g/we8SKSJuI0uqSjL6aBKke87rCCSu+X5sXnRT2yx4o=;
	h=Date:From:To:Cc:Subject;
	b=Mlx5ECLWnJ1bbGhQ3RxAkskCmcpE76Ov7UE5uSfNAI03Z1gSoxBvDgujc/5f/WFo6
	 SyPA1xziWim4Gw8XhzCW2zgqvjjCi6bAyGAd+RjLjYJYglYR+Dz2ZBEv6zMga+p291
	 RG2sgP+NOVwwUj3I9mjU2qLhxttHcxGFf3l98dJryo87+vUv74O32gBPLwz2qbY050
	 ZQp8kzQm1mkniAp96Q2T+jX5+AHjHRS87O3+3zj9ssO+ukV2J3LV8pdIBtsr7cSWGX
	 fWIG6nQd/vjk/rXY9OkxtvQ4EBYTtVeErpvhZbLYlXMQC9IK7j1YkcX7TF+2766Enw
	 bAH99O2qs0Yeg==
Date: Wed, 16 Dec 2026 12:51:58 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: linux-next: manual merge of the net-next tree with the mm tree
Message-ID: <ayKJbmIlKN0EQOR6@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="AqwBjpxn24G3DZVU"
Content-Disposition: inline


--AqwBjpxn24G3DZVU
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  .mailmap

between commit:

  a1a23fafd3f83 ("mailmap: map old mail addresses of active MM contributors=
")

=66rom the mm tree and commits:

  dc9bb276b40fa (".mailmap: add entry for Harshitha Prem")
  a682859874922 (".mailmap: add entry for Wei Zhang")

=66rom the net-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc .mailmap
index 5cf986f61883f,f948e0570af52..0000000000000
--- a/.mailmap
+++ b/.mailmap
@@@ -423,9 -389,9 +424,10 @@@ Hans Verkuil <hverkuil@kernel.org> <han
  Hao Ge <hao.ge@linux.dev> <gehao@kylinos.cn>
  Haowen Bai <baihaowen88@gmail.com> <baihaowen@meizu.com>
  Haowen Bai <baihaowen88@gmail.com> <calvin.bai@ugreen.com>
 -Harry Yoo <harry.yoo@oracle.com> <42.hyeyoo@gmail.com>
 +Harry Yoo <harry@kernel.org> <42.hyeyoo@gmail.com>
  Harry Yoo <harry@kernel.org> <harry.yoo@oracle.com>
 +Harry Yoo <harry@kernel.org> <hyeonggon.yoo@sk.com>
+ Harshitha Prem <harshitha.prem@oss.qualcomm.com> <quic_hprem@quicinc.com>
  Heiko Carstens <hca@linux.ibm.com> <h.carstens@de.ibm.com>
  Heiko Carstens <hca@linux.ibm.com> <heiko.carstens@de.ibm.com>
  Heiko Stuebner <heiko@sntech.de> <heiko.stuebner@bqreaders.com>
@@@ -581,9 -526,10 +585,11 @@@ Kairui Song <kasong@tencent.com> <kason
  Kalle Valo <kvalo@kernel.org> <kvalo@codeaurora.org>
  Kalle Valo <kvalo@kernel.org> <quic_kvalo@quicinc.com>
  Kalyan Thota <quic_kalyant@quicinc.com> <kalyan_t@codeaurora.org>
- Karthikeyan Periyasamy <quic_periyasa@quicinc.com> <periyasa@codeaurora.o=
rg>
+ Kang Yang <kang.yang@oss.qualcomm.com> <quic_kangyang@quicinc.com>
+ Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com> <periyas=
a@codeaurora.org>
+ Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com> <quic_pe=
riyasa@quicinc.com>
  Kathiravan T <quic_kathirav@quicinc.com> <kathirav@codeaurora.org>
 +Kavita Kavita <kavita.kavita@oss.qualcomm.com> <quic_kkavita@quicinc.com>
  Kay Sievers <kay.sievers@vrfy.org>
  Kees Cook <kees@kernel.org> <kees.cook@canonical.com>
  Kees Cook <kees@kernel.org> <keescook@chromium.org>
@@@ -828,14 -769,11 +834,16 @@@ Oliver Upton <oupton@kernel.org> <oupto
  Oliver Upton <oupton@kernel.org> <oliver.upton@linux.dev>
  Ondrej Mosn=C3=A1=C4=8Dek <omosnacek@gmail.com> <omosnace@redhat.com>
  Ond=C5=99ej Jirman <megi@xff.cz> <megous@megous.com>
 +Oscar Salvador <osalvador@suse.de> <osalvador.vilardaga@gmail.com>
 +Oscar Salvador <osalvador@suse.de> <osalvador@techadventures.net>
  Oza Pawandeep <quic_poza@quicinc.com> <poza@codeaurora.org>
+ P Praneesh <praneesh.p@oss.qualcomm.com> <ppranees@codeaurora.org>
+ P Praneesh <praneesh.p@oss.qualcomm.com> <quic_ppranees@quicinc.com>
  Pali Roh=C3=A1r <pali@kernel.org> <pali.rohar@gmail.com>
  Paolo 'Blaisorblade' Giarrusso <blaisorblade@yahoo.it>
 +Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@oracle.com>
 +Pasha Tatashin <tatashin@kernel.org> <pavel.tatashin@microsoft.com>
 +Pasha Tatashin <tatashin@kernel.org> <pasha.tatashin@soleen.com>
  Patrick Mochel <mochel@digitalimplant.org>
  Paul Burton <paulburton@kernel.org> <paul.burton@imgtec.com>
  Paul Burton <paulburton@kernel.org> <paul.burton@mips.com>
@@@ -1125,9 -1056,7 +1139,10 @@@ Wang Yibo <wangyibo@kylinos.cn> <szwyb1
  WangYuli <wangyuli@aosc.io> <wangyl5933@chinaunicom.cn>
  WangYuli <wangyuli@aosc.io> <wangyuli@deepin.org>
  Wei Wang <weiwan@google.com> <weibunny@fb.com>
 +Wei Yang <richard.weiyang@gmail.com> <richard.weiyang@linux.alibaba.com>
 +Wei Yang <richard.weiyang@gmail.com> <richardw.yang@linux.intel.com>
 +Wei Yang <richard.weiyang@gmail.com> <weiyang@linux.vnet.ibm.com>
+ Wei Zhang <wei.zhang@oss.qualcomm.com> <quic_stonez@quicinc.com>
  Weiwen Hu <huweiwen@linux.alibaba.com> <sehuww@mail.scut.edu.cn>
  WeiXiong Liao <gmpy.liaowx@gmail.com> <liaoweixiong@allwinnertech.com>
  Wen Gong <quic_wgong@quicinc.com> <wgong@codeaurora.org>

--AqwBjpxn24G3DZVU
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiiW0ACgkQJNaLcl1U
h9DdqAf/ZDIR+ICSV24ac7NGM8b99N6sGXH6hufnXm4/itaD9l5sG8351oJ/QjRf
HeAkpTnQ6ZDN3f4pSq2Mh5x/C5pwYpPO+bxteotEvWA9W1zCsjPE0AFunbH/rVlv
CDUFs1cF2S8q77e1kBCN0ycyEKibioXAzNiKVAvBjvkjdMIllmF6E4AIl+OmQT1e
XqilQq0Z4nhAamD7N+8GYUdm7CntafMDTAr/pUqtxn9Li2807ICi+a+IpjkEWkyc
VgHVWYjM8IjyacZEURCy+g9cgoYsvRYl+b8uVk5IZp98PORrVWX7vCIO1afuG3+W
Up/bSFUkQ+O8/2LsqAsgt2Sms6wUwg==
=TGi3
-----END PGP SIGNATURE-----

--AqwBjpxn24G3DZVU--
