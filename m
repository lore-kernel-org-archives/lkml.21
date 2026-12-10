Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922554;
	b=ArguwDuS7F2NskNtK0BVN+Zog1FTDirpUE/x5O1zcUS6v4PA1R6CpLF0d+xh4FdxApbt
	 GpMAz1iHyaDXVWLTb9mZ8UlHH0VOwtreEOVOtqFsQAfHYw0WvyLMubkyOtiI2vzkrc/TQ
	 n8ql8H12MEWpYHaFlchVdH+r+AR+gDLq5Qmz6hyeXLqK8sb4J9rX/+dYaXceMkjOKCkNQ
	 qOzuN7Mu657E6Jl8Ny7TrzZ5XB0uF+7fWCME7g+sZsRn+v+Jgvtpoxx6jRT70ZE7ogVbv
	 KVgrOlkdRxL8GG17leN/n9eDuzUF1Pz6E2Ei/WLfG6hDUfr+1yHlpPA39vwRCEV1BWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922554;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=tweorZ4h0B0TGUCVOfgPx+/5ixmMflM3VA/RZPORaeE=;
	b=Ir3vGFZSSSpXyQAUV4lag+/YWgKf8sOE1hfavn6FNYL1N8LMa45kvZeBNSQyzrQcuzgP
	 o0499J6W5IGAbcBF6j8GuQq9mR7X3CHvsdheemhDqkAOO41pgqsTycPcRW3bbbThJFu35
	 ZFCc+emR2YrUc4ZTfbWe7fcNoqI1XKtCvu2kY1qbc4+DbQyrzzUJBcFxctpSSRx9baH+m
	 iFSgg6rD4RvXCIUAmN3HaR37RAmP395/egvPlHyBLgzN3Fsucn0Ndgn8LpxZJ7yASMPoz
	 xq2zTtTZwFtkSu7V8lLJNwY7VlsLYObkuYnKH6TyXiIIvbfrXUhFJrZNrjLVEhMcLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rLNL1rsA;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4B8606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=rLNL1rsA
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id bXCExmV7wAR1ibhdpxxqZy; Thu, 10 Dec 2026 17:09:13 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bhdmxYfPjkya2bhdnxD7dy; Thu, 10 Dec 2026 17:09:11 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b1adcb9
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=JI0XgEej8qAiPvZTOIMA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=tweorZ4h0B0TGUCVOfgPx+/5ixmMflM3VA/RZPORaeE=; b=rLNL1rsAQDm2xJf+v2BiuqP562
	h342F/D3Jn+cqHK1V0DHMGnufN39uUX5+wlua7CfkBNOttY6nfHHjZfavsJmysg8hZp7hyCSTLwxC
	YNvHwYYCf2ug6QnpTfrWLZT/kWMl7/JPZ1NTaGWpivIkoXZpnki6RcjyvRHFYlLptB5AQg+di64Sv
	ptCUevZidpDTEtth7Ar/1yuTzzy48AJmhtfWRjHwvzvOHIoT80QdA1n4YKDGlkYUhT3tMpJVZYcez
	xWZXSY6aEk5S7v1Abu6+4VfQhZucu8qZqHVyBVA1MlJBdeOZoj8X3xyoJoADdYgg93t18AA/jnUWv
	8cBiOtRw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:32954 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbhdm-00000003ugQ-2DE5;
	Thu, 10 Dec 2026 22:39:10 +0530
Date: Thu, 10 Dec 2026 09:09:09 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Craig Lamparter <craig.lamparter@hpe.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>,
	XinCheng Wang <26031212453@stu.xidian.edu.cn>
Subject: Re: [PATCH] watchdog: hpwdt: Set parent before initializing the
 timeout
Message-ID: <f1c40a91-14b6-4c53-8009-1637f14d94d4@roeck-us.net>
References: <20261210132343.10678-1-23159100078@stu.xidian.edu.cn>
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
In-Reply-To: <20261210132343.10678-1-23159100078@stu.xidian.edu.cn>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbhdm-00000003ugQ-2DE5
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:32954
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 14
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHOMtX804SAcEGtZL4ruB8catuQyVTzzLXfG9Ym09Rwgloe1l1aC1HS/NMiRsAwteAiOxPys2tU3FXvbj5MC0hxeK3mCI+FY4Z9UCC3oeMgNRvBQDxhf
 HXa6NIHnjSbItzILka+G+z7l+VQ9EREsAwbkQs6rzba4Mjg+VclpGDw4RY6oI9lNo+y4TCVBq9svKEneaZ7IQRsie4kI1+6rq8F4mnGX7zUqReE6e9cdfMiG

On Thu, Dec 10, 2026 at 09:23:43PM +0800, Shuo Qin wrote:
> hpwdt_dev is static and keeps its parent pointer after device removal.
> If the PCI device is freed and another device is probed, the next probe
> calls watchdog_init_timeout() before replacing that pointer. The helper
> uses dev_name(wdd->parent) to prepare its diagnostic messages, causing a
> use-after-free read through the stale parent.
> 
> Set hpwdt_dev.parent to the current PCI device before initializing the
> watchdog timeout, so the helper always sees a live parent device.
> 
> Fixes: e907972be381 ("watchdog: add error messages when initializing timeout fails")
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>

Applied.

Thanks,
Guenter
