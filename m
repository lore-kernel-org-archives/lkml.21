Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661978;
	b=PwpCdh/5F593ulqgfmcQjWZEibfsDQ5ZIkea8xxZKbnCMfh2pK/7hMeGfw3dfjPcClR8
	 0BVk5yuhRDIOQXX45t/H8B/J6u5LV4i99ovDqMdcaTqCTSOIsmIjOHJSiFxsNZ8nhJbds
	 4kL6cSXvnAI3aM7jGqPyDTX5ep0cPKGPR/WyXKUNPGboFLlaSSlWlS0Fjxq04WuUaC5PP
	 jSBM8yY2Y7CMOIFAMjd/1XxXRZx1sxWGIdi6o34J6A4N5dzeJdV6nHqhXIdllzJt/jos5
	 f9em60kYqbz5QMFaNzdTyDTjO94vKoD/SMbTccrPKt0aQST8Z441xyfIFGFbzR4szgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=fx8AGpBq7kYiTkbA9bP6WBhL2MgMi39zpGa83suH21M=;
	b=Z2Xr7iXng9b5Kctf7rNqTBcQLSeSbWnCXQiwvnT9F2PpnY4J1rRMdZJ9agPKZouPl4d1
	 7dzWc2ZczARd7ZUe1fc8yGNMChQWYDVoTqvExDcrranb0d58mxIo1dtn96ZnnXJPmvZSE
	 ims8A0jTCqL1koNgbuUo4VMKWFT2JnfgZaQAUyC7+4EibAVrnoMcx7H0f8OU565+r3rz+
	 LVUp6ToPsWva2+QqaYQNmv4wnV9zIav0PMvy6g1PZMoWlhlqiOCOnFqCrGZBLlwTRAte1
	 3xeE9ZUZPBES47GasPVwUqF2bzug1WpCa9RLlnHKd9PsBVIY2zNb6fcsmrXSDzn529A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiFop4CS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AD2606A33B;
	Mon,  7 Dec 2026 16:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiFop4CS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2CE01F00A13;
	Mon,  7 Dec 2026 16:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661978;
	bh=fx8AGpBq7kYiTkbA9bP6WBhL2MgMi39zpGa83suH21M=;
	h=Date:From:To:Cc:Subject;
	b=DiFop4CSnDfvuw8sZt2+ThMeo06MnBk0o0hSWDF+w1F7dsFsjzCQY2QnwkDEEUInO
	 MQEuOAQSp61tkEcv7V1SgOuSOot1kfC5QUIZaUH0ianHv/s4f4HNFDJ4xZ2/sz6Lkc
	 zPeD9/C2ueqzeevwtGUZ8oU/6Y6efdAWFI/TwJys7y0NHEDJJxkgMRHdLZBrC7aYHF
	 iyUwIwi2MfjJxb2rmUyA79yNwlbJGoqM9fXq+wrNEtfVWhNJ0nSa6tHTB2Y8BD7FBX
	 9jIGsRICiZ7JWcXC9ecta5jbVvwgOPvj6EVPnMtWxpQAUdBstsMTaesJ9oblSfvAgO
	 WTukrs+nif+jA==
Date: Mon, 7 Dec 2026 16:46:14 +0000
From: Mark Brown <broonie@kernel.org>
To: Kishon Vijay Abraham I <kishon@kernel.org>,
	Vinod Koul <vkoul@kernel.org>
Cc: Gary Yang <gary.yang@cixtech.com>, Greg KH <greg@kroah.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Luo Liu <Luo.Liu@cixtech.com>
Subject: linux-next: manual merge of the phy-next tree with the usb tree
Message-ID: <axbi1ge6gQno0xSo@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="NXzjFmhm1D2AFuln"
Content-Disposition: inline


--NXzjFmhm1D2AFuln
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the phy-next tree got a conflict in:

  MAINTAINERS

between commit:

  ad3538e8025b6 ("usb: typec: add CIX Type-C PD controller driver")

=66rom the usb tree and commit:

  804eb94ad72b4 ("dt-bindings: phy: Add CIX Sky1 DP PHY")

=66rom the phy-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 4781dc01b4f12,c689bdf1da89a..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -6602,13 -6537,14 +6617,21 @@@ M:	Satish Kharat <satishkh@cisco.com
  S:	Supported
  F:	drivers/infiniband/hw/usnic/
 =20
+ CIX SKY1 DISPLAYPORT PHY DRIVER
+ M:	Luo Liu <Luo.Liu@cixtech.com>
+ R:	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>
+ L:	linux-phy@lists.infradead.org
+ S:	Maintained
+ F:	Documentation/devicetree/bindings/phy/cix,sky1-dp-phy.yaml
+ F:	drivers/phy/cix/
+=20
 +CIX USB TYPE-C PD CONTROLLER
 +M:	Gary Yang <gary.yang@cixtech.com>
 +L:	linux-usb@vger.kernel.org
 +S:	Maintained
 +F:	Documentation/devicetree/bindings/usb/realtek,rts5453h.yaml
 +F:	drivers/usb/typec/cix_pd.c
 +
  CLANG CONTEXT ANALYSIS
  M:	Marco Elver <elver@google.com>
  R:	Bart Van Assche <bvanassche@acm.org>

--NXzjFmhm1D2AFuln
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW4tUACgkQJNaLcl1U
h9Amngf+P9TaI3knup1igLoZX1VTvG5IWzy4fYBVgKQh+qemJKkZPVg7NwZjf/3i
BkGj+2lFv827IztSQAiTjj8bRVYQsuUlpEu/qokNjhOLfb6t3KHzeGOyJjxdXF5m
JUN+Oqi1cnRAr4qERksd/EErJCDxLNt3cIBEhW0//VRpfxK8QZ1WFQYAAPtUE1bt
11aw+kyyYPCc1LQtpLabbouQdBdeXiHrAN8+ii0KYMYmkkgvQHQN3LwKhIkvGYoB
Syaixa8sE9AxZGdZpG7NzHiVJo/wzds5NczcHArhW3bsmDLCa7QZpfMVnu63Uuk4
mpJE1E9MgCuP2DJehGJ2MkFa5S33mg==
=6M68
-----END PGP SIGNATURE-----

--NXzjFmhm1D2AFuln--
