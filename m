Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521662;
	b=RWS1ZhwZ+8DAyB/uDjiwvqZX//Cs4BSIPFNngYlkqFyBHLP9bsyLVxSizE7dtnwNMPwJ
	 1UBr6hcsj7Pjp+S/zO8I9TUhBVq9nQF8flL5GpL+grcRzkThmhGc/XqQ7QjS9g50Mt5Sr
	 NjnYeHOlYKUStxRvhxoLvUy//yTA6gvlL9/5mA8t5EAk+qW8zGwX8kw/iJZIWWc2gelT9
	 cbsE2vItv2uOqGY6IaXkAOQmBVlQ8IHNp2QoKhroCyIR+5nD2MAq3aH8y5Dj4EGSd0J49
	 Jti6bOhmtNu8FapMBlneTl9yQQK4cb57qbJLqOkHLqS9yRKCGofiwgNr4UgsoyTfyiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521662;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=/giMXX6SZI0a01hH0NiRZlxihXX6YQoj2HcS1mVVZmU=;
	b=VN57Z/kT65iVzKMBgPf7wlo/IDCKu2bhKO/o1l4CNW7U1Kkwi5uQ933tTi+bRErC78dO
	 GvOx3j4FXi0a6kb84QHr+XkLLN94a+fdvgb2DCZW2nbNVift3ekHQ1B1iyj/cF2SZuIBw
	 /mD5qiFRTXkXEfaaX+DCtnt//6IrFJn+lwXZZ50TBLa1z8B03hXSIKajGrK2ChtzL6r/5
	 ELHROBBpE7+/7eyia3Y//W/XQ0SqY881wWbFJCdlWGQG2fGGDcdtvjgeTQjPdGk9abBVP
	 yoa4dUghWtT2e8xDohmxqKbNPuiMgOhnAu/F4NlkuuDHZwdMyrjAzz+ZpD6O+4beSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JTPeIPT6;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD82D606A33B;
	Thu, 17 Dec 2026 15:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD82D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JTPeIPT6
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4ED2E1A1AFD;
	Thu, 17 Dec 2026 15:34:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21181604ED;
	Thu, 17 Dec 2026 15:34:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D88B7103C1126;
	Thu, 17 Dec 2026 16:34:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521659; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=/giMXX6SZI0a01hH0NiRZlxihXX6YQoj2HcS1mVVZmU=;
	b=JTPeIPT6zxZhGyg3xhGrdjNW2FZH1ghCgcNx33lWYRAmnCfJU3wOwSm8a/I/J0HxXYm7dN
	KOZvMgftNW6kZqd7XUstacSQ51hejsoUwtyMqfmJsPJdyP6oJudNmpmyJ2l2rGqoXqQfu4
	NY/bAKXh8Tig3Bd9ZccvHaHJQR+v8B/ezK5Qv0Q/N4zctfBAANuN59SJ76q847uEa2xDQM
	rhcs/HKnQd7WHhiXuTYXxAAhRXjPjYAS1xcjP1Ttdf1aAEpIPUFt0odOtoQcGg6QAfyZIT
	ix9HlYPJQ+/nfG/RVKeVr08rDgEL6VCm6J7g8jj5bW8fUGomdaJg2zk59MFfiw==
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
 Re: [PATCH v3 2/4] dt-bindings: clock: add Metanoia MT2824 CFG system
 controller
Date: Thu, 17 Dec 2026 16:34:11 +0100
Message-ID: <65xkUp-qRZaWgZjzGpzh_Q@bootlin.com>
In-Reply-To: <20261216-pretty-mockup-e56c787eaac1@spud>
References:
 <20261216-mt2824-clk-v3-0-676473df6f0c@bootlin.com>
 <20261216-mt2824-clk-v3-2-676473df6f0c@bootlin.com>
 <20261216-pretty-mockup-e56c787eaac1@spud>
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

On Wednesday, 16 December 2026 at 19:54:07 CET, Conor Dooley wrote:
> On Wed, Dec 16, 2026 at 11:32:42AM +0100, Beno=C3=AEt Monin wrote:
> > Add the devicetree binding for the MT2824 CFG system controller. The
> > CFG block is shared with non-clock functions, so the node is described
> > as a syscon and exposes the clock gates directly.
> >=20
> > Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> > Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
> > ---
> >  .../bindings/clock/metanoia,mt2824-cfg.yaml        | 62 ++++++++++++++=
++++++++
> >  .../dt-bindings/clock/metanoia,mt2824-cfg-clk.h    | 35 ++++++++++++
> >  2 files changed, 97 insertions(+)
> >=20
> > diff --git a/Documentation/devicetree/bindings/clock/metanoia,mt2824-cf=
g.yaml b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
> > new file mode 100644
> > index 000000000000..e77da5460de8
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/clock/metanoia,mt2824-cfg.yaml
>                                           ^^^^^
>=20
> > @@ -0,0 +1,62 @@
> > +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/clock/metanoia,mt2824-cfg.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: Metanoia MT2824 CFG System Controller
> > +
> > +maintainers:
> > +  - Jun Chang <jun.chang@metanoia-comm.com>
> > +
> > +description:
> > +  The MT2824 CFG block is a shared system controller, containing system
> > +  configuration, clock gates and pin mux registers. The clock gate
>=20
> Probably should not be in clock, given all of the other things that this
> can do. More likely it's mfd.
>=20
Right, it is a multi-function device. I will move it to mfd then.

> Otherwise, looks better than before!
>=20
> pw-bot: changes-requested
>=20
> Thanks,
> Conor.
>=20
[...]

Best regards,
=2D-=20
Beno=C3=AEt


