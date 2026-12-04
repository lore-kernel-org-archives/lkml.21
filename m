Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362395;
	b=CGEMNpDtGYfv0eZ8zholNDivOquRP9v5yxTLLB9vcN5E8zX468y2eFVowRnRF20eOMtw
	 wHRhsmDOrptxTDdUMB49ijfGIVrj74YPkD+MbZ1z3zyZyuiZOIvyyvKaWitR88UJhFtTn
	 7E768arBCQOY5xPI+ZDhBq0xhI9I5d3wuEh0HuEIjQjjfUTNvAm256HQ1aJR9s0TaaGUi
	 m2KysmXSxqkrBNs9o2eiAKvOPIpv3pZfkX5xy4XPJ5NX7qekG1Ikqm/GlWJqsRgjgCeci
	 nJlryhM3XERx8FjeuLnVP7gTqo3H0Al/CEPC6guHnE1sCEYMb3lltODZJVKyafL/mCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362395;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=r/F3MeC+nDux1cC+3GoXsrtvcwGPiax467CQHzrqARM=;
	b=m3HzRgoLcFnAh4DFfQ5Oh8WHBylCUPXpWoLZJENVQdiWOa7x/nj3/iRFBKgQdi8klaTD
	 sGH5bQTqm/m0aeQeDx9Lrhnz0noWzblmftemplk69LkHZ4nxPFplrFiQ5I04ufYrZJfzu
	 eYRXI3u4rVFWMI+vNiuhc0cN/1L38QlWV6ZMsDhAeagcywDt441C5GSotf/Z0WQ17+HHP
	 Z6VJkK+A3+tClnUEYPr7NcIIU0Ko+EOJnk3/dwhZStgmR83Y+HjMYc0qWlFEbC0z3J5Vd
	 IdMEx9wMpsNfFyXQ3qyBFLxUZu8stXSPTfkNgMCP/lwke+IT9N8QaPecCQR2MbfqmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Zp6AuCHz;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C766606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C766606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Zp6AuCHz
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id ZH0SxmnoRRiNxZLv1xuHYm; Fri, 04 Dec 2026 05:33:15 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZLv0xONzTuGcDZLv0x5c2Y; Fri, 04 Dec 2026 05:33:14 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b12509a
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=MjtOWmsQiHaOaQxjFKUA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=r/F3MeC+nDux1cC+3GoXsrtvcwGPiax467CQHzrqARM=; b=Zp6AuCHz0r3/q85QbcWJGzARSr
	nS5AcfrS7p+i/ypbE9aEwyJ2RinNDyVrsYzlolbP4AioTAsLneQeDvNFQr/Oghig2cYDOPmKmjANp
	zbnLvJXuIJrSFbKOH9xkU7iHrhJq7cedbSh8zUZ7wYnABaz+f1acn/hpRwY6E27mHEzazI60isLHk
	nkzg3QEnTh7y9n1Omgss/+04qW44XcWn1dgbHUFpjsHHrqyXGoXKP0xDxbmJ0BN6XJeB8KOMSX7S6
	I4+ann2sIgU9m26HzC60MlWQ7DG2n+0vBVUqb1nzQxHt6hSpRSOcxrMLdg08bSv0/uUHXWH1R7UOo
	e6OoVu1Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60008 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZLv0-00000000bPQ-04PY;
	Fri, 04 Dec 2026 11:03:14 +0530
Date: Thu, 3 Dec 2026 21:33:13 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] hwmon: (ltq-cputemp) depend on HWMON=y
Message-ID: <a449bfb2-4b36-4e50-b849-98962d9bac93@roeck-us.net>
References: <179634928168.74470.5781132422211450535@163.com>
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
In-Reply-To: <179634928168.74470.5781132422211450535@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZLv0-00000000bPQ-04PY
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60008
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 9
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFB/hsQk9+1GkJ0Ej/9X7NojbwzxVgWKBVbRgIQnyZ7In5v5w2J5UXbdsAmJRk7qdNOzvuTY1KNpueXxq3BQ2mZ3IDONZ23xjV7EOKVtTQvDl2B3f+hR
 Es0CJu6mKAl7Q3k//NComZev2cc4UuYTxyKPOEciG2hetxczzcwZAOgKbc9G3r3U009qjeDMt+2MfiOVeqpNzcRW7vf2HDCn+G4YWFkxNfg6VP4fXctrogX7

On Fri, Dec 04, 2026 at 09:54:41AM +0800, Pengpeng Hou wrote:
> The XWAY temperature driver is selected by a boolean option under HWMON.
> With HWMON=m the selected built-in object is not included by that
> directory descent.
> 
> Require HWMON=y for this platform driver. This avoids advertising an
> unbuilt sensor; it does not implement a loadable XWAY sensor.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter
