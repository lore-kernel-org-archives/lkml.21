Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400251;
	b=3qsiaQi5FA7cNeUIxf8gWI0SgGvixkreXKSQh3eLyuBkqXtDPbO/ar2X8toJimNd2ye7
	 1NxzuxLl2l13oZorvnmlOvvsyqxvSPseq5O6spxVNtExICDv5Az78Rm4MGN5z8cZBWqa1
	 fPcFoLEn6mReTLZDieblyRCwO+SZ+gLI+Is1E/x4Brc1PuCtLbmL08rOuXN+tmxwKxXGj
	 rDmNZyJ+u8hBO4BjBrtzPV55YC592vPoGpuK+phmXkJG9NAkiTYQByjhJYYC3Y008GtqQ
	 yayIsx5JBVGB5hiP/OECwVFApm5ffAT+T289pxMaJmCiImaTGf9zDS/Yp25FxDQ8uGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400251;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=0nLtDLgOS+wAUMQo98EStIUcs7AflLNP8f9XrG2MrJg=;
	b=mQ1ogEmbZcJ/l41rzfxGyra8l7g/rSA6PGGZEci0NylHW1Z2S2ztJkdHc7laDPAPe6GK
	 fB4sdBIyFxBC0szjsr+Xu61BVi3U49dBYgq7Q0+ICrX4E44fhcbeDMzSbVxeg1767miqa
	 v14kRfF++MJi0qR8Q92hZf+tU7kLd/7QyaZG8Ov8PoWJqKugiNLO0k4289ysbP0Iwhb84
	 Q3vlCG8ROu47wzThSC5mxJ9cCVMjiGcNesLy376dFery4v+mKEFJngmP//LpCPFyp0U09
	 yTz95896psYXKjlERer67bibihrSMLrjEvTqMCYqwr/oXitCZRcoMWvoIZH2QP7e9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScV+qMGF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D18606A32C;
	Fri,  4 Dec 2026 16:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ScV+qMGF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B17A1F0092C;
	Fri,  4 Dec 2026 16:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400251;
	bh=0nLtDLgOS+wAUMQo98EStIUcs7AflLNP8f9XrG2MrJg=;
	h=Date:From:To:Cc:Subject;
	b=ScV+qMGF5NN55kz9vtrboldNvQgj63hpvIMN0qm6EsFiACTtZzgYJ/Vn/R3DtGPR+
	 s4EbC3a34I6y2ohL0DnPTPF7ZunIPID0tFTDX0RCteb3cgzQYqjl+yeTit3Fs47QvO
	 wy+MaO60CmmeKkEcRkG/plKoqJSWrRg26bjIVt/Scnz+eeHZ/apH/i+AAXEhpGPe0r
	 ex86IUdhIBxApiAlx44QkK2+V6sjgwrgcT93/4Eo+fCbV2N9zEPXoToElSH0JosOp1
	 2GaS4JhxbMPDI2myhpI4sxzKuO7fchl+632g4ZiLT2468UQsTrieiNQE9fOmUndxcw
	 CWYPxIiPiR23g==
Date: Fri, 4 Dec 2026 16:04:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>, Arnd Bergmann <arnd@arndb.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: linux-next: manual merge of the char-misc tree with the
 char-misc.current tree
Message-ID: <axLkdm9ApyCL0Rfd@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="gOXByKv0euSJdWiq"
Content-Disposition: inline


--gOXByKv0euSJdWiq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the char-misc tree got a conflict in:

  drivers/nvmem/core.c

between commit:

  cd6984bf99b34 ("nvmem: exclude disconnected providers from callback admis=
sion")

=66rom the char-misc.current tree and commit:

  ed86af5dba81f ("nvmem: don't use devres in subsystem code")

=66rom the char-misc tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/nvmem/core.c
index fe9b8a3a5ea02,cce0348650852..0000000000000
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@@ -1115,6 -1113,8 +1143,7 @@@ void nvmem_unregister(struct nvmem_devi
 =20
  	nvmem_sysfs_remove_compat(nvmem);
  	nvmem_destroy_layout(nvmem);
+ 	nvmem_sysfs_remove_cells(nvmem);
 -	kfree(ops);
 =20
  	device_unregister(&nvmem->dev);
  }

--gOXByKv0euSJdWiq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS5HYACgkQJNaLcl1U
h9D0hQf/c5YG0JT5cwX1Vxg4ilAlvaaVUmpLw87yNTjn6IoB13pAmV4WCrtGktFO
F34TTXENSw2+hGfVWuMHwJMi6w9HLbS5OYm68Igg7YMxAvl6EfM/Pa0X8XsEK8GR
Pe236+8uDbxa5LGzOqKrsoXYOmZDo8b7JVlP1Q+UwN3Eo0E73I3Ta2AH+6874lF8
tTXugowO85W5vagptyG61fcMRs7z89/R+KJcoV6LUwZLv3qBlKJYPjr9BtWj0AHm
fS9vC+uy6NRrPLBLTTxHRyopIkjsHmGCmul/sxKEJOC3RTlacvpw4DxGwuWb81xL
vXFoyW9JIed0gCtE1JWUMXVvgwZs/Q==
=SNDu
-----END PGP SIGNATURE-----

--gOXByKv0euSJdWiq--
