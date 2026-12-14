Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271537;
	b=r9T+HfXwz85rfcUaPy1caH5nZbnScK36MjORR0yawOphPfpx4C6/vlgZP6o2YOjpGOKR
	 5G8n9l+Wz4qa09gUvgL2Mshd+Hppa5HRjjXmddhphA8JEBAvLN/6O/1MPwKMoRS3nz2el
	 ZSGu0wdpNOxlFLMmJ7hg+3fch7mmArC4OOnLr0zqXjGwO/77uaYJHC/o+B3+Lw1JkYL82
	 PGzC+7w91nEw6blI3eSQD6g1JvIJ9j1I6WZE/Rs0f6MYtyQGjdTulnwkR9QkEQ0XwkFbo
	 CgRE+dv+CM/3LMXQOrUyo+YhUVQgtwB/6hQJ1YSzJaExQIebgxVwd3AGt/kpjVWfreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271537;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=8uYNAxJm8F0KE/wjSVMgoeuKdrwUBsZ3VBKk07DK6ro=;
	b=ta2l1Ku+fq2DYI/V0U5d146lcVaPvN53vOXiqdplEA4OraLaTqnEXSreqTQv9hGcf7W+
	 60X7FytbX+R40To+pbTQRda+txCheeCCH6Ay5LmfHHVjHKHbUUamolwdtZ9QuMraCDy+m
	 xBLOcadA+jAIuG51VpgFtyIHvDIwmu5e5HEpsTTRzTV2/wqZOnGX8Xu7cIsl3vMXt7TYq
	 o8mHNzb/Su8MAtD0l++aUMptaRLIlBq9FXICqqQU/40U2OXoEol9N4vLetEd/pByjU5dz
	 hq/f3nl1iUkYHnRtXQIwR1vMlJ6dhszMgnTl9xDLoXcHxKTeF9MhS+c6//Djow2GSBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yX2TJzXc;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B82606A31D;
	Mon, 14 Dec 2026 18:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B82606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=yX2TJzXc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=8uYNAxJm8F0KE/wjSVMgoeuKdrwUBsZ3VBKk07DK6ro=; b=yX2TJzXczQBC6ZNg3wMDs6+y1e
	/J8fZFFdD8m0Qm1eGtqMWqY3mY0f78caGaEulmX3AEPXpXLt4bCE8yBjGZvLfuyksvuWzQyf4+RWT
	ICBoxvaXaKh+etmTE+ubtIjxb/2a1F+KgiI6/yl7IcvsFHGwGREfkWgIswZg0MXdb38Q=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xdAQK-0058ON-4E; Mon, 14 Dec 2026 19:05:20 +0100
Date: Mon, 14 Dec 2026 19:05:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Rustam Adilov <adilov@disroot.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support
 for RTL9607C tag variant
Message-ID: <c8ddff9c-d690-42a7-8307-b65fb0b811bc@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213174812.54542-2-adilov@disroot.org>

> +static int rtl8_4ap_tag_rcv(struct sk_buff *skb, struct net_device *dev,
> +			    void *tag)
> +{
> +	__be16 tag16[RTL8_4_TAG_LEN / 2];
> +	u16 etype;
> +	u8 reason;
> +	u8 proto;
> +	u8 port;
> +	u8 dst_pmask;
> +	bool is_lut;

Reverse Christmas tree. Please sort this longest first, shortest last.

	Andrew
