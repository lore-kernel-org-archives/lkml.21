Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839369;
	b=wGfOTMMC3hecztJ5iHYq2j+AxYf1TIfUfv2nfYGVZyTuqwlSy2JECKyIz73TRSkfHFIL
	 KrFVrqULWYLdJelrNGW2SXuSM4Iw3RrRplOLHe5Z9R1oVU4VfeVoi5Yh3IghzDSL4QLpl
	 Xw3RhmyFGh2XswT7+4ROYU4YPad5rbvXwLnoBNEuoEz4TdD7IQLhlk0yY3B1aZPVV7dL6
	 HTawggUGXy+jg92sMC636OgLZtBVWanOQr4wDqmLTnxDuJRTuzM/Fh/lhZ5PANp8U4ReU
	 1tLnoZeAi33pPgPHTeWwiL8B0SNCndRJ/zuZ7oxc8VEqBjucX8FHSr4yETO1fto4x7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nOh13TaNgj2aaitB8xJvueegCYUqxAf5OW98sigUslE=;
	b=NBI8iy0jsd+Mhuv8iUH1csHvG/pWJUeheaBNBFtEEZqbem24fxaHFB3vDf4fZcQnUNPU
	 /5rl9P+JG4Bs6mpONOHbqyyssenyUFd1CFNyMCpdZx08A3kSRMNELdpokzbJQYruG/+SP
	 Silb0PvLlz2zVWTvGvzhfWK3JQI14lTyQop6u7pY7bb7BIZvhTbUv2QspKP0dTh9X6bzi
	 tYCC8L/4y3nklG+YcZYUgdBF65sTn2/XXJzL+aFDsmuglC45xJDYMv9ey0XoTqBGl1Z/F
	 i/h9IKnu6NGtzxes9xlpAxCNZ7llaPqlFYlzZNvg74XNn8jpmHGX3KOpqffh6Nd2Jyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGmH1BkR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CC0606A31D;
	Wed,  9 Dec 2026 18:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGmH1BkR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413391F00936;
	Wed,  9 Dec 2026 18:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839369;
	bh=nOh13TaNgj2aaitB8xJvueegCYUqxAf5OW98sigUslE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NGmH1BkRZYGdjl0RL62BXoGjgoyrpD8+HK5YZSG4nJFwkIWBvoExPYvadWDRezr5p
	 6VN+vIV0sofi03c2nKVGIel8I9l1TnrH8DEgt0TR1GWqV4Nrn4pdOARgQ+6ZBka5QT
	 7O4JX8xrN3PqDXqAgOfqeeS1j7z14z77d0mlwJyK/xPcLWwhvnCH40AKMRMwtE6CeL
	 SdgIbuKWihtc3LdvVhcq1Q2rRAqymDQvvcs9YAcxB72T9sn8oa4yuHUPeDZknAUjwP
	 QaSTkdb9am0lC3UrqztkCnnVP68PpIMxj3H4dPf7r5t7Mu0XFFPpvQ6mEIVwZHgzOy
	 Lyh0t9sM7f7YA==
Date: Wed, 9 Dec 2026 18:02:45 +0000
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
Message-ID: <20261209-hamstring-manlike-053fd78f18ec@spud>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
 <20261209-uncut-elevator-f482e135e013@spud>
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
	protocol="application/pgp-signature"; boundary="/rcGmSoRW4/LVE4Y"
Content-Disposition: inline
In-Reply-To: <20261209-uncut-elevator-f482e135e013@spud>

--/rcGmSoRW4/LVE4Y
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 06:00:12PM +0000, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 04:28:50PM +0100, Beno=EEt Monin wrote:
> > Document the reset block found in the Metanoia MT2824 SoC.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++++=
++++++++
> >  1 file changed, 40 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-re=
set.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.ya=
ml
> > new file mode 100644
> > index 000000000000..a1cbc0829927
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> > @@ -0,0 +1,40 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Metanoia Reset Controller
> > +
> > +maintainers:
> > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > +
> > +description: |
> > +  The Metanoia MT2824 reset controller provides two reset functions:
> > +  a system reset request, used to reboot the SoC, and the individual
> > +  reset lines of the on-chip controllers.
> > +
> > +properties:
> > +  compatible:
> > +    const: metanoia,mt2824-reset
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  "#reset-cells":
> > +    const: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - "#reset-cells"
> > +
> > +additionalProperties: false
> > +
> > +examples:
> > +  - |
> > +    reset-controller@10000000 {
> > +        compatible =3D "metanoia,mt2824-reset";
> > +        reg =3D <0x10000000 0x20>;
>=20
> Suspect region size. Please provide a relatively clean soc dts where I
> can see this in use, that demonstrates that this should not actual be a
> syscon.

I found one myself, but it's not exactly conclusive.. I assume that
there isn't going to be $something-else at 0x1...24?

>=20
> Thanks,
> Conor.
>=20
> > +        #reset-cells =3D <1>;
> > +    };
> >=20
> > --=20
> > 2.56.1
> >=20



--/rcGmSoRW4/LVE4Y
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmXxQAKCRB4tDGHoIJi
0kumAQC1tx30MDSThRVV3sNU0vk+W/5T2IDsysPzl62tqq2QoAEAhZPxKvJcjHqp
2Ech9lBzCPATI0LjRjHkXkpLrI6KbAI=
=xVBC
-----END PGP SIGNATURE-----

--/rcGmSoRW4/LVE4Y--
