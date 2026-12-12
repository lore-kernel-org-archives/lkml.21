Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061300;
	b=WILMqUITvV7EMq6Zi8OYnUmbEenGhEXR1rXXIQ4nSOMQZBkd0gGxm+M6eE1D2D1jwGZd
	 ODaULCVXuqPojjxc1uj+6H0VLKeok2qtrwcVLlk4jUlWWmFBSWaRqTJTFLs6eKTtrw0zX
	 INmTo2B7pgNgWzF7WjOR/Tu6n70isy+BezXOKCD7elR94DnN8VX5aR2UyfOhIpmiVS5Vi
	 ZnFTOT1vqt77VVhBKmmPNK/vq5CnWp1q1OYp7BwR3LAX6NEmoaILBNvtt499ieM9/BcEg
	 UGeqx2kS6A+8tlAyAAGAdl2x0e9Mfq5Xhq8IPWZfiN6xtYfqv6/pnt0fmBG5gJMoTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061300;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=+PeY/wXZtChA0wCILuGKoRIcpqdQRcvJrlYRculVR9A=;
	b=xo6gK5L1Z6L3KAPGmAsnVgNx0mDHrAZp6LzNKDKc6jSb5KEtGxDktbiDQEAloy8NpqGd
	 o4bUW1as1SL+a6CoD8oxmytPYwnymB6XzBj6S7q6HnKFEKmSonwaFL5mz6Fw0Xa+6LBml
	 8TTkG7BtHxysKx3rqO4elRYtQ9axI47Ap4/wqoNaObgOEBGYar+zYBIAuVy5GG1dZbNoc
	 R+G4jstKNE3iCViR+uO4leykh2W/an+bNwz+P9nexBczP8q7CJ/n48d2Ec31jmQR21QxM
	 JEaRhrLB/2fYqblpt+FDEzeoE2tMybez3EFKnLSaTPzRT9DeV2XtsiTLG5kSg/ns+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=VKvxF2DG;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61A1606A33F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61A1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=VKvxF2DG
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id cH5jx7HJoOOJncHjZxiSlW; Sat, 12 Dec 2026 07:41:33 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id cHjYxoTy72M28cHjZxpTlu; Sat, 12 Dec 2026 07:41:33 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b1cfaad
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
	bh=+PeY/wXZtChA0wCILuGKoRIcpqdQRcvJrlYRculVR9A=; b=VKvxF2DGgMs3Dw5xapyXIeqCPm
	LTpVBBNoSVA4Gg0huNEXnQF0LpD6KHN2/GgW61G/7XVs7ev4iIfFG0cufWUGPq086ovvKc2FmTXYE
	KSma6o8s3Zwo0A8pzeB4fYddEnV2Yi5wuTua2602vFh58Xl7admmGib5BmWsUme40UwS2ualn5IT0
	X6htW0Z/Bl3JGM2qAghTfC3GkFbS47F7fEP7SfLPj7rPQJXvt+k9s2HLYM40Nmp9UTiyZ092mXK9O
	ZmtnNw1LeRuuvlZiuiytxEgVoIJxFOD6z/ElXig5VBX5SvTH3R4mLNZpxDkRP9HWmu3KuRZi7NvUX
	zktNGwkw==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:34048 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xcHjX-00000003dOK-3yNf;
	Sat, 12 Dec 2026 00:41:31 -0700
Message-ID: <4020587d-282f-4577-9a87-6c56c641eef0@w6rz.net>
Date: Fri, 11 Dec 2026 23:41:30 -0800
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
Subject: Re: [PATCH 6.12 000/588] 6.12.122-rc2 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105209.181041834@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261211105209.181041834@linuxfoundation.org>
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
X-Exim-ID: 1xcHjX-00000003dOK-3yNf
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:34048
X-Source-Auth: re@w6rz.net
X-Email-Count: 57
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfFo6WcJFRNJP9PfMzlQBxM0vN0Ad6FIS4MNgVE1EbSSnzbZWUIH3l1oGonb+VLGlJmVxCvBLSL6E+m+0bBxuYAg1DilWIUEPfG9Jjs1AQejhRUR2QuEG
 v2j+JmmiJHeprdqzPWjan3yOdl6klwgvEFkMhQXZUq9f/7PHEoOha/MaR82eDxyv7AE7VeCpU2KHrNkc39U6+pMwADeXK6/qaZ0=

On 12/11/26 03:06, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.122 release.
> There are 588 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 13 Dec 2026 10:51:03 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.122-rc2.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

