Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505156;
	b=uTTuKNxpwyNe411CFmJjfo7FdNv9ubpdhH7YUmRZ0h1jP86ANFMgOJ6KJLiUQQRnSzoV
	 4SUl/2Myu1FZ0f7GdfnSRprT0/j1Z+AwzaBBT4Rr+I9vU6IKrLfvEGea8D/yeTWAanr+g
	 IIMzGv7S1w9X8FF+CDWGu50LL7DMqVGDY2n78MuQzX1rYCoTU3s6McvjYJ0Omd+xxc9EB
	 IXQy9qb+khivpyz6F8mbt+OJcW3Myrf9FKyIuoAcI1s5o9hqfmsPxCGkhlBQWfmGSrBGU
	 dnwA7XoIh1B6/IOKhIz/31KhSxT4KbkCfC+KDati0lZwfjXnIPg9YKsW3oicEPPMWXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505156;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Gjy8YjQyQpCt2lQ1I9vufd/2pOP0Hc1JFDyeAT3k1Kg=;
	b=UKD5DN9YQVej6QrKUJGUAx1CJcQ3llJHL6Fsx1E8G5kgAUw3SydSChrxTkyW0qg7WRXV
	 ZNjbytEo9HmHUEfTBcLiD4F2hmHC9+Qve4KPxx1SGd9L5cwa4iubq0m1PnP9G4FwEMOcP
	 odAVepGf1zUGGjy0y0EVpnO4Uk5Zn2xPRMt7iODmGAcBsS/hb9rrGyMCD+fTBclk+q/Wp
	 IebhjAeDKV/nQIF68QXRHu0V0aJZ43hRLvsnceAEWgRWRyitcV7XHq1R0UdAi7Zc4fz4/
	 B+4+cYz5oOTJSUC2+5r5LuRiu+Bpcmt/Y5UFNUdIB7Rmu/lW5tNuB3DKyyjzzAS9GZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=TDyuwwRY;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EB7606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EB7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=TDyuwwRY
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id duy4x5yd5yb4Ye9Cdx64wt; Thu, 17 Dec 2026 10:59:16 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e9CcxyBSBDPUge9CcxP2xO; Thu, 17 Dec 2026 10:59:15 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b23c083
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=49j0FZ7RFL9ueZfULrUA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Gjy8YjQyQpCt2lQ1I9vufd/2pOP0Hc1JFDyeAT3k1Kg=; b=TDyuwwRYFfAWAjgZN2HKR0VLAC
	gYsQTOdAvJtbhxEDAAr8EWrbUAggis1a1mEB761JGOI4fp5MqBwGAQI0ykKShpHEpKeE5UfRRm/kc
	W1UXjCle8G425oi8LwhJFBlpuyAv+Xdx2TVaZso3W3kk2h6x8PnBhLvWBoBoprzTRm58FutKPy953
	E+hjcnr4+75BmiV5BcppptHW1EeOBZcJUn79avx1BFXRAb/NvD3Yr0rW4Mqn09UmOpNwd+xIEfnD/
	9Ma/KNZIsqDx4SBpfRHxDv4GGRO15TdJoTlTlbPHh+ZZ/MRD5o4JpJshE0PGhpTuuj9xs2pPqLLGv
	NoOcfmXQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:43208 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe9Cb-00000002lIp-3N2Q;
	Thu, 17 Dec 2026 03:59:13 -0700
Message-ID: <553153fb-222e-4547-8e98-42fb0da6ac70@w6rz.net>
Date: Thu, 17 Dec 2026 02:59:12 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145305.510565757@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - box5620.bluehost.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - w6rz.net
X-BWhitelist: no
X-Source-IP: 73.162.206.103
X-Source-L: No
X-Exim-ID: 1xe9Cb-00000002lIp-3N2Q
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:43208
X-Source-Auth: re@w6rz.net
X-Email-Count: 57
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEAyifUbXz2U16NSAjLBMt7p3qG5u3MplOOGNWDXBUT0zll5Je67u36LSAoBOb+hsr90nVnwa52kwqpio08yyTylKhqRUziFQ0RuvDYU+GRgEQsEnmga
 xNZ4P56gggSC3jLRz0Am5r8MZlBbfz15cDmiPK3x0Ni+B1elnv7bFUlLku+8acmrdqMHRJIbAmrO2c7Qn7J0uTF/VD6s9Ey+oMs=

On 12/16/26 06:41, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:45 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.123-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

