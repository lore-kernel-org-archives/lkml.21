Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743324;
	b=m7YRO0k5Z630dR0L+ejmCeNc8zNH4rEdPcEQj4/jQFrMH6V/TKbV7Qi3er3rMq/E2tMT
	 WWzBLG7VcOLNaC2loemWl5h71AA8KtD9+JGKjGBMl/IvJsYNVtO5t1LHryr2i/b70vSFQ
	 pWrhrKNS3Iz3Lx49YaP6L38Ew+QNzBhQJywlpeV7uLmIZhcpnh1fclUmc+rGspX6Y6kfY
	 TptZ+0VHJkpKtiroFWJZGsD5VehjhukD66ehS3m2l9HLq/BUiaKwbT5N57ByLcs6XjhC/
	 9LXk9JUzjwUjsVka/QPVNvKEceKdLAHo26IH4sFPtne4G1Wflfm6Rhpz3PUPXDiVJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=EbzS/JJKE4NClFSIYFfWsDtIUERAxO2cGCWuih1/tOs=;
	b=5pIY+ZS2Qln9eMP9EzWbmr27D4cgHBd+ETWlTtBGri4X2t57OZtzw4YbOJ+ka9JBul1M
	 Znn/eNDjNHwGQUuFMXnQhpGxeYwM4uVWQ8cogNzVCKVNZZwaR2ubQzqe+SiJwBAX5kQEl
	 0xe6RYQNh/r8570v2oztSMbLoEbmfEtj7md2vf6nXnpkcfDX5mVH9V9ttaIV9pX/K9x72
	 UpaPeDreHPiP36rS0SsQSffZmE4yvYtC28jvWDGNZayDBOAhwCJIaYjG42YDCChcK64Ky
	 zgpgyx5FyRmjVupfir54hWrbfBOWm5UMRM/HxW9oCdn6gyEVk+lPOLkRQF2cfR2PQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/9DxPc2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08F7606A338;
	Tue,  8 Dec 2026 15:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/9DxPc2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161671F00A04;
	Tue,  8 Dec 2026 15:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743323;
	bh=EbzS/JJKE4NClFSIYFfWsDtIUERAxO2cGCWuih1/tOs=;
	h=Date:From:To:Cc:Subject;
	b=R/9DxPc2OWe+nJMF+wos01KIXZeAxOqj+5yGXOMUNDxhzcBtggLFTcYVXPt0izMTx
	 fF6igqRgr6kv0+hmd8thftV/u1cUojV3DhEnt4vsUDkVKqf1kBjcQYAl5VQaTgWThm
	 s3zVAANsH1hd2W0kw1RX9DIcsW12e85osdAJ/svNAXuzkeg0U5gPavbtvVCDLzJepn
	 6AKVzdGI94C9KDSVAQ4TB0JOBfYR1zVh8iN32rTumNwzcqZhXFiyyPXZ5InWdL8wPd
	 3onP1esA+Vx6tX6we9NRpUoGsPuqFTI10EYXlm3O8Oq8XYgvbVqXAk20r2SO9SWRaa
	 8nMcEjlZZ9WkQ==
Date: Tue, 8 Dec 2026 15:21:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	David Matlack <dmatlack@google.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: linux-next: manual merge of the liveupdate tree with the pci tree
Message-ID: <axgglpA1eMFONd3T@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="FRGzC8c/06t2H1Z9"
Content-Disposition: inline


--FRGzC8c/06t2H1Z9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the liveupdate tree got a conflict in:

  drivers/pci/probe.c

between commit:

  a9bc2749955f8 ("PCI: Free device name when pci_setup_device() fails")

=66rom the pci tree and commit:

  829409039d8fb ("PCI: liveupdate: Track incoming preserved PCI devices")

=66rom the liveupdate tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/pci/probe.c
index adf29201acb9e,222ad696a1581..0000000000000
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@@ -2215,11 -2212,6 +2221,12 @@@ int pci_setup_device(struct pci_dev *de
 =20
  	/* We found a fine healthy device, go go go... */
  	return 0;
 +
 +free_name:
 +	kfree_const(dev->dev.kobj.name);
++	pci_liveupdate_cleanup_device(dev);
 +	pci_release_of_node(dev);
 +	return err;
  }
 =20
  static void pci_configure_mps(struct pci_dev *dev)

--FRGzC8c/06t2H1Z9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsYIJUACgkQJNaLcl1U
h9A0VQf/R4UluBMRA0+6xr0hsj2basvc4kg6BLdMDblUNrmK2/R5H00Nnhzw6v0L
ZCOEk9vjBXiAfMPHzhjUZNuFsZ5HfWdKGoy671Z51BTOo2Jfxkxc5nl9z0KRI750
XmRLc1vyqXwWrJs/YNx9YnNzpr2PdPlGR5IXQp3DxXHzM6dY5YOQV4hP/efhYoRf
e8HjvwzLrOA/Oh0kP063qq93MvFg4nCGIQZZhRktjqq4DnEO5OKeJdVLsYNo1jOt
XiB0A4sZ6p6lE9I5dT/OonWC/WmrqJDnJ6vHdW7Ww5Y4bRMJLTf9KpgOYaksDFUI
wh17+ABJUtVPQpAvuFo/y5KIVi/eUw==
=UndC
-----END PGP SIGNATURE-----

--FRGzC8c/06t2H1Z9--
