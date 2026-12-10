Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891906;
	b=l6x5lVTCXTfzsjhXCM5RTbT6h55MX/h9Gx4aVjbFhG8nrVlvb84TkhD4G5cyMy13lW0S
	 xEA3qsKHzM1l2dzklEaPn3JTX19rHjxDtUUn3Af9uqoJD5AJj5cvdW5gpAWHf6/6g70AR
	 IUwA6UWdJahSjK0OL4lWtYccGul3pfFMkNNFT1yVgVSfXPqGSL5U4i5K4KRQq/eLFHXVd
	 kPdZz44EnV1Nlqtd00CUfJMMHOV9La0rQK7GjknkA+0VPHFqxhtGd4dhZsY3g64M27xxI
	 J9lQdLMVWzAIHTt6QE4VIFqkvKJPI5jSytvSfj5ojo+jOv8vpSmkXuXkweG9SjAnIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891906;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=ZHXjmq89DYR2zfotOz4zrqpbUnj9C3CP4hGWQtB1Gf4=;
	b=HahwfWxCn3xefOf3mTb8bheYV5n4cuu9XX5bSznTZ0xgzAoTjSO14FEBaqmnkjrNzGbu
	 uVeNwDvIr912K92p+ViI5tAKZ+aB3ddoCr2dMOjMiQO9tKF4tcuG5i6rs/n0UUEj1/BXP
	 4NgvroMEjeHqN5Kw5DCWvRkH+sKW82aAs9qaj7mSlS7ZYWiCJoDzaiTDqSwtd+oakDOUV
	 CnDFU/q7Gg5v2weL8a/dtxiUMNt4tK5uJAZ1jkjDY9zD7k1DP7qN1xN5JTNNk21pZ9jOv
	 u+98EMVry7anjJA7yt5VAprPPBMwJ7O5hYw6BETGb6koje9u3ppyBZg1fauoceuCCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SE8+TvQi;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEC9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SE8+TvQi
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 88BD44E41948;
	Thu, 10 Dec 2026 08:38:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56795604ED;
	Thu, 10 Dec 2026 08:38:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9AFA511ED0AC4;
	Thu, 10 Dec 2026 09:38:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796891898; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZHXjmq89DYR2zfotOz4zrqpbUnj9C3CP4hGWQtB1Gf4=;
	b=SE8+TvQi1Tqmw+j9Dgq61W8Bn+TQq3b35vxCIITxUmOPTfD0mXMKNgddTmxjCEACMrYF1U
	dxejQh4TQbTqDDaA3ujqqGk2NuMntaw+6dGrH4C7iNnU02M65msxrwLxl4ieveJLf/OtKI
	ZAwpGYKWOa54JbVBICxjgYnIwKmSKY2vOlv9sqPBiSIOUKRZj/msudXuPBX3JOuzjED09y
	CVlqzijm3NwRn+f7BGY5BWo//Rxnv/+3PGrK6qkTWhL4Fo11LN48DUeP/lGB2O4OtKGrv1
	LA9YgVpThzTxZstdTP/eNHlfOgkcPm4R76doE7kHXSYuIw9nwhz6O0KxEKsVaA==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
Date: Thu, 10 Dec 2026 09:38:12 +0100
Message-ID: <NBwKo2cxRFWWqWk2jeqYhA@bootlin.com>
In-Reply-To: <20261209-hamstring-manlike-053fd78f18ec@spud>
References:
 <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-uncut-elevator-f482e135e013@spud>
 <20261209-hamstring-manlike-053fd78f18ec@spud>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

On Wednesday, 9 December 2026 at 19:02:45 CET, Conor Dooley wrote:
> On Wed, Dec 09, 2026 at 06:00:12PM +0000, Conor Dooley wrote:
> > On Wed, Dec 09, 2026 at 04:28:50PM +0100, Beno=C3=AEt Monin wrote:
> > > Document the reset block found in the Metanoia MT2824 SoC.
> > >=20
> > > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > > ---
> > >  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++=
++++++++++
> > >  1 file changed, 40 insertions(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-=
reset.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.=
yaml
> > > new file mode 100644
> > > index 000000000000..a1cbc0829927
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.y=
aml
> > > @@ -0,0 +1,40 @@
> > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Metanoia Reset Controller
> > > +
> > > +maintainers:
> > > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > > +
> > > +description: |
> > > +  The Metanoia MT2824 reset controller provides two reset functions:
> > > +  a system reset request, used to reboot the SoC, and the individual
> > > +  reset lines of the on-chip controllers.
> > > +
> > > +properties:
> > > +  compatible:
> > > +    const: metanoia,mt2824-reset
> > > +
> > > +  reg:
> > > +    maxItems: 1
> > > +
> > > +  "#reset-cells":
> > > +    const: 1
> > > +
> > > +required:
> > > +  - compatible
> > > +  - reg
> > > +  - "#reset-cells"
> > > +
> > > +additionalProperties: false
> > > +
> > > +examples:
> > > +  - |
> > > +    reset-controller@10000000 {
> > > +        compatible =3D "metanoia,mt2824-reset";
> > > +        reg =3D <0x10000000 0x20>;
> >=20
> > Suspect region size. Please provide a relatively clean soc dts where I
> > can see this in use, that demonstrates that this should not actual be a
> > syscon.
>=20
> I found one myself, but it's not exactly conclusive.. I assume that
> there isn't going to be $something-else at 0x1...24?
>=20
Yes, there is nothing at 0x10000024. The range of the RST block is only 0x20
bytes. The next block in the memory map starts at 0x10010000.

> >=20
> > Thanks,
> > Conor.
> >=20
> > > +        #reset-cells =3D <1>;
> > > +    };
> > >=20
>=20
>=20
>=20


Best regards,
=2D-=20
Beno=C3=AEt Monin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



