Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109207;
	b=Xq9w4UR/VImgwPR86W7xO7bYzB3KOrdl9s3GhBKJozfadK+KopeqkYsIXNt1U9EHrTLT
	 5es4yORonXPhMqyM7EXf3gVbr1JRMBfXuwu0pbamE6IKCYiPi72jOzY9zkkqLrZKCUBJS
	 vwCHtwV/eJ2uZT1hsBaGDNLshNy59+9PbhRHT28aiyY11vRN+yok4gjL25sXoU+gj5hXF
	 KtXBPcjCPgb1ahOUxWDm0Y0GWxwIreZxdNQG8Lblfln/RgbFjaVy3pS36+V4PmdcU+Wu4
	 tIwtZkzZz2wn06E8ooVKlmQ0uwLNzgs0Fo3xpirbdxDeWyiS87uKlFTGA+sLCmu+vyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109207;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=aAwLDPrG8Ns9b1gwhX7DQSraTHO2RDC0kj8x8RplDtQ=;
	b=WnVnsHL16W0N2vPEfLa2cwYnCbMuf5p8h5pDi5FaiOaz+6QRO8DInBuSBvSD4BU6U+Yi
	 IcCzSTIELr5+NSnX/4RUN5CFYLte2Vj4FFi/WTiOU1bWmunBei9i19crPaWN/3wruKtOL
	 q0w6Ux7XFc5+VsowW10aS8USLj5W0wZQu/CdFcLLDvWNmaxAfgdqoS9V51h9HQZWsNm2F
	 egjPBUvWVZMbmV0ONYhur63ZZnpY3W88E7DW7gywwnpCK6X0IrCCZ/GTJiFCdYHQIyAns
	 ZXQf5KqcgzUB8kx0KBll5zQIZfbHT+OpH8LmqK0fJcGjf59mKDF+W8O9orj1r0dOLOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aDwps047;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF21C606A31A;
	Thu, 24 Dec 2026 10:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF21C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=aDwps047
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=aAwLDPrG8Ns9b1gwhX7DQSraTHO2RDC0kj8x8RplDtQ=; b=aDwps047a/tRVhZwZT9h98R+HW
	rQs0lSfB8FiYAMYbNCFbCeGnUlgKampPcY4La53ss9zuxNjlgeKz0toKzBrPxaUb3LKVK1I6qZ+ul
	oDJt4aakGmorbx9PKj9B+ht0dG6zK6X5Qzvby9l5dp2FVcT9gV28Q3yC7aRUk368Dhic=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xggLF-006tZa-Pf; Thu, 24 Dec 2026 11:46:37 +0100
Date: Thu, 24 Dec 2026 11:46:37 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Vadim Fedorenko <vadim.fedorenko@linux.dev>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: dsa: sja1105: reset the PTP clock before
 registering it
Message-ID: <f108f758-e243-4eb8-8bd2-4005c0f25ef4@lunn.ch>
References: <179809854756.3833856.14245160008834113727@gmail.com>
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
In-Reply-To: <179809854756.3833856.14245160008834113727@gmail.com>

On Thu, Dec 24, 2026 at 07:49:07AM +0000, Alex Guo wrote:
> sja1105_ptp_clock_register() registers the PHC with ptp_clock_register()
> and then returns the result of sja1105_ptp_reset(), which writes to the
> switch over SPI and can fail.

Is there a real world reason this one SPI transaction would fail, when
everything else so far has been successful? I assume this is not the
first SPI transaction?

In practise this never happens? Correct?

> Fixes: bb77f36ac21d ("net: dsa: sja1105: Add support for the PTP clock")

Does this bother anybody?

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

Please drop the fixed tag, and submit for net-next during the next
cycle.

Please think about this and learn from it with all your following
patches. Anything which is theoretical but never actually happens
should go to net-next. If somebody has actually reported it has
happening to them, then net.

	Andrew
