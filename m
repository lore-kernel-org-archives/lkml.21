Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662006;
	b=1Fb8TjUTRKmmUd1qcO3OVIpmKZzaWyAQOj7PYc35eGHPq3VBZlPEqLurbivuYmebdXMI
	 PqTcT5ek8tQOCaxrL5UTACotabpSDZwCPWXtY5S86HD2mO1AsHv2E2un3P45PQPPg4wCw
	 urlAAslU+X7GmIcIpDysbiOIJfSlvhlF++AMX0gkBDnKrLky1PZNmdsKMGS280TggKDyO
	 cDMN7i5Hm0lPs1ftwsHX6xaigvJlrR0S9U2tcAlCA3/iGQlJoxM6MoXeE/Kfy1EhklLXK
	 Pgk2cem/ptmIu6jAcwP0A4qBWFou9Fl9MOF7EkHWXR5Cc0NvfAHUEGWBCTh/efUasVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662006;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=RAr5QWHLvPpZnHrLgftgYXsv0WfSUaDBZCaAS2T7CuE=;
	b=QXUW53J0XbE4igbA4aCIW/mjNlvKiJGjwxJlhpQqnMXEmvcRzMfMD9mQ4A/IsntyVISU
	 FmsTGN+ssfuky7s66Lq4NyGMXR31x4gS+TAghD0QG4VKoA9p4PBmPQ61Ba9A62GLMHUNG
	 SYnKLTh4Bbcd7jCIwNvpub4+FuIiClrPk7xSzIWVCGaS4MMM9q0FcCAWcfv+O96CZNtS7
	 0eCPmNHkVlCvLuLESvER4lcTZTVOG/jNkfxWc/zurv6RU3xpYIG38hHtURwadGhTZ4i/b
	 widE2MnxjbjOXZiXE64Um2deClpc8U4p3dHzxeSV40vLS2FR3InXggIgQpV1Na71NGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDHurfph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F105606A31D;
	Mon,  7 Dec 2026 16:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nDHurfph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631B11F0093B;
	Mon,  7 Dec 2026 16:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662006;
	bh=RAr5QWHLvPpZnHrLgftgYXsv0WfSUaDBZCaAS2T7CuE=;
	h=Date:From:To:Cc:Subject;
	b=nDHurfphkh/+1kMS3eck/SLxBbKhRPxcGy4Iwz9lIxsn3c012OAHMd5phEnuCyRZV
	 Ig2gAeYBDoRj8ws3NX2d5ogHt7Wk08fbzUe1sgZXWcccHC8IjvKaM/B3dIBMyJGLCC
	 P3b6A8peH+9+p8aQnzVmuce6zIY5YD5WWlAkSP4xjibAsFthnwGjzwMqz4YCwiFA/v
	 ECzNGhAvek03jxm59GpTe9AhNEEpf6xNwxxXYAjTRKUpMkCH4d5wjSK8O56dKVQejV
	 rmAy5ToRH3A12JtSgEJgNUDec1WtY0dRpSE9lOnQAI6tE/m6343fe8jhHPf3C8WJ9C
	 OsuhsiQ0Okrzg==
Date: Mon, 7 Dec 2026 16:46:41 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Andy Gross <agross@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
	Elson Serrao <elson.serrao@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the usb tree with the qcom tree
Message-ID: <axbi8Z2liwL0t9Y9@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="D8QbA9yf9pA0WpUA"
Content-Disposition: inline


--D8QbA9yf9pA0WpUA
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the usb tree got a conflict in:

  Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml

between commits:

  931e632655ccd ("dt-bindings: soc: qcom: eud: Add per-path child nodes for=
 UTMI routing")
  b990e0cc9a29d ("dt-bindings: soc: qcom: eud: add the QCM2290 EUD")

=66rom the qcom tree and commit:

  7db55c8bd5424 ("dt-bindings: soc: qcom: eud: Add per-path child nodes for=
 UTMI routing")

=66rom the usb tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
index 9158d04621c3d,90dc104e44750..0000000000000
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,eud.yaml
@@@ -145,19 -133,6 +145,18 @@@ allOf
        properties:
          ports: false
 =20
- allOf:
 +  - if:
 +      properties:
 +        compatible:
 +          contains:
 +            const: qcom,qcm2290-eud
 +    then:
 +      required:
 +        - qcom,tcsr-reg
 +    else:
 +      properties:
 +        qcom,tcsr-reg: false
 +
  additionalProperties: false
 =20
  examples:

--D8QbA9yf9pA0WpUA
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW4vEACgkQJNaLcl1U
h9DlDgf+NNNqq8BF7I0gBiooI/4522ntxFr5IB/ZhgYVADYjiSucekH6ORnjbkmG
nhvH6bij0kV6zoq9j27652d7evbumGp7lfB3+uBlKP4iZwnswIDqMVABqFr+bhw5
gx1VY9u42unAtZx2Am4tmaLBJQQp74HBYKV8LB87vMmL87cHPGcyw5K5IUUU5J7e
n/cP2KhEnGqhCGCG1HEBx/gELmb/erTluWHzgjuVeRC73dX+JugxNzdgeMwL3v0K
WPXeMuC483p0KNuwnL2A295LSdY+2XT23ef6vALynddG+W1G67IV5Su0M+tmA8M8
heL57FqfIHOrqNbCTXWL7ZevlkY/uw==
=DbWe
-----END PGP SIGNATURE-----

--D8QbA9yf9pA0WpUA--
