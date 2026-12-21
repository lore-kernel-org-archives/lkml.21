Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892798;
	b=BKsgMHD6tPx7aN0V2J/k5ioGVQMsbsl5rSlvND0q/XU21bhAfleEXe7Vy19x3EFIL0yG
	 GPuwEcvzyN3OXyrgx6bNw6u9s7LgjNPNw78xa4PT9/eI1iWPfbN4D+CNR2e2cTcYQAjD9
	 QDYNhUBS4hV3VRayYxwYeNFApZEdA/ypKjWqwpV8JleAnSACza+2G7ZCvbOzcNrGEkB5k
	 IkXKSA9aPFW+5QmkqEKDNDVOFgJm8IIUS5N5P1zWqve9PLSnVy98Em2PetLKAjx0lhweM
	 My5DSg4mEDN4uZoDv+FBe8haKrmuuw1QOUYTOG7EkVBr2DsYzxDemytg+nweYyHhKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
	b=3YKxgmTTJJFWbiswUFu8YFJ3wI8XbCZiGn1gfWqNLrfvWJ8TC1IBK2CNUHNNXQ3cJECb
	 jvko/AQDcWxnkEK+Z/mydwTYB5LibGnxTzhU82S+y33bWKaY3T/5fbg2+6CXumUYT8D0t
	 THPDU449yUKV+4364jjvDELjcPy0gg+pc31I1gj6abv62JK6f/rCjkRh6SDCoeQS1q9f9
	 1zSkHcFoJOkUCnYo3zM/85nC5XtNFxaDwwBfG3I/CmRY/cmIqdGQD1wcniiSalwV6x3Nm
	 U7cFtI+9GHzI5qbAdCtqFqSGAEHQdHSv6FR5htw79bxhqi1ULnB10XcyShde4eQn7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF4B606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5552e47aa3so34778566b.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797892796; x=1798497596; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=T3ABMLoPvUoZQswZXVqYPuGgjgMMJsHBUZ6NXkXqVj9OWk6BlNfsOX6+mwlcam8NDk
         2qvudbENDWm/Jgdr6iq3wjrY4ngsa/cNgHoARZkjBEYststt4+o1m0IcHIkCd2icGuEi
         AKYj5T88P12KbyqLpV0b+MH8cZnY8XZUUYDGWMPBjMWwQfTw3matHX6N0Av2B9gEpQM5
         3z27BS5cTC8jw1+qTR/pxF2vhXKaVsIfhlGLX9MDZ+5Ze53KhL93re1hBG5bHaWDoUSU
         Y6m4jomG4Fi3+ofC7rRqf+RJyiDSzUFRi+gwz9MTp2IT0Xzuyr1Z5nbNLjlORnvAUllh
         xfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892796; x=1798497596;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=unMff4jVsISaxm10O7hqBd0oXRXeGdbbI1fXc1vrOfZJ7ujr30JK5lnSxaB6Jlpf2+
         QDDhnhqAMxwyZs3bO6JR2b7AW2svLKnbhdb94ZEu0F58+Tx3QaDKcgVyOm28TtNOrRXG
         10GBE+mSB1ePAp7Ghe7CHpAXXNEplwuCwxYv6MhQKc6JUFx2BSQZDh2R6YAkiikegmma
         RhFWh4CSKYoWFHs8xHxgpvUrxciZDpMi7e5rqDLz27Iban9llcD3JrmGhTO2OqsMYOkn
         Ym/dRenFBR9QeJ64I1x55eknVVt5iFQ48uWgn80tsLCsMaiSjBCN9PTGHMtYo4ulvv+4
         VSIg==
X-Forwarded-Encrypted: i=1; AL+hErH+32IgRfIVygW05QVQ4sAJNHasjEsilF7NPuurxhh5ovjBs9Qlf1SYgfOgcYwIc+hRwwk1av1NYLdvbho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxfdzt5BVwpRkzc9VioJmyACAE4sWIOdA+529ON1GRCbWrn42A
	nZzIUdVrbTFoH/Mdu6+85MtbbfbttMjNCS/AZbhK5eZCSKigpNa8RUMC6oiSE5R/byB/AZ0UN3Z
	mrGp8Np5b
X-Gm-Gg: AZFdTZcEHmJhH6GfZ5RAtw8SRff1Sdq1hui2nzKfwBA5SWN6ZGQzcmsF1n3pFYugxm/
	kNgLnkmbqm5DIp/D1AWnqGAaG5rmKedosEP1eDgvqwpnOJQ2nEpCDbIokdCX9djkzXSoP7qT9Eq
	oUcw2JJJxpuqup2pgJhFiHQRHkNtu7Nxb5dREg0SJdSvz2/GYAqTP/GY0QUswXkiZ67/4qBrsBt
	xmbb9XA5zWaKQe/1K4vpBt1sqZA1sZS0DrhVeY4fBd0qUi+VmX+hC9VxU/Ty32AfOrXU1XpB4jY
	X02RHIwKx1cDGlaSOAJt0JjGe50hrbL/44N4sA7kjL+R7Srstwuv29HPywUVWybyGngcm8YGWrq
	b+wPmWttjnDH/f2m0KyoiVU6vH7GTNQETyau+Tkh83WiFiiqlEVnKDhInOXy/N6T5MjiwF3L+bF
	25Ni3pUeB+qvf2NbGwCKirxqx1leCHUU/Tr4NM/6WOTwRug7v4Ze8Wbm+qQUUU1GJ15i1W939ZK
	1LXWWr3fPlhs5riZXZVGeyzwevppX7CsMuslbL9t8G3a1zIeN9jAJpZyeGrp77XuSqvyHTotWLj
	4VvPxEKR56Umk3r066dH3YIFJAJzqUNVGVHLzYWndP2f9y1FaI+vm0KRyvy2dPzWSnWLW0pRb89
	BdoK2Gytyh/FHhpw=
X-Received: by 2002:a17:907:d046:b0:c51:bcdc:15ba with SMTP id a640c23a62f3a-c599c771571mr490650966b.43.1797892796570;
        Mon, 21 Dec 2026 14:39:56 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm197516566b.40.2026.12.21.14.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:39:55 -0800 (PST)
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
Date: Mon, 21 Dec 2026 23:39:54 +0100
Message-Id: <DNQRSZMORJSC.1U2TH4G8996R1@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-1-5b09ed224277@9elements.com>
 <179787964439.3147.12386142076949050350@kernel.org>
In-Reply-To: <179787964439.3147.12386142076949050350@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
>   reset.yaml describes one 32-bit register (reg =3D <0xc00000c0 0x4>, one=
=E2=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This commit adds a devicetree binding for the HPE GXP SoC reset
> controller. The controller is a single register with one reset line
> per bit, and the binding describes it as a standalone device on the
> GXP AHB bus.
>
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 0000000000000..715e26f8fe41a
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>
> [ ... ]
>
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-reset
>> +
>> +  reg:
>> +    maxItems: 1
>
> [ ... ]
>
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>> +        #reset-cells =3D <1>;
>> +    };
>
> [Severity: Low]
> Is this 4-byte register really a separate IP block? It could also be
> one register inside a larger GXP system control region.
>
> The commit message says:
>
>     The reset controller is a standalone device on AHB bus of the GXP SoC=
.
>
> No register map or block boundaries back this up.
>
> The GXP SoC already has a shared system register block.
> Documentation/devicetree/bindings/mfd/syscon.yaml lists
> hpe,gxp-sysreg, and other GXP peripherals reach their control bits
> through it with a phandle plus an offset. For example, in
> drivers/mmc/host/sdhci-of-dwcmshc.c:
>
> dwcmshc_hpe_gsc_init() {
>     ...
>     soc_ctrl =3D syscon_regmap_lookup_by_phandle_args(dev->of_node,
>                     "hpe,gxp-sysreg", 1, &reg_offset);
>     ...
> }
>
> drivers/i2c/busses/i2c-gxp.c uses the same block for the shared I2C
> INTSTAT/INTEN registers.
>
> In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 under ahb@c0000000
> sits among small sub-blocks, between timer@80 (reg =3D <0x80 0x16>) and
> serial@e0/e8/f0.
>
> What happens if 0xc00000c0..0xc00000c3 falls inside the hpe,gxp-sysreg
> block or another shared control window? This binding would then add a
> second, overlapping node for the same hardware. The reset driver and
> the syscon users would do uncoordinated read-modify-write on
> neighbouring registers.
>
> Moving the reset function into the sysreg syscon later, as a child
> node or a provider, would change the DT ABI. Could you check the GXP
> register map and confirm this register is not part of hpe,gxp-sysreg?

Already cleared that remark in the previous revisions.
