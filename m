Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759219;
	b=AkjtasLb56t+lLUE5PR2DVlckh7It9FrNKpULjGrSgJLZzwfLO0NJKRsEHD9dJxrimZ9
	 R7MmnNxHKJvE304Kxx/GY2/YOyQuUVLUD6mtIwgROBgOR35fOQysOSLqhB8F4hTg5WzJl
	 ZgAXgke3fGEYDh6J5hbXPuxF/lWDpvPcopRKPLEuyCKQMGwcdXUbyaa7lbrg/8ea2R20u
	 PVRypsHMAQG4HtWYrV1gf5zxHz8z55IR5mzqhlZCE9lYL7pbcuLxTRXKbMpwUEf8sJHRm
	 5DZEy1mJRlzc8m87Mg8xuNfC67aIlKpdwkHxwMp2AsB3KOFp4Bw4fVj1BuwSsiUZOnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
	b=3jyBcIdTHE+otuI74Vu9ld3K+R5EO9FuC4RbS8cjxjecTi1AnyKfROXJiDaIi1JhqjNg
	 MSvis5dbiJr/WRxX6G+PFLYLibg7/qde5Fx4rOmHE8QZWthXaCJZ1283oRUbzwUyYGkIV
	 XdEtGH5m9Mso3DLPUzvT5IHo1bAfxBxPlUxopkKrASp/zpiS8ypxOg5CH5q3a96JT+NdV
	 GnXXGvxYyf5gPJS1XmmtYKL3a/WEEz/p49vkfRSI9PF2yYQh9wChwklPS2qOLPBB3eAki
	 fskzI838zthc35DBYp6nNMWhNDjLcb3mKTrD/WApMHhtc6R6JjD6MH8BeXHv1eRCO4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145F8606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 145F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRWsb4Oy
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b2d14968c9so2669077b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:46:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759218; cv=none;
        d=google.com; s=arc-20260327;
        b=pkZn+z4OFBcvkAOsoa+vY0EF+umFbczvzysrmhFkBlCqR10DlRfmgF912m+ltowo7W
         JE3Q95VQ8S/NHL30WmWPwlTeEeRx3J+GOleiUW1yRMwJsndCjEy7zhL9VoMLjeI9dIQ4
         WbN/e/gjYOg2S/TZLPKlGiQ9TzJ1zwAk+Ahq15VED3dwrrPGe7QCIo0G85HmUtWh8MrQ
         gguxwibLBIiB+HZSr0kCz0OUA7cHfbnshdydCX1xWB08Q/zCE6HTRnOoBwDk4H1kiDwK
         6mtlWy5SSqdUJYbUSRu7wI3cQc6Ct/Ox0bUyztX+kiWl9cbAWq8ZEa4p+QwslUHiE5Co
         UX4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        fh=j1Q6HMZTnxFBB21tIOEGJzdr+ojh3N6wSmuYEDTm6C0=;
        b=j2LZTwOZYgsFoIgnbiQYacmxL6xfj64v+kK006X5fVgh1ThlBb79oCACy933SoJrem
         1pwHxwdFN+cnR7PA2Y2OC+toiQLBDYVqQ/agMsirJS5dJFgNR5oIotWMCHVsQ/IDcC+N
         pF3gb6GXFiM0DDhLQgkXCliaGHjAhmOr+jnBoEH3abKas63ehmPZPUwqb7LBmnD5G0QX
         kg37JY65qem8zjJNdAHvUGP4GfreXNV4ktzP1mxvF1jIR+OOj6m6VGjscqb/hZSFCkLX
         dfiDmxKaGqFhunb4ANNPPwOIELMf+Di1ju5v/CKy4j6II+luqPCXqXAGRx3LAvZgnurk
         Z9NQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759218; x=1797364018; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=lRWsb4Oyd/HmSGigQf4KT7q+9XDZtk+hiKCxdU6F/+HmyMPdRu67vmgYi7oEXkClz2
         TaDFyPoeZHdhkZut5g96dxPk/omycbedYTYKNndY73XU+Wa6OmrlSE4crJ9MdrY/2Bg8
         +edhmx52nI1INT8AtTqr9hcDFz3ls5ldDQxrwKkH+P2E4odqW7FOmK9HGP8IENLIX2Y4
         DHWcj4E3ZFibMw7GZ5BG8hq/VHu/f9viCVCUVPZWx2B8WFXvwJ12XjG1KOqS8gjYKdfg
         3G75fF6aM7/xp++R9Xx3j3CfhllGau5nGefg1JBR/vQKUAYvg3w2XXmdLWz9RfpN/6kv
         hc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759218; x=1797364018;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gln42LV6UFfiMn5F9PPoPxdL9ykz9AyIavTgho4t5oc=;
        b=kou3SQ9oQ4qefK4oRUHC7dnDRDdrWGb7IWz+IXzX+eXJozsNePmSSYT2sRRjmJgIyR
         Nc9blqyYJM6NSHCQs6ssRPXPmPknqJr9XiqYkZFuPHyxcn3o+SVyhpyt/kkEkF1dyG/V
         TB1ZKya0ljnKDv5UWC6qJaZuOQ+8xmggVwcECWf6u2Ltodr9BwVwWFnGRpyHwvGJNq0Z
         y55bWyCz3S0lCqk1X4b3v9tfyj7EV9XfGOMr4+dVu0r5/tLoHGfx/QWp32i1quWIlVzU
         1pnwoYvC4VmsxlfmMv3gRMrN1U1rsx+zg5U7d5kuj9lwsieU/+DEBhZ7sPjtrxIvBvs1
         tf1g==
X-Forwarded-Encrypted: i=1; AL+hErGMNzqsWXFLMjyNn14BavVK4qI6jDuNYfjinzeiYo5ZcOkR4yR76DOEY3dPaBj3sG8nW1wc4aFRZlMoNcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGIgqT24aziOue+P0rJpvr2yR6t9j7oLnTgk24cQND8giBxaTl
	mvHFGykrvXSOPPpK64jDdVlBqcz/QW3sZSRqV1tg49ehegOqi8WyFx42+jPaXfw73yGuDn1BCTi
	UsR7xF5k0Ga7k+kTAhXRFVtmX4M/u6zQ=
X-Gm-Gg: AZFdTZezn9AAumpMGjPcmG2niQsjzJlqPNJVos7fFfkJKRy8sqoJV6Eh4MAVG4NGnup
	8knZ60OIFRrWcR/Thsj7FYJTnAmwZ6TqtDjKOcdva0ty2T/yVaScqUvspclwsOJtOcen5tsA61z
	C7FslMfNjS7cnixnHOWLd3LMSO9LmCvD9xKr7PL4j2udXb60CMVMcOe1YKXHESgQn0yy4TANs/D
	yYwHcAbbVUmx9/sxmZHcirNK/UFDH6mzR280cET9Klc233g2zJ/jZ0l40TsrgJEp74GizALcUoB
	eKox3nr9vhoKYyc2hNHuHDFdjDF+2CLN5rqt7DnmBFKBXhPqt26j+JiPJ9OMpTGdjpo0sDmOJe3
	LnSD/prnwl2uEbwPLVoXwjpFnjDBXwBwnr0EHqC9i9HlzUsHsl4KN36p/D0VfjqJ8tr8Te3JuN7
	i9rma0YiFN6YrWCT1lTPcXol4t/hgODS+d5Xub/4u8c1S0oJIBx57FHdQXOB4WsOHWv6vVCUTcv
	5962+0yk9TKz5947YemN0ys32pulihIkgRbQHOkhQ==
X-Received: by 2002:a05:690e:43c3:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-6802db2bdc3mr25212d50.61.1796759217631; Tue, 08 Dec 2026
 11:46:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 11:46:57 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com> <20261208-ankle-evacuate-9c03c9379d2b@spud>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Tue, 8 Dec 2026 11:46:57 -0800
X-Gm-Features: Aa3M54rXTZ4x39eZdnc3I-n9RgwerwdRf9O3mGSb1mriM7CFplr8M8jvKeL5yXM
Message-ID: <CAKb52UTgQhgqJ1zNHT4=oib-rX_rxsT2-pBNfRS4WJ-WLxx5Uw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Conor,

Thanks for the review. I'll use maxItems: 1 for the MT7620 reset-names
constraint in v2. The common list already requires "fe" in that position.

Gleb


On Tue, 08 Dec 2026 19:00:13 +0000, Conor Dooley <conor@kernel.org> wrote:
> On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The MT7620A/N frame engine has a single internal MAC in front of the
> > integrated switch, one FE clock, one FE reset and one interrupt. It has
> > no ethsys syscon, and its MDIO bus belongs to the switch.
> >
> > Add the compatible and describe these resources. The single clock and
> > the single reset are allowed for MT7620 only. The constraints for the
> > other compatibles are unchanged, and they still require
> > mediatek,ethsys.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
> >  1 file changed, 46 insertions(+), 3 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > index 6bbd83c6aaf7..ef8e98f3e914 100644
> > --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> > @@ -19,6 +19,7 @@ properties:
> >      enum:
> >        - mediatek,mt2701-eth
> >        - mediatek,mt7623-eth
> > +      - mediatek,mt7620-eth
> >        - mediatek,mt7621-eth
> >        - mediatek,mt7622-eth
> >        - mediatek,mt7629-eth
> > @@ -31,11 +32,11 @@ properties:
> >      maxItems: 1
> >
> >    clocks:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    clock-names:
> > -    minItems: 2
> > +    minItems: 1
> >      maxItems: 24
> >
> >    interrupts:
> > @@ -58,9 +59,11 @@ properties:
> >      maxItems: 1
> >
> >    resets:
> > +    minItems: 1
> >      maxItems: 3
> >
> >    reset-names:
> > +    minItems: 1
> >      items:
> >        - const: fe
> >        - const: gmac
> > @@ -137,6 +140,47 @@ properties:
> >
> >  allOf:
> >    - $ref: ethernet-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          const: mediatek,mt7620-eth
> > +    then:
> > +      properties:
> > +        clocks:
> > +          maxItems: 1
> > +        clock-names:
> > +          items:
> > +            - const: fe
> > +        resets:
> > +          maxItems: 1
>
>
> > +        reset-names:
> > +          items:
> > +            - const: fe
>
> Instead just set maxItems: 1 here, since the first entry is "fe".
> Looks okay otherwise.
>
> pw-bot: changes-requested
>
> Thanks,
> Conor.
>
> > +        interrupts:
> > +          maxItems: 1
> > +        mediatek,ethsys: false
> > +        mediatek,wed: false
> > +        mediatek,wed-pcie: false
> > +        mdio-bus: false
> > +        sram: false
> > +        mac@1: false
> > +        mac@2: false
> > +      required:
> > +        - resets
> > +        - reset-names
> > +        - mac@0
> > +    else:
> > +      properties:
> > +        clocks:
> > +          minItems: 2
> > +        clock-names:
> > +          minItems: 2
> > +        resets:
> > +          minItems: 3
> > +        reset-names:
> > +          minItems: 3
> > +      required:
> > +        - mediatek,ethsys
> >    - if:
> >        properties:
> >          compatible:
> > @@ -473,7 +517,6 @@ required:
> >    - interrupts
> >    - clocks
> >    - clock-names
> > -  - mediatek,ethsys
> >
> >  unevaluatedProperties: false
> >
> >
> > --
> > 2.53.0
> >
> >
