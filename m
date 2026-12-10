Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890616;
	b=3Mw8vU0YvEOG/7Lr7NfQDWRyMMeoiR895EQyUeAgYMYQn1foosZqBu81/tMtq9EFEO/Z
	 nXOsuAwTErzWAU65578EXWu/9u/zCtAmlLKHS0h5DBd/uzIhp3OGqVmtGTG84GDy2FNB4
	 yy8OHMB2ExTxzcCmlfeDqac+o33r3sNkyjVJCk6wU3RpHA/oDwxJUEbTAmfaBaMutqGW3
	 Eieq+lMBUCr13N2CR/Ab0UZIYU+zQ+JQ0fm7zSApidQx5zHAzLDhHhMCdDew3rm9oSlw+
	 FsXl634bW4pLISUuOs4wmdGkW6U9mWopUOAqz0EQmLXRF0DagGimsq1YjShRznPRHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gw47684CurCHKDkzpkTtJUQlTIaex/iQC+hv604s+tI=;
	b=47L80m/hfWo2qwr3vPZOMFe0E6zJUUv+Dt26173VP6HSPLFeD7ftI69mtNXDBnmzyCbU
	 dw2wtcyb5JY+Ii0l3DOzibE8GoSknrJeyGs8o1747q2t4L1+Ad+hKUSwuuis25zLU0cYp
	 ks9ZOgnU/+y/mTAfN3HU9/XTGUtiTZ6aUHnFTrM8Gg9jeAR2+c1mi10a3u7R920wm2Ab5
	 /DHgMAIWRz5AaWpNYVdHLaphHcCNoCB8tOsc8mNMMerBu05HpGp5WtG9SPa9ivHx39A+k
	 pDEBE99SbhFoZdTEV7nEIzVbmkZ8/8RAYUUYuA4ZJfSz2WGRWK8pMlg62AbqntkmmSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LjU9/jt+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070B3606A31A;
	Thu, 10 Dec 2026 08:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjU9/jt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C691F0092B;
	Thu, 10 Dec 2026 08:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890615;
	bh=gw47684CurCHKDkzpkTtJUQlTIaex/iQC+hv604s+tI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LjU9/jt+48SgL9kOLU8Bzo0MUhuhx46AimtQODI6eXJj5RZ4Fie6EDke3Dx7yoGNj
	 iJ5KYJQnvmEGFOHnbqdhILDIBH0jK6ZUcFRIyAHv8859FAIDjAt0ZMIbNGpisgEuHR
	 0vWl6nNfayTB3EvP4ELVzj6RCOnp8eZeIJyNjkE0iVwyke6+rPGpQ+VmjMMzxlwG8R
	 GsgFnDfksb/TlX/xNETK/rY+VJdFs6OLn/Jg4IN7HyH4jWoN4IozE1IqxieW4qt9oO
	 TYSXuYwjzx84Ur46hJuyn/hbFMdkPH9MmICL9xnoiKTqzFSN2v94DnLHq3YDJPNZNo
	 e+Z+sEE9/JePA==
Date: Thu, 10 Dec 2026 09:16:52 +0100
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
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Message-ID: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com>
 <20261209080629.24676-2-wafgo01@gmail.com>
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
In-Reply-To: <20261209080629.24676-2-wafgo01@gmail.com>

On Wed, Dec 09, 2026 at 09:06:26AM +0100, Wadim Mueller wrote:
> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/brcm,twd.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

