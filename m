Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998134;
	b=CZvmceCOShProIVmCwcvOpfB/Luhx+QMonm1RaopQR4ood9NiuAt0wmUVPokU4+oQrlY
	 eC/w8nZs+tZNW+vhfnShXcpSJa8tGAAmrHGU6C1G9TLI8e9tYOtWJbwo0H8NwxuHPQZIR
	 HwWK5Qy10Ovuk2amPl33zujvLlb1B8NJM4AXuGu9NuUIKTSatROSbgRjaO4Vemv9dXHyU
	 x5G2bdK6AAvuIwV4mfrVPpgmmN5Srgr8VrK8Q+0tut2WbRVM+aRqocj3C8/PeNQPn9ljo
	 KyMmsA1Vm5bVOXIZcyYGFPqBGNnp+/ByESyUmyu2T1cOGi0Rn16U+dKyxZ+V5ceCx1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998134;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=EZhFc5XAR+qcicbsw8YlVHbJXldPjnkEYfYVLzrkngk=;
	b=hxBEsyMCTQH+nMzABeK1moJYRzepgO6DnfQWuZuWhP1pYxUMZENGJD6elZP46mNg/dMw
	 RHZTSyhxOBdPKhyolimgikkA3oIReHlgH2HtcvrWfnxKTjrnag94BqaB4sRkIyNzxakom
	 +/x1HGOOLSLkExD0ogqYs+kNH7x8SptQybkmngOQ+niZ2+wrRCppkMxzmX8t0NUBhxfsO
	 KqkwDpc9GmBzclk9XtySWnv3vIko4fRl76YWxZJKR5qhKHffAM/iZg7U5JNWctOeGM+Qw
	 +ixYr6J22HQQwxK+4S38zLEI2e5+p3zBViIpBeIKsxIQE6HycKBABsFqAZouHHXNUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ETYhDVZt;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D706606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D706606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ETYhDVZt
Received: from eig-obgw-6007b.ext.cloudfilter.net ([10.0.30.166])
	by cmsmtp with ESMTPS
	id blFExx1V0OOJnc1IqxcWkm; Fri, 11 Dec 2026 14:08:52 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1IpxtJE0xnYNc1IpxtBMW; Fri, 11 Dec 2026 14:08:52 +0000
X-Authority-Analysis: v=2.4 cv=UuVjN/wB c=1 sm=1 tr=0 ts=6b1c03f4
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=_lNg8hgRXKZZcB9skhcA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=EZhFc5XAR+qcicbsw8YlVHbJXldPjnkEYfYVLzrkngk=; b=ETYhDVZtNTF/PpLjNCJENPb4vO
	NnrGqZda49BW+wCDKwQjA0RoE9BnBPm14DcGC2T3IekBUPyFtbZb+pwm+nW6Tb+p953EYVvK68AJ7
	eQGEzWN4WkRx1mFqOATiaVhlxewonivOGUtPrNA6wPDjegD1+VAr5ucNL+pPrRhdtFSk09J44+2BF
	pCwm3CvJfgxjY5YdUOb6ExxPrpSIlylwSsIVuQaTFRBAHOLxyjmpYSYVFWVfJbS88GEHa0lm5f7mS
	3Vwbwkeh9vACEObnfST9fE2IOihqutK6qfGCpBYSiW239WaC/I1L323sArh9T11tRIo4v4Aad8K/7
	3xszxg+A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43434 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1Ip-00000001IkJ-1tYq;
	Fri, 11 Dec 2026 19:38:51 +0530
Date: Fri, 11 Dec 2026 06:08:50 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	Asaf Nuri =?utf-8?Q?Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
Subject: Re: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
Message-ID: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
References: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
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
In-Reply-To: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1Ip-00000001IkJ-1tYq
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43434
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfO5pR/lWxSMRbUEFOO3nQBZ661gRPB48xmsrXBhx88plBinAH28ZM0ONpcgtRmWrQSvpVgL4QN20aq2xw75OpZax5ZV8x36n9hfHteegxkJu3e20yXrn
 noAEJH3LAWVcApf0KUMp/VGWH3m3Z2xgJD28cPz5SUenAaQHTxIyGdV1s3xZ9/nSJkLqpAwkMIWjaviVTb4CaxDTrFJlJUl3cTek6LaaseWHTnLzl5ZGYYtX

On Fri, Dec 11, 2026 at 10:22:51PM +1100, Aveline Noir wrote:
> The coretemp driver is orphaned. I'd like to volunteer to maintain it
> and share the workload with the hwmon maintainers.
> 
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sure, why not. Applied.

Asaf, if you would like to add yourself as maintainer as well,
please feel free to do so.

Thanks,
Guenter
