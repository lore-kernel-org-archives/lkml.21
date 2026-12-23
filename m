Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035452;
	b=Fy7ox/9vgv3akTPv3JnC3b6tQiUdB37QLJu+wrELD+zmU3vsK39LgRk/TadCTT7fzm7L
	 prsz08Fv/BkChwALEFb/ZieqNAiuARg2OMRn/GOFqd59dto3+Go/Dgg2Gd9nGIDbYoXLz
	 zVaIV+7/1pOFC+0eQm4+XcukJXnOsqRW69swGf2xFqRchVZGO1u/hPEalfLXbXxZcgUdp
	 Z7ARzblPizI89FPpm+fEulBqbRj9Tgb2ThrOWDJJYxdP0SakG+HVgMSFDKQEYdwAigupY
	 43uH9kxhu4sEFy0C65S5rYx16RD1H3q6BfUXCPuinkKEi1kfgd0ujhJWnSFf3XwX5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035452;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=4P7n5A65ZHcODo1cDznxpV5csRIpP8FmBmdtwEtaRv4=;
	b=3fj9RyDvKfYtnGz5u6tWP26LVEFti7Tp6imKQZsbR4cagieZNJy2ButUc3xqvfMGLUTW
	 2d1T0gbj5bgDpGYAANyv79kdCK77TRhmIOBLoDx/DOjmKKYYLZ9fKS/pUOyBYTdw7AqI5
	 5dDLkeoVpPzKDcVwX3kKKL1QV4gluhvajrgggbRW8s0edB9swKsTg3fWRjDmGOgcHMy2K
	 MFkVmNeeBGI+ATxdL110H7zv+qAkSONZ6/e4pT+RyJBkQMCxzfe4MCpUQ/9YLBKF7yWiu
	 ljU3pjY9nFW7j8kDfKiFTnl3Xaf4+aMt0gmG0rI5UJQW7CNOkeo4+lFXMsU3g3VD3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BQNvMWXh;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF94606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=BQNvMWXh
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id gDWFxYOSpyb4YgN9nxvcXe; Wed, 23 Dec 2026 14:17:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id gN9mxzKZJl0cZgN9mxnwKg; Wed, 23 Dec 2026 14:17:30 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b2bd7fb
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=GyXw6SiNlJdsU65MfZIA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=4P7n5A65ZHcODo1cDznxpV5csRIpP8FmBmdtwEtaRv4=; b=BQNvMWXh8zGepU0YjdCNDCveic
	/fMo5jMINk0EHsdh8GpDe7+oS0ygnTH62zULMRkazd0Y2+xbQKiHA6CpZ1MPnRXKS8IxwwcDferof
	ju//wHSNrtBBVBtSLg1N0nuANSihjXHN+e8n5PATEwe4U37WESGito8LvX6t9g6moJM+q1nk6Viu6
	JE3qJZ1ePqbPOZRJO1xiuhq1w3WcYeH/aym+hrFyy3UGrgdUiGXOFm9A2HEHfzWiKfkps72hjbZA+
	UDoOLgYs4sdTrXNFuaGzM6Ly+46kUWTNrVD0/JTWPRKboz8TSDifmaU98i033c6Y3CCCL6bE+jFnR
	38ba0Lkw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43996 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xgN9l-00000004B7r-3xmK;
	Wed, 23 Dec 2026 19:47:30 +0530
Date: Wed, 23 Dec 2026 06:17:29 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Jerome Tollet <jerome.tollet@gmail.com>
Cc: Vegard Hagen <veghag@gmail.com>, jdelvare@suse.com,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	yahoo@perenite.com, brian@bmak.me, vegard@stonegarden.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Message-ID: <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
 <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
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
In-Reply-To: <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xgN9l-00000004B7r-3xmK
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43996
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIQBKnrvMXj0dk2zEhVKM5orOVKAtBk0Tv+68ZGjlgFNVnjqHGytgVo/UNQiYbQ5HCKxqWl08Okg+bm+NvxtBq8EuKWXB1oJ07YGsim8jizRD8Gqe542
 gf5pxBZrzj0eHcGBEl26o43eWVG02OMf4kxUWLQL9OWP4JnavRW+yqFCqGGPn7gWC4Gp9ZYfoHWP4eAu3U5d51yuyHHX+UUHVJGOT6Imztkw1KogzpFMUFQC

On Wed, Dec 23, 2026 at 09:14:09AM -0400, Jerome Tollet wrote:
> On Wed, Dec 23, 2026, Vegard Hagen wrote:
> > Select bank 0 before accessing the chip, and restore the previous bank
> > afterwards in case the firmware depends on it.
> 
> I tested both v2 patches on the same Intel N100 system with an IT8613E,
> running Linux 7.4. The chip probed successfully, and all three
> temp*_type attributes remained visible and reported the same types as
> before. Repeated concurrent reads of those attributes and fan2_input
> all succeeded.
> 
> I used OpenAI Codex to build the module and run the checks. Patch 2
> needed a context-only adjustment to apply to 7.4.
> 
Your call to make, but if you want to be officially acknowledged as tester
you would have to send a reply with a Tested-by: tag.

Thanks,
Guenter
