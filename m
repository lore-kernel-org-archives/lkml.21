Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662022;
	b=kQMrmwOrc7CdeVaqlSU4LbDK7iw19ItiP4kq3YhcmLjCG8BVoKeVvuFZQ4NUt+meTamC
	 d/6AsOEg48cvL1gC0pkRGVaTCFoxNMA+8NKc8OPA6fPAOL9ywKGr386Qz6CDHB/29SmnX
	 f2W5T/yI/n91FgrQf69kfD9CY+Tl/Z5rkPfb/qtmwl621qaY9qNXmnpcfn2pi7hvHsD2g
	 4+SDRzCpCdWLxLYndtHoMeKR4SdYm23yVLrxYeHM/ktaMH5gm0Rzgu1Rex6pT+KQzEwJG
	 I5KX9q9++vyHibiyOdlngAeXYwUFN71ZfuOyo/WTN3SnmKIbuMnQKBoj/NV24Z7pa3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662022;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=HOsyuwC/uAIfnJC7hSgVed60FTX12ZaW+FcINPQ0+aY=;
	b=kid28JdY39KQ2UivAg6fSoqdJK29Eq5JW5amZaVSw6hb4SFUdXvdkzdKSBHlaoQUhAR7
	 WwtEaK/upK873kN5yvl4G+8PZbSu6SsM+ypgaX74yzuXdwVijkAo2/HylPhZTegNZykYj
	 o/0UPwii54CBhIWU1scU7vn5IYpH8yBE+P247X5AymSMs3lP18n1NfDkCh3SKQx5Qgk6I
	 g3joYbOtlMTWKOakYVgX/uhipcm3MHOHnzcxjpBNW/gjoiYL1fChMgpW9v2niVK+thq/D
	 8TVOsS4iGosLoToFFjVwXAglm2pt5u3amjU4iKqm1xIjbvnY1FSGebmwkCEcZfgFC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAu4trwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714CE606A321;
	Mon,  7 Dec 2026 16:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAu4trwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9098A1F00A07;
	Mon,  7 Dec 2026 16:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662022;
	bh=HOsyuwC/uAIfnJC7hSgVed60FTX12ZaW+FcINPQ0+aY=;
	h=Date:From:To:Cc:Subject;
	b=SAu4trwc8DvbUUqilLbmKshyEXv8ZaCm9ktzWzX1y8A2Z+o8X9Ksx1gTE1ZdYh/pn
	 bg2Bi0TaLNtHrAQoz3p6iuroJht4yR21RCmMkBn0AqYq7Eu1E13f7+TApDC8lX1qz2
	 O4jgj2noGfl1Qd6MP34iaRfoERamTviMUov8u+tu3w3yILKLIlNsxXwbE2/FIfD8pp
	 EOaevz+G3cKP8S0XiIBdVkXzItq2Vq+SlHmW+IuFcRno20Udm063mmE+IBPygyjtAF
	 lRLPHk30GquHKw2XlTEr9gpwQKQ04u2T4vY0+y7pc7R0nnZTI3zjTFzmRTE3tZvXUy
	 ISrukG7iYfAjw==
Date: Mon, 7 Dec 2026 16:46:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: linux-next: manual merge of the usb tree with the pm tree
Message-ID: <axbjAoMbHVuGtNJS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="3c/gYiskSIonAs/c"
Content-Disposition: inline


--3c/gYiskSIonAs/c
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the usb tree got a conflict in:

  drivers/usb/core/usb-acpi.c

between commits:

  5a8a240aac4e2 ("ACPI: glue: Rename struct acpi_bus_type to acpi_dev_type")
  ae3da129e3ce4 ("ACPI: glue: Change (un)register_acpi_dev_type() to void f=
unctions")
  e0e0122f628b1 ("ACPI: glue: Simplify struct acpi_dev_type and its usage")

=66rom the pm tree and commit:

  11800e08493b5 ("usb: acpi: Get correct location data for Apple macs")

=66rom the usb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/usb/core/usb-acpi.c
index d12eda1760344,f1462327334ba..0000000000000
--- a/drivers/usb/core/usb-acpi.c
+++ b/drivers/usb/core/usb-acpi.c
@@@ -326,18 -462,8 +462,24 @@@ static struct acpi_device *usb_acpi_fin
  	return usb_acpi_get_companion_for_port(port_dev);
  }
 =20
 -static struct acpi_device *usb_acpi_find_companion(struct device *dev)
 +static struct acpi_dev_type usb_dev_acpi_dev_type =3D {
 +	.dev_type =3D &usb_device_type,
 +	.find_companion =3D usb_acpi_find_companion_for_device,
 +};
 +
 +static struct acpi_dev_type usb_port_acpi_dev_type =3D {
 +	.dev_type =3D &usb_port_device_type,
 +	.find_companion =3D usb_acpi_find_companion_for_port,
 +};
 +
 +void usb_acpi_register(void)
  {
++	acpi_handle xhc1;
++
++	if (x86_apple_machine &&
++	    ACPI_SUCCESS(acpi_get_handle(NULL, "\\_SB.PCI0.XHC1", &xhc1)))
++		usb_acpi_apple_detect_ssp(xhc1);
++
  	/*
  	 * The USB hierarchy like following:
  	 *

--3c/gYiskSIonAs/c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW4wEACgkQJNaLcl1U
h9DKHgf+I89QAGpqyEr+gzy13Qi1lkRlLBSNt1wWmZUDs1T3+pSNhlsEfsYukpd4
SVfb/vZZXXiC2A7plao6m4VrO4099OGzLTOFKFziUBMDBPjzpZU2equnW+tzjMsQ
6Eo2fCsPkbFz08FvAxGq4nwjIfTtsV2B3XwwlJh2Y5wLoppvmzM90OPQqC//Ho5B
oZbVC4FYbmgHN9bzrv/iWqY06aetta9y+RJHm3/EgHJF7xZgPWx3WXG8Z8qiRtnu
Z0HP8RX2JLLmb6xh8GQYT6DtUUpSeJxVBbEFzXAVwwP9I8f/Zy2X5TRL0kB4fksK
pQ2QD4wWzCdc6Poeq8H6uTqsWSBW5g==
=4hcH
-----END PGP SIGNATURE-----

--3c/gYiskSIonAs/c--
