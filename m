Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244586;
	b=M+n15ZhyktGP05Jva32cJPwaZAtwAd7TaRmeb0qNMvJAfxxfbay6ItEkzupKTyNYYPXO
	 iuOrQi483MYCdvP2L3Gn+RjeRiaqx3x7x+j7xPCv7T/0/JrieCwe+GygnXMj8DC1AtvCk
	 5OKQHtnU+fDsOBp8tPHM4hlYwQfNYBuYhnUN3Z0XmC1BYB6PuPb6mqu3p2xVYvoDIovEB
	 lMujoYVAri7OfcdEU+gV/dqaKTEKmdgnpWn2d3iXcFXOdAKi+VWnzSGgP7+FhmnBO/cju
	 MvGRXcsZ3VlAvaABVbMgLVooZZ4uF8JoK8BtdtNZtjAzcdCxkxrujsg2LoZJTVPtsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244586;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VFESo1czJPudGjgQawDs+fpxr/ZmHdSsK1ja09nzWnI=;
	b=CduGr56XDsD1Com6fZvpeJAuqbblTQ0M29Jt8KjW/v9x84V1oQux3VOTW0dK9YcqnchZ
	 0jXZJnoxC46gADtTt74TOXd6a/I3uFQqMnbyFZ7orRrDte60qa5UzsjHNALC/ivccRoi9
	 1ton9Q4KE/s6HMvN3Zx45vRsh7m1iPgHKre7vX9qtax98XxnFp8mC9v2GVt9dznRvL4Oc
	 Bepcm8/Y+M4Ay23WLwWYbG0eKSdwYiYwlj550z+9cvyVZpKXaRjXP8U7lmpC8Oc6X+72t
	 La+mUA+lr1eGlMQJbFqzpxR1YeOfANr5frIu0lMKRdMsn6dCitCZpKDgFJGuWqn+8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaONrpXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E5C606A31D;
	Mon, 14 Dec 2026 10:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaONrpXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559751F00936;
	Mon, 14 Dec 2026 10:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244586;
	bh=VFESo1czJPudGjgQawDs+fpxr/ZmHdSsK1ja09nzWnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OaONrpXtZdl+e3qvDVLPCdP380rkE0wO1ggoMXP8XAwqI8Bh+QAoXw51neg33tAPG
	 T1e0lS67GQFkYDOPmrAOWbb1xaHIDUkQV0I9UIrlQMrTpp6j4a6H0QithtsUi0dlZA
	 9ubHmEM6QKjH28YVvleCuJDEybUOZYSUPh7Al4EjTd2Le/P8v+ZKAa0wlU+OwClh5h
	 Zp/QAy40xZhS8upzHfD63RGCTieufuJgzDmoEhjKBX68AiM9usC0MIRxK+/o/3WZE9
	 RXa8FE+p/aF/p7fWynGHeuy8RDaZYlIXLWrQcbNqMIJR80TRg5ZKKAGvSSCz+V3dnq
	 nREAGB2gwjiVw==
Date: Mon, 14 Dec 2026 11:36:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Message-ID: <20261214-significant-ninja-barracuda-5e1ecd@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-2-wafgo01@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212125311.1494299-2-wafgo01@gmail.com>

On Sat, Dec 12, 2026 at 01:53:09PM +0100, Wadim Mueller wrote:
> RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
> BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd..62f0ca8e1775 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -25,8 +25,11 @@ properties:
>        - description: BCM47622 based boards
>          items:
>            - enum:
> +              - asus,rt-ax56u
>                - brcm,bcm947622
> -          - const: brcm,bcm47622
> +          - enum:
> +              - brcm,bcm6755
> +              - brcm,bcm47622

Why brcm,bcm947622 is followed now by brcm,bcm6755? Nothing explains
that in commit msg.

Best regards,
Krzysztof

