Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343851;
	b=nMsNnnzu17IT2j0mMn3JpvQG+TqztmyAAGsPj5LSiHYN3DCbg854GnzDXzBU7s8g3nXk
	 dEAZCA1gPch1WRYiycxf3sgKfqlRQoBsEjgvLRMZQddDvRaEeJlF16ZLevZNKC7JvYKZa
	 zab2BgozMW7aLRHqvH1lozFQG1KrF2xTfGDObO+HIJdE/ApmME6aCOICBjWsqVP9SA8cI
	 QX9W36i7Av1wDu+IaN6GmrHPGgWoiN1+SDpvqJfwmArrdqiDy1f5g8pa46ZHyH7fRcLxp
	 F/Cfa8RwsUHkDOJTpY5rmqmWSYmHpL7v91ZtZXNEVArBe+WlDNtHXBpdI4iHTV3+06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343851;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=UgC7Ac1dvwef4qMNjmjYqNBSRlHQzklQTdhKbT1qBKY=;
	b=MWoJUG6cj1olaYZG2i8b9SmpE4RiWCg7N7O/3YkvHPXy96Oudjd2nY0fslGs+KvGbnm+
	 G010DNK+Ahduk7PlFKqj/w0vd1s3x0qROZxY6Qu557LRTIlFC0la/NcT8Y/F0bH0y41Me
	 B/p2IR7ZH44yJ+gEq9ezzZjGG0GT2cCe9cJ4doZyO2ciEflQI/ErlRPqHEZBiuhjgkrQD
	 /Fd+56FUQe3r09xHVo8/rxeHtXMblhuVzXC94G4ZGTdmjW0Dl4gcZkZxuao7KaHGu86mu
	 DvfIR4FZd2uBv67SdSW1jOvC+yvuegqrAGepKA9ZfSYca1yrtG6/PmXp8ghORou8XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0bxIVxZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BCF606A31D;
	Tue, 15 Dec 2026 14:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0bxIVxZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1EE91F00936;
	Tue, 15 Dec 2026 14:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343851;
	bh=UgC7Ac1dvwef4qMNjmjYqNBSRlHQzklQTdhKbT1qBKY=;
	h=Date:From:To:Cc:Subject;
	b=E0bxIVxZWaMW4XyjlsVaPxd3Ya9wqDC1UL//r0NQaxLz3I5shYuuuS4vuqeQEhG4j
	 w14aCNgRPMpJPVK/kDjWdceoc2teTDbNSEh9uYnIU0juEYCx0x7IVAGN+b/0iyIOeU
	 nTcNtYtV7UWo8ssomychkZ100sfH0s4XVmfR357kMoWpLJsNQ0lCEFnk9Tsy29Yx1N
	 2O92bQSuQxmhc5sWB1E2phIeFmE0fcpV+Z2u9DS8X+Nn4FEFgpVWkNIfovdulgyJMy
	 VFJrcBruluTTWrCghdh0N+TpH6TFZ0xAjy2YWTSoab4SoZjglCAii83n8TW0SznZVN
	 65twgrm960wWQ==
Date: Tue, 15 Dec 2026 14:10:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>, Arnd Bergmann <arnd@arndb.de>
Cc: Dinh Nguyen <dinguyen@kernel.org>,
	Hang Suan Wang <hang.suan.wang@altera.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: linux-next: manual merge of the char-misc tree with the scmi tree
Message-ID: <ayFKZwM0qZipfsL2@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Ton7yeTLBxavR/PE"
Content-Disposition: inline


--Ton7yeTLBxavR/PE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the char-misc tree got a conflict in:

  drivers/firmware/Makefile

between commit:

  49c49ca0c4d02 ("firmware: arm: Group interface drivers under arm/")

=66rom the scmi tree and commit:

  582960514c4db ("firmware: socfpga-fcs: add Altera SoCFPGA FCS driver with=
 SDOS feature")

=66rom the char-misc tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/firmware/Makefile
index 926855c83f3f5,d52cb48c9f386..0000000000000
--- a/drivers/firmware/Makefile
+++ b/drivers/firmware/Makefile
@@@ -2,6 -2,11 +2,8 @@@
  #
  # Makefile for the linux kernel.
  #
+ obj-$(CONFIG_ALTERA_SOCFPGA_FCS) +=3D altera-fcs.o
+ altera-fcs-y :=3D socfpga-fcs.o socfpga-fcs-core.o
 -obj-$(CONFIG_ARM_SCPI_PROTOCOL)	+=3D arm_scpi.o
 -obj-$(CONFIG_ARM_SDE_INTERFACE)	+=3D arm_sdei.o
 -obj-$(CONFIG_ARM_SDEI_NMI)	+=3D arm_sdei_nmi.o
  obj-$(CONFIG_DMI)		+=3D dmi_scan.o
  obj-$(CONFIG_DMI_SYSFS)		+=3D dmi-sysfs.o
  obj-$(CONFIG_EDD)		+=3D edd.o

--Ton7yeTLBxavR/PE
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshSmYACgkQJNaLcl1U
h9DPaAf/UlgE6wWfPX6g3g6NO7MAlIWhQoXyDBMH24MAPQRNTuT3UddaxJnLIjMk
fHe2FDSsWKSpyqxNZ6c3rhtlHW8Rg9TT+y98FzruwgY3Pvj52qaOB8lpIVTVuzIA
ZWPmcPj2T/4wSfgqUIYhL/ORoFSEJsXdh5YfOtcdFPi4sX+6byn7u22NM3cz5GnE
dKncomNCp/2iqrBOy9QaO5BQmf1i2ES7DIALihpSklnuhhlY1i4IRneO60Dc8zpb
fOC4uxSO52FR4hluasHtoH1BOFfgtjU+Q0DdfJ8ZHJzcmskh1NSWSr5UVaK7B+fu
Skpv3ElOvIG1rj/ZUZjBVZ1FlBphSQ==
=O9Dp
-----END PGP SIGNATURE-----

--Ton7yeTLBxavR/PE--
