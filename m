Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852152;
	b=Mr0v5XwyUFEC8xXj/6XQj6P9zTHWNttSQzHirwOMHlMSkC+AQO/1NbLybjaoMwqIuGTc
	 iDGU2eS6HpRM2QRNE7biMaX9AwnE7DU2SNKmKgVEuP48cQ3jPEKPvXEdh2zsnjMRaG/4R
	 N1gZRBO7GV1i4DykEbdc8brFiE02OSgofqUm8FNmK6jGW7X8GR8H2vo+EWBBHhluxSF+k
	 nYdsmrQY+eMkT/1Qbf417O077IrK6Sik8JS+lw6zDes+rkaZus1J3sbpRw+I/CiFGsKrc
	 G0V0NFW9uSv2J5vJtgNOZ+XxR9c21wMr+1eGpvuuUoudgKA+N7C5UdZMQ16vyA+UFyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
	b=F08COdJSpPAKtKhyrDexPEHzuT708Z+51F+lWlEincDyfcAJhkgejk3LtJ3S3T0yr1Na
	 OnTX1lx4oGOPM/IHJi8wpgtI7eOfArBLnClCzQeSKsRFUCSDSTJKjPyGb0a+rRxbA01B8
	 BHB9pLn/ZN1ZjsRDUeOl77QEjJqt2QA83Ipo/nOSdg6g29HHxKETVtmuFYf7E4vYaVyk/
	 UfL75l7PXAbc7zbFf40Xp9uXS5IF4D9UndnJu+tzfwoCmID3dTVhRI3wRPcKVJ/i74I9h
	 tl6fqtUw7sxE78MWaolodCP3/JzCFob0rGm1Vxc812IcVqDTC8ch04drqRYYKuRtHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=cmxyOKLu;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9617606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9617606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=cmxyOKLu
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso27885e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796852150; x=1797456950; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
        b=cmxyOKLuHqx9UqDpS7F2Y/x/WOk7EGSO+NGXdLjj/F1/uVITW00utZdBfeIOcBW+xM
         Qcbzqurf1gtCAG8Fd7TiuIPHLlQqUohMf7FVoOITdV5TCrgDdzhlpXqJB/3hDc02cPM1
         oH3ntT+Vsx7hIz0jn/KY6MxnDNBXM6dTBGAU+jCSbA5CWFI3s9h75MpdhCehTKCVuf/G
         7jw/Ku2M1f0lFOhbT5NWv/eXmI/9uNCBaPyg63GX1ys2fG65nviJMxFA07VIIYQvAZY0
         7f6BUZK1Bjw/mdL6OWZgapXa9+VYLFxxDFNZ0M32QaCRDRRUoGWHGn12gbnfOwNvuxDR
         QLTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852150; x=1797456950;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2xyFu9W/Kni2S3L/VIHdRrgx875njRl8s2xXrzPn+Q=;
        b=wCa/aSF3rLiv4fZH77Pq4NLKVA052xIa2mOxG7wbOKl+SAVf236i7wm4hMcB1lsMv+
         Go0l+laMmpVBnN4+k20FtwNv3TA9wr96idtL0/tbrrf7pcrTz2guvMObnUBdXBJzd68z
         r43KrTyoBCS6P9bHPwUWhuHv7V+srd8RWDsnDOroCPkcvM10+pxUoYF7hVjDFphi/NzO
         FNIucIKkOrVkyfclX97OAzbXRKQLgVyC/9e1xYfNKb3mivgP5rac9ff5akaOF3h1dhQc
         NO8ZyI86CV8PT2u+LL00C2zK3LA0rdXKA/sAsOIxk+HdoQhhqtiMYEBA8sTO/WuH6CeD
         AhAg==
X-Forwarded-Encrypted: i=1; AL+hErHm9Wqb+5IoZhkHor+GwdN4YmLiiHWOsAPIsHv6h9hS4A5Uc56ywBZkAjMqnVvt55BFGglbVhOceu8pUkE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AylywMHlHDd5ulgpLqwAbqxo8JAPhN9Mo22Etzyrpuu/Jp4bw
	4/V3ig9UCaZEuY66+iOYVfrwWLF2JK6E9XiEnEXyAHPd9AtEwMuQvXbPyMda14by1Q==
X-Gm-Gg: AZFdTZfwiWyfG3J+yjXhAX4XJ5M2nHIiEemtdFbhSIsgE/c8tTP/O4r3aRfm3171Mnn
	d+Sz/Y9mvnT4snOf8zxieCKA1BixM5+irXVDQYww6eo00aeyJ1po2Lt6dt2Akqf8UVAmhRlDwN3
	nrqRh4s9t6FUfwtwxXlR8YYsLHDx4c/rpHp4X9aoY2ydVW7DpQ4teVf1Mk1M0M0vevsvcZv55Uu
	R3zq7yDmkj/bb4u9PgRA4yraSM29t7Viz3hKsNeF7X0HyqizsH0id9d4hREo6QUqXGD2mrnIOvF
	R7ExVPfO9le5icbm9HjjwTOY1e4Yq4pS7fnRoirIK4thdYupwirN4TaZ2VixsJwyYUZfKBmKxeX
	eJpVKNx/pgLZx5n3HDJVtdZUOAykJgfx/zB96OzOQrZIkD57LdHB80cbBKK+oepFVDi6Lh0Zzlt
	Hev4MFKv+F80hVckBX7aHQ5JRD1ENIbo0eT4Nf1Q/NNfyWcKI1X9U6HKFKgbVhnf/bsJVHHzwwV
	8LUabH3vQt4L67EoEG8aYRh0L/ZMMG8AMIM2lqb6O5OXil1mT4TRdbXH9EWq0XfclvPxkfZwqr7
	SquDvoRR+k9UOsbbRUxOk+9Xbg9T0qdqFnOFa98FNzW2K7lrE0P5C24c
X-Received: by 2002:a05:600c:3acf:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc0ed40540mr72674805e9.34.1796852150075;
        Wed, 09 Dec 2026 13:35:50 -0800 (PST)
Received: from localhost ([151.241.171.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1ab0a96bsm6622435e9.5.2026.12.09.13.35.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:35:49 -0800 (PST)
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
Date: Wed, 09 Dec 2026 22:35:43 +0100
Message-Id: <DNGIXB9MB6OD.9Y6O4DM50QYQ@9elements.com>
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next 1/5] dt-bindings: reset: add HPE GXP reset
 controller
X-Mailer: aerc 0.22.0
References: <20261205-umac-v1-1-0796aa6e51c7@9elements.com>
 <179684248206.3148.17154029595477835803@kernel.org>
In-Reply-To: <179684248206.3148.17154029595477835803@kernel.org>

On Wed Dec 9, 2026 at 7:54 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] Possible wrong hardware description:
>   Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml describes=E2=
=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This adds a binding for the HPE GXP SoC reset controller. The controller
> is a single register with one reset line per bit, and a line stays
> asserted while its bit is set.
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
>> +
>> +  '#reset-cells':
>> +    const: 1
>> +    description: Bit number of the reset line.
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
> Is this register really a standalone MMIO block, or is it part of the GXP
> system register bank?
>
> GXP already describes its shared SoC control registers as a syscon.
> hpe,gxp-sysreg is listed in mfd/syscon.yaml. snps,dwcmshc-sdhci.yaml uses
> a hpe,gxp-sysreg =3D <&syscon offset> phandle to reach the MSHCCS registe=
r
> inside that block. hpe,gxp-i2c.yaml also points at a shared system
> controller syscon.
>
> The example address 0xc00000c0 is in the low AHB control area of
> hpe-gxp.dtsi, between timer@80 and the UARTs at 0xe0/0xe8/0xf0. System
> registers would be expected in that area.
>
> If 0xc00000c0 is inside the sysreg window, this binding would put a
> single-register node layout into DT ABI that doesn't match the hardware.
> Two nodes would then describe the same physical register.
>
> The later patch "reset: simple: add HPE GXP support" in this series binds
> reset-simple to this compatible. reset_simple_probe() claims the region
> with devm_platform_get_and_ioremap_resource() and does read-modify-write
> under its own spinlock in reset_simple_update(). Any syscon regmap users
> of the same register would use a separate mapping with separate locking.
>
> When a single reset register sits inside a system controller, the usual
> approach is to make the syscon, or a child node without its own MMIO
> claim, the #reset-cells provider.
>
> The tree doesn't show where the sysreg block starts or how large it is,
> so this overlap can't be confirmed or ruled out from here. Can you check
> the GXP register map and confirm that 0xc00000c0 is not part of the
> system register block?

It is a standalone register (as far as I am aware). The HPEs downstream
tree that I mention in cover, have sibling addresses as separate nodes
as well.
