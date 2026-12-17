Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501473;
	b=FWfuRgAIwnGQ+jR4HmjA4XBKS55ClVCtLvdxNTJmOER+z4PplpNgrxRsD3HYEWO39f8W
	 fjLiRkgPZR/WBg2ycYbAarGzmZg6VwYTprnKiIFI8uGNZiS4o5EkbDdc8/TA3q4dQ5Qtt
	 PLAX8yxEwRK+4lTjGGJaB+ms7Qp/XATzI4d1lyeJVZ3f2ixwY7w/Ug/FWyLSaMLOVWHu6
	 XhhUFaHDOnGmgN929OuRgtkLyG7i6MgEX0GHZ8MczefLka3c6tqHEpHV79/UaPeLQjhc1
	 p/a9Lh7OP/a7uSz9E06bL0L+pTfg3rjEQHBlGNoWqe1+HMwah9GKEjsq0mR35y89B0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501473;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-ID:Subject:CC:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=cBWd99pEOUiI0vhAqbGZkwhcTR1jQYcBGLFy4hm0YX0=;
	b=S6J53aKTPS1YXmmwZvZTue36X76faIQKTxJMJn2iAZi62HiQnRDpCeNvjcHR9o0h0MJL
	 EydqfBUFCGlrT9mWmNJxtGxs9JAez+Xp4QWOzG91JULzwuRMaC+AwV9vkKhXPzEmW8m3n
	 U0LJ1aggnMDOgyqr0ZSY9ipRpzMbNhcd9LgCIGJy39bQjMJx0t5D2eyyi0+TBOuH5Ws/0
	 wFp4j2kGLGKIODCdLOCnbS/HHuSKleXmASLpu9TQ79OlsN3mmda2ybpKhim5PR6OzPrHc
	 ZQR01ny6HKhYMrIp8N0mBO7KI7XSAOtLYQPH8c2s4z8l4TJNwZlw6GPs1IuoJksxpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=HK0qp1+6;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE4606A31D;
	Thu, 17 Dec 2026 09:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=HK0qp1+6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797501472; x=1829037472;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=8V+Hau8e4jVgr+MNb/5aHPWR2ZCa7AC3sWiUL+ITuMA=;
  b=HK0qp1+6HTAbSWeXPBNrdevdm516g4EU5Wok/Z4MM/7X5GDoPAjSNT/U
   +Ab8qj/T2Pwjh86iqtvrz3RtPvlBFF/Acp84gV5fCoRRqutjyqixP3xgj
   ARG3sM2xLR2bNnQkmOU8Q7VBBx0ZA05N54foL2GYcuTtOsWTb5rNproGX
   QNoPlO7kPf82wJY4clrrBvKQWSNao7glu0aOC92DA2ufECV1FQ7522pSB
   gTr2Z21lq+iOs73IWYvAu6a27JO71fKSM/ejhxGoXrQTle1JwW/4UJe8a
   +AKJsUqqhBroajCRmEGuIveJtlkp1SZj8+RXJuariGmzbmUc2uI1+wvrk
   A==;
X-CSE-ConnectionGUID: 4Mqv7/mjTRWX3UJjL+MovQ==
X-CSE-MsgGUID: GjDVzlsDRfqkHv+5pq05oQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794898800"; 
   d="scan'208";a="79085910"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 17 Dec 2026 02:57:51 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 17 Dec 2026 02:57:50 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex03.mchp-main.com
 (10.10.85.151) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 17 Dec 2026 02:57:50 -0700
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
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 17 Dec 2026 10:57:49 +0100
Message-ID: <DNMX3B545VJ7.12DGDVAX84HBU@microchip.com>
Subject: Re: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x
 switch family
CC: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Richard Cochran
	<richardcochran@gmail.com>, <mfd@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
	<devicetree@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: Rob Herring <robh@kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com> <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com> <20261215201222.GA2569258-robh@kernel.org>
In-Reply-To: <20261215201222.GA2569258-robh@kernel.org>

On Tue Dec 15, 2026 at 9:12 PM CET, Rob Herring wrote:
> On Fri, Dec 04, 2026 at 01:02:38PM +0100, Jens Emil Schulz =C3=98stergaar=
d wrote:
>> The LAN9645x switch is controlled externally over SPI the same way as
>> the VSC7512 described by mscc,ocelot.yaml, but the two families share
>> no child devices. Add a schema of its own for the LAN9645x.
>>=20
>> The microchip,lan96455s compatible, the smallest SKU of the family, is
>> the fallback of the compatibles of the other SKUs, as in the switch
>> binding. The children are the microchip,lan96455f-pinctrl pin
>> controller, microchip,lan966x-miim MDIO buses and the switch.
>>=20
>> Signed-off-by: Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaa=
rd@microchip.com>
>> ---
>> The $ref in this binding is to net/dsa/microchip,lan96455s-switch.yaml,
>> and the MAINTAINERS entry extended here is MICROCHIP LAN9645X ETHERNET
>> SWITCH DRIVER, both added by the LAN9645x DSA series in net-next and
>> expected in v7.5-rc1.
>> ---
>>  .../bindings/mfd/microchip,lan96455s.yaml          | 132 ++++++++++++++=
+++++++
>>  MAINTAINERS                                        |   1 +
>>  2 files changed, 133 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/mfd/microchip,lan96455s.y=
aml b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
>> new file mode 100644
>> index 000000000000..82f7c6290004
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
>> @@ -0,0 +1,132 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/mfd/microchip,lan96455s.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Microchip LAN9645x Externally-Controlled Ethernet Switch
>> +
>> +maintainers:
>> +  - Jens Emil Schulz =C3=98stergaard <jensemil.schulzostergaard@microch=
ip.com>
>> +
>> +description: |
>
> Don't need '|' here.
>
>> +  The LAN9645x is a family of ethernet switch chips without an internal=
 CPU.
>> +  The chips are controlled externally over SPI. Besides the switch, the=
y
>> +  contain a pin controller and MDIO controllers.
>> +
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: microchip,lan96455s
>> +      - items:
>> +          - enum:
>> +              - microchip,lan96455f
>> +              - microchip,lan96457f
>> +              - microchip,lan96459f
>> +              - microchip,lan96457s
>> +              - microchip,lan96459s
>> +          - const: microchip,lan96455s
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  "#address-cells":
>> +    const: 1
>> +
>> +  "#size-cells":
>> +    const: 1
>> +
>> +patternProperties:
>> +  "^pinctrl@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/pinctrl/mscc,ocelot-pinctrl.yaml
>
> Drop this and add 'additionalProperties: true' here.
>
> Otherwise, the schema ends up being applied twice.
>
>> +    properties:
>> +      compatible:
>> +        contains:
>> +          const: microchip,lan96455f-pinctrl
>
> required:
>   - compatible
>
>
>
>> +
>> +  "^mdio@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/net/mscc,miim.yaml
>> +    properties:
>> +      compatible:
>> +        const: microchip,lan966x-miim
>
> Same changes in here.
>
>> +
>> +  "^ethernet-switch@[0-9a-f]+$":
>> +    type: object
>> +    $ref: /schemas/net/dsa/microchip,lan96455s-switch.yaml
>> +    unevaluatedProperties: false
>
> Use the same pattern here too.

I will apply these changes in the next version.

Thanks,
Emil
