Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222724;
	b=3KiCJD6QYAnTJBcba3kLIazu1rDGn6RFbBSlgoqCK8ztln1hxmtyYRyOGUDqodTdBiae
	 zlX36nBcYLZMy6QJcHlFkCxlBds1OsZXisBRosgZdynT52cweE3iSnTP+ENwT0EwqSLUc
	 VTcAGgU70ZmiYF7Z2UpOz0v4z8ffgh0z/zRrr1Kbwprybmg4XnfJC8vjQaIlSWNdBiURO
	 A7i0+14yJX3YYcO3jNkDyff4HLc0IHubdvoFIDKzYWwk0UnEvrEaFSkte6D9jz6wcCkQB
	 nQc1fpoSFIORHVugxK/VRSEF5thSeSII3MlSe39FWwQznzP80B00y4RrmbuLJFTuBbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
	b=OL1F5WBnsrk5VYupM6mqzENxWXPY6YEUEMMWKVMZdS5qYGb95TJqvbpzs/KfSMR8bMnR
	 4Wz3RCoKnv+1ek3pCsPnG2hs2O8YKNjlsDoahQCf4YEpQtGL7iU2duIF/HKaETtD0Us8n
	 FwXzgJKG4ndP5+bfTqP0s/q6WHlnHbl0MMpg2/OiyXpSRCXO8kbc3hkVRlaB9ZM2vL3Rd
	 U8psKgoCEQP3zPgJRqpP173wVZ5+v/qZZc1BYfs1XaQNQxtBKyDq3Td0sicwYYEaj3VCR
	 T/9huiUFgGPQxMIvyuACv9lrv+13SjTl0UmO2M977pbplxjh75uhdds2lPsJb82J9xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBED0606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBED0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qd2Sttb+
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1978704666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:45:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222722; cv=none;
        d=google.com; s=arc-20260327;
        b=MFUxYAOPwILxJXpAjFdxV/j73djGhFM4utO0jpKdwmcBWMuVqM6dIhpceVMCemvI5f
         llG1m77+0SMCfj6zMvea0N6MQnTTNpCth1GUUKcx9zBvWkzoIyps3Jer4NbzxNwBYDFQ
         TAZy+9tuQGhx4GeZ5zGC1U9Y4/Y1TSs5YvXoNigCGgJSU0gyyhZiouDQSBcYNUSfe9id
         YUiBJbAQ/khz+U3Gbf02vqtAYimADt+eb4Z46IXIJChmdAomUYydrKxq28HsGsQaPSyU
         7IRT/T3U0ZFKY+zqZ8lEpTqD6ZdanMHC4vQFOEO0AzjtUjcyFPuOZw6d0FYqDGYOjLsr
         zBpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        fh=7X10guhyL0/oGKrZpZS3fkgce/hReRYGJyurCFAJeD8=;
        b=RUGPJ2CMp8S4/VzDaPhhykRmyowIqq4aLMbeEHKw8DchEl/TcBlVa0ajwMUTPjh1+u
         3LOcCnJ53Fb33JuMnscOmtgk920YSIAZC76kwqvYtPd8LkoyLyfHkL76D9E36fxbXoRP
         Jh70GTndtfCmMVA2Ga9e8ExLms3HjukPtB1+M2uxjaHKM5QegGn0HLbngyAtvNdnGXzG
         OrpKgApqZCZPQwaadJF2diL03fy063ANUMXix6UNsTu8hzNt89uJLpvFMWQVD5eIU09U
         WJhdgnTTrmdxCOXq3OXzDe8W0n37KgYd8py3mRZMScwyM4vKWS2PhWYBbYmgjZDASQDG
         QPRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222722; x=1796827522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=qd2Sttb+IiA0eT8Vo+YfXE0tDYlAKhpzysBlhRsP+HLS83dftvX3J163UJLdZ6Vx5q
         gvuR65xK7Y7HQA0kPk/oiqLVk2oVOMGQRXk6JWolrq1SmqHU5Hwdu1oogK/gDuUWbxV5
         XSUaRoqbDphpAAkGxJC3INUW9TcRlXDyTkOr3ItAkE2qDTdgoGDniR5MS0BUJS7WuWv2
         Luc0IUiGVtkgHCSYtJZean0czybK51nH3nGJbI9eNZPPrbDR8OJOSvPyA83LCJB0wfMB
         gamRuV5auf114ioaCGbC5ZVQpjXaG6f+Qs18WBwTT6moFpWd2fh6XUZgysFV/CU76Ge6
         028A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222722; x=1796827522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4LDXwa01e2wQfeX+qvgn8R/Tx1KLVCcR/ajOGQtNfyo=;
        b=lwXoN8c0XmepzNeaPG4bT9iL4k/xr5+B2UYoijkr0HY+SxSswwRcFNIJRnpje0pDpC
         JuGfm9Y4663LVgimf3e+TX4iPacfr3mvgHrdYvIOITLXkXbgGTCB2k367+cRozo1vnOo
         btrU0CzctP5Sor62jyP1cZZWT3hhfhhyLEbAzrCxmf3Ih9Rolfzp4AEE6t0ApX5ReFrZ
         /BojuxC2oHZGtRNMkIAtiaMSPMcN4vj0dZBxDduLi6+tT8Zr5gXi9wmclzoFCYDEWIvE
         goiiiwDQ1MH8ByPnzoLP9msfdQeFuAtABdWN/NYTDrwEqbSZnSZfgdzjJwAqRWyVItLs
         SnrA==
X-Forwarded-Encrypted: i=1; AL+hErHRNEU+zlqRRYdOMHceaFU+lwjJEE6SN3qHutFjtFjO/XJ4fYmm+inkQc0gaV3/cOEROFdwC2drLHO3UVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JOuMO/LdbweM3BFgqZP73r2kRnEgMXn3WJaqqGPekbWSloCwq
	078vGaOLn5Y21ZT4p196cQRl2WnvEp992sMf0ORLqJAPHNEHjBpsW10KKh8/K+ae4SJ1xd9EuET
	gIALISSiNCspYBViEdRnvbkWPbwZizhA=
X-Gm-Gg: AZFdTZfYRy9xqZ+30P/Fitev3JcamEmJ68lAxOgCF5m3OZ1YGYtXDkCyhkJcllBvt0f
	SBbcJOMw9Hfd/Ssv2Cl83NpysogJNVu9pTKo7uXNNPv4bUfY/KP0GLUOXBjaGEm0A3s60ZzroTU
	K11xSAboJ2vAyJPCl4kmy50N5KdOe3nZNxHOEvqOD9/xLOVmPbuqyFZ95bWRO2QnQPTU/gNPvDT
	KOOQQIhrG0YgFQ6POsIdTJn0SWlbTOig4kGXP+clSJsf/B7WL1FkIVy3KiW5byD31KkmmpeG7Y0
	rwaT1KCEOBEhC+Rs8au47rOqna+XbbB7OnTAY8f8GNuGNFijgIttZIjTNokP2fzK+YOtO3G4+U5
	m6EtXpjrwPlI538CBdb8WPpBPBsTKgIwjP1nnFQ==
X-Received: by 2002:a17:906:81da:b0:c51:1d9a:323c with SMTP id
 a640c23a62f3a-c513a88b0d1mr2627973266b.15.1796222722017; Wed, 02 Dec 2026
 06:45:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127063708.3074433-1-a.shimko.dev@gmail.com>
 <20261127063708.3074433-3-a.shimko.dev@gmail.com> <20261202-vagabond-metal-hyena-8a2bfd@quoll>
In-Reply-To: <20261202-vagabond-metal-hyena-8a2bfd@quoll>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Wed, 2 Dec 2026 17:45:09 +0300
X-Gm-Features: Aa3M54o_ewgoC_avJGMnXc_ErQELb3oFJxxkc4XCGMte6lecyKQB0BzC0lkbrWw
Message-ID: <CAOPX747Csn-J_pBnDVQCNfxymw0_6DRMC+9-e4QrQuqmCJWgQA@mail.gmail.com>
Subject: Re: [PATCH net-next v7 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	maxime.chevallier@bootlin.com, pavel@ucw.cz, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org, 
	netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Krzysztof,

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:
>
> On Fri, Nov 27, 2026 at 09:37:04AM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
> >
> > Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
> > ---
> >  .../bindings/net/dptel,dap8211r.yaml          | 41 +++++++++++++++++++
> >  1 file changed, 41 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml =
b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > index 4cd0f9730d95..84efee27400e 100644
> > --- a/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > +++ b/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
> > @@ -20,6 +20,7 @@ description: |
> >      - IEEE 802.3az-2010 Energy Efficient Ethernet
> >      - IEEE 1588 SyncE support
> >      - Internal packet generator and checker for link diagnostics
> > +    - Three configurable LEDs (link, speed, duplex, TX/RX activity)
> >
> >  allOf:
> >    - $ref: ethernet-phy.yaml#
> > @@ -45,10 +46,31 @@ properties:
> >      maximum: 2250
> >      default: 1950
> >
> > +  leds:
> > +    type: object
> > +
> > +    properties:
> > +      '#address-cells':
> > +        const: 1
> > +      '#size-cells':
> > +        const: 0
> > +
> > +    patternProperties:
> > +      '^led@[0-2]$':
> > +        type: object
>
> missing additionalProperties/unevaluatedProperties false
>
> missing $ref to led common schema
>
>
> > +        properties:
> > +          reg:
> > +            items:
>
> Drop items.

Thank you for your review, i'll fix all the above in v8.

--
Best regards,
artem
