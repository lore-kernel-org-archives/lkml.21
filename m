Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859924;
	b=HRxiiGXMwr/itEHOaIkSW1EgkzXBDIKUpNMRDIWTFk7Ov7eMFduMaeqHuEwebAYNjEB+
	 YDureqQhuoivL929yqlOrGg+W30CKBvO1+jQhbQi4OtiREeQc77pjPXI9iXRtXv91nxmV
	 ywTcz+7k6R1nYAbWHXMOXld4QW1KhXLTFVYRO5pdc7GDS52N9HPjOLYL9GcfgiAU+gVNo
	 foBV7S3CRhgqOTqc1me3HWbcf6VdyNksu7c4Ip1k5ZhYTesA8lWjgUxJbVe3K6PZEOjZS
	 khsunvdJWc+ivpAtn1RZzVH3qogsO5k0r3SJqVYprS8lkF1LZIQWyw5XstxmLncoqgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859924;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=;
	b=tGQoPN6cP//j44WJ5LbBvmRnogg+j9UB1y+3ozM5dGS/gmlkBJmpc65YBMoXMRwKgAuI
	 jWdXeorrKUk1VfO/y0i8e1/YohQVWhQGwozpqf6qqtphR0Os8UzG4h/cbqOmHZXahAtpU
	 o7htEXu7wmC5K0t+kQNgsUp0mEgAVdCoW4WSQj6wHJ7mJU6pDbnAPPx3Mw/VXo56XdOAE
	 CpzHIsc364Ueh2zePL1aNKrUJjuXiFzvCv0vjKOaOiFVSDp6/DCrNrqTUTwtVixZENWRX
	 WOOsCzTZu5oZPfZxhVMBFjerw743q//pK3oJ+R3+6XQKUTJuhC6zuiLmJqWhCUCNchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B17606A31A;
	Wed,  9 Dec 2026 23:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lzEOdGe5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796859921;
	bh=wqNSWMx59O51xpz1+8WQATjs697l3sB795bimgJF+Tw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lzEOdGe5XjlD6cWq8bHWu/W4jKivtavOch98bc76v/QKVNlC1CPSL0Bbumea+tC0H
	 t+vK5BA2KPgJ34JHdwcBBDKME/bMuC76Wx3dgzSMy+0gQ1bSYlSjAoXyScD6zeg2np
	 9+S7hB0VAXH1iOwVXckAQsEtfI2DZ6ypOaFa2E2kEW8o/XebnPS/3EaSPao7wIndwx
	 G0+YRsUsn2n2NyOTePp2T332GGHIw4vGBZwejdQsqgIzmVRgp/+cu+Az3r8C1hUMwx
	 fA/1uQ4pRYtYN/J0K15FRcCo7pXAgfPCA0Kefpa1VB42D3dtwiaXymA37Dp8XNU/Ki
	 fVGYVtK84rxyA==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 5715F6017F;
	Thu, 10 Dec 2026 07:45:21 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Carl Lee <carl.lee@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
References: <20260909-arm-dts-aspeed-anacapa-add-nct7363-fan-controllers-v1-1-f84ba4254db6@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: add NCT7363 fan controllers
Message-Id: <179685992130.1878432.6432824795715281873.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:15:21 +1030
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
X-Mailer: b4 0.16.0

On Wed, 09 Sep 2026 16:25:02 +0800, Carl Lee wrote:
> Add two NCT7363 fan-controller nodes on Anacapa I2C mux
> channels and define their PWM/tach channel mappings.
> 
> This matches the fan-control hardware layout and allows the
> kernel to probe the correct fan-controller devices.
> 
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

