Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796471224;
	b=Fb0DDLupyQwxRINVn57ABvlFVrRjNPdyKtIwxPsF48/S09fKUIepkw0iMIlOzcb3rNBF
	 GUzhVq5DLnXGZa4cfv/onN0TRN+CsYTEFnPTD/IfeGf9hlirwLew0Ke3ZBLrzkRZ+EpID
	 WD5mLjl3hbuwX0mYZXFG+Ywjh2YPZy0Dcth2bTbwwh5Zm3BKOaCBpcFEnpgLHYlhhGb91
	 AOcFDejodnyCFtcQHFu4S0nsZ9mWc2lDneVaHUGojH9kluNaIT+8jBzADeXyBemprQ/FK
	 4ELx0vnJmqreYoRfaTmFiS9a8yHhVJcXeamhbTOXaP1LAtFK7qgF4zmKqzAWQqfz02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796471224;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=dNz/KtG2/a6RXzdL1thh+9QRNtvUfsicHWGuaSh8I64=;
	b=mEdYmMWmVCu7daTmiPUsblTBQCdSuWECfLS97LTLi4VpZLXwcr0jZboaJG+jQCAWlKCY
	 30BLVjFk9E+BLnlm23+Yd6TMYZBoJHVU8ijepFW0dGYAyGRv3t13T+jS6yIuhpxknT2Ch
	 xgeBbWQDY1znl2HcsX2Dp+ZN84ZNtzvYKID6A0t6C0HqUySclQeUrN0AfZfdNINd7CdzK
	 es0t+NgBYvD3/Ox5j+Or3lpEJz/rl7KYx2Ur/QEfv7rw3A2P6wJ7NG7ojOTpDNhXVth20
	 RHFfFBLYEIldPpdaIPClZ39pMuppjkuYIJV00G4clSyeX5VdwJgTayS7At6Wx0kYzwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=F9T9Mzxp;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B10606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B10606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=F9T9Mzxp
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id ZjkZxvqQ84vCDZoEDxsXgk; Sat, 05 Dec 2026 11:46:57 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoECxK6KnI1BWZoEDxZ8pq; Sat, 05 Dec 2026 11:46:57 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b13f9b1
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
	bh=dNz/KtG2/a6RXzdL1thh+9QRNtvUfsicHWGuaSh8I64=; b=F9T9MzxpNE8piYEfyvm7RBvw8D
	GgY+sH7ZJwRi6EuUrglsudikME2i/kUAx8MdySZpnkhJO/sc98H86isrGrkrbPNBf8sLWCuY4g6Wz
	034NkaGRREBpaR68McIPXUC0h9ibo848DB9EuWSFeHXIfsTuuHeULdWCkAivA6e3pPLmgFtCX+bIx
	xjuwxyc1qlJjc4XtlAg4QfKrahFJB6Rc2nQYvErYmIPFE6rLIdNS7DzwnIwoXze6eecDLetDJNmfh
	5+5tKDbg3Xc4NqThItAawSVtr1ptyZ5qhdzcOSvrvO18a2hcX6WUrPeuX6wmCogRJ2k4md7gEdtY5
	eRYcFSMQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:42414 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoEC-00000000czW-13qC;
	Sat, 05 Dec 2026 04:46:56 -0700
Message-ID: <825fab5e-c7c7-4afc-ac16-dd1820b8b380@w6rz.net>
Date: Sat, 5 Dec 2026 03:46:54 -0800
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
Subject: Re: [PATCH 6.18 000/703] 6.18.67-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100627.522266145@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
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
X-Exim-ID: 1xZoEC-00000000czW-13qC
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:42414
X-Source-Auth: re@w6rz.net
X-Email-Count: 37
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJelvz/qgB2lQ+cv/WjAVXOBJBg13tubid4cELE7txjbuiKIfK11iJSSMmFYf4s5bKvr5FXPLD9u5buTMNH1+BloEHDOZUKOeaHGoYp5YlaxcC9O+0/9
 smy0gAOgwhjLkW5Echg64w/KEEQ5XGwVhdotx/ArXOrTT+T2ehw5E61Eo9s6pdwT4NhPlTlouQ/BSddb+SHuKYqskd6LX+2j/S4=

On 12/4/26 01:58, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.67 release.
> There are 703 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:59 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.67-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

