Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321641;
	b=XbG+56lQL0AGfIZJqLVexxxuraUergiEwHfqeeqV6IK4JU8MGt6Yiz6Ut9TClCtj/WY9
	 ejT4Xu4RP/v9cNZkV5xdbRs8HB50rnX7FCeoT5C6DoZCQD1pBT1G4Z1Yukw5cz34O3lew
	 s/Dqx+6deK6x5Y7T9pu2cOKxkdGehadr6vKqrDiJrqS/FQ/qxl7LNGrULLZZBp8UduSof
	 La4BTZNar6bQdBvTx2k2FLJnOiX9X2i4YWy/N7gez8qeT1Ry4QJf2jJKEcAzDBmRcJuw5
	 q2xNM5V78DjXEZI0cUHl4fDZ/oGjlMD8TM/7R/BmW76STnC+nrJ4ch+ym3aien3VOsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321641;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=YdncYGRfM2LIgxdXQcpJbqjDyc2jElTt3SIUDS8dsUw=;
	b=UCaJlMdyopwHincIlGEI8H0JLWzSBuAy67xpAMJOhi4AI+d6R3v4fL8yTWr9GfEfkEQX
	 L7qen+HDtizsjuy2ZxnokrXOx/wej2wkU3+aKL39vxepgwlxVj1jzen6T3/J0GC8M67V9
	 y2T/9ewy8ck5A7v4/eD99fpcvV5q+QTRR+dSq+MOC7Q3u906OEXCJ2i9pVgYGJxXPYncw
	 IuSyzW5Nw8t9xxeWoBLjDY0KsJ1uAHvol3NHckXFozfpxbhaSFzAPZgVnA2ydWsYOV2Cx
	 89AVET5LzkxASUWaDFXBsrYQN0/IqoxUHbDIPJBKG3NL3322FVYuvSTghmLH0UQSTFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqApyZdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0588C606A32F;
	Thu,  3 Dec 2026 18:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqApyZdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9778E1F000C1;
	Thu,  3 Dec 2026 18:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321640;
	bh=YdncYGRfM2LIgxdXQcpJbqjDyc2jElTt3SIUDS8dsUw=;
	h=Date:From:To:Cc:Subject;
	b=IqApyZdfoSZ1sW7+VBUVZaOmn6KOPqCe4kf4vYlDTBIE3EBzEsVVfUY5o0mmiv2SB
	 i1tMGYDSvhhqEHxxLF74d/GZVhA72cXkDEsmuU7u+AkYbHDKxD0W8598EwC5dTVkFs
	 GEsWnoq7YFKklLXbBu2pkjLLb2DQt5W9lEagCdb4H4UlL3+BUuKQgb61jPyEzdEiSA
	 a3jiY3oMO0xgQAaGmMfPWiW639zntQR19fFqBpyhU5+/ZiPBRZ/p5NNgyIB0r9Z2hs
	 v+9+7X5cuunqGIVOupXfnAy62pDbWoV7eK25k5ujmLcxznWRNQEczW1dRrYJIyk4np
	 +rdrKsWou2IKA==
Date: Thu, 3 Dec 2026 18:13:55 +0000
From: Mark Brown <broonie@kernel.org>
To: Wilson Felipe Pereira <wfelipe@google.com>,
	Christian Brauner <brauner@kernel.org>, Tejun Heo <tj@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the cgroup tree
Message-ID: <axGxY7Wv_pyYykjS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="qPv/qIVyHEOeFDHG"
Content-Disposition: inline


--qPv/qIVyHEOeFDHG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the cgroup tree, today's linux-next build
(arm64 kselftest) failed like this:

  CC       test_memcontrol
test_memcontrol.c: In function 'test_memcg_oom_group_spawn':
test_memcontrol.c:1981:13: error: implicit declaration
of function 'cg_read_key_long'; did you mean
'cg_read_key_s64'? [-Wimplicit-function-declaration]
 1981 |         if (cg_read_key_long(outside, "memory.events", "oom_kill ")=
 !=3D 0)
      |             ^~~~~~~~~~~~~~~~ cg_read_key_s64

Caused by commit

   79922ba71c838 (selftests/cgroup: convert cg_read_*long*() helpers to s64)

interacting with commit

   679e720280335 (selftests/cgroup: test the oom killer with a vfork() chil=
d)

=66rom the vfs-brauner tree.  I have applied the fixup below which I can
carry as needed:

=46rom dd5d80673fc48535e672ce92d9a5d1c3659d98f3 Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Thu, 3 Dec 2026 18:06:01 +0000
Subject: [PATCH] selftests: cgroup: Fix up merge due to cg_read_key_s64()
 transistion

Fix up

  CC       test_memcontrol
test_memcontrol.c: In function 'test_memcg_oom_group_spawn':
test_memcontrol.c:1981:13: error: implicit declaration
of function 'cg_read_key_long'; did you mean
'cg_read_key_s64'? [-Wimplicit-function-declaration]
 1981 |         if (cg_read_key_long(outside, "memory.events", "oom_kill ")=
 !=3D 0)
      |             ^~~~~~~~~~~~~~~~ cg_read_key_s64

Caused by commit

   79922ba71c838 (selftests/cgroup: convert cg_read_*long*() helpers to s64)

interacting with commit

   679e720280335 (selftests/cgroup: test the oom killer with a vfork() chil=
d)

=66rom the vfs-brauner tree.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/testing/selftests/cgroup/test_memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testi=
ng/selftests/cgroup/test_memcontrol.c
index 07bb94b375e73..4f2c354abbb79 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1978,7 +1978,7 @@ static int test_memcg_oom_group_spawn(const char *roo=
t)
 		goto cleanup;
=20
 	/* The kill of the child is counted where the child was. */
-	if (cg_read_key_long(outside, "memory.events", "oom_kill ") !=3D 0)
+	if (cg_read_key_s64(outside, "memory.events", "oom_kill ") !=3D 0)
 		goto cleanup;
=20
 	ret =3D KSFT_PASS;
--=20
2.47.3


--qPv/qIVyHEOeFDHG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRsWIACgkQJNaLcl1U
h9DAHgf/alR14/dfxfrPWqf/4b08cBiAsruIWTyeBinRHhbble/j1w86IrzbUU9N
SWE8NCwfTE8LhnQ9N0++DCbB5xu/JSBzz81k30+9P8yEn4Y0jxO5qdRXK/xOSbpu
xNsSQSd+RvlReyUFvIuUOGIjH1ebhUtKwQ218mrhenzlpVIaR+qhUp4Mo9FDxxR4
UcBu7MctxbY+d+U74CiXrvQbwB07UNg5xmikskOf3ucOJsXaQsgOsLQr1CmycfPD
Kccq2eoWbxArV/J/M5WpXiEN9QgTVXeQQ+r/MtHWlcqCccRpKqrX9K66E2t1AOBu
bI3QI8DrKD53zsncFVg7QbISh/O1+w==
=Z2Ss
-----END PGP SIGNATURE-----

--qPv/qIVyHEOeFDHG--
