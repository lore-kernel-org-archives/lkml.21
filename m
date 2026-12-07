Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668458;
	b=T6KsjAxx/GClthjcrf3n+75rT74HIrESRMwTxSeVU0ltnh1dgPWHUQZpp/up0DqWiobL
	 Tk4be8pus1jr/15qGHrtIF9D7V3FZf8pAjqdaCpcWjW0CjEe8miCrUWJ3i6mqcDLWFOLq
	 MMYWAZuclpwUfEOOamth4tTTNNzKAs8wTwjl5+c9ofhtFf7BQuWpW/eJo/N9CtaqG1+6U
	 KASbkiU1hDv1KEyQtl7pd996evA2X7/hTzIQUNuS0wmOXRfppPukEV/LMBcJr1krLkz6Z
	 wHo9+S6xnW2wcArmS7D0tk6R+sPvHWwwlqpb5PHxr9Aw+QTDncMyKVltFaKPTQHAb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668458;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gxLniJVcv84KIl3jETclqDDsFEER5lQgXH0slda85QE=;
	b=CEzgW9r8sUvU6t8Oof3uf7Wlp/zzgCyI5SLOzGb0t5qi/uI73RVCEjlTsbTrTm672cyI
	 noEFFZ8EXV5xmP4JXX6DsOqxAjFXhNEMrKH1QrL8mYEf0FdAg6jH191WF+rk4+sPC2THV
	 tD2vBnMQfbZBmhuEcYw9nQ8OQa+X1pbyvMEHQ5GwxOJYtdWEBQqTrhkKYrPi4TdJzWWi3
	 Yp5yh4swW4F3Q6BTWz1PbFh6qLFmfCI140xGwYvsVvlatqM394+w//Yj2zUP02foJZmFS
	 +nqPQ8PPd2P2a52VgGBDnkW2bK8DZ004e6B9it31XRkdpbPvNAZeegdsWHvkqmxHnxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYAbKcQQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8B5606A689;
	Mon,  7 Dec 2026 18:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYAbKcQQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4540B1F0093B;
	Mon,  7 Dec 2026 18:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668458;
	bh=gxLniJVcv84KIl3jETclqDDsFEER5lQgXH0slda85QE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nYAbKcQQRrDo5DvLrYDfOkdKGE4N0YEiIWKWiRCVOmJ3glauUWmzC0O+98oUgWKSk
	 dUVAAuhlnqwZZhQGlOWPoEfCUI7tkIu3rTPMDZrCmVSxBmJfNM0eheaN16oBnWruzH
	 npSCXIzsk++H5OFaicytz7vaX82kS9gWlc8HTVszCy9ph8V4w/3VgVQfeiBsaH6vLq
	 Yu8PiH5cviBVjcnhF+U3gh7scBEpVVJ7cGKxIKOlml7wfVC8a2WayaKdeR4waQw1HY
	 APdpQWWywhbHckCdIFQCLrhdxTlawHCA02Ac9hVve2VqvTapSFQ5Gvr9sbxf40N1dp
	 welIb/rLZ+7jQ==
Date: Mon, 7 Dec 2026 10:34:17 -0800
From: Drew Fustini <fustini@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Johan Hedberg <johan.hedberg@gmail.com>,
	Kanak Shilledar <kanak.shilledar@axis.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Thomas Gerner <thomas.gerner@muenchen-mail.de>
Subject: Re: linux-next: manual merge of the bluetooth tree with the thead-dt
 tree
Message-ID: <axb8KURDv8BG_p7-@thelio>
References: <axbH-EbikAWVQaf5@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="ko2zaw6RpKOvmlxw"
Content-Disposition: inline
In-Reply-To: <axbH-EbikAWVQaf5@sirena.org.uk>


--ko2zaw6RpKOvmlxw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:51:36PM +0000, Mark Brown wrote:
> Hi all,
>=20
> Today's linux-next merge of the bluetooth tree got a conflict in:
>=20
>   arch/riscv/boot/dts/thead/th1520-beaglev-ahead.dts
>=20
> between commit:
>=20
>   27da5ff6ffb2f ("riscv: dts: thead: beaglev-ahead: Cleanup with dt-check=
-style")
>=20
> from the thead-dt tree and commit:
>=20
>   c682d192a77e4 ("riscv: dts: thead: Bluetooth: Enable bt on BeagleV-Ahea=
d")
>=20
> from the bluetooth tree.  It is very suprising to see the bluetooth
> tree picking up updates to DTSs.
>=20
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Hi Mark, thanks for fixing this.

Luiz - do you want to drop the dts patch from the bt tree?

I could apply it to thead-dt-for-next with a fixup.

Thanks,
Drew

--ko2zaw6RpKOvmlxw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSy8G7QpEpV9aCf6Lbb7CzD2SixDAUCaxb8IwAKCRDb7CzD2Six
DF9pAP9AOXHFyowkQD+FAr3dYnhYUwpsYktqqytAlVMqUnZD4wEAkm66JYZkmtcb
h+JRBAHd1OYlJzhVpDMS4a+du6Cg/A8=
=CGDu
-----END PGP SIGNATURE-----

--ko2zaw6RpKOvmlxw--
