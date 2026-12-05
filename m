Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472426;
	b=H6gMgVkfaQgD4cHA+HGq109szHUdisViaNDXr9zPXSoZIerBBeeT5bml81Rt6UWdCRbs
	 D4viGtYz/YHDWI8vwce2VE60M0tz1MCUWvKA+Q1XEoFd6nI0dA/IRWUC8QPntKUqPhJcT
	 0fMDJgFVuhUccC7wnXMOrddNK0LZpWlLJUJjBVVPsRACGf8VOSiXUtVUt5H7BFfZEqUHp
	 VC+bnMh0joy1pr0GV7bfvmE4LddbTs7pLPXQkn7n6LVgmkMXyvkqkH3Hl2E0acIArgq4R
	 L5G6tBc6gNwjzr2HPMve9c+S5HD7BRFtZdVGI4YYx2pn2Ijpmmk//D0MTjseUi5cZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472426;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=3snjA4TAAfVa3WT03LstvsSd/a7dIxM+EdMy3uWUkwg=;
	b=SouriuiQBf0qspLMRBj399uLaTGro9+lF/nd9P3eMdqm12cRWf5HhQpu4p1UluIrqtvi
	 0Qn5CzFcqxxx/27rzFznf/QuqvrLZe57RC6hvHRN//xBtIed73vHEIJjdkfkhSlCO3Bea
	 yJYiy5/xHhXE9m0SUoAj0h2N0If2Pfgqo9B967JYSLSdkB2b5TA77NxymdBtmw4eu7GZI
	 2oG97CvltJoZOsRHeEC365S+eSRFxg4TO4Q1gws5/uCUN/OZgJK6SDWtGCVc2QOtNFaM9
	 yCOlkWxr1gz7W6rsNWgf4kYL3t9WnIdchd+fO8rkdBVoBKOGwLEQjFLQ9GwwxK/FGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=KoNCQ5hv;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761E8606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=KoNCQ5hv
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id ZnUpxv2LQRiNxZoXhx4Pao; Sat, 05 Dec 2026 12:07:05 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoXgxOOPT2M28ZoXgx32bq; Sat, 05 Dec 2026 12:07:04 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b13fe68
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
	bh=3snjA4TAAfVa3WT03LstvsSd/a7dIxM+EdMy3uWUkwg=; b=KoNCQ5hvoJh0BAE8hd10zxuXrZ
	0/cF3HkGcDP2DM6+ODs0J9WPTp+S/SronlXZG8D+CySCZsiYIHE8pvndK3Ps21AMjBGsUL8jaHCqA
	zv5UmsHkvcZf8yLy7Dc3sW58WpetmtoevK7SdYB8moy2r0vyurD/hKp2UvSiaSog/+LFdgG3AQyS3
	PeZBNO70sRGwyTPQw/m086vH8gufXiks5pcpIqQdLNavLUMgRitm26yQSchKiM4QZUfy/ZAz6VKi0
	x+9uoIQWSWlEwU4mp+JZesA5U+THAC9BmNX1MJbOdNCaWqDFqo4MBF9C2HP+xL8AwodKl/tbFHCtk
	BCUG2Txg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:46966 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoXf-00000000r7E-2rDx;
	Sat, 05 Dec 2026 05:07:03 -0700
Message-ID: <19d39c17-d7bb-4a4f-9bc1-a0906b4c2ae6@w6rz.net>
Date: Sat, 5 Dec 2026 04:07:02 -0800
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
Subject: Re: [PATCH 6.1 0000/1059] 6.1.194-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100643.980430235@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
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
X-Exim-ID: 1xZoXf-00000000r7E-2rDx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:46966
X-Source-Auth: re@w6rz.net
X-Email-Count: 37
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIY2biFQlfDnpqjHvnukxqQ9MMBABKdlWY2iTcyoOCN3IymDP8AP88N/+6Z94r1mVY3UPBPN7JC0p+cc044z1LM/xVyKUDvFdQP4fbCXLYawnwN8Zzyq
 mzz0FksBow6HMamamncdkj2l6Gbb23r+J9iexa2z5rFYUW7RdFza98nF+av10ZDxXdsdDpIiYhi2V0Mtyz4Cbb1z9uUMAdrzIzs=

On 12/4/26 01:52, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.194 release.
> There are 1059 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:52 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.194-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

