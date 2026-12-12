Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060939;
	b=q71FM3fZb+rP1HBVDE56LmK2zbVpNX6hJF51t35Ytk3a8efMR4PLX/ErjaXvuNs3lg2v
	 Cp1AVX/HFR8/kxZLM28P4wi61AteVyJELNuo5dPEo1V1PP8z+V2NsLjil7JMv1NBZVebX
	 aM+t4lM5kxV4UyWacIEM/JJrUgjQ4uO7RO5UVV8zDcrJZPj+F0C6Ia0K1Drcn43EQ53uq
	 uhyO1J+jNvmpQtxCXReyuY7/Wf2MeaNYmmveY4TI2CzP6ywbhFQoPrhVrwkxeMlyI0Xhv
	 qJJtl6pkU9kSIuRM5G7KMTbakyLw22mN0e3Flv1NHDtR18isnK3ipeXgMcedDOl0LEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060939;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=;
	b=MwGvUcfwLF+LFo+0KY1jrY9OXxnYXwnz4exdbIWcm/QQ5ZVbKJ+snfOAVLOGYbsRVpRm
	 hDGRsxDhStd1p8NxyR3laJgTTByAEReoJhuopT0scd6kp/lH3leMRU7NPbH/i7xgIlJiX
	 KQur7fzdkKSIl2X7gnPaNqQLyRRjPFyi4LU8NIBumOKkAt9/5WNkecy0tmyH1z7z5PDeP
	 L1spGi//BnK5y8dZrjlYbT+2TNsCkpC1if2XXS1i8V6LkhLQIObcbw2GL1lBeFCURSa82
	 TF2qNlSFVbpMl7JM2cHo5XBTy0fceWz3FqG2zZ5gH6CG6BAdcKZK64wHPM1uXBKWYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12478606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=swQ+1vzG
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id c8iTxoHKnX1kwcHdqxOBm8; Sat, 12 Dec 2026 07:35:38 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHdqxhQ3EI1BWcHdqxJIrd; Sat, 12 Dec 2026 07:35:38 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b1cf94a
 a=30941lsx5skRcbJ0JMGu9A==:117 a=30941lsx5skRcbJ0JMGu9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=7vwVE5O1G3EA:10 a=VwQbUJbxAAAA:8
 a=HaFmDPmJAAAA:8 a=yGsB9uhfIywJpVGAxqkA:9 a=QEXdDO2ut3YA:10
 a=nmWuMzfKamIsx3l42hEX:22 a=L5EjiQpGQaFGZdqT14z7:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=w6rz.net;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=MXhqxF7WJumQ64q8WanyXaolSdx/iUO/pUG9cO5zfjI=; b=swQ+1vzGtfxTUjO4U70/rE8fXv
	ysTRJpFY0RgnrWHz1Tfgjwd+oryVpPQGJI88NhW+IOwubNOUDO6Nc3Q56PdaovEIbPwVMJyFRiFMH
	9gMbNDps4aeFo0UgOE7lCd8T7Vuv+UdxjBgR2W0Siu1D9wfZwWhAXaiQFFVAtSWjXPbWlP90byVIW
	c5y8RqyQNGK2PZxgcPg4trIYVUAd8ZNUP7ctPdeeFiBBMM7E83Vs1NHFuDZCXKgHEyDywX5vrWHiy
	fwCl6Wc/1fI7VZSlgDbzEmhwaPdzRw0y+brlEw9W10bA0GMVFpqEjmR7LhQ2S053n6AAULrdYGwxE
	Rcq/0vAQ==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34758 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHdp-00000003c1N-2aiR;
	Sat, 12 Dec 2026 00:35:37 -0700
Message-ID: <b1114e9a-09b5-4512-85ae-133498d87b5e@w6rz.net>
Date: Fri, 11 Dec 2026 23:35:36 -0800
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
Subject: Re: [PATCH 6.18 000/583] 6.18.68-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105211.123655142@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105211.123655142@linuxfoundation.org>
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
X-Exim-ID: 1xcHdp-00000003c1N-2aiR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34758
X-Source-Auth: re@w6rz.net
X-Email-Count: 37
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBDLhOuiOiK5QejUCoaBa5ZqmMbd7Pd1z26+3ToB4R8tazox89BNHmk4FAxvJBInyU+lrwZG2g9qiQANwISRiyzJLSwnMton+DITGx6KzPMjta7dVBzL
 Ce5TrYgR2FNbDNJwACZoGwGkS3v58mw3WbyxSMhFBJ5zdO7UbzXtAGRVXQoVS9F/RQ671/txXJ9drDTNEWPKrSXhEV8x4uNnz98=

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.68 release.
> There are 583 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.68-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

