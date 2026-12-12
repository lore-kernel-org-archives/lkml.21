Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061979;
	b=ZHJoNU7JiTE+U5QF409gYrmnK2ee+07DPlfF6ZuLy1A8dmZ9twF07C/2XLX1Ixa3ZFGM
	 08sM3bZsTYRZID5V3T03Olfk8wXenh5U3ZCITSb9xbpg+y+uE64HCluCvOFAx/rJC3kSH
	 Fuh7kzhmca5uXYKYQaxLPqruP327GB0fcSgBs130lnCNetny/QhliU947lOZeuzQQmC0m
	 77IhlHM12Uw8AA6/6zmVM5oZH/bA4tDNmIfJhhWqDt4EOBe7Sb32aTVBmMo1/FCwHBJfv
	 sXKsxswPjQ+IKfBoNUyKOhci0AvGMWgASwwgbWdJxq2OESq0Kzjkp5ORsQrsxsjGfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061979;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Em/x/lDBq3mfJXRpLo5fPScQVJ8Vciu2jq4KbitGgjQ=;
	b=Wp8bow3+TzlmfYVYGMrI7olkl7iSOO3vA8+DX18g1wiaKYZVUg1JZ0mA/d9BMWtxQmDZ
	 WPT1sxfAVqZP+vlkVON0x4BOelo4albzITtK2yt2hEAXxyF6k4CbR+rs71zbeu1sk/3zC
	 mJzxpYtAaViLQTJXCfJPr6MTS07YmpCXAmviD09IhYGgk8+lWWzhaRYaSQq2ICCQHZ1uN
	 7VDZAIRJMvj9xud/vmpeSb7lC8xh/5k3g6cwdf/uiKuCWv3/n9hamIxl8F44ynDhmYGRq
	 Ttr/lhJfLl/w4tPi/C0AgYcQjfqY1nHHpmWUNGulrvqQujybsSeQtAYpx89/2SSZwEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=X4Ym2SpG;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6FC9606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6FC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=X4Ym2SpG
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id cFHAxnpuKyb4YcHucxTbYb; Sat, 12 Dec 2026 07:52:58 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHubxNcNvqJ31cHubx1bKN; Sat, 12 Dec 2026 07:52:57 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1cfd59
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=MomSJ2ZMoP9_CxAJbQwA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=Em/x/lDBq3mfJXRpLo5fPScQVJ8Vciu2jq4KbitGgjQ=; b=X4Ym2SpGObwIn7gy6+7F1ZVHWw
	OGO5gTmjGPILg+zjPb9ZSSXYw/hXX9uq7NuhbBBDXyEMy8VTaqp2nxvxpBkWEquA978DZAHCxw1iT
	2QchqQ8o1petPLCbrg6Af3B2XUU6gaHuKd70zuYqjvmGNLEAAuRr634UMramHElqx4s3fO1sCaFib
	5f3sRQmCaw56cBWiNfusCjj6obKuNzdno5HvgDII3ID/0uW6xrZSzRN5jJIp0cAEcDeVjCTIluHwr
	9eBGqpQXApPiL0BvNw906yPD55ef7nESLVXvagPfiO6VzMzt1f7TvQ3Fg0AsVFhjwj6fTee1hpruV
	4mKwqKxg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:47624 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHua-00000003kco-3oXH;
	Sat, 12 Dec 2026 00:52:56 -0700
Message-ID: <cbf66829-d370-4ebf-a85c-8808efe36aa3@w6rz.net>
Date: Fri, 11 Dec 2026 23:52:55 -0800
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
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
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
X-Exim-ID: 1xcHua-00000003kco-3oXH
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:47624
X-Source-Auth: re@w6rz.net
X-Email-Count: 97
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfOOjMOA64/gpwGfpf9NyJqGzijBNfaAUqlt1SNMRkCeOEg5Mjr+fZWAwCrZyTJfrBKFt5VC2smrXj/2TsFS+iFKwRCZs69xo2ZD3C2s3QgVf/+voTvWo
 Ght57ohpAzDyipeq5nKI4DRehbrBnlQ/kSMOc8p2PRisqNtIGFNddOB4/li/2XFpT/mPzw1ulbiMdfPKiSTx9CGPLM5/NCeG5q8=

On 12/11/26 03:05, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.195-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

