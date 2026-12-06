Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541798;
	b=Rymr79TvKz6oxri4ZHkMnHeHNRnzMxGVgWK35QmRFS2g1op9wlKu4EoknkL3ENV+1bkl
	 OukNVrWpTBR3ugddHvxcLxqJozXplelGzetyTbzB9elX7QYbo4pWbUC5a4siZ3umxHXXx
	 l5AXwH0yrHbdMJa6kUY8TAylcLFwvloiQLHD9zhzE7Ble0v/COpvidx4DX3lpCQyhCLHd
	 R7IsZqizR/pp9QqrH+K3nzmxoRS9e9PQNf3S5bFOiWT02THX+ldHpZbqL60/v1E+nt8mx
	 x3ggjkc46HXzv3x3yibpU2kEZby1DSxprvYVODSJKTCXipqd0F5v9pqbHh4FQoc05FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
	b=ZN36EE5Lt8pTWipWYF2KclZ/hxRxAqLbpvpVa4hjRBrbyq+CQGgngmrjtgTHvGEzwanT
	 /tSWgerkUFPft8Y1Veu4+o7AjgpUtxJSR9oHbIJYtK3Afa8FzN/v4b3IxXmHF2MLxCOpK
	 +c7vEuoYDrwbK8lY8hSSa/6TlWtUCmpVgpIf7vy9EblJ/V57TJmTovLBfcIi5HbUoMnMX
	 PSHeJ+bFI0taIw762xSP0+kO9SgbAxHiRjjl0Q+W9dEP95n8NzyHKMYl39ZaOj99V0SAE
	 f/SAtqx45Ts+wwGtudCaCooL0Ehkc1ZtgzIX7aZTWVYv5m0i3WFkQq2y6WgHdPYWIFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E623606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E623606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-48ed188ee81so1189153fac.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796541797; cv=none;
        d=google.com; s=arc-20260327;
        b=apbTpzL85b4Wf/S5rxzLTNNJyRXnX5FFlEsOYzlh4v5kQCfONHHJzOctbhulS3iqp3
         mqcHUZARqtjRPABEqpPUOm90MjGtn+qlC+ocuDRKJr54sjTRwETds1ezBHXn25/K5QlZ
         BnCdcapaquAOl6azBafPvc1qXEtltEYlWXrjwi0jjbkNp1bM8gAsWRqFBCDlJQ5KfyrS
         o0lzXf+j3HebwS8ZB9XTTNHuiGY36X2OnNYHJWJy1nA2jLdDnaeNlRt4JpTWpfBG5bF8
         c5lE3+Z5pin4FOjpMlNEltRpOAC9MYDtmEWwT17EOVnpvhSiCsV6d0Tehd0g8fjyOfkS
         GAPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        fh=XLD0PacgQ9ot5l1RHwVWPsad1FpXI9U+Js/8XmhHj4Q=;
        b=OAHRD6kE73h6kg32yJH5aklMPadoyTnjG04jbq53gcQR1QSZnr23rLUlUr26VPcEIe
         a04Vz63qNiOn/d0efIezkqfJAleNG2NHpxEfWulkouMN+u0B19qQZyDbCmfxrhjgv2xH
         VzceopwhZHH4XHzXxMSAZEy+qfR8hovREJFyDz6kmRYH/Ej0AuKGiZK440KT73HWXoij
         uk7LOPzC7OuhAd0qLq32OrjY0oy+KaDYZrvtEUkf0V+3tGaODPgDpkuOsECWS0QddsNq
         ksevhVtq3Bpqej7vOV2I3RzI+tTcwY5tIVXWdXbua8brFu45iEr3CETbm9Y7/oy4BOkF
         KnLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541797; x=1797146597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=HDk9K0a8QbKuY18N56pcud2wyWXIBHChmEhzOcnuKCD7carRgRMmbimkQsERA+g3po
         0WeYASoCzM3OQiwiT2ulCR+jv4TCbbEoAqpBgc+EZj27syf476+l2VY5AyYro87fOrBT
         TOxNpaOVlro6hkVYDsXoTxwFLN7PZ43+ZaH0KKVKJK1JB5UcDSbh1mHAtc1ObsONtLen
         ksaXU1KoZGH9qy6CoISzIQirW/b6z8Uv+aQMNNsOhRkG4ztB1yw3zDrLTqs7fLtuv2JE
         gTnFS0mxzoE7Rpqf1lO3wKtnSAPTG9wCfyLouLY0RHNPNoSaSxUV4COVSmWYqzG0psBG
         2u3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541797; x=1797146597;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=wybVJa8jHHB3iWXyE6Mr54jcRD2v/KuhMDpic6Ai19FunlS2POhAsk7Hic3iy+NYsY
         mrrDBlJ2KIy62koaSfN6Vzjhv2yBrCEbQD5UY2BP2sQuLF8F6Gdgqxr6sDN14HYyqr4I
         Wu2wysamRN1qs7AcrmzwUF+nXsCMhSOyD6Lj91JEqomYBspRVYl/tg3v3o6qaRFlS+8B
         BqR2NPoi498wvuIvta8t4t9n1ZcEfg69BLU76thc79CaPaD+CCEOeV5CNlQdWnmxqpZ5
         egKytbESAoTWRX7mAFbJ3U1fqF1AmfDN827T/LIhpCX6l7LESWNgJDs9U6hKmExBFM6E
         +s4g==
X-Forwarded-Encrypted: i=1; AL+hErEYuI82VLxBsqxJjYUB8fmEFxyCL0tUES1QaTAquQw9VlelW0w7v3Sh9Jb+Nc1Im53LtqwLa+LeTIjcSVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vHNYmRDuWmzhMmcd26gA9+pldEiarYqXc5o5u826nAphmGkXO
	O2hVvb0cdH4yY03FiSOsnjvNB9yfeF046jcR6neZHlFuAz7T8B6LdHOq3SZRfwVZOXY+eIc8zEj
	yoKe3RQN/fs9XMfLT3vAYFPyx6BTEli8=
X-Gm-Gg: AZFdTZcn9zLlZnw84S70hDlYRfE3eGkKZ/cgko6HuBh5ax/SwOZP0urE9y/ntug8Fjw
	asJqcJC6xQ0nD6L0FsWxwTOTLce70uweX6hWzbc9583hdbjFHVZFy8kyJQ8zo8Imzm2VwhnEzuR
	8vSCQOFjMqGYl9RMTzXmTSvj6X4Q8Vi3yiS6f6wY2Zufyq0YFSm8m7LbBSTxFPpQW0xS4XM+DLE
	NcHtSjKIeUmX4QsKfh4QrQVO4OSh2QaDlrSAfigBZsgPheKngnKkBR+oP73y6uEveFAuMnnMxwj
	AoJMANKenExt4YxmO5UHUh/s+/cI/CZy1eohlNTctD1ONy8yEGbodf5LiQVGtJoaTtlSYH+7lhK
	POSkbyLRrgVg5SV55qVhg5kF8OzpuIhv5Muy7loQyrF9vvMPfjRK2CNGHko6oXcJnxz/+hdNFvI
	JtjHPOamyAjKDRYheR87nJDureIPHoOJE=
X-Received: by 2002:a05:6871:54d:b0:491:a2d5:ab31 with SMTP id
 586e51a60fabf-4e3d4e69112mr6233969fac.12.1796541797081; Sat, 05 Dec 2026
 23:23:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-2-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:22:41 +0800
X-Gm-Features: Aa3M54qfB2PDcEfG9OMQd4l5KDhjsFohIkjy43ggTjK-EeoWGI7bhf1GtUDuPHk
Message-ID: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:17, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
> different, so it is not compatible.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
>  1 file changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 000000000..0fcb6d086
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: RX
> +      - description: TX completion
The block does have more interrupts like the WoL interrupt. Based on
vendor sources:
SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
SYSPORT1: SPI 102-107

Could be added later when more functionality is added
> +
> +  interrupt-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible = "brcm,bcm47622-systemport";
> +        reg = <0x80400000 0x10000>;
> +        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "rx", "tx";
> +        phy-handle = <&phy8>;
> +        phy-mode = "internal";
> +    };
> --
> 2.56.1
>
>
