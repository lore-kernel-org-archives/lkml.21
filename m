Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341775;
	b=RGWG+JNufaN2TwcN7MOmMxHIvGDc29ux1oiGaBHQmfSP0+0PsJ/pBHMEBXzE500Uf/Cw
	 1WCD0JmSDAHPubznMiXi8shi0huf+4Y/HH7SBi9x7IJVXaScduu+FlbVS44tU1IiDWVmV
	 zOx0V7K8FqegskrlbyUgRtFIMbzEjZxsu1tksBAhbja24CehifUKvkoe3zwgvxOELz8rN
	 +NsMrKP44J2GPjA8sRlum+XK8DEHy5LO73QUPggSFIDnKsZZLG3FSMokJXRSPJAsM1fl9
	 YjRdwOOXopJfkZvjYUXZpAouV2Qea1kilbMgtkId+LAHwyxpsAHsEFyxX3kDtrFDAZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341775;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=I6QU5+MX3aXwxY+yFwMLniHHnxyoMhaGjwBPKgiVhLA=;
	b=GjK79vpNqQ1QCsF5NAP9G52OvJqdY54VRmXlCmxhA4wH5SkxTvOhY+yWCwa3QzZXLBmR
	 Oq55tQ7hwZDfyxwMecva025ZTNOqcU0/bU9CD2RcAjTnjEmCpjV1FAFQaBPHY5uTJ6Dlb
	 dZ+rOahpMLdiS2qynh8O3nn1asakhu9QnQZKdb5ewk3/4o2Ev84zyyZ4fzA+IZ4i3FbaP
	 W2M7TFUM0pb1Pz8aqQ2YwTUtxcT3GDNzqgvwQgt8j/Dnf2/gyWdz5V0FntbxxCTOKJlKA
	 V1tfpbbwfxrWVEGB62LnqNnD5OYyrtkDStji1aw5NiDGqtebRAEgLAwoOE94NW5XPXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="P+w6/BcL";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5716606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5716606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=P+w6/BcL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 04E551A1AC7;
	Tue, 15 Dec 2026 13:36:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CDA3E60080;
	Tue, 15 Dec 2026 13:36:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B67C103C1BAB;
	Tue, 15 Dec 2026 14:36:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797341767; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I6QU5+MX3aXwxY+yFwMLniHHnxyoMhaGjwBPKgiVhLA=;
	b=P+w6/BcLE2rpZx3cNfDOs1AwneN1UIe0bebM4KBhLx3VxM57g6HPl9+tfOw0mcTizJ5kWE
	HsRQWnDFyad7hpwbReZQuZJLcXBUD/WyXVxyjFq7lwHqSz9SdgPsEnKzFgW4DwX1/maYLz
	yEwTEC4ps+eJQdfZJW6vZD37XkyvcZjR0J1Ig7H1xUZ8Xy66Rw0TvHZ5pFDgBmCmcfa3Yj
	7TaOtoJNYEs4TK9DJpXlPI6MSuw/L8el4laJC9/iDWhTTSTl6189+4o8g99qwJTs3MtjaF
	AuQMxTCEmQqX6KgurQpttXVtARUK76aP0TuxH+i3tbCtopWqeF3N7f1T4fR8hw==
From: =?UTF-8?B?QmVub8OudA==?= Monin <benoit.monin@bootlin.com>
To: Conor Dooley <conor@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jun Chang <jun.chang@metanoia-comm.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Randolph Sheng-Kai =?UTF-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2 2/4] dt-bindings: clock: add Metanoia MT2824 CFG gate clocks
Date: Tue, 15 Dec 2026 14:36:00 +0100
Message-ID: <VtbeW-xmTXWCfvlE6LK4cA@bootlin.com>
In-Reply-To: <20261215-morbidly-work-6c7e47f96967@spud>
References:
 <20261214-mt2824-clk-v2-0-ef58d51270ff@bootlin.com>
 <20261214-oxidizing-jujitsu-51c2ab687cef@spud>
 <20261215-morbidly-work-6c7e47f96967@spud>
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

On Tuesday, 15 December 2026 at 01:21:35 CET, Conor Dooley wrote:
> On Mon, Dec 14, 2026 at 11:38:24PM +0000, Conor Dooley wrote:
> > On Mon, Dec 14, 2026 at 04:38:49PM +0100, Beno=C3=AEt Monin wrote:
> > > Document the MT2824 CFG clock gate provider. In hardware the gates are
> > > a sub-block at offset 0x404 of the shared CFG system controller. The
> > > gate provider consumes the platform clock pclk/2 and pclk/4 dividers
> > > and exposes the peripheral gates.
> > >=20
> > > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > > ---
> > >  .../bindings/clock/metanoia,mt2824-cfg-clk.yaml    | 64 ++++++++++++=
++++++++++
> > >  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
> > >  2 files changed, 99 insertions(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-=
cfg-clk.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-=
clk.yaml
> > > new file mode 100644
> > > index 000000000000..dc6f49c75a34
> > > --- /dev/null
> > > +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg-clk=
=2Eyaml
> > > @@ -0,0 +1,64 @@
> > > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > > +%YAML 1.2
> > > +---
> > > +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg-clk.yam=
l#
> > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > +
> > > +title: Metanoia MT2824 CFG Clock Gates
> > > +
> > > +maintainers:
> > > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > > +
> > > +description:
> > > +  The MT2824 CFG block is a shared system controller (syscon/simple-=
mfd).
> > > +  The clock gates described here are a sub-block of the CFG register
> > > +  space. The gate provider consumes the platform clock dividers and
> > > +  exposes one gate clock per peripheral.
> > > +
> > > +  The parent "metanoia,mt2824-cfg" syscon node is described by its o=
wn
> > > +  binding.
> >=20
> > Sashiko's comments here are correct. This ideally should be part of the
> > parent syscon node, unless there's some mitigating circumstance.
>=20
> I probably should have seen this on v1, but idk why I never reviewed
> that binding.
> Maybe my eyes passed over it...
>=20
Ok, I will rework that into the parent syscon.

> >=20
> > pw-bot: changes-requested
>=20

Thanks for the review,
=2D-=20
Beno=C3=AEt



