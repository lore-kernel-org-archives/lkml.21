Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400532;
	b=1JTiRuiBkhaSrK/H//zKxpXGvN8VV4PmuM12U7uaUG6KGCMjkZ7eYXoQ06WmB9L/N6cX
	 4Sa3ujlAG86598I8VyaauwenCZrZtcaTRzHuaizd1fEH2HOptc8iZN81J/c5NJMavCVI5
	 EJn1AMZo8qYCAUvsAXeR3OJqF6yGQHPP4fHldpU2UzWphBmAQjTYq60pgwyYF+pYTMXah
	 HnSB6KctxCnOPxTVthIBBh+Dk9hIZlebFEuj+1qPca8Jn0iTwQDgVhIe8yfKIo2dgpIsg
	 c42WUGvWS28R0vS8ONjPh3g4JxTssH7O275Ya7CpmogDxWsXhCWF82H/gYW9Jf+5dng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400532;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=zD03FkpkANASgtPbLUJvqQvjBla6lbZJBCForYAHocA=;
	b=pM4f+KeY/g3FrE+hHORM0ZkYz1klYIzYZZNcRs0DchE+BG4a/ZKSwEmgHePOZw18U1Ck
	 OO5dF8F2uRl7/LZY2GuKmnfdIJoeRIFbi6IxVgx5PF87aGaMPRv/SyhKCV8YMIAoYPGDG
	 TVMzEjsZO3AAwTuviYMoVU1nCKPNU2tRMEFAbN32X6qE+HRZthKmpzXiGAWz06ryaTfzM
	 yGyBKCcPt3TVpHuaDK8zEGjBChMePOZE8vRDBq7q10zqgYZDCaXeUDWFAPEA4QV9PxRza
	 oikpC5npSLkiwwkHjPzr5oot1R3WynnnXzrv7h1pWmSk8ADDLy62evkmcghD0ISzZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn5G1Usp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0801606A32C;
	Fri,  4 Dec 2026 16:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn5G1Usp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8400B1F000C2;
	Fri,  4 Dec 2026 16:08:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400532;
	bh=zD03FkpkANASgtPbLUJvqQvjBla6lbZJBCForYAHocA=;
	h=Date:From:To:Cc:Subject;
	b=Xn5G1UspINYsxB/J7oJMze4KbzoRPHcf7E+6DC4hvPthkX/O4EHhC+Nt7Dv59WDEr
	 7bqG6Wfc4+KA+yloZNnBqpo5Hzw2lSRQjOtW6e03mGg51a5NmXM9Qr/wn0zTudvL9p
	 fWf3aarvoBwDI2LrZT3fgVlHgqGWZjKbK6y8FG2RDURuwzrLhoxsVpi5tyGUpOXvpz
	 nm2Zf7EIqzhbM/w6GE40efFzYn8OXN5VtiNJV6xdc5wmOnBLIfqTIlxhFcotGDzhbS
	 Rxg3LmOGKIE2W1j5LDEz0i28nEiIaKW/2eBrdwB0uWx6rW/stQgOW+gU61+UmPxQ/u
	 Q5OEV1SPlKCZg==
Date: Fri, 4 Dec 2026 16:08:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg KH <greg@kroah.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the nvmem tree with the char-misc tree
Message-ID: <axLlkKak9xGCiX9q@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="5kBO0MSNvAj4h1G9"
Content-Disposition: inline


--5kBO0MSNvAj4h1G9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the nvmem tree got a conflict in:

  drivers/nvmem/core.c

between commits:

  ed86af5dba81f ("nvmem: don't use devres in subsystem code")
  cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admis=
sion")

=66rom the char-misc tree and commit:

  96139b973a2a5 ("nvmem: don't use devres in subsystem code")

=66rom the nvmem tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/nvmem/core.c
index 1b09f5ee27cae,b5af34e523b67..0000000000000
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@@ -1144,6 -1144,7 +1144,6 @@@ void nvmem_unregister(struct nvmem_devi
  	nvmem_sysfs_remove_compat(nvmem);
  	nvmem_destroy_layout(nvmem);
  	nvmem_sysfs_remove_cells(nvmem);
 -	kfree(ops);
 =20
  	device_unregister(&nvmem->dev);
  }

--5kBO0MSNvAj4h1G9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS5Y8ACgkQJNaLcl1U
h9BPWgf8CTxoayTYqQD+EFlVAPzrY93qXgtg3xmvHAODotPdMBkAdtmpQUIo2bN2
RmG1fyili37o4L335d68BeKfC6mcm6vsXoik4EXPuvRn2uM1T2slnpNs0b8plAPj
UkFz/qjPj+zavxAd80/2O5VyxIw35tE2FaT0nEyPgABP39zSz6V3XVlGNZornen6
po0Tre2ATmYnqjqp0fm/YXmiIrH4M+CXE038V3qOXhmphWWs7kt4xl8oXpQpI9/K
50lsgEwbkJHCkSA4wDPvs5AkPQlNlymS77Eb5a/0aKNrEGnh/+Qhoi/rScTzSESh
c2w+c1fv/5iXVXDR+o8HE1+9NTN8oQ==
=ARrj
-----END PGP SIGNATURE-----

--5kBO0MSNvAj4h1G9--
