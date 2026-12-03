Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310977;
	b=1riC/d+pUwW9svIoLwIaCdVFvWnBnIfB+ZtZDNnOwUhXaUBlEi9YxpweRhDTKJoqbDW/
	 9Cj6Pa1QYBg3+Yh2dZanEoMTEhtoIB5pWXhuD+kR565wSKuTFJKC2aU5cdFMNmaFcEoLq
	 HmU1J7WlGQZeIoyQ24A1tgmy10t69x2OrRoVXoCV6eVcPF46/6D0tiGf+D3EaiZYvXevl
	 wa9dlHj2qDyxd4kVo8zaQzGZmE7hFWQENAUCgfU6v9DC3n2ORk/GLnoAefrykX+QeM20J
	 mji1pK5BlkoYZolGCS7gGsQ6vWq9PZR1Jhazn4GwNrCFTt3HXgQw0jLJeNTswN5CULg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310977;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=+Mi6nJ5Tug1fb9w0lZFEpJHbnW4muM/l0/5Dxr06vg4=;
	b=vyQ4g/EWea5Tvg8cQB1Bx2ULRtkE4w+0poPM47aUq0JZSwb8GrrKqZfFyj3YOSfn2jAp
	 12teY2n3xeywOmxmuUO3haNcR6ThH6SiaM4It09AbNFjj3xp1xJxjUOAUfvTDVyICR6Ix
	 KP9K2DJpET5MEnaOIpOVV0USC9ol0cqk+G7Vu/iRXFYGkrMqJKMC4vyqcjgNtMdKQ0LEN
	 WSUxI9Hl2waBDpKe1NFDZpkkAOejWvLiUlrh1XpEH+R0m/VdONoDWZD4MI05zhkJiSIop
	 BFMytG8jxEJRT5SZ2m0bWHeoX/s9phL7bngO2RedsnYEbeECbgrnTsncB06ezU555ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq41KXYd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1D8606A322;
	Thu,  3 Dec 2026 15:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq41KXYd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926A11F0092B;
	Thu,  3 Dec 2026 15:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310977;
	bh=+Mi6nJ5Tug1fb9w0lZFEpJHbnW4muM/l0/5Dxr06vg4=;
	h=Date:From:To:Cc:Subject;
	b=nq41KXYdPwx0BZNHLfKHwr5AJSOsZ4JNdR0L3j7oZ/QxbgxH81fDPqwYTrtNHUqL0
	 /E3jos7a0e3q1y7mj5M58pi1T3uCzTmoJ6b52FloGUNIubisYvwjuhZw8NXp0gqzNE
	 PfbxgMDcymWRQmXxDTXgBTjRL7f0KBLA+VbfpmTz4MfCXM4iDCt5ywTj3Si5FFqlV2
	 yqCE3ik8+OVN9yEeuf+7tbadnmtQHhn/OGUujrTY2nG54mqeL6zZe2iC7EMeXefIYb
	 C0yJFfey4BC10SuxpzKMDSz7WyNNqY44RLtIMSJEjQ8t2HWS70J5PUmv69jRze9kn7
	 rv5sAjolgMWCA==
Date: Thu, 3 Dec 2026 15:16:11 +0000
From: Mark Brown <broonie@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>,
	Wireless <linux-wireless@vger.kernel.org>
Cc: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Johannes Berg <johannes.berg@intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Pengtao He <hepengtao@xiaomi.com>,
	Stefan Metzmacher <metze@samba.org>,
	Thomas Dreibholz <dreibh@simula.no>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Xin Long <lucien.xin@gmail.com>
Subject: linux-next: manual merge of the wireless-next tree with the net-next
 tree
Message-ID: <axGHu9L_tsFlccrN@sirena.org.uk>
Mail-Followup-To: Johannes Berg <johannes@sipsolutions.net>,
	Wireless <linux-wireless@vger.kernel.org>,
	David Miller <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Johannes Berg <johannes.berg@intel.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Pengtao He <hepengtao@xiaomi.com>,
	Stefan Metzmacher <metze@samba.org>,
	Thomas Dreibholz <dreibh@simula.no>,
	Tyler Fanelli <tfanelli@redhat.com>,
	Xin Long <lucien.xin@gmail.com>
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
	protocol="application/pgp-signature"; boundary="fzentgiNIFL2Lfse"
Content-Disposition: inline


--fzentgiNIFL2Lfse
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the wireless-next tree got a conflict in:

  MAINTAINERS

between commits:

  53f14d30a2a34 ("net: build socket infrastructure for QUIC protocol")
  b4cf4c9e892e7 ("quic: provide quic.h header files for kernel and userspac=
e")

=66rom the net-next tree and commit:

  fd20bb0a2e3e3 ("wifi: qtnfmac: remove the driver")

=66rom the wireless-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 43d22994e803b,4d56a30eb0e7f..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -23398,22 -23345,6 +23399,15 @@@ S:	Supporte
  W:	https://wireless.docs.kernel.org/en/latest/en/users/drivers/wcn36xx.ht=
ml
  F:	drivers/net/wireless/ath/wcn36xx/
 =20
- QUANTENNA QTNFMAC WIRELESS DRIVER
- M:	Igor Mitsyanko <imitsyanko@quantenna.com>
- R:	Sergey Matyukevich <geomatsi@gmail.com>
- L:	linux-wireless@vger.kernel.org
- S:	Maintained
- F:	drivers/net/wireless/quantenna/
-=20
 +QUIC PROTOCOL
 +M:	Xin Long <lucien.xin@gmail.com>
 +L:	quic@lists.linux.dev
 +S:	Maintained
 +W:	https://github.com/lxin/quic
 +F:	include/linux/quic.h
 +F:	include/uapi/linux/quic.h
 +F:	net/quic/
 +
  RADEON and AMDGPU DRM DRIVERS
  M:	Alex Deucher <alexander.deucher@amd.com>
  M:	Christian K=F6nig <christian.koenig@amd.com>

--fzentgiNIFL2Lfse
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRh7sACgkQJNaLcl1U
h9Aj9wf+KruLiv6AMmRZba6gE+mcA7WKHb7QsKcBV7pgo679zXW6IW6sQLeGsiQd
G5kOSHjlXt7LOxQ4zYerhPEBvQ1WMSe89j5MsUQVf8JZVBSq5w+B7GODrN5xKCf7
GROb1kftnJA7e4yanShoKqBYIZyVpUFAw6MG1mYDwZNtAX50sKmWsTsGMVj7GBsD
7RlnXdO+Pzkf+Dmlqg+Ie2qC2N1+XleAFLowDzp2kKOLTCy3UiOcD5d9ECYWqZ41
7cl+FPnKTRmWPckbbrhPCwS/iUHFw1/Ro5a8DNyV7uYcdrbLvjvz4NT6DFcB1gaA
sfKxeqyOG9sKog2TOn0fKcH4kGo1zg==
=9amg
-----END PGP SIGNATURE-----

--fzentgiNIFL2Lfse--
