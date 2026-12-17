Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505957;
	b=DrYtgMwwt5Vca7BtLNrfW0UeKQQkkwwlCVX91bvn2/VxscSYbhmZvR6nfZUmNCihBL30
	 2+J1EFA2jkiQr4TRog77RJzs8qlysfQ5ZJ069dlXIuPVuoaHA8fJsOrtFC8Bu8lGosi0T
	 KwEqAQxlU9cSpwCJXBf2JVyIWTpClFcBrWCSkf83dZWJhBbQom8PzojFcSR1qJgx5g31V
	 rVeWE1YTvISHgVHc6qdtX1DtivHtF+D12+LjQ1hx6cbs9EU2OnnW00A3iirA6Y7rM7hGq
	 5BKY7dds0jNJkwdBVZ7HtXihZ+C8gSeiVX3eS0X+3J4mi/oblq418puP2Fih9iSiLfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505957;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=77c931yhowjHd2jWtzoQO2TYiHFh/WOOqQqHQ8zVU/A=;
	b=jBVAthTENluTDDZnOvAAQLk51YAC/IsDqWxPO03XDDlFevn7kWlo+D25uInhXj94Owoy
	 4uqm+xGLi6gcRj0fLl5XieS69bIJt9NLT4corBNxj7TPq/U380dyxdWSyOFEy/aVsJosb
	 YIkO9pf/Q/p3agG+un9lXTtxZwREgfAZ262EDr2EuWw5i6TH1tdvkRymoK7alKGvRNtb9
	 xtFRtfidCMAhQjpYxfztvT5lcy+UBf4LeerQR5tQAsEV0JRfINZfWAR/dk72HPTOQ9y0x
	 eHqVfKunUg7iev1OfRDlqVDn4yaPFjkrCTQzuhVL717BXkaxhyRPU261VzyCrrMpsZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=UWrxUMVi;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D0D606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34D0D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=UWrxUMVi
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id dv2kx5zqUyb4Ye9PXx6Csk; Thu, 17 Dec 2026 11:12:35 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e9PWxymYHDPUge9PXxPSmO; Thu, 17 Dec 2026 11:12:35 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b23c3a3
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
	bh=77c931yhowjHd2jWtzoQO2TYiHFh/WOOqQqHQ8zVU/A=; b=UWrxUMVinet/0hunkFSq5QatyU
	2Yr1UgJzKgluEAYeSYTNnz+SIIE6PomEl3sYr34OxA8FzyEfpR9ExGqJVDR1o/xu+O+46KodDkQ1F
	UJA3Vy/lRVjxaHMM8iB5IS04ktjeLD9gbIfE9lWb4SJlHwDWlwmdxh4iFkTAgWsKZ4NUDZ2Z24t0R
	SQNf31j4it5Naj9T+8iZ2jSTgoxPNn/fgrkZbaGeQObOs1t0GkiLFskIGoQ91eZ1BXPpFPxQj8R4h
	llVNA1gIIh9uOsz2zl8KT5kNnoJfv56FIhy9e3PSOf1bZwk33Gcrb4DmFEcIiEvRiybva8sHQ46ol
	DM+cdYAg==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:33342 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe9PW-00000002tQX-0sv7;
	Thu, 17 Dec 2026 04:12:34 -0700
Message-ID: <e35d3d3a-5e3b-4a26-8f37-2c0b627cfc30@w6rz.net>
Date: Thu, 17 Dec 2026 03:12:32 -0800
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
Subject: Re: [PATCH 6.1 000/540] 6.1.196-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145245.998752809@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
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
X-Exim-ID: 1xe9PW-00000002tQX-0sv7
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:33342
X-Source-Auth: re@w6rz.net
X-Email-Count: 37
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfINtnaEXs3Ub2w4cgS3duO05esXqq44qATDqcn3vcdSm8378SAfBwJJxkjWkorpDUbgcuHzVT1wv1mw1kiXfhcks2uhJ26QY+zC+m8gIsxf5E5hPFxbU
 OKGWvzFrdKPmAXnKFiLG6XTR8xp67qDklXWu6N0kveKk/PI/UvoH/fziU/BiGYjb82/ldiZJ382cUnwkdkzt+cbYJCIt/s2SBP8=

On 12/16/26 06:44, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.1.196 release.
> There are 540 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:49 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.1.196-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.1.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

