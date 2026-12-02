Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211913;
	b=TsEThtJW2jRGivWQjwat+nEHkP8XcXaZNAhgshEvmlPF5HT4QdplUnAtMHLonTs9n00/
	 I29C9c35KiGc7Ne2fEAlNCxd8MNvkfUKGgbCiuSxOx12WLOiHuM7j2SKndaVqqUnJScWl
	 6NHludAvu9IkK5v8QQdNvwXQXpzhMcmE2/QCylXIUGNU9JgUXmh71t1Kz98AgEeDBf6Cd
	 hZXRwrk2agIOgEuIT2JCD7+6F68/CtVNGf7dVM1iZdSl0Vl2BEo1osAyB13kY5ui3pM7G
	 BUcc/IvMV9Bs6WdilG9hqaDR9Ge73ZcHUzaRoy+4VhhCprmIX11WxeAeYGWBx4l3uQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=2s1+NJegdxllE4BCi7cWBqrLBK4WyoFg/n0u5nuShrQ=;
	b=QOtiOgEquO6i2sxnEuRZGaZWzNYJQatIe6Vehgm9pYdU36oCeWC78ko1Y2TYdG21Ci2d
	 c+5OicUptRh1VNe5Qi39VVRTQlfufkRTgwfwSKbyYBHUV2Duan2URbUqPOCRicfjaMPgU
	 GwxV8PI+m+V2Yw5zlEleKTfhuHC6qZPihwpciRhSO9KY94RkR1X8udAo+q16QJM1AbRAL
	 ptqyzh496EroVNiMPJs06Z//b2nSIok2ivokVJq7cvpK2WqvtU74XNmEoG5seRjQVju4i
	 A/XcydvRR3d9dHmBCMkDv7Wu4WN22AEOEASa/YiYQoSTjmwCC/2vtxAcOUrttOluq4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci5kWx3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C32606A31A;
	Wed,  2 Dec 2026 11:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci5kWx3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F19CE1F0089A;
	Wed,  2 Dec 2026 11:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211913;
	bh=2s1+NJegdxllE4BCi7cWBqrLBK4WyoFg/n0u5nuShrQ=;
	h=Date:From:To:Cc:Subject;
	b=Ci5kWx3q8K6xvfQiqIwyi4cqqxXqRd1nmO0WlJmKJ/Z8WQmydeDqZlsGCv7alv4eh
	 DeAX5R3uCC5Q8mQ6REpuJFEdX0A2U2z+f57QMNp1iqRwvXTDGH4XHA6iYrWc4L7xYm
	 FEHWYs6A+uEqj3RXhs4QUYFLUh75/fBXYDnhm6eTWW9DaBa86wq52phaCSO3HoYAw/
	 quHgg3LceIvjH+C5JyhSXCNNgCPz4i29ZgZK1ZUEHs8E6UERhOL6yBwYra8ODDt1at
	 HT9zqx9k9QtCR6QtpV1atS/9PPG7MivDvvjmYsTtXF5aSncvSqUY88SIIxpkTg7WKL
	 EfkcmqU9cOsyw==
Date: Wed, 2 Dec 2026 11:45:09 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Josef Bacik <josef@toxicpanda.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the
 vfs-brauner-fixes tree
Message-ID: <axAExa0DxZkU2nW4@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="q2Uq9CTSqcFxDdIh"
Content-Disposition: inline


--q2Uq9CTSqcFxDdIh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got conflicts in:

  tools/testing/selftests/namespaces/.gitignore
  tools/testing/selftests/namespaces/Makefile

between commit:

  f133fdf1a0724 ("selftests/namespaces: test joining a user namespace from =
a chroot")

=66rom the vfs-brauner-fixes tree and commit:

  cbe977960cb3d ("selftests/namespaces: test the CAP_SETFCAP rule for user =
namespaces")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/namespaces/.gitignore
index 43903588ff13f,f7d1867113e89..0000000000000
--- a/tools/testing/selftests/namespaces/.gitignore
+++ b/tools/testing/selftests/namespaces/.gitignore
@@@ -11,4 -11,4 +11,5 @@@ stress_tes
  listns_pagination_bug
  regression_pidfd_setns_test
  uid_map_range_test
 +userns_chroot_test
+ setfcap_test
diff --cc tools/testing/selftests/namespaces/Makefile
index b5f74e1d8d60a,0455b6544869d..0000000000000
--- a/tools/testing/selftests/namespaces/Makefile
+++ b/tools/testing/selftests/namespaces/Makefile
@@@ -15,7 -15,7 +15,8 @@@ TEST_GEN_PROGS :=3D nsid_test=20
  		  listns_pagination_bug \
  		  regression_pidfd_setns_test \
  		  uid_map_range_test \
- 		  userns_chroot_test
++		  userns_chroot_test \
+ 		  setfcap_test
 =20
  include ../lib.mk
 =20

--q2Uq9CTSqcFxDdIh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQBMQACgkQJNaLcl1U
h9AuXQf9Gn0EGULMipHBciBJqoc8ESwu0djuJH+CTKC0jQqSfMVGTvSiFmnd962H
a9HuiNr7ZAsh8zHUoUyVpLWEK8t1FZlUn1VnhzWicoV4Jp8xleL/y+Hcw7RdBavE
+DMxu11W50Ljd9Q2NnXN1S+ymllUQIb5HYeTFM9AZVLoPqZhLxUwYEzC0Rwwg/oc
esD09/tlFPo/A9jIeQjeD7c5utcHwYWbbvgp1addUQgMJP0pvwhighSzMlSR3UBC
4BkSyEG51tAJ0eMpNACDMFuVWfDkehgJbDgRcUduGgYU2yoyOWl9hPtKqGnC3heo
hRsyCfry2yvxz8uKmhf4P6zClzWXag==
=L7XO
-----END PGP SIGNATURE-----

--q2Uq9CTSqcFxDdIh--
