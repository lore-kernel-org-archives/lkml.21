Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051785;
	b=G3dN5Ar3xLI3zp82l14cpCjiAA5C9b6XttT40Ruldh0wQXgDaPbPgA11grcRLzgwUIkm
	 6GER742rl0whi7EElcszQ74unA0YiYqTrDIq7dJPqNahip7QU0MwkgHG8CKRxHfKoioVN
	 9CUMZI94AnZVpWRCdGt+OAgYRsk9uxH9K2ET99idT4bS5FmXUrvhS84uysgbkSAKQAaIZ
	 EHDK61rpG2UzlbT8tEu1OOLRUdGV1m8+skiuCvCJ5E83F3BWilRvHT6dDP+wwxm1rAh23
	 HtBh9K1crpfpsVrDxZgbQEeIhyVAVFe9NH2ZfsQchbEYLufGMNKJx9kzTU8Cy21TvSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051785;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=TfQc2uDH+cpa7pjUqps6f0xDOwhZ0+LxzkuktyValuo=;
	b=rJzzrsSuttgPLTcZ/jMIicrSqyNQTm82eB30rKn5jn3R01xS2KjLvSYfXUipMuSJ9ZKG
	 KlUlcgEsUjjv+ObJL52TTI6n9A3/Y9XOBjrarqFigB4FxI/+2vHhH/ijIo0Con6Zk4MeQ
	 kwMs0QpZlxzvrEX8jhaLZH9A8NJ9kHIOHfj4gnN2WJcvtOMzj/bVeEqVvkK5FkRVtMB7C
	 TE693exFR7FzGEQ6AJM0pExSvA5LreH1B8IB5VurhZmUr2JMJCdKn9bUIs7f+qj2HpBN9
	 kezoJyzv50XdZX6Rr+2x2twkv5sm0OmAVXW5wq4TtVZtjMss420vm/P4hIRs1kPYQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gvYPLq1G;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361C7606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361C7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gvYPLq1G
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id Y04DxpyQ0yb4YY37Axml8M; Mon, 30 Nov 2026 15:16:24 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Y375xzzYF3nNNY375xPc1o; Mon, 30 Nov 2026 15:16:20 +0000
X-Authority-Analysis: v=2.4 cv=TuLmhCXh c=1 sm=1 tr=0 ts=6b0d9348
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=TfQc2uDH+cpa7pjUqps6f0xDOwhZ0+LxzkuktyValuo=; b=gvYPLq1GwOlMILK+sYvNJwfI+g
	LrCjCEDWrvL0gLc/MPkP37Ejg8W8PxJbKwE/RBF7aSBcfjWN4wSMqxULPwx/83JC//z15uiPCn77B
	LshUYGUNBmqlDnq+OUxsXRoSiHkH9VF/zoZCc/i1EiZe9T28wZABJwkaN5U2IJCtse1jvM31J0mVI
	ozpmTHmq71yp5k9uK9W66X3XX62/9iN1s1T8ak5wHdUPlXgATusAfYiHnyJq9O6/6di/A2pcQRiQ2
	3sjIj6SzHqfUud2G8ZnaiiAGry3Ryxk3ncoXKLajvuAAyFulO3Q9yb3+7GVurmWd3VPrYW4fswWPj
	72h5yhGA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60122 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xY375-000000026cv-1C1X;
	Mon, 30 Nov 2026 20:46:19 +0530
Date: Mon, 30 Nov 2026 07:16:18 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: wim@linux-watchdog.org, cl634@andestech.com,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] watchdog: atcwdt200: select REGMAP_MMIO
Message-ID: <daed29af-01e4-4b82-9bc3-2f9b2b918c89@roeck-us.net>
References: <20261130130243.78456-1-hppiscas@163.com>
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
In-Reply-To: <20261130130243.78456-1-hppiscas@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xY375-000000026cv-1C1X
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60122
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOqIiLyIZ7niDJ6XKWT1opO3e2HVoDLf0Kr97gEvLRmye4ysP0XY/IUNT4J1teGaNB5m7ZXsQwiH6ufbfuH//s6FGhSS1kRLcjD7A6pL+uqpEqVjBCdA
 7Qj4IglPdRiTItLdVpWqBbcLQuLUB/5CIo0yyJcj2f21O6DTbCndfvAzQUdt1cIqWl4cX3JxuWpRpZl1gAAsc4ZBPJ3lTqKe8QpCmyv5SXMGBv1cOBprMXgE

On Mon, Nov 30, 2026 at 09:02:43PM +0800, Pengpeng Hou wrote:
> atcwdt200_wdt.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but ATCWDT200_WATCHDOG does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: e4e0848ad046 ("watchdog: atcwdt200: Add driver for Andes ATCWDT200")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
