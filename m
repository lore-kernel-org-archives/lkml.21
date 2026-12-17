Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504401;
	b=5b3hvfelXpau54kZi6CSiNuS/wHIumMvElgG7KX8+jmoJ6ICTvUxSW5G/pdHwTf3ZoBC
	 Ey26W2Hvon5gByBz0SYtHTx8O4iia0N0qolQq2R5RmruM5cWEPRBrm4Fq4fhHB/UdJV3y
	 Agc5q5o/Sg5mI/sMAeZZoDUd2myYB7JMGUcPEJwT1rbkEyywhFBb0QQGJTh4xj0uRtSxo
	 V4H3lGSno6pdqNnrM8BhvI5rzHdesqYa1FD5JzPJIVR4yRDrm6ynHi5hWzoTz/nEZLXKR
	 NBrBDnD1J3071g9K4HNoDxGWfcYI5CC+ifaz1UKScLo0RnuwyI0kgGr/oc9wUcb1a1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504401;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=tr/qKlV+DsPJAa8Yq2atiI3l2oS95GhpQ/oiHcGDHdo=;
	b=3nj/TUm0Ee4pe7qSev/lKehcINRk7mMsfVZdJ87OZ8T1B17Cqx9S9YoH8TO0otyUnJsO
	 uPon+1ZtqIpF6D/f4MBqIFiUOJI93zNlGEmmVqIp+6ZM6MoAnURzh/ZL3Hn1eUIjif0MW
	 w9A137Ry6ZyZ9ILaIprGti8ZgBTv63v0NX2xUERUNuRu3hHKJq22z0f3B8C40Wc3xKlO5
	 iOmf0PY3qlGmCwS46nT/bDK9U85CptoXJ0PhYBWXb1Jzw94aD1TAsykRAan802K1I7TgW
	 TcjI89lsvodsJSDtkLWy1D7hjdTHSSfiGQbaHK+6H4MnQ3LXhDS7BJwq+aPQXW/nYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=PNHYxlyz;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81612606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81612606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=PNHYxlyz
Received: from eig-obgw-6002b.ext.cloudfilter.net ([10.0.30.203])
	by cmsmtp with ESMTPS
	id drQExVVktOOJne90RxKtSd; Thu, 17 Dec 2026 10:46:39 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e90QxKdLxuGcDe90Rx0jjo; Thu, 17 Dec 2026 10:46:39 +0000
X-Authority-Analysis: v=2.4 cv=BbvY0qt2 c=1 sm=1 tr=0 ts=6b23bd8f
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
	bh=tr/qKlV+DsPJAa8Yq2atiI3l2oS95GhpQ/oiHcGDHdo=; b=PNHYxlyz+p+L0CC1Iyz4C5bwLs
	khscEDDT7lLz1itkr3qcvSSDCNc5aUXK+hnhfgeP8QKLKQxdR+y99qyOCxAcgKYg0ce9ZbWyxmocI
	6W5JanylOQZjC9xO4iFdtAjeDbfZv6O7tTk2rrV/Buqwzy+yk/QxUy6pf61FtGb0ifbQ5QCONTshv
	tcM/ZEja58xzOrWB/RPBx92GmkcKqCDTyb4fSNSGMlpA0BFMrl/lkHBixK/1KaZhJazwD+Or40UJe
	gwfJzt5PUgwp7nUMSh02spO5ziWoJSEmL++oEFtuMW5Tku7LwbaiiNBV6qZrOGtLr6ZkVv0SNVyKB
	gMGAmRdw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:39156 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe90Q-00000002dPk-0d9i;
	Thu, 17 Dec 2026 03:46:38 -0700
Message-ID: <dadb5023-0262-4123-a90a-5076ffa93f44@w6rz.net>
Date: Thu, 17 Dec 2026 02:46:36 -0800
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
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
X-Exim-ID: 1xe90Q-00000002dPk-0d9i
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:39156
X-Source-Auth: re@w6rz.net
X-Email-Count: 17
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFIYRERuAq+Qwz5i9KC4hlklILl137kviajIptor+eRH+Q2JjsOVoWAg5rFKk1/mSU5PhHBvbI5aot4fWPGogZzAyavcE1mdz2GHSnbH6nUlfO07sJav
 czptrpLuSO94yWXbwjxxrcSV2Z2jDYsNnfS6SxvzrGC8ZtpDbqVWKJGD7oLzLPMyWYkgQtkO0ozSUmytZUAZLwg3YEwDO6tkfT0=

On 12/16/26 06:35, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:41 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.10-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

