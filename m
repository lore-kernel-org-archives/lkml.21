Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364538;
	b=FEY1+BJu9PIAa55uKhv3kYxbsJC+HMisVaku/7xrPc0ggaVK+hrAKkeN3alplDtWjZFj
	 xun1iuWSDGPdFaANmT2HUA6LwrvzAF+qwRt7ErCjd4R5woVbEI9dQ8o2gvYVCYSFy/tcI
	 m4Us1MkxVYNQSOZ02V2NlUQm1o57yX+AcRQF17qFpsuZGjFfeGQU1cbfYwlDRk+5U6ZlJ
	 uKuBX3dWxzoy8dekVAlVrDUJa6HIsNpLTYzkYBoFMWEF+fvac8bbY2HqUzZl5UQTc92Ud
	 +WBGcusvu/LH4Z5oIaLgjowmK3y72Cw26+HfXVjs2yLcNtoOHjE9pkKbskZ3Th05LeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
	b=wce13LViQ2WgtU3K9eqXUoY/b8JTwAY2Q/vVzkbrxXnU5G4nJgzdprmf3vqjd2cEd+B3
	 NIYTsK/yuyi2Ro/AfqLZHUvMGUJ2voFHcZ1aQ8XhwZHXSOIloWSnIb87KdTU9xHGJqyIP
	 oPJeNfBa7LAqYV7PE7np08u1SixoIlvwKG+h8FqJLwrzJ7MmtEMSC7XsRLnCIiQLsaule
	 TraDHBLXvcnFYLKCwKbO3NutoFSGzNPkr49Fgnx7YeDe2A/3zk+W5gBTOvXjmJr2D69tf
	 uaAryQKGwzjZ/M9lt8oQGBaSMTUNUT+JkXj8LQWfBqxGxDJryB2dfRyTYhA8NPK2gEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F66606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=RZqr2CDa
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa5103so763878f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797364536; x=1797969336; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=RZqr2CDahD8Cpum4qbOn061u+cSXUXi1IXuxSrpG5ECVyLvwGL1Ki/niyEvUR7n80L
         3gl2fWgAmwk5Sc4S4v2NqfQl2uegLz0FqZEcY6MfqDHRj9WuS066tmc9OlBcTLUf7dVu
         DD1xUP86+/B6qJaW6yVBw70z6nsEpa1bA5ONrq6SNKq4DXkUNDhFlC5hIXwottFGNQR/
         cQYnFhMdRHXwRBdrXfKxsbHJBfj9KPQwWfk2JOJ416e/MwpFrSheVlPwkCsY5lt0NFkf
         kL9HowTIjJSJe2gg7QeB8C+3ktOcpblWWmMngBpnoM8OYlpEftEQ72ZPDIq7bKYEe+qj
         kKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364536; x=1797969336;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03/ZhTvArIKIQcqFtvABDb4hOZy7YJQGxpmJLD1ow/g=;
        b=hgsQzayHwVrpx1ZCSl/DT4TqHQFqCay0Fm0MWCKcM0WkNrn0dS+sCRjpzB9C2GzJBv
         7UYLx5H2X4IB7s3sHYkbxc5q3imbqOwt69tLgU2BrsTEr7/IupgZm/hlb9X/0I/SX/gm
         XzI3tHAtBpUKI6oHOQ9j2ULZhMNUsBBNX/SeExFeV4GemT1gphaAGSBOQZzoDOGCHJEG
         QCFQfoi9gn5xWC0PvHseRDkZ5HwbeGv2VRE1E2zs3NIm1iMV1WekDv1jgNSDfft424Tk
         jh2MMuS505414GE0GNPhCmlP34wpmDUmZkeo8tmolu3HEHVG3+CSIsEJVlG4pPcTbrTF
         +Gig==
X-Forwarded-Encrypted: i=1; AL+hErFHXWEMEUh8Fw1H8epry2j5DEMIjPj+fjbXOFN8ALjNahmrR2BD0y8yPN06l9JdQeCRYLsCsHgBaX2TyHE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrqJ7xFmv9ATKWsajV8/azK2ehnlvmQDNwC4UmLi0ypPLV2YkM
	u2XAsigQACedX1IYq6pIaP03plBWR03xQHz4c5QLUJNCkW05XEvkRiX4svL2UkPuSA==
X-Gm-Gg: AZFdTZcWnC35Pha4E9XOk1ROJaMW07dRosw3yYX1iACpGyhjqo35FADWD//PHpROpdg
	KVd7KFWAkIRefkdDt6r2Us7hhDvHYr/9Opvn52Of7Y5lwpOVWFBs0Q/MbV36xv9gESuABewYsxH
	X0Z7cjKR+N1P8tkpC/S8ZMBy29LFXezed+W1zLt5YsSTVN3fXhOxgla+VGdWMoY6W36vbOsTS7G
	GbzHUGaA4hLDA87S4EkKiiGPmXZHmaYKwDV01iOGoNc+mTpYNL0gJrjSZWGmKsVg5WIID32mJ8/
	mWjUXjyrpY4FWxfPWfvA73+WnpWLz8nBFLAB+4BRpXMu9zy/fHjluDiZwYCvXk6TgQmg2exTF72
	aVWkAzE7qMbJSnNOBa1zyfz1g6ciQ81pAI4IIdgyQEQPeNmDS4E6e0urdcsPaJtxwwR5LzYofIF
	XWpzjdF1VsNJ4my8/MjE03iQ7UJqFpUl+wi9bxwwWFoE6SANVUNME8gz2yo2vbL35D1K0bzX55R
	fQtS/hJyh0qs6uOb/nrZxbkjsABzcpm0r75nQcChDLzb65UYHgGDM7Z8rL0qjnp4Yt8bfPJt7v/
	4LS0NpMY/rYVtisSPh4Qh+v5n4p40JyHlAFZ/A==
X-Received: by 2002:a05:6000:22c2:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4ea5ccbf6dbmr492649f8f.31.1797364535801;
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
Received: from localhost ([2a02:908:1578:7a40:3fc3:ae4:1500:f645])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm615069f8f.44.2026.12.15.11.55.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:55:35 -0800 (PST)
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
Date: Tue, 15 Dec 2026 20:55:34 +0100
Message-Id: <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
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
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
In-Reply-To: <20261215-modify-reward-0a509c68da6e@spud>

On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> Add bindings for the HPE GXP SoC reset controller. Consists
>> of a single register which holds one reset line per bit. A
>> line is asserted while its bit is set.
>>=20
>> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> ---
>>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 +++++++++++++++=
+++++++
>>  1 file changed, 40 insertions(+)
>>=20
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 000000000000..715e26f8fe41
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> @@ -0,0 +1,40 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: HPE GXP Reset controller
>> +
>> +maintainers:
>> +  - Michal Gorlas <michal.gorlas@9elements.com>
>> +
>> +description: |
>> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> +  line per bit. A line is asserted while the bit is set.
>> +
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-reset
>> +
>> +  reg:
>> +    maxItems: 1
>> +
>> +  '#reset-cells':
>> +    const: 1
>> +    description: Bit number of the reset line.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - '#reset-cells'
>> +
>> +additionalProperties: false
>> +
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>
> Highly suspect offset and size, sounds like something that is actually
> part of a syscon register region that you are neglecting to fully
> document.
>
I will ask HPE again, but AFAIK it is not part of a syscon register.

>> +        #reset-cells =3D <1>;
>> +    };
>>=20
>> --=20
>> 2.56.0
>>=20

Best,
Michal
