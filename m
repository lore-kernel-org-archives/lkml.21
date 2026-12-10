Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861792;
	b=ZNFUdKM3SLNrJQM9i9qbHFiy9VGWidUz9Cy44OdzOerzI5Kf3+M6ZUlYMX6S2G49s97D
	 WyAYe2FQ4bRbSYFl/wt648HhSXMKz9vIqV3B5I6bIw1fJZZvmebtTO36YUSRlqLQgMj0E
	 54+Gf65Sj28hpTe7TBKjiavidvEt6SAnaoP1/4rQ0iu36ROTxPgmx7E1yDTixad4FSPgB
	 4zBw0NTl5XKYaLvR3FygIm1AcLNW7rImUMWuBC1gGbbUpTkR/sI4Lqg6otrTJGRY29vRC
	 22ZJtRPTjLfIf2ZPBdFAkXhqwU5uwrEWTWCxtEG5azs1L7Wp8i+N9l2RYiVPPrS5yNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861792;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=;
	b=OD6+1GFyUJXmtZ9g3agofj3DU2biXA1XH1t+yFVVXkxsxuo7yYGb71cY20Y7bT1vc9zD
	 aUG07JYbqewGUR7vgobmciNK9JDUvWQKtLCtne42jDEufx9aMnr0N8nv1KxSbVYC64htT
	 oclWCzOzIlbGELswMYedtwAsV8a6oj9VgJuEWWvdvZC36t4fML0KfPc14z16K211g+2pE
	 fW57Jz+LtBG6xpFHcXavzttuVBcLQzxXrtRwIx3AYpZUF6yi7zQXqx1Pt7qXfDo7PuX63
	 p+2feJW6WgnZ7qLGDq3bdsYxNEZdZUJ5SHS04nTJKAp9Odq2Lvcs3B5BhinOj+Uj8qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A2E606A31D;
	Thu, 10 Dec 2026 00:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=lWsPOOAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796861789;
	bh=WdVczElWkIExQPtwPsRs6mxgxVynygF3exje3MqePDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lWsPOOABcwQMmjE+KvMGUmut1IRUnbj9TFAs73Vqsh3qbGfr6tr13iJweFUNUp9M4
	 83p1hJJlDDBFcyku2qXLP/sLlt2hnXtuOhcIYkM7k7lgHbKU1LkBUfL0/sU9Pe2XzB
	 uuleVaGYDOhyoikPiS6ezkr/f9FrqnIMh8jEvgHE5Itapc3d9kJesYLOuzHxzmmXOV
	 i8XIeT3sImYpgygHusuBBx7vRPwGmCD8df6Ff15s+HT/XnEyZt3foLDgY16xf+byhk
	 HOnp6kj6zXDxtYABxXqNFAGGGVHeKpxrP9yJwoOGM8K4fEOqaVCZ2G3BGpH56fmhnV
	 mzuIokepkIzSw==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id A54336017F;
	Thu, 10 Dec 2026 08:16:28 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, Dirk Chen <dirkchen@amd.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
References: <20260828-anacapa-dts-amc-v1-1-463eb4e6a6a2@amd.com>
Subject: Re: [PATCH] ARM: dts: aspeed: anacapa: Add MCTP I2C controller
 node
Message-Id: <179686178857.1989849.1676938088511572505.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:46:28 +1030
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

On Fri, 28 Aug 2026 15:35:38 +0800, Dirk Chen wrote:
> The Facebook Anacapa BMC uses I2C5 as an MCTP (Management Component
> Transport Protocol) bus. This patch enables the controller by
> adding the mctp-i2c-controller node under I2C5, with multi-master
> support.

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>

