Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340802;
	b=CRasc//uDPpU+WAMHLV2+jZ4ZdMRcSWjJQRXgg3N31HoI++2Ks6yt3u/m7mo16DwPxna
	 8JmOFXgWc4jzhyFIXqfsCkZPRQrUdIQy6jWl9c6e55tKkWTX1znZbrQNd/AVynRrgL5+5
	 LRSb7opEsnbWNiGgeA5JmSQJPVj2WePOPqUwsA0NtdrB27KKU7+wiHQBYcdR+Wa8iemhr
	 6Ry71pJEecnVX946BYj9QLIuLXB5SYHexyQ3aLZRAeuc2eRJEqL0rStcuZgeup9v5A8d0
	 Kckzn8gnpcar2iF6np0lm7Te2WJVwwQlfeTzuJQAjBePqt1qjbaORL5FCjX/kKgli+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
	b=JiL5WBPRWLQD6+a+pQqSu87j7Ug0s25c15hLpmOFomH78F+ccpFnXjnyn7QTG+te/oJP
	 CI6w6L2a/rZrp749EDpmgSDLsox4JrQ4CUhclgdJ3T/bYpnTULsfJmXBmnAc5ycZMC94I
	 RF86y4S+KzgDzKD6lcTrZOeiZwI77tsrgPkUNUtvS3N0EmRPQlbhZBJksDydq1L41EUkX
	 uir5dGlhPyXdWqNt4HDz6MFJDcJ4hZsn+b7D5iKdKi137YFjkZOJkDDe9nQEypZ4B7Gp6
	 IuxHbFW9K5JY2COXd59GW3kQ0edQKCWud92tQdpi1bdY3puPWi+VBVriIOXYePPLz3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=SvoHdYzb;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930AD606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930AD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=SvoHdYzb
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5336a723adso114292566b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797340800; x=1797945600; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
        b=SvoHdYzbRjMS+1lWk7uTwMd2jxN/MJB5DesXtUdofcxv6g2G3WPBWeop7njr/4C7cI
         426/BGtIzFNqmh2/bPaQ99RhYDpQVmQn2yFjCuDHN6p44mvHijpw/y+q+PGGTE60RiT3
         d3y2N8ocMM8zCnmCsvi9eZTfnGGyTfadhHzvEZByarZHM+0J2Vm0NXOChAI48V+e8/gQ
         O/+GB8dOHrXQgWgv6jJkYjY9Me/8EzJTXLJmpZpHv3J+EuXLj7fQ5NEjlt+PuaNmsmwg
         sfyHP06+CWXu5T6pMdx9qedQ4kzMUDFXRp+LbBMh9bf/Xux2efwZ/J77kW9vFY97aLbM
         DgXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340800; x=1797945600;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hlQuabSytUHTcT9DZEyRnw+QUda+y6ku6S2Ydn3Nd90=;
        b=FReNAVrqQpeKkEQHyEVMC8VAnUik8FwxKnC48PUos4SPnLvrGDdinhzWvg5looY4iB
         9IFTTZjfKv/Z6NfpTXYFspRLB1A5WwPmQEvowxhSEAKHBoXvlsse1ilZx2HuVLBO3KUq
         mItZQS0YNLomLxllRlylRqjpBi601lRRrxLtWmNUdemtUCefc3qBd1b5YF4QA6stb3Bz
         3iXbP8n5WTq/VPlOTLn7vUP+QOivLOqlRKtO20G2oeCIOxR9lqUNCQyHRz/YNgjau3tm
         hF0WSKGlVPdtdNzYm6N4kwyKCAK4fyvjfPBlv2KCGSRAsoCVlVv0nLYk2dIojfwzSUIb
         kecw==
X-Forwarded-Encrypted: i=1; AL+hErGiYujIuL7aKHzZNwOyKiWG/Q0yAtAy66QUEypPqqWbdQM7ySjrFCIOoowU1djPZt4bknnqRx0zITx5GZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6Bnh3Ypa+yvY9vO/1hNazclsNPErtIzrXhRZkGnwkXrX1+JpU
	S89RgpEr0fyBDkEloSBpmKGnYem4qFmNOAljVJ2F7t5el+J5eYiJYmPnTwj6WfGcAw==
X-Gm-Gg: AZFdTZc82zWpdGGCoFTeC5FBbTME++5TbyW5k+zrY3YHQsDuFFZneeN2TO8Wi0dKi33
	6OKRZ5piayXSl7tFYroo3RZJvW+yDCapKHKLJ+M5d1heZLN3pnfK5EPkVxdKLDL7183A0/1BeHu
	0SVmrrWZXwSMYFnsnQNsVSZUNv94ZNZ0VkNAmMUeZhWYpYC+jeWbkRPwyx390L9yEkoFC+ixwrX
	9DUkfez8lZ88u3XitEr5slb/v/mKbILpEG2DMyq33AtvUneKCi0PVzwY4MHyXvC/KFy7VPSPZ6B
	12K1+5tEPA6q3TbEBAsyFT0HJ9hdhUYX/0HMVDeqQ8fRIMf7MB1CenPkhbuASq0L3KMBjB/NLXe
	M2jmQUTChc6U0HQhqsZc22Cov/XwWjM/avoe1LFyAeI20JC+KPj0Z4dh+G1ukTWJBkqFCi2Pdj4
	41xsJF3sJQLHc321by6PYRoOSZZS578/rFNKNMAITRGk6XtsXTFqhCwgj+zZ5MDKwGejcPE/Pxo
	JxD/HP15mfggetlSrdaQlfUJWUct2YoBtwyY4XItJNqOCpvUYJXrrgvr9ZFGiKHx1aFpW1w3bkn
	HhnYlXCKOfZPpvaKtmOuIuR0wkufoNPJOg==
X-Received: by 2002:a17:906:a48f:b0:c55:fa75:3cc with SMTP id a640c23a62f3a-c564b28f773mr174477266b.22.1797340799841;
        Tue, 15 Dec 2026 05:19:59 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm3724349f8f.30.2026.12.15.05.19.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:59 -0800 (PST)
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
Date: Tue, 15 Dec 2026 14:19:57 +0100
Message-Id: <DNLC4ZQU18D4.BIHUSHY0TIZM@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <marcello.bauer@9elements.com>, <linux@armlinux.org.uk>,
 <tan.siewert@9elements.com>, <devicetree@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next v2 1/5] dt-bindings: reset: add HPE GXP reset
 controller
X-Mailer: aerc 0.22.0
References: <20261210-umac-v2-1-a046cb62323c@9elements.com>
 <179729471678.3136.14065000410743646590@kernel.org>
In-Reply-To: <179729471678.3136.14065000410743646590@kernel.org>

On Tue Dec 15, 2026 at 1:31 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
>   reset.yaml describes one 32-bit register as a standalone device.
> - [Low] Claim: the binding file
>   Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml is never=E2=
=80=A6
> - [Low] Claim: no driver or DT consumer uses 'hpe,gxp-reset', and the
>   `#reset-cells` specifier is an undocumented raw bit number with no=E2=
=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This adds a devicetree binding for the HPE GXP SoC reset controller. The
> controller is a single register with one reset line per bit. A line is
> asserted while its bit is set.
>
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 0000000000000..715e26f8fe41a
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> @@ -0,0 +1,40 @@
>
> [ ... ]
>
>> +maintainers:
>> +  - Michal Gorlas <michal.gorlas@9elements.com>
>
> [Severity: Low]
> This patch doesn't add the new file to MAINTAINERS. On its own,
> get_maintainer.pl would send changes to this binding only to the generic
> reset framework entry.
>
> A later patch in the series fixes this. "MAINTAINERS: Add HPE GXP UMAC
> entry" adds the file to a new HPE GXP UMAC DRIVER section, with Michal
> Gorlas as M:.
>
> Is it intended to list the file under the UMAC driver entry instead of th=
e
> existing ARM/HPE GXP ARCHITECTURE entry?

Yes.

>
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
>
> [Severity: Low]
> This might not be a real problem, but the specifier is only documented as=
 a
> raw bit number with no range. Could the description list the valid bits,
> or the ones that are actually wired to reset lines?
>
> Out-of-range values are already rejected at runtime. reset_simple_probe()
> in drivers/reset/reset-simple.c sets:
>
>     data->rcdev.nr_resets =3D resource_size(res) * BITS_PER_BYTE;
>
> That gives 32 for a 4 byte reg. fwnode_reset_simple_xlate() in
> drivers/reset/core.c then checks:
>
>     if (reset_spec->args[0] >=3D rcdev->nr_resets)
>         return -EINVAL;
>
> The compatible also gets a consumer later in the series:
>
> - "reset: simple: add HPE GXP support" adds it to reset_simple_dt_ids.
> - The UMAC driver gets the reset through
>   devm_reset_control_get_exclusive_deasserted().
> - The UMAC binding example uses resets =3D <&gxp_rst 2>.
>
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
> [Severity: Low]
> Which hardware block does this register belong to? The binding describes
> one 32-bit word as a standalone device (reg: maxItems: 1). Neither the
> description nor the commit message names the block it sits in.
>
> In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 of the AHB window sits
> between small, tightly packed blocks:
>
>     st: timer@80 { compatible =3D "hpe,gxp-timer"; reg =3D <0x80 0x16>; .=
.. }
>     uarta: serial@e0 { ... reg =3D <0xe0 0x8>; ... }
>
> There is already an hpe,gxp-sysreg syscon in
> Documentation/devicetree/bindings/mfd/syscon.yaml.
> dwcmshc_hpe_gsc_init() in drivers/mmc/host/sdhci-of-dwcmshc.c reaches a
> control register inside it by phandle plus offset.
>
> No in-tree DTS instantiates hpe,gxp-sysreg, so its address range couldn't
> be checked. If this word falls inside that area, two bindings would
> describe the same register with different owners. A one-register node
> also can't be extended later to cover neighbouring registers without a
> new compatible or a change that breaks existing DTBs.
>
> Should this be a child of the hpe,gxp-sysreg syscon, or take a syscon
> phandle, rather than being its own node? If it really is a separate
> block, could the description say so?

I have answered that in v1 sashiko run. The commit message also already
describes the register.

>
>> +        #reset-cells =3D <1>;
>> +    };
