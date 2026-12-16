Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425881;
	b=H9RHhKxofR6czzeC1A5j2pjqG20g7vj8DfMbtnGY3nrzFlJuomLECTA6LoERkxQbV1hz
	 31o9XAnzMeoj+VkVltTHM9fd/sRGIFrQ23scItkra1b57ZJcoqSUqwFXjaJAUryw3CEHH
	 aG8ZNEDZP9rap+dHvSVPr2SBDwNQQu17BBbpxk54bbNiBfiMbxr9RuVIhAgnYULJNBQx0
	 /e8xgwi3sORKAsMvt4lmFJOj20b7dPugELfgON5Y3AjWKi3xtkjX2+onksWSXob6Tgztg
	 ZyBMMU9l4RiZl8Qyte+1AN7Aeut424rEUZQ6Pmc5OOJFCLYsshuP9wwZRYC6RXayPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425881;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Xv1IpCGlIOIxI0VqJybDSSbqUOFsVj1V/9oQIkXATvo=;
	b=Dhi6EHxFo8ch6onVMqh0ESR2etYwjVYsSYXXigEY7dE9WVidCEYsI9o0mPaaVho9pkZc
	 mLUoYlGyFSjbBsMQwO0TdVXqrEHWZEm/PYRtJDn4J79tQ+UEt3+DfzFfqigGUp+75P7u7
	 YpdDzMfKSajEZcG5bbUj/StZ8tNea4f3OWIU1JyN/wF8x5KTtKj+x4z+fNohPj8IKpzAo
	 T3oFHIsct/e/T7MNmTmijT0nf7pTsClRdUINbNgYSlc28VIxVJCoNGOhIGxED/sv56DZQ
	 WwSCfZFf10Yh+QDtSnEH51JZY10OckEGzT73SwJbTRW9KjtEQqfwimiIDZtkhK2MNNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MD4/XyHf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD83606A31D;
	Wed, 16 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MD4/XyHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4754A1F00936;
	Wed, 16 Dec 2026 12:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425880;
	bh=Xv1IpCGlIOIxI0VqJybDSSbqUOFsVj1V/9oQIkXATvo=;
	h=Date:From:To:Cc:Subject;
	b=MD4/XyHf3QNxtz/I6rVFSfOAsPfIrb2TO3CRLHrsseWFVOdUC00nLWwXR3kw8+9SW
	 S9ZeOIlVljYVq97JmKSrFhZRoGZ4f4vWhIx3654+cjXxBlHQTNJs+X6xJ9O91697Do
	 jGdctxtqSduB4Qs8ZLWDoknJD0tpr1n6l0AyaCUPITPlpqlMLRI65nHt7RikGPn8Rk
	 X9WrNBJtqOpnpCW/TC6q7Y+OjbmlgrsNjLeOY6bnXkYqS4riVLL2rgzkiHiYyHFaw+
	 O7pXcefcz6bhI0sTalmqyFjsdUMIEo3QxvbIfZimJI6SmPlyrfaf2akCUerfbmMZhg
	 n+4iQI0MRwj7w==
Date: Wed, 16 Dec 2026 12:57:56 +0000
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: Kevin Cuperus <cuperus.kevin@hotmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Stephan Lensky <linux@slensky.com>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Subject: linux-next: manual merge of the sound tree with the pm tree
Message-ID: <ayKK1ECqBRTQWvIU@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="gYcV4+odBL9Mg+MZ"
Content-Disposition: inline


--gYcV4+odBL9Mg+MZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the sound tree got a conflict in:

  drivers/acpi/scan.c

between commit:

  6af49746dad26 ("ACPI/platform: Add MAX98390 to serial-multi-instantiate")

=66rom the sound tree and commit:

  7a3eb8c45ff17 ("ACPI: Use named initializers for acpi_device_id arrays")

=66rom the pm tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/acpi/scan.c
index 491765ce9b3a2,88fc8de616908..0000000000000
--- a/drivers/acpi/scan.c
+++ b/drivers/acpi/scan.c
@@@ -1821,20 -1821,22 +1821,22 @@@ static bool acpi_device_enumeration_by_
  	 * by the drivers/platform/x86/serial-multi-instantiate.c driver, which
  	 * knows which client device id to use for each resource.
  	 */
 -		{"AWDZ8399", },
 -		{"BSG1160", },
 -		{"BSG2150", },
 -		{"CSC3551", },
 -		{"CSC3554", },
 -		{"CSC3556", },
 -		{"CSC3557", },
 -		{"INT33FE", },
 -		{"INT3515", },
 -		{"TXNW2781", },
 +		{ .id =3D "AWDZ8399" },
 +		{ .id =3D "BSG1160" },
 +		{ .id =3D "BSG2150" },
 +		{ .id =3D "CSC3551" },
 +		{ .id =3D "CSC3554" },
 +		{ .id =3D "CSC3556" },
 +		{ .id =3D "CSC3557" },
 +		{ .id =3D "INT33FE" },
 +		{ .id =3D "INT3515" },
 +		{ .id =3D "TXNW2781" },
  		/* Non-conforming _HID for Cirrus Logic already released */
 -		{"CLSA0100", },
 -		{"CLSA0101", },
 -		{"CLSA0102", },
 +		{ .id =3D "CLSA0100" },
 +		{ .id =3D "CLSA0101" },
 +		{ .id =3D "CLSA0102" },
+ 		/* Non-conforming _HID for MAX98390 already released by Samsung */
 -		{"MAX98390", },
++		{ .id =3D "MAX98390", },
  	/*
  	 * Some ACPI devs contain SerialBus resources even though they are not
  	 * attached to a serial bus at all.

--gYcV4+odBL9Mg+MZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiitQACgkQJNaLcl1U
h9DSBQf+JAZziFaw29t0LWRosorMXh8zPAWq4wpbILbTqv4reK0RXzDfn1CbkrE+
eOy0Ye4uTJatqGnMjUDSGiTnn0jJ4RpIXPi6ox6SSWpOb2YkTDmlwaBk4gaRW174
28I5qfkxK+Ed8pEqZMjv6joBwtVoC6/r5IdmfsR7eB2souTTRWJE4AJwupVQ4JXQ
15wkHwnv2IQ9h3CcMrt/epTQ3NRimFIfKEnymZOfIrEDgMlj/pC/skTJji0ZDGO6
lmm4TUyAAvgsQzwYdoxPWH6SFqqtc9Erl4+wmejz8VO8EGDshUhF4hl7Uh8OtXAz
S5sxm0FHQGQ3FoRGgc8YFhst55QfUg==
=FmWL
-----END PGP SIGNATURE-----

--gYcV4+odBL9Mg+MZ--
