Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736861;
	b=HVcJx+fqDtxdlEEoJxk6hGTo3W1ogPoqdCMVXqosHkq1OWJmRvJGhxQrlYHpYycfO8dD
	 o+S2Q9pNWmINCXP87F3WoMwSHL+oVwW7sMHJ2vKioQYHo3hOYa2dBs99qaalozawnX/Rb
	 IcPJwPd2YupxJVInsPPWrA31WFyMYrhSxqvpoJDRNE/9nsfe/w1Kfc90VGmFF4PISC2/R
	 lhebWQhfdf5vLwUccd3srGwoFGNrnuas7ucWTKW+wvs6mWLzbZccUexcws0/BYZOf/Fuo
	 xsSArlsI6YVkqcmhKMUimyJFGnKdm7d/gox0CsseW+ra/qOORV8N0ff9J3rcIKU9kCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736861;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=l9zozv5JyqBcbbXcH2U71IGjr4cE3F6E7V8WFwY7tT4=;
	b=obiuxdGrWRsxt6zo/6GuqOODqJlqSbilfsnjDLtVxzZAMYWVm7t54MW+Pe/ZJH62if3h
	 V3apkAtcLUBWae0d/a7es6EuqhZhNxqoleyQRa8vRaBne0Sgw4QQBnsAo1Rr4KJ2EJgnJ
	 7V6MH2L9uR6g46to3N32avblx53UIhe2GkvbClGorjzj4LILGCaKP6zk3x2yFZL+uxIP4
	 GpMKP/0DAiw9PRXYG/lYslylvbm12g+A2H5M3Bg2ge/zzXQkOqFaSdliQlKWuhg8UUrFp
	 b5BJrweY1BfOO+GrDMAQJdsRmEbNu7vkuKqyHGocRxSppoCamq2lviXwoi6FVaan2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ1mnmCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CB8606A32D;
	Tue,  8 Dec 2026 13:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ1mnmCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D873F1F00A06;
	Tue,  8 Dec 2026 13:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736860;
	bh=l9zozv5JyqBcbbXcH2U71IGjr4cE3F6E7V8WFwY7tT4=;
	h=Date:From:To:Cc:Subject;
	b=oQ1mnmCw/VBJezQGFJMMwa1opQ7LpEdQ1gDfHgS4w94G8o8caPtnu1uFHaeoq/Qdz
	 73cnjxoV3pPhDl0IZqNgqH3axb5a2AGnMQKPtcOPc/TxI89Oj2a1FNLJEHjFSTY0DT
	 DVFoEMeWn8lPwKQZY5CA8C/N8Rcwmb3JbFCfSs0HP/ubAviijmISmg6JVwc5d/C+KC
	 jAGo2exlRKR81A61Cy5bhM3gqR/VpqJXDN20ahlTSiesXrXS0tRVYhTqV8YIMv7yuM
	 YS87sPJwuFbx5hUeISfdz9WtGSD3H4vk2CsmlKnKpKeoJ6zqqsFFAAjbPG3zqs1Kk4
	 l1hcrYBzlPFdQ==
Date: Tue, 8 Dec 2026 13:34:15 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Daniel Zahka <daniel.zahka@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Todd Freed <toddfreed@meta.com>,
	Willem de Bruijn <willemb@google.com>
Subject: linux-next: manual merge of the net-next tree with the net tree
Message-ID: <axgHV6Q8up5BHe5L@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="l+nTPn5r6N/Aza5r"
Content-Disposition: inline


--l+nTPn5r6N/Aza5r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  tools/testing/selftests/drivers/net/psp.py

between commit:

  4eafd2d7241ba ("selftests: drv-net: psp: test ipv6 tcp socket with extens=
ion headers")

=66rom the net tree and commit:

  33db05d42abef ("selftests: drv-net: psp: add rekey tests")

=66rom the net-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/drivers/net/psp.py
index 9c1d4c59b1aca,67577f722b3b8..0000000000000
--- a/tools/testing/selftests/drivers/net/psp.py
+++ b/tools/testing/selftests/drivers/net/psp.py
@@@ -22,14 -22,16 +22,18 @@@ from lib.py import KsftSkipEx, KsftFail
  from lib.py import NetDrvEpEnv, NetDrvContEnv
  from lib.py import Netlink, NlError, PSPFamily, RtnlFamily
  from lib.py import NetNSEnter
 -from lib.py import bkg, rand_port, wait_port_listen
 -from lib.py import ip
 +from lib.py import bkg, ctl_file_write, rand_port, wait_port_listen
 +from lib.py import ip, tc
 =20
  TCP_ULP =3D 31
 +IP_MTU_DISCOVER =3D 10
 +IP_PMTUDISC_OMIT =3D 5
 =20
 =20
+ _PSP_MAX_KEY_LEN =3D 32
+ _PSP_ASSOC_MSG =3D f'!IBB2x{_PSP_MAX_KEY_LEN}s'
+=20
+=20
  def _get_outq(s):
      one =3D b'\0' * 4
      outq =3D fcntl.ioctl(s.fileno(), termios.TIOCOUTQ, one)
@@@ -1432,7 -1436,7 +1672,8 @@@ def main() -> None
                                                           timeout=3D1)
 =20
                  cases =3D [data_basic_send, data_mss_adjust,
-                          data_send_ipv6_exthdr]
++                         data_send_ipv6_exthdr,
+                          rekey_rx_basic, rekey_tx_basic, rekey_both_sides]
 =20
                  if has_cont:
                      cases +=3D [

--l+nTPn5r6N/Aza5r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYB1cACgkQJNaLcl1U
h9AB9Qf/ZYzufsqxmKPamFmUXYGPqxZAxaOHGXSvUwhTcaqM8HedPzD7AUaVgJ1d
q/1+tNRADluaPcLweE0MYEVlxQdmXP5XAQJKJZWIkYk33PPPR3UzDdEi9bQtx/JB
Q6T3jGMWH4xUlrBCsXnrOKvT8Nd+odFTqges7mpk/TGymvUD5GatJwX4zMSCQLYr
sEm+Ws5rcBMa+bPL/2Vxp5pahp33R31A66k5mDKUO5Ar0fF+cjBbqWaZHJEutPZd
oasNnEKMLaH831R+Bsu1IhcPByx8Sb1m0lD8QN2tGz6uPUOde2XNWlWl5RP63mLx
KRxqHI2nQ6fRS5H8g3GHbqivCP6X5A==
=tahk
-----END PGP SIGNATURE-----

--l+nTPn5r6N/Aza5r--
