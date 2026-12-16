Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412209;
	b=So7iMd+yuzq9M1OzP43xsJLKMfUyq6TBYuCTzQsJm4cqFwsnO/EKNt61WwZ+/ABS3ixX
	 V0xsWpaI1s4+FdxYIGHvJWz+azYOxRyTacO3hky+gh7egRQ2ewicguVVvrA7R3MI6eNJa
	 oVcmkHUKBRhUYwIeGYfhiOA3g2eIoRYX9C8yh496pR4xpj0Foiypfc+fW9mgDCc9tn7rU
	 +he5wbpd6NsUvIxltIlsUy4L+FQ54oyIROZ0MaOjnSKRvyA8uW/y4Ta1dvPDvhmzFeJs6
	 ruhoS/3yfE1it+2Q8dK+sfumvfCwcAo3m0t6BgJTla9ewkRMsSBBsK/qvBK5ha5jdug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412209;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=hBi/5ZAhzcaF71d/88OG3m+llUXpp4Yg4Qs/5yOepRg=;
	b=W3hTnFm/eKMn/V0ipdMYZ5CFEoYn79LVQ80ltX2MTYYAKZKr354EArTJmhDRUp3olp84
	 STDw04ZpnRVozLhptjuk0L5mVb5lWz43aKxX8OARv1mrKwCjl4kcjoxoFgkXbCqhQvVJz
	 /noqck570VKJkh8nBdOnloVyxzQQ6xGQfRQi9KOYEAMBF5D/O6mjO7g5uDsBzhDNrYL47
	 SUXpe9SLIjk9vJgr686q1dsD11MvAYfBOokGAfsgnLuhF688lCZtxzBTpF36+L0Gep6eb
	 W68WVJfDaw/V0J0tN1WAKuVVMS0iYqaSlTFQ7Yd8PI8wf1r0HDJBGHNVkBdvm6KNVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XC6suH6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720EF606A326;
	Wed, 16 Dec 2026 09:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XC6suH6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483A21F01562;
	Wed, 16 Dec 2026 09:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412209;
	bh=hBi/5ZAhzcaF71d/88OG3m+llUXpp4Yg4Qs/5yOepRg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XC6suH6VD8JDVbMcXysGD6+fLw9MTDFtxpX48BfheFDZt4trtsEc2eabx3AnUrxfs
	 TvF4PXG1oaJBh0lt48ux91XibMvLjwgPAykogZnldGpwZrrZNbc6EWP/Jc3PeD1SWw
	 6TWBkaBh+MuAXrpu3fMR+qrB6Vc7QwWowS5sX7a017CtDE0tJGE0RkfAsh0BJX397p
	 CovQcqQEzwlOT0SDpIndd6a819CiOSFyhxJyFRSmTzrK1bv2y9OSjhwzz8zYAxdpLO
	 2C+88mzEufQyPj7W0MHwO2lOAo6mTss9oFg8tpP0Vy49bsGQcHP2Tt3YZTAUBcS7QK
	 bkDXQ7jMM4lqg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 1/3] dt-bindings: arm: bcmbca: Add BCM6755 and ASUS
 RT-AX56U
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
 Scott Branden <scott.branden@broadcom.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215224738.191955-2-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
 <20261215224738.191955-2-wafgo01@gmail.com>
Date: Wed, 16 Dec 2026 10:10:05 +0100
Message-Id: <179741220561.18224.11148795585802648288.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 23:47 +0100, Wadim Mueller wrote:
> BCM6755 is a SoC of the BCM47622 family. Add an own entry for BCM6755
> based boards, like for the other BCMBCA SoCs, and add the ASUS RT-AX56U
> to it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 7 +++++++
>  1 file changed, 7 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
