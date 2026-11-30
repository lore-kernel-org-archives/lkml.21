Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044660;
	b=Hd3ST1ALWv3Yp73bp35YnIHB8UhiO4l+Sw+hRJQ120bxeL4MxmnIg5rFm1Ez468ev2Uh
	 L2mQjkibVDK5LUmxpV4szqhgjb6lZKlNtSikIhMuWuiVWj6aCnwYyBKIlLA+bgmyO6sbJ
	 SyxNd5MibnJWGLvwlYijcnhagpntGv/DDZ2ydDBBQe+oBgt81K9WcvBgY6GyuzboVUtrq
	 bj9CoHaxEVWsZqZ8PxhSPTnGez2p5cvLZ3DYBMRq+OCPygI1N2sCyifyjUGJrWyOEYeT5
	 zYpTz2aJbVZIESBrXQCVH9Iu9yzK35o2I5wTXeXD4HOszLbRY/Oru2SWVDqqGpUmzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044660;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Cj30UK97e7icIdwwHZLBDqT8E2SqbVfeFMWaiB4QCcQ=;
	b=hRIgC6A+t4DEBu7GpnfB6qp5At6YgnzAW9uC1sUgCwCXOsRtPLDnPIK9aRFAT2P2FtZe
	 Ly4kF7fdhNIH6QZy9Z/unSAZuhlFBAuqRzrctsmfL3xc73V/mrbp901WmyDiK0aKKx9BF
	 h4XPQaB7tEP51yeSchfR4oWKJ+j4XPSTDxchU9rCSTNfgc05omjpKCbcjyff71cXvGrKX
	 jMPRb/QAoXyviNWb8dSg95IqjdVcSKZY7IbvoGmgO1n6wSVQS8lqmE3vqeHzk5yLPzZlu
	 0er8cHLIwQHMyPcWQsTFI7z/U42nvieCDakqlVZaLC8jyHYQWFnFmVG8SldoArBULZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MplP4zVY;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FF8606A320;
	Mon, 30 Nov 2026 13:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=MplP4zVY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=Cj30UK97e7icIdwwHZLBDqT8E2SqbVfeFMWaiB4QCcQ=; b=MplP4zVY7+Wl/5ey7VXlrsmcGx
	7KFWRYUETMdC0t+IPHhMJW2JmD+X+Z+T/rsI1BERsDpKSg+7gKEdNjnYWUXej5HYq21lgP5ZbSzl2
	oKLRLS7xQRQG28twruaF+/3034dnBJcoZ5VEhGGbRFJZ50I3ybW5I5NId+5V+ZVAYHzI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xY1G0-002N1L-UL; Mon, 30 Nov 2026 14:17:24 +0100
Date: Mon, 30 Nov 2026 14:17:24 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: Frank <Frank.Sae@motor-comm.com>, Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/2] net: phy: motorcomm: add
 led_brightness_set for YT8521
Message-ID: <c6b83138-94bd-4118-95fd-7cf9e8b4a20d@lunn.ch>
References: <20261130100001.3346131-1-amadeus@jmu.edu.cn>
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
In-Reply-To: <20261130100001.3346131-1-amadeus@jmu.edu.cn>

On Mon, Nov 30, 2026 at 06:00:00PM +0800, Chukun Pan wrote:
> Add support for manual brightness setting on YT8521/YT8531 PHY.
> Switching to the netdev trigger will disable led forced mode.
> Testing with netdev and heartbeat on the Radxa E20C (YT8531).
> 
> Signed-off-by: Chukun Pan <amadeus@jmu.edu.cn>

Reviewed-by: Andrew Lunn <andrew@lunn.ch>

    Andrew
