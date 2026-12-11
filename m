Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997532;
	b=ctP4JPFzdZVwozX70Jr/KFGl1WgsYkOBG+cHGqQ2inbfzUmXtM/YWW/+Rg8/lhUFkIOs
	 laZXC/Kh5mGJ/GgVXtpXPbBi+4QNescPD4G2cq8HsjIFvvEvTlPF6is9um3RKHGAiK7Gc
	 p8jaC4V2zDDwhtTDdL16aaNkuZeU8yEdYhw2cWhUJjWrOzZvsXfr+EY8t55/93QJajBPO
	 XlVdo3JNLysfDYG+aA1B0OA98wTjc23hxnp7/YjwSapxUGeLPWBaCk+BbLgjd8ioL9u6L
	 9eczKXiOzJSCizX8xLb/T7smiP5IW4yLX1Eu9h/V+/osbFbEB8UhgVDBqYNlxY+YaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997532;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=mTnX+2CH+GFK+8fGM/8GvlXovVwem+yzLATDSbB7tdY=;
	b=KrqV14ckcsRg8EzI5dna2Frqv7DcJ73PGcgYkCKEoAfG9neFzM2VEtmSJkdlYjRHJUFD
	 Ox9QU8neSRUGqHwYCJTWkTIccyWjZTHREnMkhwiJfAdhE+vYMjPxAq4iFX8inmW7Uj2lT
	 m0OtYCuRwpB+U8foyAZQoT2GBdOoacARaFF0mhGfRicomg4e3K1prLC9HqxVscy8jFOjV
	 MvO8I5SJMIkNQwc/TsXusQHJaOFuJklaBvHc/ce5ml4jDcnxAipXH9/Z4pzXvtaILAy++
	 d6eQ0mD7GGb3ZPKoyLB5ko9WBgxsZje8DvAlDcguGmGhVp2FsyvcUVTxkRtLlDAmGFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XA1uNAI3;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CB2606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CB2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=XA1uNAI3
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id blFExq9IPAR1ic199x5RoD; Fri, 11 Dec 2026 13:58:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c199xHnm62M28c199xSThN; Fri, 11 Dec 2026 13:58:51 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1c019b
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=6t3c6vvMmYnG70zB1DEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=mTnX+2CH+GFK+8fGM/8GvlXovVwem+yzLATDSbB7tdY=; b=XA1uNAI31PYs
	0+XnzjRlyEx7e8TL0MF8VOM684pBJwtmwP+tBGsp1JBECN6wJpgPgIcFck60Z8SgKmfGfTpDDQ5OW
	uLNIIC4wxS48cGch4ctafMW01Bdcpb+ndqDV9ciyBsoWiOdOLjRm0J2aURc1u43wzUnD7zEmecz7j
	5IfpheSWZgzHF6PV17StBMueA3HpfRzBDzPQX2V/ztZq51iLHk8kpGRgAxTQ/jiJCbarissbJb46q
	AkPBIl/HTqMhZeVHWgMZJ+ES3YhVZbIa7rVKqXT9xGD7m2Pr0jk/E//C+9eIMABLFFsY5OJ4xMLbw
	GEpq6lJ4FuHwEkIrj5vv/A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56510 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc198-00000001CwD-3IXd;
	Fri, 11 Dec 2026 19:28:50 +0530
Date: Fri, 11 Dec 2026 05:58:50 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Asaf Nuri =?utf-8?Q?Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add myself as reviewer of the coretemp
 driver
Message-ID: <e35f835b-8899-4900-908e-9295390075a6@roeck-us.net>
References: <20261210200053.1232375-1-asafbertizlioglu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210200053.1232375-1-asafbertizlioglu@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc198-00000001CwD-3IXd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56510
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 15
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIw3DZO1DJ08/PVqIOWTkaLAd7EUOT7t7wcHCPeo8jWoBGTg+bl5ZQqMpHSMZfA2JwhVXebvjHb6M2eOtmwgPSnlm5Xq6ZCuA7/BSpD5nfwJwNkny7C3
 p1FBQnmE0sxU6NvvvW/nMNwpWVCwfJPW6sy23CFW85A5upQc8iscvu8+NMN/hLooQRihxaKwfzWAcQ5zJ0G+Bp/gamIDbHtON+P4X4AxpqlK9ojqsui+BBhi

On Thu, Dec 10, 2026 at 11:00:53PM +0300, Asaf Nuri Bertizlioğlu wrote:
> The coretemp driver is marked Orphan and has no dedicated maintainer or
> reviewer. I have been testing coretemp changes since October 2026 and
> reviewing them since November, and have a hybrid Intel system (Core
> i7-14700F) to test on.
> 
> Add myself as designated reviewer so that I am copied on coretemp
> patches. The status stays Orphan, and patches continue to go through
> the hwmon tree.
> 
> This changelog was drafted with an LLM-based coding assistant and
> reviewed by me.
> 
> Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Applied.

Thanks,
Guenter
