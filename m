Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220750;
	b=S3Q/77gCllhdAAAXyj1mmZnZIovTKpA/seTYk0O/v0uoA2EBe+cOlay9vq/i5GTEyMJW
	 i2gzUZNc6kmAL/c8ZW8D9xiOKhF7Sw8fq3nX9bEEWp/HC5urmJnBFPcKvPTS3ReVMz6zB
	 tX6CkFY2CSD5Tg2uMwJyBACNUNp6AZnTc3FchTOb19V6F5lzaT0MWwl6Wdn4zMOyDWhc3
	 TWcexMIcaNWB9QfozEmZP5GZikw4zcIktdf+deUGPJgAAukJYnnV0ETuylNpyIYRjuFk/
	 cMGOSLQbTiPf29gyFd5+iAW4OncjZ0vkbIBNUDeV8ouQ6O2nCwRfSiAa23Yyk+eDm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220750;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=czy5R3hi+8nCkelr+n+r4zLvAKgQ86MYDeC+5LmNeow=;
	b=BsdotcIt4fhuU3flw4iCd8c1TX9U4RfQ4nTLTFp9+3nCwzSaQMtGchg0eVqOBmrrBOl3
	 Re6QiRu+cEK1QrPB4XXq8kXnvxkiFZaC6xfOplDKxpqlc4l3rxtQ4pcmN/1uRraKPnZ4m
	 dp0XthW8TkUBtDHw90U19z8k5aKQlYqqtRmsgQFmy5jPKj0BBYZ419LhikfAEjkwY9an7
	 pF3+/ao7U7CRLkHupQLurZGLOW1jBY5ajF6k2CKygY0UwGEE1VXbEt/ajy9rglVnWSIVL
	 2BcW7OK2lHqr3KyuN+nny8Uinv4dlVkAtBB/mTNXYtn21EoD2kIMouzEDu3cI+cYDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp9g8n8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB53606A31A;
	Wed,  2 Dec 2026 14:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bp9g8n8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F5171F00926;
	Wed,  2 Dec 2026 14:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220749;
	bh=czy5R3hi+8nCkelr+n+r4zLvAKgQ86MYDeC+5LmNeow=;
	h=Date:From:To:Cc:Subject;
	b=Bp9g8n8q9FEMGnYLnDpZopQcq9YOKbW5s9/ElNJf0nT4qs54GSU5dFChNCxjV7BED
	 6fehBlMc0LJJQtB5jw3y433Xf2p82bdFde4SycxwMThWHsDC73jK57DEWICXbvxMcD
	 az8PgUVg8ZAOL8tPX3ZMnpwwoiXQ2aJkahJyAbqJcWEIaugqmvt5GDiMuCbqNQQ3d6
	 gvEv3LIY4LfirIQ4F8EbzUaKSKakyKSxfY6HiFRuWeQlnySMpSKjpc21MlRH8l5vLd
	 MdqIMzrNX15lJxvZzwQai/a/ciVqtY8o63usYmFskCaOZ29+53Kj7miMr9TqrZ3K2A
	 da2/n6elyRCPg==
Date: Wed, 2 Dec 2026 14:12:25 +0000
From: Mark Brown <broonie@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Will Deacon <will@kernel.org>
Subject: linux-next: manual merge of the efi tree with the arm64-fixes tree
Message-ID: <axAnSTrDp7DS62lO@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="yPM5HHPW8zgf3L7k"
Content-Disposition: inline


--yPM5HHPW8zgf3L7k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the efi tree got a conflict in:

  arch/arm64/kernel/image-vars.h

between commit:

  caf9636865a8d ("arm64: Fix transient negative image size observed by the =
linker")

=66rom the arm64-fixes tree and commit:

  5b18619a53353 ("efi/libstub: arm64: Drop zboot code_size hack")

=66rom the efi tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc arch/arm64/kernel/image-vars.h
index 7fc1417aab142,ca634cedcf632..0000000000000
--- a/arch/arm64/kernel/image-vars.h
+++ b/arch/arm64/kernel/image-vars.h
@@@ -150,10 -140,17 +140,6 @@@ KVM_NVHE_ALIAS(kvm_protected_mode_initi
 =20
  #endif /* CONFIG_KVM */
 =20
- #ifdef CONFIG_EFI_ZBOOT
- _kernel_codesize =3D ABSOLUTE(__inittext_end - _text);
- #endif
 -/*
 - * LLD will occasionally error out with a '__init_end does not converge' =
error
 - * if INIT_IDMAP_DIR_SIZE is defined in terms of _end, as this results in=
 a
 - * circular dependency. Counter this by dimensioning the initial IDMAP pa=
ge
 - * tables based on kimage_limit, which is defined such that its value sho=
uld
 - * not change as a result of the initdata segment being pushed over a 64k
 - * segment boundary due to changes in INIT_IDMAP_DIR_SIZE, provided that =
its
 - * value doesn't change by more than 2M between linker passes.
 - */
 -kimage_limit =3D ALIGN(ABSOLUTE(_end + SZ_64K), SZ_2M);
--
  #undef ASSERT
 =20
  #endif /* __ARM64_KERNEL_IMAGE_VARS_H */

--yPM5HHPW8zgf3L7k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQJ0gACgkQJNaLcl1U
h9AySgf+LZA2zJQ9KsOVZyCuaqTrRw3j6Oj2LAlMt02muxhYsYigwsXdw8H3owCU
hHGCtk5hVceEjAooRrKw/V6aKE2DOpuxDMqPDiqCeNpXkc+AUY61TXOyIaHU2jCC
5zMgM7vEpkldEEGAhex5Av2WZIykm7elxEYVFldrnfuXjWIFnprcInR/QeQnJI33
2dJu13s8xz2lAMEnNYVqkdQlalb/wAH/W3ddA0hL4ZuXq1m78kvHM2g3arFsvZ/C
4eJuq9plwgS/I2PJJjV+KYRSpuwp3bUzBnWQWc9AzVVxYKdQAZBvV+XwSW9w3Ld7
45Zrch/CwXwscQgPbJb69UMhPGOO4w==
=nrtr
-----END PGP SIGNATURE-----

--yPM5HHPW8zgf3L7k--
