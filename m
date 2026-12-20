Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797789765;
	b=KKLJZcVGS6lwjPOJXBpfSSdz6d8kTeGSKUPrwl/u+YAmdy9sWJfgTAjZv3M4iJYZpqJM
	 BlfdZJd3k+A56vLZx3JQWyqGKMgy3UqPrcM7qXFPYMidm1+hV8SUb0CZ2ndDi0yen7fAT
	 wPiQ75w/3llnOMmvDoAKfi410cxWON+u+M1rJzXUDBGQwPsVlag9RTnqsJME5KtBdYN8q
	 3qJkJSMWdCKXSpJyM3A48v4U0+gpP1OYVXFFB0cMDPUjdVVKdxIKgF4xpJfgvl9xtuT9E
	 t2lYqS2QDXQxjS9+oLfelYfvCHrdTjUDHkfuiImVawRiJqHqWkWz7KUTgAJhRwWn3dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789765;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=9pWtznhK30Bb0qc57UkzmvZEcCeQfuefs1wWqiL9Yok=;
	b=V5C9aPt3HU3hYaU8RopczE2kzGHNvF0TaAnNGfHcnr0/m8ai9vpks2Zd4Ins+r+xti7+
	 GPC+gBiw4feiP8WZ3rFYFEyBfhoxOF8A1L744Q9Rm49u6SCxvTB4phAG924dPtRb/jS2q
	 9suhEsubm0TOpYU/s1WOA+mspHv5G+G5k6ZzIcupTk8Kh9MBo3Z6kdPmFLkzbELzZk+E7
	 KUtXTagRDGtqSwIl0hMCRBNq8lAoZRqQDVLMPqmerYte50jaCFElWTpxEuSHDBqqsiMtI
	 iVA7UnBk/Dfua1PYLUa8rK62EkLJPzsasoBMHFTHZko8V5xP2XQ8JCcu3q1TaEXW+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=mPY1lvlp;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575B6606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575B6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=mPY1lvlp
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 67123240101
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:02:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1797789756;
	bh=9pWtznhK30Bb0qc57UkzmvZEcCeQfuefs1wWqiL9Yok=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=mPY1lvlp5vJHSjj2hKC76HIR9ruooMVx0CpintYJozuMT9pr/miiOf4F8syAvHYQj
	 A58NWA7P1857j8oKXMXv/U53GbomJ+0f/4NK+F+sg2+tujNMH1jHZThstXRAizBEDz
	 QqYjISPk03aE33veDCy0g19y/e5K3AhMVvUxbyp7gEA3hTJxx+IwA5glUUeV4puyAw
	 HgSs72a6G3mOVwNVdrBkSc+dNd6Lf15iIwD8WNf2ppsBlHaDKRW9K7S+6cEamGG/M8
	 4YvAs+ZcjnHI3/UEQfzIHZT/Kyq/yG/pSStAZNtpyWb9lRXSsr/8yzk4UqOD5fbYJM
	 WVGuaEEtefY+g==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jsq3v1hf6z9rxL;
	Sun, 20 Dec 2026 19:02:35 +0100 (CET)
Message-ID: <ef6767b8e3cef9d825feaaa33e2c44c82107f5a3.camel@posteo.de>
Subject: Re: linux-next: manual merge of the tty tree with the driver-core
 tree
From: Markus Probst <markus.probst@posteo.de>
To: Danilo Krummrich <dakr@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Greg KH <greg@kroah.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>,  Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, Linux Next Mailing List
 <linux-next@vger.kernel.org>, "Rafael J. Wysocki"	 <rafael@kernel.org>
Date: Sun, 20 Dec 2026 18:02:36 +0000
In-Reply-To: <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org>
References: <axwLU9vcC7BlIzTi@sirena.org.uk>
	 <DNPPLVQ5T61Y.15HGFYJZT0NGA@kernel.org>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-+9fDneHdPiyFB0f42e1g"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-+9fDneHdPiyFB0f42e1g
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-12-20 at 17:43 +0100, Danilo Krummrich wrote:
> On Fri Dec 11, 2026 at 3:40 PM CET, Mark Brown wrote:
> > Hi all,
> >=20
> > Today's linux-next merge of the tty tree got a conflict in:
> >=20
> >   rust/kernel/serdev.rs
> >=20
> > between commit:
> >=20
> >   f8b96c650fa2e ("rust: serdev: remove the unbind() callback")
> >=20
> > from the driver-core tree and commit:
> >=20
> >   055cd1f3e1b7d ("rust: serdev: Simplify callbacks")
> >=20
> > from the tty tree.
> >=20
> > I fixed it up (see below) and can carry the fix as necessary. This
> > is now fixed as far as linux-next is concerned, but any non trivial
> > conflicts should be mentioned to your upstream maintainer when your tre=
e
> > is submitted for merging.  You may also want to consider cooperating
> > with the maintainer of the conflicting tree to minimise any particularl=
y
> > complex conflicts.
>=20
> This resolution seems incorrect, please see below.
>=20
> [...]
>=20
> > diff --combined rust/kernel/serdev.rs
> > index fd998b68b74f3,0cd10dedd171a..0000000000000
> > --- a/rust/kernel/serdev.rs
> > +++ b/rust/kernel/serdev.rs
> > @@@ -81,6 -76,7 +76,6 @@@ unsafe impl<T: Driver> driver::Registra
> >           unsafe {
> >               (*sdrv.get()).driver.name =3D name.as_char_ptr();
> >               (*sdrv.get()).probe =3D Some(Self::probe_callback);
> >  -            (*sdrv.get()).remove =3D Some(Self::remove_callback);
> >               (*sdrv.get()).driver.of_match_table =3D of_table;
> >               (*sdrv.get()).driver.acpi_match_table =3D acpi_table;
> >           }
>=20
> [...]
>=20
> >  -    extern "C" fn remove_callback(sdev: *mut bindings::serdev_device)=
 {
> >  -        // SAFETY: The serial device bus only ever calls the remove c=
allback with a valid pointer
> >  -        // to a `struct serdev_device`.
> >  -        //
> >  -        // INVARIANT: `sdev` is valid for the duration of `remove_cal=
lback()`.
> >  -        let sdev =3D unsafe { &*sdev.cast::<Device<device::CoreIntern=
al<'_>>>() };
> >  -
> >  -        // SAFETY: `remove_callback` is only ever called after a succ=
essful call to
> >  -        // `probe_callback`, hence it's guaranteed that `Device::set_=
drvdata()` has been called
> >  -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
> >  -        let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<=
PrivateData<'_, T>>() };
> >  -
> >  -        T::unbind(sdev, private_data.driver_data());
> >  -
> >  -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointe=
r to `serdev_device`.
> >  -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
> >  -    }
>=20
> I think the correct resolution is to retain Self::remove_callback, so the
> resolution I came up with is:
>=20
> diff --cc rust/kernel/serdev.rs
> index fd998b68b74f,0cd10dedd171..c60a2e9d4738
> --- a/rust/kernel/serdev.rs
> +++ b/rust/kernel/serdev.rs
> @@@ -209,6 -172,24 +172,11 @@@ impl<T: Driver> Adapter<T>
>           })
>       }
>=20
> +     extern "C" fn remove_callback(sdev: *mut bindings::serdev_device) {
>  -        // SAFETY: The serial device bus only ever calls the remove cal=
lback with a valid pointer
>  -        // to a `struct serdev_device`.
>  -        //
>  -        // INVARIANT: `sdev` is valid for the duration of `remove_callb=
ack()`.
>  -        let sdev =3D unsafe { &*sdev.cast::<Device<device::CoreInternal=
<'_>>>() };
>  -
>  -        // SAFETY: `remove_callback` is only ever called after a succes=
sful call to
>  -        // `probe_callback`, hence it's guaranteed that `Device::set_dr=
vdata()` has been called
>  -        // and stored a `Pin<KBox<PrivateData<'_, T>>>`.
>  -        let private_data =3D unsafe { sdev.as_ref().drvdata_borrow::<Pr=
ivateData<'_, T>>() };
>  -
>  -        T::unbind(sdev, private_data.driver_data());
>  -
>  -        // SAFETY: `sdev.as_raw()` is guaranteed to be a valid pointer =
to `serdev_device`.
>  -        unsafe { bindings::serdev_device_pause_rx(sdev.as_raw()) };
> ++        // SAFETY: `sdev` is guaranteed to be a valid pointer to `serde=
v_device`.
> ++        unsafe { bindings::serdev_device_pause_rx(sdev) };
> +     }
> +
>       extern "C" fn receive_buf_callback(
>           sdev: *mut bindings::serdev_device,
>           buf: *const u8,

Good catch. The `remove_callback` with the call to
`serdev_device_pause_rx` is indeed still required.

Reviewed-by: Markus Probst <markus.probst@posteo.de>

Thanks
- Markus Probst



--=-+9fDneHdPiyFB0f42e1g
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsoGDIbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSSdwP/RU2903bitnIm+jmNre2
Zedk/ejiI0t9FK56FkvekBeWHfwwVL8cURNKqQkhF+EMUUyYTMpBulBFGjrQirRS
oLvcEhB5QUhvulaH6JYstugEnYXBi1SPv5JvMWKLufQYARuJ5RxcKTiPI4rEyd3z
LsZtroo4tCLq+UFUqEKjYSEtSFbSZBZ4yNi4lZOFtXSGeqfeZIMFAnXCpi0ToqOK
RAdBx0rcHO4VX2SWGue1dvSUeChexYw8KiC0cG+aNiZNakBbMc/m8A1coRrilhrA
qr8PNXATBpGPoEEZqKOUhcG/zcnxmGqoBCIRuIdeI43UdupOnJlLCSDSI+whmz+p
ANH59Y3wIUSLbFTWy2Fs+kSO90OFItU5LQln3EGFXbbx7NYC/mTrOsC0AYQ4nDsL
ru8GurjRP8k03iWylrLY1vz/TUClm/qUX96/c7k/6KN8t6uT9ZQmEbVqKUTVVSV1
onGG3uFkl7QTLURsjt1U7Qn7BySiHIzQuWiD/CGE+Idz8cV7e2RL8fWDvTH4MCnd
zTVD3+xDRZ9Lvd0aE7cuNoVTbr1fxqExSiwdDGbdjUy2SkaHwX2Ow9uBSu6naPR2
oLBZw364lxg512+Rsw/kzNhpAdkWOs8nqI87HDRaHSmmBu+wPnQchoOMX29EMAdp
iZ8PHEEwGkRNQa35k7u1z201
=2CUI
-----END PGP SIGNATURE-----

--=-+9fDneHdPiyFB0f42e1g--
