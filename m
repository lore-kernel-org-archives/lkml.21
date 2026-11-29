Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994864;
	b=VXwUibbv4CM77jnaWp8TNKp4i5JRScBRvziON5izg2M0YytF2qJVwaLBE3IP+6bUV3VV
	 oM0CllKEwlXlTR0Ry1Y6ig9g8alPTO6HSDjYwpcqnoL2ePpTeikWBTJXu+EQ6Hw5xB+iw
	 RoRu+mRko5K36JIE8zD7XgpzCwMO60vCqyni7630wnrPtHSMpb/grXbF8CzwuUcOYmA2k
	 uZ70wuQPZ4CAFNtZOnIfCUHjBxuOqpQ0vybLo8K5mKXagBrbOpmzTswvI5jit8blihxwm
	 OwhBbqS9WHIkVj+skodKKBcnTrXgKbZmwGTA7cd9fODbCL/erYqRZHnHLMvqFOieMjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
	b=idCUjZAOm0RUwdE1sLnJdcZocUNFidTki0xiQdtpj7mQj1TAmMoCTm/XTaAMzK1XN86N
	 2yszKY8r6AsSng/GjggDDZEU1KLi1Yq1KSadO1eHGEWmEa8Zf11hV4SKbiO5FEyj9m8sK
	 SfleS9bciSjIdmGpjwOBHYtmUA782vD0PEwqgI64udeOUcHa8HNgQiFIGBVK5gwl8xUgd
	 UModWPoa6pWNYNnXqS1z1jDcBYBM5vP2+IWO4dn4mmfNzIuvO98amXBd0eSFHEe0ASrxx
	 kJnD+S/RAW23YNQgjcjRjXfZvYzzoz6X3GttL//8FqTIqqQJScMQ4OjCzTiGiBXZc1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E61606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E61606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyeHCRuv
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so5005450b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:27:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795994863; cv=none;
        d=google.com; s=arc-20260327;
        b=XdBPAmAUEWMPXHyzXQvMXD9SmQjjhcB0UrwZ/lnZ/bO2dtwEyTfebKp3WgC7z8G1Zf
         bE3/OvKkYyrju9BB03HeVdSGioJQxmluizsYzZ6FWGESyXZ/dq89LM2Wj38On9o+aAHQ
         iqo4I3FL3qTdIFO6smfQEu4kJ/BFpYxqAO7GEmn2wV3MwhuOcUu6IiVtdNIAZUVou1vC
         eG16l7KHZqIeerQD5P4faxdVX0yVGfRZJjUqyMBnzENqxh4y4dt5S49Q4+FMM11ETjoK
         GfTF+HnFuCnxpkZimbWFaMDfX3qOA7E7PtxEDwvdwHWIVMGJf8l4PAiF8O3dsHn7fv9a
         MXcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        fh=1on/YQ26kYTBvYpk9sDZ4RB+d1jM68vCVKOu3rgjnq8=;
        b=jNz8A9zATSrTzK8D6c/M/SduKYkk0LNtsuGAat4L7uxxESpv0g2yxaD8pgn7Xbso/p
         y1jVn76Ea19VMYPtOb11qkZ5OXmlhbPD9crUXznKDPqXZmag7+92LxjGfUkQHqsBOUzW
         FbPR31F00o9vVB8/bIIvOJlIPXnr2c/3Rovphokt1lBb8Bh3pDcZAAJNjoseP2ZVE42E
         VtTdy8Pudy7kJlLJ06MICkjFPgZqM3Ki/aCVNEkQJ2170BELZp1eOc/mJWDpOGL2jH9N
         o/0WvnvsOduBEcuHuSSwB9M1szR9xpFinyCMY9HDBEyLVuTE+E5oTeICO0Y72eht8hPr
         RcbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994863; x=1796599663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=lyeHCRuv43oy/QOPMT2MOAtQ/LRe5wYoPy0mxDCMtod/X172QvVjaRpQ6ecQe8szB/
         1KfK7eywbS42IZcJn77zNZC/wC8DBad4rupHqelKrqwSfqJRfQB1rLQwQvlZNYG6H6Ec
         aNfur/sEj0y3gnfSK1Cjxsr5k1c513kjZFhNjmZNIROtiuJRWTmeVVnBrcPQaWv59Hw/
         dk/bSfHRgDEnVV442gdnh3n7LXpLAThzzKJJHjmqyVJ6aXnc5jUEP2KtMzC1/z0gbVeS
         bsoHb5VSGZaG60uId8dJ2r0aYcaYjbVgdJXApB+0tosa2Na+mJNizmvX7yjnE9PXjp/0
         /WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994863; x=1796599663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTDThRTlFNpVbNwnjSSjfWsWs51UEhB9tlfgJZa5/0=;
        b=A5JCsne5GIMqf+ngG+3tQeIKK4xw5IYhBhb+7uQ6Qt/vYvQIzK3ft2zf2pthp91KTd
         hcAciYY5kMwTmFP8dAIJ6gn3c+EWMIOGvY5XCEgk8kzpvG9V3KGraSyZjuhqRDp7lUBu
         JDWXISZa8cXpi8NS33SMEvG9SncjuFFw2RFFx4CPG9VJEtuDRzJWxmZBwBdDkkzfTZp2
         S0IO6g1wdRVEta9XZ+De4drZSttvIj6VFpQUk3cY4xT/rV4kAxPW1IIIiCmOG8dZskcP
         6AfYOtqk4Fc9hFKO/3QRSaHuH6wzYGQLAklBHZP6h1Crg5pwXU7zG2uaaV/KskJK0lgM
         IUQw==
X-Forwarded-Encrypted: i=1; AL+hErF7ZcV6zi6ioEV2FpnEN2huM67VcCgmP5pdY4OZf6NrA1u2bjiF9zrZhFo1FOiT5BUIu1b9weIU+Fu0ArU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ocNRwb4q5ZLEsdE5JDJnpYkeahgIiaTnTKItlXcfXbOzJP8Y4
	RJJ7vJt8XT/vetpR3CL+feO76Cm7IXnZgkLf4WNzNLvSwhVmb3YerFMdSjgT2YqeDmgVpNNRyIX
	+NKPVvC/YYcW0pINr3Lv9esKSX4EW2Bo=
X-Gm-Gg: AZFdTZeoeO19vU2AcP0Fnv7NGlkBVaEaPvqfX89dklo1CA/VHqW93iLaIteYaAyV1Hu
	11EmVgRYg08zUck6R6e8rGzQFfYVFWGwtp6IegLY6f6BAVUv1c4n+c7HYSSW4vYFuA+ZLIIxYsy
	EdluwSkulbC+wn37tEEOSKN0pKko3KdQSiPMfmDDiNlfWWwojz8xl0wbBoo7bKDiW4RcUV12x90
	hz5msmORmb0DXe3t5/RN4HFFNmUVHuGEpYHFSw8DmuN+Y9eOnbcW6OdHEg6L9rdiYe3IRZPlPRG
	RKD5qqfGc8OHAnuw5sWF1L1p5Ihal96hPoSTMeTHPG2fx1hmHbYw24scEXARRKNOsYu0FeaUgez
	Gm4xivy+ptYm0MBpF53F5g9t8W5OA7mK0yZDMN7FwnGX9EitsHo2M
X-Received: by 2002:a05:6a20:6a05:b0:3fa:adeb:3986 with SMTP id
 adf61e73a8af0-401493a669amr37314891637.7.1795994863099; Sun, 29 Nov 2026
 15:27:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-3-pmazzini@gmail.com>
 <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
In-Reply-To: <49872d49-ddcb-4cd9-b4a5-ae6ab95e115f@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:26:47 +0000
X-Gm-Features: Aa3M54qu5Xac36jYYrXFRy3v0DQ91EGXTvDrN4_dHr_Yt7Y3vfSpkLqbpvqcht4
Message-ID: <CAAxh=jvgZ78nFb7AQ7TsrXFus1BNuahnrQAK5f5KezDk17SpPg@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Andre Przywara <andre.przywara@arm.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On 11/27/26 15:01, Andre Przywara wrote:
> I wonder if we should have a Fixes: tag here? Pointing to the revert?

Yes:

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ
banks number")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 3:01=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
> > implemented, and the driver no longer counts it. Go back to one
>
>                     ^^^^^^^^^^
>
> Just for the records: some Linux driver implementation is not relevant
> for a binding. This (or rather the changed, but undocumented semantic on
> how to count the IRQs) is a breaking change, unfortunately (and it's me
> to blame), but I think it's the more sustainable solution than the
> existing one. And since this is a revert, it's somewhat confined, and we
> can backport the Linux changes to mitigate the problems. The A523 IRQs
> were broken from the beginning, and my original change just somewhat
> papered over the problem.
>
> > interrupt, and one debounce period, per implemented bank: 10 for both.
> >
> > This reverts commit 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523:
> > increase IRQ banks number").
> >
>
> I wonder if we should have a Fixes: tag here? Pointing to the revert?
> It's somewhat debatable if that makes sense for a binding patch, though.
>
>
> The actual change is fine:
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
> > Acked-by: Rob Herring (Arm) <robh@kernel.org>
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++---=
-
> >   1 file changed, 4 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i=
-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,su=
n55i-a523-pinctrl.yaml
> > index d7d0ba32ced4..c04b04acf6e4 100644
> > --- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > +++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-p=
inctrl.yaml
> > @@ -36,7 +36,7 @@ properties:
> >
> >     interrupts:
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >       description:
> >         One interrupt per external interrupt bank supported on the
> >         controller, sorted by bank number ascending order.
> > @@ -63,7 +63,7 @@ properties:
> >         bank found in the controller
> >       $ref: /schemas/types.yaml#/definitions/uint32-array
> >       minItems: 2
> > -    maxItems: 11
> > +    maxItems: 10
> >
> >   patternProperties:
> >     # It's pretty scary, but the basic idea is that:
> > @@ -133,8 +133,8 @@ allOf:
> >       then:
> >         properties:
> >           interrupts:
> > -          minItems: 11
> > -          maxItems: 11
> > +          minItems: 10
> > +          maxItems: 10
> >
> >     - if:
> >         properties:
>
