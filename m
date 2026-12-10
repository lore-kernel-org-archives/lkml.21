Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927250;
	b=a77Xc7TM3nK71X9zwqacd7/iqWROZ9allFekIcx/JEpGVgY4VaeepLhL88MRpBv5DQn0
	 ToHKGnEIsjuMiDji44ybzcR5mrIvGlrk8K87nyqCqugPvv4Tat5J1KuIX1nKFZl9UUqfN
	 42785c7rbTqbh81bt001wccjUxnhtmGxezao5avmT20Zfvw2ovQv7RVc6MZdXuIHCJTHy
	 LHxiSx1tTygxsyDLLaMxso+2j5izOffvrmVYgrO1GJS4eqnfbfxvxV0oZJ0HtQ2nIEB2X
	 OdosP1TTeRTT40PlDe+vdLCer+tkKHb6HVbRPUcZsRQ8eHmLq7dybnIJFa6/5qwS+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927250;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YcqKKJuW7NlDqbNhvkZu4PGhfBRJtui5Mpyta7ZWNN8=;
	b=O4G21EPl8Pxzm0nHvcRfkh15BRKVfpZSw0k7/Zgl1WSWQr5wabWbNGb2pv+KaqXxE+CA
	 wL1mRMjYUwx4KvtZAUx+k3sL9e9KbizPC0ZI4IW5x4EWW+aCicwjXunluD3binCwIqDXO
	 3xmIgESKO992jVpUY9qwGVcjJegsVbtJ2yfvvNkst/sDcXLVzjDwoyl+6NboobeW5LR4i
	 Xw8GyVUYtBG/s5TWrq6CHZkJPnNCR5udhewz0fkQ1n7vFk5k3ltvGLYMB5C9XpFmPEJFy
	 15CB5bGiczOZaoywq/1zuYiD6vgRwSWTHP/LY+CtGELsu4SAjVkIlAM2CHn1z/0p8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl2h1gT+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1F7606A31D;
	Thu, 10 Dec 2026 18:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nl2h1gT+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846C01F0092B;
	Thu, 10 Dec 2026 18:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927250;
	bh=YcqKKJuW7NlDqbNhvkZu4PGhfBRJtui5Mpyta7ZWNN8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nl2h1gT+uVkjXYurCnAiU/QdCyb/RnPJAxlcnbvnuXlkChkf//TZfqGcd7kEps7kr
	 nALGpfakIWgmXLzLKxM+6UWrRzfRWkB3DOFpr+d2xvSEKXuCZH1SzvikJ4C1rd0AMd
	 d8x/nr2InwhfBLI2q+XoU/C4D7phA0lundzF9HrKDsq0Ck0wrL3wUui47Zp4ZS7p1U
	 xRduoOMiFAFFFRECNCBOEav28PkAV6C2FtEhLvinbR8zEyCtT128c2s7sxqHTqh94o
	 gdi8yVCwKAkB6pFLogLmQXeBCUDS8Og03ZiXtg1OMwg6APwosdG/zkFiORjVDrt4eZ
	 iM5TewzO+IqPw==
Date: Thu, 10 Dec 2026 18:27:26 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jun Chang <jun.chang@metanoia-comm.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
Message-ID: <20261210-broadside-payee-79b049055a91@spud>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-uncut-elevator-f482e135e013@spud>
 <20261209-hamstring-manlike-053fd78f18ec@spud>
 <NBwKo2cxRFWWqWk2jeqYhA@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="1dtOGGUAtESni84c"
Content-Disposition: inline
In-Reply-To: <NBwKo2cxRFWWqWk2jeqYhA@bootlin.com>

--1dtOGGUAtESni84c
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 09:38:12AM +0100, Beno=EEt Monin wrote:
> On Wednesday, 9 December 2026 at 19:02:45 CET, Conor Dooley wrote:
> > On Wed, Dec 09, 2026 at 06:00:12PM +0000, Conor Dooley wrote:
> > > On Wed, Dec 09, 2026 at 04:28:50PM +0100, Beno=EEt Monin wrote:
> > > > Document the reset block found in the Metanoia MT2824 SoC.
> > > >=20
> > > > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > > Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> > > > ---
> > > >  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++=
++++++++++++
> > > >  1 file changed, 40 insertions(+)
> > > >=20
> > > > diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt282=
4-reset.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-rese=
t.yaml
> > > > new file mode 100644
> > > > index 000000000000..a1cbc0829927
> > > > --- /dev/null
> > > > +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset=
=2Eyaml
> > > > @@ -0,0 +1,40 @@
> > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > +%YAML 1.2
> > > > +---
> > > > +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yam=
l#
> > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > +
> > > > +title: Metanoia Reset Controller
> > > > +
> > > > +maintainers:
> > > > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > > > +
> > > > +description: |
> > > > +  The Metanoia MT2824 reset controller provides two reset function=
s:
> > > > +  a system reset request, used to reboot the SoC, and the individu=
al
> > > > +  reset lines of the on-chip controllers.
> > > > +
> > > > +properties:
> > > > +  compatible:
> > > > +    const: metanoia,mt2824-reset
> > > > +
> > > > +  reg:
> > > > +    maxItems: 1
> > > > +
> > > > +  "#reset-cells":
> > > > +    const: 1
> > > > +
> > > > +required:
> > > > +  - compatible
> > > > +  - reg
> > > > +  - "#reset-cells"
> > > > +
> > > > +additionalProperties: false
> > > > +
> > > > +examples:
> > > > +  - |
> > > > +    reset-controller@10000000 {
> > > > +        compatible =3D "metanoia,mt2824-reset";
> > > > +        reg =3D <0x10000000 0x20>;
> > >=20
> > > Suspect region size. Please provide a relatively clean soc dts where I
> > > can see this in use, that demonstrates that this should not actual be=
 a
> > > syscon.
> >=20
> > I found one myself, but it's not exactly conclusive.. I assume that
> > there isn't going to be $something-else at 0x1...24?
> >=20
> Yes, there is nothing at 0x10000024. The range of the RST block is only 0=
x20
> bytes. The next block in the memory map starts at 0x10010000.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

>=20
> > >=20
> > > Thanks,
> > > Conor.
> > >=20
> > > > +        #reset-cells =3D <1>;
> > > > +    };
> > > >=20
> >=20
> >=20
> >=20
>=20
>=20
> Best regards,
> --=20
> Beno=EEt Monin, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>=20
>=20
>=20

--1dtOGGUAtESni84c
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxrvDgAKCRB4tDGHoIJi
0kExAP9OdkINQQhI2oCEI5bs1cDN9yXMXMlSkEWxQkXJy5kXuQEAkqyXqWrZlxZM
kQDwY9WFC2jAIPCQkzgXsFfOk1fZAgI=
=tgF8
-----END PGP SIGNATURE-----

--1dtOGGUAtESni84c--
