Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244655;
	b=1vxscbqmsd5uz8qjqhExnT+wEULo34ELK1n8azkRMpu+/MNLNRRRmY5Kr49pV6jGptez
	 aslOFRgGXV01HMCUzMqjeRuK00NYgqpSFKMP/7SLU7lx+JSrBRUi74m6sBMUZmsGjb5pt
	 7BbGEzjURB+z0rLY/XF/IexEmg+FbuizV1Ej4BioJr4pWN8bXTRje04iEPKMcD3BGZH/m
	 Z8AWn2D982yo4EfEV4L950i4F88B6tM9xa2SwE8gU1Q2Hy+/85vvQ8TDLa+0TV4lR1oZt
	 JAMndarufxi6x2VQE/+j2hhByNZNAoBSZGCecCkY2dN1/U5g0Hfb3UGvPzra+TSMiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244655;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CM+JoaPVQNzBWGKRRdOzbcFIqnTtofykGutjrmVg9w0=;
	b=GxsJZeTOH5QrMwQHtUbhXvJZxR7WOqL2FYX8pWlkiN/XdMmsfyU5EPRzSKly+cFs6U16
	 TVMwQQra8BsbcsOVzKZAB+5y2dGyTOX+ebmgVVbhM//P0CFuooEDm5o1rujb4IHOGVxSY
	 A4ADPDBXYgWfRxAT3GDiPY7Kguo9Bhgtzu7nTPBgby9UNMru7kpt20TjjFKDTPiS9zfxb
	 DfFhsZcJyqHt3o7oZgnmhoodjM0O9c3kSpIrSw+uJjPLbKm9pura2sWY38zJ71YqQH2/w
	 h1FsIw0Rj4bZcROqb4GUthpDwJSwuQCbthkduQK4oLWd7T3TEdipabvPpR5tO14KIXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkraxpxF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0AF606A31D;
	Mon, 14 Dec 2026 10:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkraxpxF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4088F1F00936;
	Mon, 14 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244655;
	bh=CM+JoaPVQNzBWGKRRdOzbcFIqnTtofykGutjrmVg9w0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gkraxpxFaKdt0P/1qx7WJkTE+bJ528/7BSxXL9qojDlc2mPGOisrpWgiTXU3e685i
	 TJvE904ByH4KIA85f3B4uH+zQXfwAFpAN1oI3wwUbz5xbjPnEsvDHSeKlrAuh8cTES
	 A42PRR+isBTKEkh4L43FyAWdMTX6gvqjB7e1/rACr/mWO5zaQF1NFQhf8zLsR7bBjI
	 B0whvsMVJkeFD6noVkdRuq3Jaqf6pVJF1mcslObvFilfDZmBwx+ocrnmgjVqYWhpmA
	 GUhExFC0WGL95ZXvkxFjkeA1VUbTYZy5S3L5/fUslMFt3IZGh7GmINI14xcyhqGZvv
	 VbVZJwKKSXF9A==
Date: Mon, 14 Dec 2026 11:37:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: William Zhang <william.zhang@broadcom.com>
Cc: Wadim Mueller <wafgo01@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Message-ID: <20261214-prophetic-debonair-ladybug-5f5282@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-2-wafgo01@gmail.com>
 <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>

On Sat, Dec 12, 2026 at 10:49:25PM -0800, William Zhang wrote:
> On Sat, Dec 12, 2026 at 4:53=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com>=
 wrote:
> >
> > RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
> > BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.
> >
> > Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml=
 b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > index 354bb1420cdd..62f0ca8e1775 100644
> > --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > @@ -25,8 +25,11 @@ properties:
> >        - description: BCM47622 based boards
> >          items:
> >            - enum:
> > +              - asus,rt-ax56u
> >                - brcm,bcm947622
> > -          - const: brcm,bcm47622
> > +          - enum:
> > +              - brcm,bcm6755
> > +              - brcm,bcm47622
> >            - const: brcm,bcmbca
> >
> >        - description: BCM4906 based boards
> > --
> > 2.56.1
> >
> Reviewed-by: William Zhang <william.zhang@broadcom.com>

Sorry, but commit is obviously wrong, so care to provide some details
why do you think otherwise?
Since when SoC part of a board compatibles is an enum?

Best regards,
Krzysztof

