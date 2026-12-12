Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060535;
	b=l6MiSPCmR6740iDY+R/rjy0ukUQS7nlA0o9weceUi1iE4+c7t9L51N1wreIJ+p94OHOA
	 cPstiswxvXPqrGMr8b1ffrary7floYreKjNHInVb4tC1Eji1UVgHgLsYYhibAkxgboh6a
	 NVZGcyemLqdksa+yeTgZj81ahEdyintemdlYJ29oPVZYJWhIPBrjN1F4/CPh8TrRAj4nl
	 rhVa1U/Eki71WqXkrqZ5qHeobv2hVC/BPJzesCZE4+Zkej1u5YCii4eA/bygJGAQLEiId
	 yjypg1j564FgHQjDQKOv+2r7jY3HDqdXqtQ4NfuTxpxshv8VvKU/XZklTwMQQ1Nrevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060535;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=;
	b=wECbd6erv7Wr3NSxT5AF8SSWlYg0YPjl7oNPilHH8ey2wGtaUadkv+Af+JezabOawQjt
	 E15pNsrH8/E7iMYWclEBAulM9R9ajooIkVm+rHSOGYHyHi30TKl7dfvQfKosdmzgtfNQz
	 httsEEh78Lm2ROFn02BD46u0anHTW0kJ20uJk5bwXdagr7qXDlfZTfboCEoQ6HKhK6l3k
	 m8d7Oo5+cJG6pw5iy4yJlw01BhrkUOTuvKIrZcvoQA+7ZD/KSLLC6SWz9f6iwqkVPEMq3
	 OqJkVhgTG7rsyo/2V5QefQ5fGPo7gaQeKxuVMsiEHpY3GnVrskaFVOkmEogevs94AYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95738606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95738606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=APFfZc1j
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id c1AMxX4BXV16IcHXDxSJxv; Sat, 12 Dec 2026 07:28:47 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHXDxq9nPXduOcHXDxaoDE; Sat, 12 Dec 2026 07:28:47 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1cf7af
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=dAlHCcq-1QFIFSaXt7MA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=O50YZ5QRB4Etbls17JNIiVFMCFWhTjVde/d4VCxjKTA=; b=APFfZc1j7Ra+CEodRG4Gf6ip26
	OMme63Mf8AlTIjp0vOOlVWQSceX6YTl/2YCBi6zQKzfObXPzHpFDLPJ/QXgidSAO/67tmOaZRqPZs
	M3EaZcZINqPhBfnEUXaSQYMJKpDtrgi5Q+EIHDkPvG0LfZIuIx04PNTnechTJyKzz7EOEThodITLZ
	M7T0o4BTDfnrPGq3JBiwDleFpyg1+2emFnB0tGKj9jzB84VYwBfBv2gPFnyA+rEEGYVQqiDofEpPS
	90sOU6f+TlVRhi9d6YNzbkow/qfzrEq7GWpjjoyrY3q6iSWFJ7o9MBPqR4Ea50Yf/O684qaic4JxM
	ccWQfuRg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:43884 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHXC-00000003VTg-1D2b;
	Sat, 12 Dec 2026 00:28:46 -0700
Message-ID: <405686b3-a688-4539-826e-bbf483a39feb@w6rz.net>
Date: Fri, 11 Dec 2026 23:28:44 -0800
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
Subject: Re: [PATCH 7.3 000/509] 7.3.9-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261210134023.226654407@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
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
X-Exim-ID: 1xcHXC-00000003VTg-1D2b
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:43884
X-Source-Auth: re@w6rz.net
X-Email-Count: 17
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfJjpLXKfmkraIOK2CCqibNk8inJa3i9i+D9CSWk41+NDsNYNazvU62bD4bNwipGnie6dbt0Y5TcjQsJ6oPT7OMVIlIrp776e0VhnJ+i+xslaAOruY3v9
 i+Zd8Gp+6LWlzw6pNv3oa1mpSmSkBT/0bqMDIh9hFBYyeNks3OCxuyy/4x6TxM7TPQxxHV20bIyh2yLwyZ2UeQ71XZbBFTyVytY=

On 12/10/26 05:32, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.9 release.
> There are 509 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sat, 12 Dec 2026 13:39:21 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v7.x/stable-review/patch-7.3.9-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-7.3.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

