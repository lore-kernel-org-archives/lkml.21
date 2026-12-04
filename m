Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399139;
	b=KybDyS4tIiID/cxZNasoo7JYF4u/4BUy7599rbPXX8/lJgLhO/tDjqK9djB9V4IorlaI
	 Kuz/CGFvsBzoFkwliOfSe3mrnIP4YMqXOCL6AmZzA5F9fgzZjLQ2I54vKEfpryinzd3+T
	 +B3nW3667vaN0y5h9XbVsCwNzJi1tnprJPnTYZk28xPgVyHlddJYLtzGPpnAB8JsLPYcV
	 z81vyD5GiLLfPTRfo+GpOgPp6/tR514YajxU0a7WKyfRZIEktlyKTQxbnbKSTz9or08CK
	 A27JLjy6AG09D0hZJLtaRwv3AlY9GVw99/4tDt2M2wHHIgke8oC+a210RqzTIfGSoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399139;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Y+IIbPzmue9dNH9ml4oylu/434IvopvOtYS11T9s7QU=;
	b=JyPDIQ6QSMqG97tXs9urQYSJNNcXXXJhQWPRCVvqtsKxL6zRvLs608UBMQ564jA2QibJ
	 FDQ5EDH9om77UtWY3A3M+jz8Ex/ml0TJP686NpShOeWez40JtqGQW5l/BWNkYWBwVZCVr
	 rsQusNojPYQam2s/kW18CjqbAkXbpDtSr/wYbpxqGG0/vVtmEnHfhMA7o7F4o17HS8ita
	 LeSPsFDq7kljn7vF0vzAEa/WOJlcJNQEra8yjdnXJz6yzUmJN3sqCPWRmDeVXhxpsilAd
	 /jXfziOnUmlegZOT+EFpnu4n3XBV7l19PC9JYmhhLyqrXjgW+Rud76ZGN94cCMFmw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbLtkx4X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56983606A32C;
	Fri,  4 Dec 2026 15:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbLtkx4X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CDE11F000C2;
	Fri,  4 Dec 2026 15:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796399139;
	bh=Y+IIbPzmue9dNH9ml4oylu/434IvopvOtYS11T9s7QU=;
	h=Date:From:To:Cc:Subject;
	b=NbLtkx4X06lYKEoSXsYSCDOUt/koqLkvfwUYKP+bxEVYas18vIPSG0MRgGaJ1GcPQ
	 8q0jUNZ/kIBRbTZGw8TeNxoeqvr3R+u53wW42d7tIunx5nsFloIfRxCtlyb7L1qnTb
	 I0QNCgMJWSdmFrPQh9x3IG0Nc2KF2dYdjqCVTs1ogf9RDsaPFmiiv76hti3JMUfto6
	 dAJb6oLjRsNNKzh4Skd4lQBbpWQ75Okc9LUSuhgkTC6eUtRynn8WMYlcc3BEYjn2HU
	 x+LWzEtH4YFeJxim84W3T7GX3hPkdHEZuK41e9pwPfiztVQ9xJBIWjG5s5B6nM8hXu
	 qCc5O/GjeJ6dQ==
Date: Fri, 4 Dec 2026 15:45:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>, Mark Gross <markgross@kernel.org>
Cc: Armin Wolf <W_Armin@gmx.de>, Jordan Brough <jordan@brough.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>
Subject: linux-next: manual merge of the drivers-x86 tree with the pm tree
Message-ID: <axLgHiAOH-r9fH39@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="wdq1BWvA6xKeqBIL"
Content-Disposition: inline


--wdq1BWvA6xKeqBIL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drivers-x86 tree got a conflict in:

  drivers/platform/x86/uniwill/uniwill-acpi.c

between commit:

  e8303c339ce44 ("ACPI: battery: add acpi_ prefix to the battery hook API")

=66rom the pm tree and commit:

  006fc2bb612d6 ("platform/x86: uniwill-laptop: Expose raw battery capacity=
 to userspace")

=66rom the drivers-x86 tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/platform/x86/uniwill/uniwill-acpi.c
index 0aee0219cf0e1,e2a6a704e942e..0000000000000
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@@ -2224,7 -2269,12 +2269,12 @@@ static int uniwill_battery_init(struct=20
  	data->hook.add_battery =3D uniwill_add_battery;
  	data->hook.remove_battery =3D uniwill_remove_battery;
 =20
+ 	sysfs_attr_init(&data->charge_full_raw_attr.attr);
+ 	data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
+ 	data->charge_full_raw_attr.attr.mode =3D 0444;
+ 	data->charge_full_raw_attr.show_const =3D charge_full_raw_show;
+=20
 -	return devm_battery_hook_register(data->dev, &data->hook);
 +	return devm_acpi_battery_hook_register(data->dev, &data->hook);
  }
 =20
  static int uniwill_notifier_call(struct notifier_block *nb, unsigned long=
 action, void *dummy)

--wdq1BWvA6xKeqBIL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS4B0ACgkQJNaLcl1U
h9DiLAf+OsZ0dt6vArtyz/7ySZawu+mYBkfDUxDL+cAWhQsOrgvP70s9GK5Qt/OK
c9ViZSsS/n241r6xgy2JC3Bh1DTmGD1+mCqKx5rRzmKMW0YA56EIubalN7Ptfyni
1PumPDHnv4pANfdgD/Q9HlYVMm0G9EEu6QoTGPo/Bj7ULsIlESEMfbCsBjMGMdnX
a9CW0/cmjCc6vPJx/FA2dsQGn5Mw+nWOn/yfgR1KirqjM9X9nSYdewGwMirM973l
QsTihDrfeMhj3pYNhdYRln2LhD6B5FPcMaq7ciIxzjMQyJsD/5jycfmDfgedHODW
zjopsPNCco1mwSGwQQXpdvmphBdn/A==
=Jgoa
-----END PGP SIGNATURE-----

--wdq1BWvA6xKeqBIL--
