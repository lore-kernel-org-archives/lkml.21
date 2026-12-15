Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368427;
	b=oFWgjlBxksZuE3cxYZr2KsLXQ02XCFJPh01+8NkP4UEPWbds8r1qgwztZB1lgmXlTAvc
	 d+hcZ7qI7rtSDDikKNlhP+SZ/rmJQNicC6ccD6q4cuxUfcQSppS68JXcO3sFiQotjqWDQ
	 dSz+3M38bwwlgKACLKje7QiUIszZnGR4JWEcy2/8U0JqUrFbm4eziCnUtufs82HodW8L8
	 ZFRIX6bWIU64BEoZ1WTmRyfJvU4vO4kc6BmNPApfBzIq5hq9PqHrJBI5G5YiYd/Q3/QKm
	 xffER1E9EM1ZivtVS1SZ92u5jtIzxjWTULqeN8vaZuJWpO1VFmwZUho/RmWsPeBDEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
	b=2m9t/gJUwKhnuvYSpW5pfSIjJS2oXzHImTqg8xtAekF66d5dXPCAOkrhe14MyTOQV7/l
	 tbiDLgGYCrrwFbisXMAgLiIWe6wezRRe97FLj4gGcA02W25MG7KjRcKmkXauW4Ghoi5Dd
	 6nBjDPKKmmO6K3u88WOW2lhQrdVH2tNOZLuxK7hc0InmsO7FbvAEpAnfrikKJJ9cHFGoG
	 DQM6beEpPt/NidnFGrLkuX0tk1qYrbubr/H6B7K7ZWAQ99qzl7YHOyHyM//TUOCxAipFR
	 RSSqZMzpxCe/uluSySesD35rmTvrbzHdz0Y4C2Bl20SrPggcnLSqhzz8IRyteCg/HCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D3B606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D3B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Bhgk0HJy
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so962816f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797368425; x=1797973225; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=Bhgk0HJyG2i0amyYpnsyJ2ZYHRjxZH5h5VI0zb/RynIJLU1mqdQJUZQbu+2YrCKVlJ
         j09winCQKoC9plw5hLhB7Ww0pTyYvwL8maXywXZqLCeKaqF2ANOqAYlQU5c46vj9BIgY
         AWrAFid/EUcwgJhIHGeUB42Zdkr2bIVuqgJc/4zmG04g6FDblliXXxAO2jFYBmEGmVdK
         TmRTpHcWNAV7ynarJZHWWFsP7lLG4GX4mgObbXdx4kaXDmzl7vGtlWq8hBPGuMg2hHz2
         FUUMrE1LD3We3FMf6bNsxPxGAzLbgb4dAPt5ZUKDW9/1ZDsCWL2foOs4AVbM+InhF+3m
         32Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368425; x=1797973225;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvjBOnauAeSfp5WZjupik8G69MPXuusNOnDp197b6MA=;
        b=sTpGRD/iQT/LMxlJWqx+qAy7kV44Qph+t/0vCitYfewlNM0VQUYbmMfNzIT6aVteyk
         hR5T5C5XU7wOuhJ0my1MCJ+jCtH5erUBS4Y9IeBuHhybZbec9NC7Sw9gNK7PJAWrXdSt
         SR8h40hv86YkBTII7JpEUso8CZvSijEZ/TYWcYH6481D7KmWanjeXuUIWNNIQohaxMWb
         kNe09O4ZjgM9X74MlTDDdLtzRKIRfEEYN72Jm8x4/Dtl7OrU8KPwrMuaNhd90x1Cb8fy
         ceW7DlJ90e9ulBs5ronRuEAoofjU7CZfOsKs6pqzvch5pz4bU9qcYgJpfdmwv1kBnK6S
         ARQA==
X-Forwarded-Encrypted: i=1; AL+hErGDUcjijoy8uMmubaZD07EfsWCyUt0x/T39/l0gjAfBNb0XVNN2cWBjVVxOiL1RVEkg/nExJkEfazSzXDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSJX1ygXmsHtIvnXDjlEYJH8C9/iay1iIEsHQtoKhgMRxL6B9R
	98GxN9vJ33jQM3QGzLRGHRi9JVxX/Iw4brVof+LiVXrM9sSxaGeYHKgwDiIxNgVrVQ==
X-Gm-Gg: AZFdTZdmjfOGsY1T/1GAx5ZRAO/P7F2OyJ3vT+5n76jT/ozllJMVH2n/05tYwroiQmF
	ZF3EDHt8XwWVdsP2vPflqOa9b0XC+6I3V8Z4BZwZbwT0+GX0GyR5VH0V+tHyPKs324SiNQCsJ4P
	qQTAA8X9lolHpImKrHhBB+M6vaUDzen6giSdFdi3ygpJEcr5Z0DiUL5QRWLZRlyLvZdjeEWkfqK
	5cTD1LBvzHi8LDSC5Nxx3p9aEzkFRSOzn2goqM5XMQ2uwvOBbW+/kDkvuJL1pZ8n4gBvmJ/gdjg
	LM05YOLLMF+/y0fo9JC/ccp7iRM15FhiN9K7xYPmZf/kbcR+44UWWKukFaEtmiJkxze882hHrl0
	o10MyeXXW8GJT6OB4m3geEb+T0q4Gyzws0szZLtS+SLu7WfAYr3RnoTAondwckbaQHXEdV4sJuF
	ZfVFJr8dmSyejIvqy15ieM/EPrSPcLur+tWReGP7csqN9ioTVSW1u6tO/amEzASnmt+DMs1GiPx
	CAUVEX//NIQpd/cXbTkf10ZVO5CtjhQ2nAkVOGIM2lNjh73PoQQOuEzw52RZSDCohAkEkgbDWeC
	3dInifvFwLVEVvM+WHarKlzPW/TIz0ddNNoyLNf04wBEM3/1ndLvrg9XybQ=
X-Received: by 2002:a05:6000:250e:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4ea7eebc515mr116969f8f.38.1797368425218;
        Tue, 15 Dec 2026 13:00:25 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm816398f8f.20.2026.12.15.13.00.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 13:00:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 22:00:23 +0100
Message-Id: <DNLLXIO2T1YG.3EABOPVNM1PWZ@9elements.com>
Cc: "Jean-Marie Verdun" <verdun@hpe.com>, "Nick Hawkins"
 <nick.hawkins@hpe.com>, "Philipp Zabel" <p.zabel@pengutronix.de>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Andrew Lunn"
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Heiner Kallweit" <hkallweit1@gmail.com>,
 "Marcello Sylvester Bauer" <marcello.bauer@9elements.com>, "Russell King"
 <linux@armlinux.org.uk>, "Tan Siewert" <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
 <20261215-hardened-wilt-936ef44e4a49@spud>
In-Reply-To: <20261215-hardened-wilt-936ef44e4a49@spud>

On Tue Dec 15, 2026 at 8:20 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
>> From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>>=20
>> Add device tree bindings for the HPE GXP UMAC Ethernet controller and
>> its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
>> Gen10 and Gen11 servers.
>>=20
>> The GXP includes two UMAC Ethernet controllers:
>> - One connected to an external PHY for dedicated BMC management
>> - One using NC-SI for sideband communication with the host NIC
>>=20
>> The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
>> accessed through a Clause 22 register on a UMAC MDIO bus.
>>=20
>> The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's rese=
t.
>>=20
>> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 ++++++++++++++=
+++++++
>>  1 file changed, 156 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/D=
ocumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> new file mode 100644
>> index 000000000000..9cde099faaea
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
>> @@ -0,0 +1,156 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP UMAC Ethernet Controller
>> +
>> +maintainers:
>> +  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>> +
>> +description:
>> +  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
>> +  network connectivity. One is typically connected to an external
>> +  Marvell PHY for dedicated management and the other uses NCSI
>> +  for sideband communication with the host NIC.
>> +
>> +allOf:
>> +  - $ref: ethernet-controller.yaml#
>> +  - if:
>> +      required:
>> +        - use-ncsi
>> +    then:
>> +      properties:
>> +        phy-mode: false
>> +        phy-handle: false
>> +        pcs-handle: false
>> +    else:
>> +      required:
>> +        - phy-mode
>> +        - phy-handle
>> +        - pcs-handle
>
> Please move this allOf down the bottom, before the example. Only when
> something is just doing an include does the allOf appear at the top of
> the file.
>

Will do.

>> +
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-umac
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  interrupts:
>> +    maxItems: 1
>> +
>> +  resets:
>
> No clocks?
>

No. The only clock (TX clock selection) is handled through UMAC's
config register (UMAC_CFG_GTX_CLK_EN/UMAC_CFG_TX_CLK_EN).

>> +    maxItems: 1
>> +    description:
>> +      Reset line of the UMAC block. The line also includes UMAC's MDIO =
controller.
>> +
>> +  phy-handle:
>> +    description: Reference to the external PHY
>> +
>> +  phy-mode:
>> +    const: sgmii
>> +
>> +  phy-connection-type: false
>> +
>> +  fixed-link: false
>> +
>> +  managed: false
>> +
>> +  pcs-handle:
>> +    maxItems: 1
>> +    description: Phandle to the internal SGMII PCS
>> +
>> +  use-ncsi:
>
> Missing a vendor prefix.

Will move it up to the ethernet-controller.yaml as a separate
patch.

>
> pw-bot: changes-requested
>
> Cheers,
> Conor.
>

Best,
Michal
