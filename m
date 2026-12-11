Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998379;
	b=hAmavMTKXokM7fmQLfX6tTI/0ro0JR3JuQjhNastwP89/yItxKRdQEO6Gox+uzi12rQC
	 yYHSVJv69CIA3mKvtReleY7HJFuiU/LEX0u/+560otaUpzpAC0+RQAnsCbqUWyl9phSHj
	 Uc12mIW4QjjGhIbLyDbRXVp39YLZumx1sALDegVNKaNfJXjh98sAbKukyXTsL5SX0qmhQ
	 ovwGVTbAg1GaPrGOjHCdn3cDbMvNIQPw1oyW6tFwKJkHK1Tl+ZuJ+UGAZWIbHZf6z/sLm
	 t/3aZ+3/KbXpmlAgrp3uUTWnAGRKja9BYXyCzj7O+Zh0+Zizr7WF6edLhnIr4fU7Omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998379;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=pf/RVeOy6vJKonkZzaKP76+vNTF796R2VB/KzzRpiB8=;
	b=K6KZySzzijpHOJdZ8428mC/39Yg22kSf4J0ARC2ZlvQQpeSvOgEy9Z5rVcGxfgAZqKfG
	 qZj7UEpuPRezkwGBqnnVM+B4BD1dtkzENRLMAcfriRHlHA3T9NMRk/ZYk7Uq/2OFTo2Bs
	 ylMwWmSpJvQkLyNJFBGS+3uEOzAGMAWLg/lH4tqaeCu+2ov2ilJ07fkCL5g2LRQ8Rfbkc
	 Lip9brNAqUT0LLgxn1ynGA6+BJFn35UQmnCyjs6qw5yNy9iOTa/n0DzUguKvaA4Wk5Iww
	 7zq0F7pqlbKLwzm2UhvdFj4WQe3rO7Yd1tDxQ4WD12mc08OXmuDF9saXg6fckEByx9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="AwPax6T/";
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172D7606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172D7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=AwPax6T/
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id byTixWBYUV16Ic1MoxMSk8; Fri, 11 Dec 2026 14:12:58 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1MnxoyA5l0cZc1MoxiJDT; Fri, 11 Dec 2026 14:12:58 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1c04ea
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EgahoUkMAAAA:8
 a=CS_KMxyOk4FwdYC9nhwA:9 a=CjuIK1q_8ugA:10 a=D2SkTF70-_n5gOfERQdM:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=pf/RVeOy6vJKonkZzaKP76+vNTF796R2VB/KzzRpiB8=; b=AwPax6T/gJlOu4FmIgOy1go+gU
	P1vqf5CLQExL8fbsd1LckiGrOweJtN7PvWmuBwxVPjBdN1P0+QPZ7SyqqrV0pJAXt65DHI5qFOAYT
	hB2swyVpoT5tSc1UtsW8g6gClWNPF85DdxNHWMJ52FDeRemtPSa3p6bhabIJXB6jGa/Tb7F9EEJPV
	5cR3/HhP9H3M9V7+WvRlkS3SRVPB2eozFv0Qu0+W7G30YvaKVPX5uxiZqCKnfD92IdIctC3aEENQt
	pQmbbJwdqMyMmmO3I3k0bv931QK77TM02/tLFJN47i+D0AosBJ0WuhWpuEhUFvAezlCQD7AwvLn4s
	oIynGHAQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34592 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1Mn-00000001MZh-2PC1;
	Fri, 11 Dec 2026 19:42:57 +0530
Date: Fri, 11 Dec 2026 06:12:56 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: wim@linux-watchdog.org, guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: aspeed: bound the pretimeout before scaling it
Message-ID: <7da22365-e1d5-4efb-bc63-7a71f4472eed@roeck-us.net>
References: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101656.1859897-1-zhugl3@xiaopeng.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1Mn-00000001MZh-2PC1
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34592
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 21
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGOgzD0lzItFZSJm2hW5RVccZNOaMc9r/xDIFYMrZu1XYK19PtCBzOncYCn/BFJsxVydErAFYQV9Y6RvkKWCW+m9UoSHmoTeSkb69kb2EoEg6xxR8/Wb
 I2XTt09iRvVMyS298ILFXeKZGKXQ1AujaAN9QLLwyu/c2BQnM+5dspgkaFJQ0gjaF2G1rradntZvriusNvMOxs+U9yNYb32BQ3f8tr3XwkAQlQMDLLVKSuGU

On Fri, Dec 11, 2026 at 06:16:56PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The driver stores the pretimeout of the watchdog in a 32 bit register
> field as a number of 1MHz ticks:
> 
>     u32 actual = pretimeout * WDT_RATE_1MHZ;
> 
> The pretimeout comes from user space, and the core only checks that it
> stays below the timeout of the watchdog. The timeout itself may be as
> large as UINT_MAX / 1000 seconds, because the driver advertises
> max_hw_heartbeat_ms. Multiplying such a value by 1000000 overflows the 32
> bit type, and the truncated value is programmed into the hardware.
> 
> Bound the pretimeout by the maximum that can be scaled without
> overflowing, the same way aspeed_wdt_set_timeout() bounds the timeout.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Applied.

Thanks,
Guenter
