Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428750;
	b=m1/YHR5eNqsyDvJ5cPKPIgk4X/tJ05Bafz0c/MUEiNgfVISUIo0HuTx+G2/A7kEXHJqY
	 HgnH6AHEbUWVUtF5EkJAoR+1Apo6wScoiClviUwEMI1kP4iJJkqMOU3t/Nvf85jxBol2L
	 1DSbtPnshWVxj/7LbAujvBdWByiSx078Pn0dm0LptEhc30I82TnAHsfEuok2/G1q39bEi
	 MkpafDv3OZygXBQQmDSHToWhWWes1IurT90cmtiKlYlkIIx+3KwbGXYK5I+ajjnr37VI7
	 ZAZ66BFPsbIkKEXN14Eu/xEg9jRRwPJAUTnCJEbLafOAJCWMkbb20T873npsclYtWiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
	b=doXWBzMkC8jjTJToHaTDh4kL1OwnhySql+zM1iRTOL4YigXoAfEiBfv8cRLrIg5X9SWu
	 OWHgK4yH6jzrYM6hVaeVgCcJbTitYQVttmpcT4nklkheIFjWrtevhEGLvGsBWLtbTVxb2
	 TlE+S9jrhDfmv9ZkuWQACFHTCVmu2UCevRNgTFMZDOhW0ThJHCPHjEW92UqFwsvDF1TQP
	 9D1/nOdV2lU4qW+4k4PF4E1Q9o072fepn90QrycvOoqOE+gJXwkPgAvfb5zSHoxN3Pu2y
	 KrJlfRVXWNzo14wiC9xVuh+GSIDWsLm9HED09ssJn3YBGfdHKsczNlKUowmSk+WLPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14517606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14517606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KweAuqYP
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so15104415e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797428747; x=1798033547; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=KweAuqYPph4bIjBaRVKybWB0bEDTnrxuu+PLvWTyBwNEB6ZCWBgUJDLPJp7QCKcxZt
         9FHTCXL1kFGepaFVhDdhqQQMfrH5MaGwWKXeSL9QR2OOqloNvZdmxrwlHGe9uHnMo6QY
         J6xBjn6IQRKbsX5WziEx0jp98rReYxwsSxEll63siQOHJUX5n0JnzjpsfScaXcwEN91R
         Sw8Bh1auAO/lYPGi8RUnN7JTGADrWrms4MyXGbbD0EOCam1MwDDHMZ84qVQdpZWni4PW
         1BqF0BNu+U6TDm5jKGRPDW0kijni373bIpSmkeIpoCaG/p2D3JTYy+yGIi6sUbQ7xm9G
         45Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428747; x=1798033547;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BzBf08ArEo/6CnaFn9DQnYkiIcSnBoFTWz0j200fN8=;
        b=KLiYl2/Jp8kl0c1kGmc7RtnJOe0OtJssV++QARMJ1N7XnhosWlBrq2StqGY0KfIK2N
         FJGx4dar71qu1qtmb15eaeNuj/dPmPrCzc8f7WY8J4Mzbo5ioWeJajAuHUgf5wTHDbl3
         uLR6TxGWuIfUK/tJEQCXKL6PGz1pPjevhym1TWNcS7TGr/VMfJguT8Pm17Q/ehAL21oj
         JVYPn3IxMOnuhORVaq60A+V42JdjAbofv8xUTY0mlNGj8LFwRQpP6I1coXMXm8bB3bDs
         kIdMjIJNsYXB3NMH3/Z2eHqqKgQxz6IGtLd7uytrF8hoZZ6LEpatJR2F0rJhTwRixhOr
         yaNA==
X-Forwarded-Encrypted: i=1; AL+hErGWTN1pci1bNhX7hJPGjFevrV+Ta3OLCGNvsRliYiI0sX4xNiUqNPxQackmSl+CjJLDGcDlj05t8BBmfeQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSyQ9F9JpJPxQ9bswinzlfuGw8c4+XUN9tqo0GfrPCaCbYNToX
	zBsGQ5VEe+xy0QlvgPQvlaIdrc5LV1pUQPgFl4qXh3s6wOXqu+nNlc9l5ijI3oHdWA==
X-Gm-Gg: AZFdTZfLwsxzeXf9p1vYMhvN3OADSLNUcW658dsaY8qj2TYPyhe6yXIVtl7SFEbeRO0
	B/P0k6Vitt4DwrybAea34x07QVJkS76Q++RsaiWkCq2NkRr6QsojMibxEnx+jkyaiQgIMJEZUzU
	QMH/yFQv8H38+9fuy5bLwYhFQYSTdj45s8Y8V3W2ZIimrHUs3SZYUb8nPlwTdmzg9blB+UzljoZ
	NGWeCmaNYXa1JX7CjzwY/dQmgdTUp+TBArCWMGLwXgcAF6Y3aEfWY4w97ROzn+0KqsFZOAc6UAO
	1m6QtMbKHLibZl0qNEx2RzeB1CPLvNk/47k/49DzP1smQJjR2pJyqb71uSz8wZu3Az9/yJRpYgc
	7O49wV8lHwEmH2/3bDZYGqtI5CTjQP1gOGxDxN3zpdMVmVaT0hblCRpPEArUQrhkZcERmF2q90Y
	Ykd+zMRxG+i8JnRxeO7co+3F1RmcPUzV8NmtM5wv5laCHoZm5e2ns3d4rsC7ZhCMbK6KouzpR+S
	Ja8d2XkWE+n+NJPN3t+HR3LMwljZx3xBNM+t7pSzG79e6tJMLkBMIniMHHNarBat2KKzKVos3os
	YRe/mr/5vTbPGfYpcDXDJSa7P3EnTlLSradsrp6yFnOUCP66BG955yc=
X-Received: by 2002:a05:600c:c171:b0:4bc:19d3:778a with SMTP id 5b1f17b1804b1-4bd92bfb86cmr44773075e9.0.1797428747311;
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
Received: from localhost ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm169632165e9.10.2026.12.16.05.45.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:45:47 -0800 (PST)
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
Date: Wed, 16 Dec 2026 14:45:45 +0100
Message-Id: <DNM7BA7W4XS5.2MDYJ1BHQL5L8@9elements.com>
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: "Conor Dooley" <conor@kernel.org>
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
X-Mailer: aerc 0.22.0
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
 <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
 <20261215-gazing-train-2627b7a8d0e5@spud>
In-Reply-To: <20261215-gazing-train-2627b7a8d0e5@spud>

On Wed Dec 16, 2026 at 12:35 AM CET, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 08:55:34PM +0100, Michal Gorlas wrote:
>> On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
>> > On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
>> >> Add bindings for the HPE GXP SoC reset controller. Consists
>> >> of a single register which holds one reset line per bit. A
>> >> line is asserted while its bit is set.
>> >>=20
>> >> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
>> >> ---
>> >>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++=
++++++++++
>> >>  1 file changed, 40 insertions(+)
>> >>=20
>> >> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.ya=
ml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> new file mode 100644
>> >> index 000000000000..715e26f8fe41
>> >> --- /dev/null
>> >> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> >> @@ -0,0 +1,40 @@
>> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> >> +%YAML 1.2
>> >> +---
>> >> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
>> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> >> +
>> >> +title: HPE GXP Reset controller
>> >> +
>> >> +maintainers:
>> >> +  - Michal Gorlas <michal.gorlas@9elements.com>
>> >> +
>> >> +description: |
>> >> +  Reset controller of the HPE GXP SoC. The register holds one reset
>> >> +  line per bit. A line is asserted while the bit is set.
>> >> +
>> >> +properties:
>> >> +  compatible:
>> >> +    const: hpe,gxp-reset
>> >> +
>> >> +  reg:
>> >> +    maxItems: 1
>> >> +
>> >> +  '#reset-cells':
>> >> +    const: 1
>> >> +    description: Bit number of the reset line.
>> >> +
>> >> +required:
>> >> +  - compatible
>> >> +  - reg
>> >> +  - '#reset-cells'
>> >> +
>> >> +additionalProperties: false
>> >> +
>> >> +examples:
>> >> +  - |
>> >> +    reset-controller@c00000c0 {
>> >> +        compatible =3D "hpe,gxp-reset";
>> >> +        reg =3D <0xc00000c0 0x4>;
>> >
>> > Highly suspect offset and size, sounds like something that is actually
>> > part of a syscon register region that you are neglecting to fully
>> > document.
>> >
>> I will ask HPE again, but AFAIK it is not part of a syscon register.
>
> If it genuinely is a device of its own, and not part of some general
> register region that starts at 0xc0000000, please note it in the commit
> message so that you don't get these comments again on the next revision.
> I see other devices with pretty suspect looking offsets and sizes though
> in hpe-gxp.dtsi (e.g. serial at 0xe0, 0xe8, 0xf0) that are genuinely
> their own devices which lends you credibility.
>

Will note it then.

>>=20
>> >> +        #reset-cells =3D <1>;
>> >> +    };
>> >>=20
>> >> --=20
>> >> 2.56.0
>> >>=20
>>=20
>> Best,
>> Michal

