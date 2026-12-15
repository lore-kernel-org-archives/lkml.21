Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362304;
	b=ldpY7a0hvNok3sJDB9vO4XCSwhVtA8rt8Ks5pUfjl6kpM8Oa+UQDNqFhA3PTSV4pIz/i
	 T4F5eLTQcncv5Kp/Xv/onVIk0toVUfxtWMzSVj6yiov6n/0QTNsCk1Dg0OJeQfekEkiBO
	 lRZzDFKqN7+o8W+6DyzHMvUBbMhSXqqa3OHiB9E4H/WoTpREGXw/FHiO983Ktv1EAeV1+
	 5ukT9mYLHtRTZbPbXAiIbL4481omVZU70I5+GDnQG2F+4e5B8Bnz/QPB520JfBALyr5lg
	 DGL+pJ50cEp4PgIWuayvUTZ26tNuN/YJkJJHrhBVhrllb1LgtZGbk2nSEPZh+OneEoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
	b=rgf8n+Mq+jUCFvDeLQ+NBq2+U2H4F73bTdDIAtMWzvOYCZ5C3oz+19ebnMIadElwqsDo
	 TDD4dYEazcS6cUvIcQzrgZneCSAgxd9RfrBUQ4XhRnck/4cViyzRIZ2k1iSYcYNp4CCOL
	 Wo6HY6dhdvvIScsC9VSwy/IaYve/x0y4ZsQEuaS2kpbpY9G0hPvvrYbKgDyL1K+A2nKk8
	 8Q8SzWS3Qn6cDp6qA3bkJF8GXLEYOC/3gNuWVKz1sahTt/uDiADE/JiScxy4sLHTQQxdD
	 +7u0xE59LEJfZnYfTnItR3rNVv+GzofRh3PthSGbUdZgqH4XZkrMb2Qz3VhWvh5UG/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Oaw/zDeu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0340E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0340E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oaw/zDeu
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56020306a65so25211cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:18:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797362303; cv=none;
        d=google.com; s=arc-20260327;
        b=WqhBV7qRFf12iqUGE7yqe/BSL6QsZ0HpSXMbrw1CYJ7NbICktrZlHq/ShbaEPYfjzA
         GBKtJiy970uf34HPFjCwc5fS1rlUk9Ef9WGvPyfwLJo7wn62GHSNGWdPil3kycmezW/u
         GqGzwdoSru9r1C2X+kHSr+4r9bfdlp2TQiBTY/n1lTsNUGPKhQ+2kUqDQdQiW9tXESUb
         sf1RVH6AfoKn2xHd1NyTOX1ijo96LhtXhnrN9WlRd/0/38j55NRggfFdKo4iMb9lBEVe
         dMKjLcnTqOOlf3sf4NuF9YvGqFQhs43ExcbRIManMKkEBPpp+8JejfBB13k/TricVUOi
         L19g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        fh=ZRwhkpEbAu40V7RtvKSmNU2cmb8j3gAj7Y30yRtvixQ=;
        b=N5ClzDSs1uTNwpiwx6SnX7jks1k0FvsrpkhhRLmlmL/HLxfyo+tieSmejTLF36VRoY
         Xcve1p/tDGOuPB6QjPTccVt+0QUiJEtVDDFm62YUhx+y2r8rqzZOm/99GNdh4sRNgDPZ
         kVGYBkjemlOjGO5Y07421MM5k1ILcJw/w2NdyFqsG3qKMZhoikNCcUZu0UR292sfOQJ+
         0HYdOmGluUB19eTM0imLCbHazkdNnLqjekuBXaaOJaQBLprK0EJwl3MOGimff/V7chTi
         OTGye8ftErT6h6F9HbkbZSQZasYqM/RY5K+ubKkVUNYheZE4SyVCWgKbutqBAHo/RTrx
         QdVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797362303; x=1797967103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=Oaw/zDeuqMy5mqCfcHhpS7U5oAAI3Br2+x3ZMyYJ3ZZklW04qfgAczKeyQEaS0SzP3
         gwBUd41jhGU9bzQCG9nN6OvT+vHt4CbiDbFFtiqyK9N1O8nlCZ/LbNk6DY6iMpv31wCp
         NIJMtmLj8nsVtr57QMzY/nUXZRMh9g7F457upJW0ww/RIdYrOVtnfoDDRpiiHCP01i2o
         drNRG2wE10NH0CWAyny6wmTifg7etGHrNvYb+qgMzx+8nTWr4Tm0IEDKSrKznAhIZdL2
         8mOMX+c6noCzLSI7MjF9TlPiALx5vrK/XbF52cOZvfIiM3f5CPY84aHeI36Y3q1KIIBH
         KOIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362303; x=1797967103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2KF+8yxLeQaGTAFsNkZwhhAZo2+a+b7lbtZAUmAaxw=;
        b=Jg1g1CtVSr/xC5QT7r6Ah9NzswSJoGQGW/cbJsGrYJ6l3l0gNFragu4+7NZXMUHOd4
         Rsbg5hTZBrHwUd6VGHxmNl9c8CVKusCSATpxDGOuWgtgQRbmMWbiJYj2UlLfBYR7xwUH
         8qkgt20Lxlk0Deszm9cWZrVi3qLPTsaiWplnGbfEU2N6hij+R8O2Cbm0X3r7BSsS04k7
         qURjxSWL5h496ZTt8cj24ja7vB99Hn5fxWFcivRt76ViRIdwuLy+651RhaIvENfmo0zx
         dJ8U3Fl6xBjpF+QKKODYhmlENjXFFkN/bBcHbWNLHK7FK/DqsI4KKF/EfG8pxFh/mdtX
         Ge1A==
X-Forwarded-Encrypted: i=1; AL+hErF+H3J33MUjQ9qZsj1d4Y39sJ31voeP4BQWXNrGywJfwbVlPtVfOuAm392APU36MpVzGROwyQphwVSYahA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFytkXCxw23ghMaZ7Q64DHkZOYAcdyBCXpEKarqobKUcWVkFKG7
	NDBgRsltZcXTO5LY1yb4xFeSRU7lZXSJVFlXQD7uDjal+hAmaO4ofLpvm/EblfyVadcvZl3YTRj
	svGUpl/TvgooW6o0A6rQ3SRabNkeVWM4eHiaHfDqK
X-Gm-Gg: AZFdTZdVMfulLM42g83V1fLcNXXD3uqObtn0Mbeh0xCjsgnpBCF82pNVuLUrcAtEkRt
	2QKW4S3XMjxR0dI1Vkco97N3oKt6QfIWWSAuiki0iF6DuEMETUp0P2qJ/FaxmTdsz+PJqJwq9WW
	zBxjftkos2aeI/PtF27l8FJR4OcWgsbxVDNoKRfJzEL+LOTJ0BhAlYz+H8jbmY59ihAQDjUXGrk
	a8GLDHkLY5n1APBChQ+t2XLYxfZXUTl1VmZjFmuafNNjZTqU7WygMkpbo/eeseu7lAhgLmskQ4s
	QZD7NhTpNEgNHM4YfhYNkBR4TzZNi/fCvcYwm+DU6VGhmnUKJXIOA6kx+a08PcU/8w2yUMHPA+A
	aFVY4mrBvxQqUkiszKejogOg3nKap3747uwjo2G14EUhQkBbWg0meUMplwBkBvi0atgzlJpWtoM
	lXnQyIA579RML3Dt4pEg6iuz4txi/T5zHhOFc8Z1YSf9O/urszMmMB
X-Received: by 2002:a05:622a:17c6:b0:536:6ae9:f55f with SMTP id
 d75a77b69052e-5603d7989a8mr2408261cf.7.1797362302103; Tue, 15 Dec 2026
 11:18:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115180147.1208082-1-vamshigajjela@google.com>
 <20261115180147.1208082-2-vamshigajjela@google.com> <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
In-Reply-To: <CAD=FV=VLjPe1U_6LOtxZO=Zkc0sRHH+28PgYVqyCGckEJ=nAtQ@mail.gmail.com>
From: VAMSHI GAJJELA <vamshigajjela@google.com>
Date: Wed, 16 Dec 2026 00:48:08 +0530
X-Gm-Features: Aa3M54rA36sN5sexiU0jGOCQ9PWb0J3PEyFcQUA28gTh04zojBmhJ6IL8QvPNnE
Message-ID: <CAMTSyjpR3y-GMVctTVW_UcaKzYWgxx6H3oTexKGHndQgFUdVFg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Doug Anderson <dianders@chromium.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:02=E2=80=AFAM Doug Anderson <dianders@chromium.or=
g> wrote:
>
> Hi,
>
> On Sun, Nov 15, 2026 at 10:02=E2=80=AFAM vamshi gajjela
> <vamshigajjela@google.com> wrote:
> >
> > +allOf:
> > +  - $ref: spmi.yaml#
> > +
> > +properties:
> > +  compatible:
> > +    const: google,lga-spmi
> > +
> > +  reg:
> > +    maxItems: 1
> > +
> > +  clocks:
> > +    maxItems: 1
> > +
> > +  resets:
> > +    maxItems: 1
> > +
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - resets
> > +
> > +unevaluatedProperties: false
>
> Looking at downstream usage, we may also want to add:
>
> power-domains:
>   maxItems: 1
>
> Since at least some instances of this IP are power-gated by a domain.
>
> We probably also want to add:
>
> interrupts:
>   maxItems: 1:
>
> Even though the driver can work with polling (and I guess that's what
> you do now), the interrupt should be wired up and the DT should
> describe the hardware.
>
> Neither of the two should be listed in "required".

Agreed, will add optional power-domains (maxItems: 1) and interrupts
(maxItems: 1) in v3 without adding them to required.

>
> > +examples:
> > +  - |
> > +    #include <dt-bindings/spmi/spmi.h>
> > +
> > +    spmi@14853000 {
> > +        compatible =3D "google,lga-spmi";
> > +        reg =3D <0x14853000 0x100>;
>
> Should the example address match an actual instance of the SPMI on
> lga? From what I see, it could be:
>
> reg =3D <0x3a1b0000 0x200>
>
> ...you'd want to update the unit address on the node name too, then.
>

Agreed, will update the example node to spmi@3a1b0000 with
reg =3D <0x3a1b0000 0x200> in v3.

> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -25243,6 +25243,12 @@ T:     git https://github.com/cschaufler/smack=
-next.git
> >  F:     Documentation/admin-guide/LSM/Smack.rst
> >  F:     security/smack/
> >
> > +SMARTDV SPMI CONTROLLER DRIVER
> > +M:     Vamshi Gajjela <vamshigajjela@google.com>
> > +L:     linux-kernel@vger.kernel.org
> > +S:     Maintained
> > +F:     Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
>
> Instead of a separate maintainer entry, maybe just add this under
> "GOOGLE TENSOR SoC SUPPORT" ?

Because SmartDV is third-party controller IP that other SoCs may also
integrate, I'd like to keep the "SMARTDV SPMI CONTROLLER DRIVER" entry
for drivers/spmi/spmi-smartdv.c and its binding, and also list
Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml under
"GOOGLE TENSOR SoC SUPPORT" so Google Tensor maintainers are copied on
LGA binding updates.

Thanks,
Vamshi
