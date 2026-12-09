Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858295;
	b=jX6XX4393uAeh7aydjhUit2QwE+rsWmkXHQHWZ7GOTDPdnKgQk66DFglnduglkM8FV1A
	 pWIgXWUxjLjpBoit2+V7JsfQPb1woAO8uX2Cjjy7zs5SGdebb8klfK4y8xbM3JqAYf6CV
	 Z6FPOUnljqEiwG6yCphzVu19D8RnbVh71ic4utPVefeWhlzm88t9pAB3mZT+w4cu4wxA5
	 JR0pWglzAgBKuwHpd6+IWvKu7KWDhIG9YKSd7NnmyiGkL4OOpp9UnJGvUtGHac3Zxf3uQ
	 T1jaNTqBgxDsPWdoTVJLT7cLuV89cY8H1KRYkLJn2vuxxdUfV6jJikXvRhahRHQF31g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=;
	b=ZqQbSnmlUYza7LaJHOZSF2EbWk/v3pRac3FFJyT6TXPDC2DrykVoLvDZVbcJ8alQJa8L
	 Qv2bYWcUJWr39hT5K6XyM7RDAIzZlsaO5h/a7c4ugTQy2d593If3ufi1xqhFhGFoO7LCE
	 n5bKctD0fhJ3bejW4ZMwZEfzylGzX1NasXPc8yfGwEqvBEBuwGEsgfQn3IBwJ0DTzJoJp
	 Y2h2jHrZAP/d3bhexVbpuy/Bq7YFU3QfuSslmbLMdaNJ8ikd6PCJNBrUvcflQCSPJHcv2
	 l+I3rMG5kqeOVQXzbRZTUPEWE6e2CxH77N4pR0HihZ/4bWPcRV1BiQwBDmXj+V7Iz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88805606A323;
	Wed,  9 Dec 2026 23:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88805606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=QAFU5g8R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796858292;
	bh=XQKAoXXrCVoRPYHn0my/YQpC1E0CfwusxdraTMSCSMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QAFU5g8RavjzxjN0VmV1uyUJtV5LsSAddDY7fsG854bhYP9hCz2JKPVFtmY1n2pD9
	 BBP0kkTN/5LukSVIxJkpW7UyXR9NYg6rD/rs0BBiD0lTAop7Jbuyl+gWQK8JtuVYtm
	 PPFyv1+4F1Yzzgv5IsMlCBggpHVsD7gLGsWMLAXNUMrw2pIVn4RExmcj5fjPhMWaBy
	 hM5i4eVlj/8n+Zeor8IPkB/sZ7eBDSJDyNeAHht+X/xIXlegqj916/rT/XdHDNpmwN
	 7O1LGPpBZAwZczdHLFFodbdwY20wtWVEqHF4OkybuVCe+PAXrnRUc+UV49LVYrfrxX
	 c4iGsYMq9tbSg==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 42DB56017F;
	Thu, 10 Dec 2026 07:18:11 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Tan Siewert <tan.siewert@9elements.com>, 
 Vince Chang <vince_chang@aspeedtech.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>
In-Reply-To: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
References: <20261209-ast2700-evb-kernel-part-v2-1-b141c4948ff5@aspeedtech.com>
Subject: Re: [PATCH v2] arm64: dts: aspeed: Enlarge AST2700 EVB kernel
 partition to 12 MiB
Message-Id: <179685829121.1793243.2807748391020741892.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:48:11 +1030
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

On Wed, 09 Dec 2026 13:50:07 +0800, Cooper Huang wrote:
> The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the
> kernel FIT image, which is no longer enough. With the LZMA-compressed
> kernel and ast2700-evb.dtb built from mainline at
> v7.4-rc1-132-g05441d697f7f using aspeed_g7_defconfig from ASPEED's
> SDK [1], and the phosphor initramfs from ASPEED's OpenBMC SDK, the
> FIT ranges from 10.8 KiB under 9 MiB to 69.1 KiB over it across
> GCC 13.2, 14.2, 15.3 and 16.2.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

