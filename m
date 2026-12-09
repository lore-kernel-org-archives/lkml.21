Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824682;
	b=M40q+zFsV3aKpFvNxaFi856hszzAHtPeLRNZ9223uifl2qTBPQbK4P3L20w+15E/opho
	 5saggh4x+a7ljB3fnTnZwLVACy8yzX8w22mGUr3gBGANU/hrRhM2tcksfXWZPtlsgpzmu
	 qG/jgO/j9NaxPA6rSIcokETX+TGqJ3W0jGIy0jcz5yBRkUyKRwj4vyS/o8RoNfXKfj6v5
	 /frzbQtGkroB/rGi86pux6/YeiAuvdynaCiks21JMmjR2dII4gjx8av93vsLQOAHuegMn
	 xJHyV5UnCDlUOXPS9zTSbDvmtWkMBCws0V51at3RWQxaPfQYpyTVdUSGx2fwK852jQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=hIKBWgfQyXvV8SpbaXhD6HAnk6A48wyaEoaNhL4xgNY=;
	b=EQb6vq1nrwoBTyQjoslosTIwMKfHZljJZkqWju994RML5A8oapmWj2nxXCk05gX0Yd3e
	 OmEDdEsWFolKtI/XL6PaZ3weDsqN4ZDJZZb9gZTWUev+ayATnHqWed1AVI0nWGiU4cF+C
	 uCyVbBFOeYC760GrdrTFov5N2A4lcXC0Ouhv6ZfqkXSjeWikH9Q/xMlSZPn6b57NBVmFy
	 lZP1sWMiBURH/yKzkijP7YOEuk1WtZRll7A+X+AvCzZ341Pi8J16oD3Gu1R08ErtDRR3R
	 uzNrkv37TYPo+oioffyXs+cC6qi1a6P2XkMrumrhsws+ArEE23UR/Zs0ECM5pcFYC5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzcLHWgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CE2606A31D;
	Wed,  9 Dec 2026 13:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UzcLHWgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FAF1F0092B;
	Wed,  9 Dec 2026 13:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796824682;
	bh=hIKBWgfQyXvV8SpbaXhD6HAnk6A48wyaEoaNhL4xgNY=;
	h=Date:From:To:Cc:Subject;
	b=UzcLHWgzCXi4SbhOWC+lunEJPhKPeKY8L8IOYjLIH9hhfQ8qVjRCvBPhhrYrgpqnS
	 nSiNATTZk76LJtRZWrDtHACN7zUP+DXyuKjr+uH8ubaG2EaImj6A07wu67AF7fCU/y
	 Yee5qKDW3/hJ3Ypzq11NKCPSI3ROwnqZRDvIi4daGGcV2viRxydH9kynbEe4E+J5nn
	 uIehjHFCURIFwH+lK8vWcUo5YSR0Ny41FUiQyr0K/N8k+lveGlDNENqY5ppLOz95o4
	 KPUo7ght8gigsUNudfMV06urnj+TH6dlu54FBCLPmvcEPMJuGdd8UkQBVjAx7QGLJL
	 9K/JYAZla8nog==
Date: Wed, 9 Dec 2026 13:57:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: ChiYuan Huang <cy_huang@richtek.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Sander Speetjens <sander.speetjens@gmail.com>
Subject: linux-next: manual merge of the hwmon-staging tree with the broadcom
 tree
Message-ID: <axleZrPGJFqDm-fh@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="kQZqt5dDdQnlgtCP"
Content-Disposition: inline


--kQZqt5dDdQnlgtCP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the hwmon-staging tree got a conflict in:

  Documentation/hwmon/index.rst

between commit:

  a2227d693bb80 ("hwmon: add Raspberry Pi PMIC driver")

=66rom the broadcom tree and commit:

  1ab624bcd687f ("hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B")

=66rom the hwmon-staging tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc Documentation/hwmon/index.rst
index 6c8203bcb3996,bfb4c0b198fcb..0000000000000
--- a/Documentation/hwmon/index.rst
+++ b/Documentation/hwmon/index.rst
@@@ -241,7 -244,7 +245,8 @@@ Hardware Monitoring Kernel Driver
     q54sj108a2
     qnap-mcu-hwmon
     raspberrypi-hwmon
 +   raspberrypi-pmic-hwmon
+    rtq2886b
     sbrmi
     sbtsi_temp
     sch5627

--kQZqt5dDdQnlgtCP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZXmUACgkQJNaLcl1U
h9AEmAf/f4YoSEuMFlsHgG1jfAYl8LSHb2VxF1RMKNI09oP2A2QvBec9d51cW+LN
zVElP9tALoTGO+WAWk/vW8BSOY8bcn8VykhSaZK2bQH83VUMu39i61HnFRUgnTZF
L3si//jeVACZ//1FlgateClplyD6WLn+BQOwFaVcgSnf+/ClUH4l1vwlHKl3F8Up
hqa5KHBGiki6OmfIk5FJ4wsov2VF7koLzZ+5oCNtHk/7SHo2kHuj641iq8kC2Vp6
JZkWETiAOu3fFJ7Gz5bqtik1Eh4/6VJAyjDzBWr8TYnQIx5Rhy2RakCfrB2V/lvM
Pp8hiyJ9+X1VR2lmL5pCSQws5TsF2g==
=igu1
-----END PGP SIGNATURE-----

--kQZqt5dDdQnlgtCP--
