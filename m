Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915853;
	b=gt5Ljel4mOqUki2REKuZfrpmVKcsJxiZ4GEzWRghhkTrHtIRG0HhvkmyEVJMr7KXXxC2
	 Si09urV4rGYPuZpmA9JatHgr/gbseOCcFMZTsbyJPzb+xEwNugzNvRcM7vlHs8gCO/I65
	 6rU7MJA6Hdp9XmNvP5S+SCY4/kKrta0Cjr9VVaPta8w1YoS8skzwN32GXWgn6pTzzKZUc
	 THCbzDUzh1jIyG+sS2h/dbuOibTc/RbU52i/Nw6Tpo+evyU0JwezJVGB8yd/wVu/bwMzD
	 ALNXxjNrP1/J0dQ1W9TQWjeVgsXeVf40AtkLRYyHLYC43CGWVh3g1KqTn0qIe2MZW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915853;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=F1tLglFTa+m+qeSaJHW597YSGejL8wI0oNCapwTTrMQ=;
	b=D8lkQoSFDVU2i9X9qlvwGrlQieYWCJqMIzgENmBPtiFhHtaYCehUhzW0PI8+S5GXbMtm
	 ELTaWBfN0XKPh0usVf/4LwX90E8nkRIwWP4Y/w8UQJwr9bYfJNnzdfamRZiHzUHoahuM3
	 D94lJ6fp65Q7Dv7y9Wc7K4ZBS9hn+mkQsnr81GfCy/A6AEAH2sgwXPZ/RhgC7kvy/uP+C
	 ReVTz2b3c/hjsEMdPVYbnfUEMbC2mWF/ippVIqiDr5/so4o/XH5jBWDqz5ormViyOkMoc
	 M4/ES8uo2p3xV21cMEufos8x8NTrL3n9ypKVhE2XwLVHLdF8npqCShnp0GYEroxa3xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVBa8Xpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A97606A6B1;
	Thu, 10 Dec 2026 15:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVBa8Xpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B65A1F00A10;
	Thu, 10 Dec 2026 15:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915852;
	bh=F1tLglFTa+m+qeSaJHW597YSGejL8wI0oNCapwTTrMQ=;
	h=Date:From:To:Cc:Subject;
	b=lVBa8Xpzzgm9HBcVdBhM7ScNP6fEzXLsHJkV9wFCnsSo0K4lYoo/G8cI3GkAO0kvX
	 Pe4AoFHVoTM7+3wk/wYIetJC7UQS9MgNojqpno3EYpEVJei27dMQlFjE+ni73+pAb7
	 sxM7JWBnsoxEuQXMqn9zRu4vsEKrIOZVsW1lHA2COXI1sKEiz8JAdAr1MqyVcr77Uj
	 tccJPxLu9IgXttlFT/zsrEQRcv+aqfRjaPczs7skpLgWOtrfj3le0oBQRtYJexktI1
	 2xM4E+FYRgawN7z++rGZhBJTkUWd2EATVtEfbtLgFWyap5DNz/kraGCFZUD/KVbsT5
	 jqK/qdVMSRzcg==
Date: Thu, 10 Dec 2026 15:17:29 +0000
From: Mark Brown <broonie@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Helge Deller <deller@gmx.de>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mikhail Rudenko <xyzzy@yandex-team.ru>
Subject: linux-next: manual merge of the efi tree with the fbdev tree
Message-ID: <axrCiQ5R1gyLI4RT@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="41hBlgc9PCrqxUDr"
Content-Disposition: inline


--41hBlgc9PCrqxUDr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the efi tree got conflicts in:

  drivers/firmware/efi/earlycon.c
  include/linux/efi.h

between commit:

  bdf5b55387ed3 ("video: aperture: hand off EFI earlycon on aperture ackqui=
sition")

=66rom the fbdev tree and commit:

  b95189484f932 ("Revert "efi: earlycon: Reprobe after parsing config table=
s"")

=66rom the efi tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/firmware/efi/earlycon.c
index 9d65777d225e1,997f69ce46cbf..0000000000000
--- a/drivers/firmware/efi/earlycon.c
+++ b/drivers/firmware/efi/earlycon.c
@@@ -229,37 -216,6 +229,25 @@@ efi_earlycon_write(struct console *con
  	}
  }
 =20
- static bool __initdata fb_probed;
-=20
 +static void __init efi_earlycon_parse_options(const char *opt)
 +{
- 	/* Reprobe has no options; retain those parsed on the first attempt. */
- 	if (!opt)
- 		return;
-=20
 +	fb_wb =3D false;
 +	fb_handoff =3D false;
 +
- 	while (*opt) {
++	while (opt && *opt) {
 +		size_t len =3D strcspn(opt, ",");
 +
 +		if (len =3D=3D 3 && !strncmp(opt, "ram", len))
 +			fb_wb =3D true;
 +		else if (len =3D=3D 7 && !strncmp(opt, "handoff", len))
 +			fb_handoff =3D true;
 +
 +		opt +=3D len;
 +		if (*opt)
 +			opt++;
 +	}
 +}
 +
- void __init efi_earlycon_reprobe(void)
- {
- 	if (fb_probed)
- 		setup_earlycon("efifb");
- }
-=20
  static int __init efi_earlycon_setup(struct earlycon_device *device,
  				     const char *opt)
  {
@@@ -278,6 -230,8 +262,8 @@@
  	if (si->capabilities & VIDEO_CAPABILITY_64BIT_BASE)
  		fb_base |=3D (u64)si->ext_lfb_base << 32;
 =20
 -	fb_wb =3D opt && !strcmp(opt, "ram");
++	efi_earlycon_parse_options(opt);
+=20
  	xres =3D si->lfb_width;
  	yres =3D si->lfb_height;
 =20
diff --cc include/linux/efi.h
index 795a7bbeb6fb2,3ac5befcfbc05..0000000000000
--- a/include/linux/efi.h
+++ b/include/linux/efi.h
@@@ -719,14 -719,6 +719,13 @@@ efi_guid_to_str(const efi_guid_t *guid
  }
 =20
  extern void efi_init (void);
- extern void efi_earlycon_reprobe(void);
 +#ifdef CONFIG_EFI_EARLYCON
 +void efi_earlycon_unregister(void);
 +#else
 +static inline void efi_earlycon_unregister(void)
 +{
 +}
 +#endif
  #ifdef CONFIG_EFI
  extern void efi_enter_virtual_mode (void);	/* switch EFI to virtual mode,=
 if possible */
  #else

--41hBlgc9PCrqxUDr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsawogACgkQJNaLcl1U
h9C2Ogf7BgCNloiT23u2ZtrrbsLG0YMNYY86dwORvnZVEzYWGL3Zf9iC+UQJaFLK
BbDoqMXpRt1xgJGvKZGYSmT+QiU6vPVZaJrSK/O1CDRiVYqOdT3rx+qnA33jEN3Y
LwqWYZXiyY+9GHoW1ogzA2N2mVxT2jh9L2skFZYq3B2TJAcu4NbBzqvdeV/FIMsN
JGx7mKDQM1nluB2lQ23NkHZZ5lrx0C8QHn6CUxhWXibazyDe+r1QtI7noKNQrKCo
uk08dkOBXcRHh4lVlx7BuStrjYnbZsBzWPfuBuXDcCjN7Wz2hjhLI6cOgS44kwWm
clFJhV9BPgLJoYQ0iLutV5NyxVTVjQ==
=EFB3
-----END PGP SIGNATURE-----

--41hBlgc9PCrqxUDr--
