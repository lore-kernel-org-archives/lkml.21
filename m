Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472015;
	b=UvcYMhrnxYuOwh+vu3jA0fOCkFaj7BdYk1uU8Za8SirW/LVpXL1Fgz7CYxqe5xus5ZE1
	 /0aYWrHE/w6iyiEe2PxQ0d8+j3TNhOz578z7r7GXv8rvrb7K8CCOfkhrBRzjKSyVVy86r
	 B60G9dL7ChXq2TupacUMFl4d+O3U0TS+IuxPOJtnM4U8leE1hu+22oyR9phmDtsjKIh44
	 AAPTFwk3VystB01DFpo+JjNkmFvKaNYQaHvJy6xGyZ7iqnhOOL55GR9FDH5XZ0BXZKD0Z
	 NEc+U5mr2G3OI5nHLDPFegOhNmh2oKVLQh1PjaG7wTMuElO8wPq985HYJUX8t6xm7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472015;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=omyTVR++d5XcTyZS/J13/4yMHTTuVVV0kQMxQ92HkfE=;
	b=EL4XhYU03/grlGdrB8lbAan0WRo0IgcoFmgINcPC9adu/NXMhCvD+ZAZHC85sR0xWYw4
	 EwSv2xU5o4YklSt6NaE8V3C8DJbloZQIz5CVTQuRp7TkMrQm73LdvhkW9wUjUFro1PyjX
	 2W0M781cLGEAwgIYr1fmWFt59HtOhzC0WTFD1BGiJu7hEi7m9kWDIgA5epon12AlDn7tK
	 O13Mhh5Z56GdP5Rn7lmpUIIw1VYtdrvpZXkCt2QuQcMixPovzE+tZMjRH8TY2gj7RJW1f
	 Wpqz/51YlypDQnrmUam94rjgbNEebKzApAT/6PUFnzTvTCI8i1FuWJi+PFoQ3RoAa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=45th85wK;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEE7606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEE7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=45th85wK
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id ZoQuxwjP94vCDZoR3xsae5; Sat, 05 Dec 2026 12:00:13 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id ZoR2x0MTlYsqSZoR3xGJy5; Sat, 05 Dec 2026 12:00:13 +0000
X-Authority-Analysis: v=2.4 cv=PIAP+eqC c=1 sm=1 tr=0 ts=6b13fccd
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
	bh=omyTVR++d5XcTyZS/J13/4yMHTTuVVV0kQMxQ92HkfE=; b=45th85wKigBf3BugwSIlVND4mV
	1xL+mB4/WhKkQKXJZ9/DkvT8j/I4V40y34Aoj5mwYFZP4owr457oBCJMb6GcWnE1tzR1p0T5P6XC6
	zTgH9uW4RUFnwrgjzIsRM1Y+u5xpObunrXgEhUJUe5uH91HkBwkjsj54WwCSqKT8O0rc9xcu+gIwo
	k7z16dhL9eDpsEEewzaG8QtQtz2DgjOKq9k0689JOsl4ti1m+/HEWtcMYY4tvg07BpEkyjgLLrHzB
	DOsE9WpVNiFIRuu7I7+yZQ9dfP0/C8BzQJ1+7YOJz8gBHUOH9MB8oBrQYTsFrdObqc8xFfHQrEahQ
	BtDWPFEA==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:42730 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xZoR2-00000000l3q-15Nv;
	Sat, 05 Dec 2026 05:00:12 -0700
Message-ID: <fc462ac3-9bbc-4ebb-8404-674128e72570@w6rz.net>
Date: Sat, 5 Dec 2026 04:00:10 -0800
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
Subject: Re: [PATCH 6.6 0000/1167] 6.6.164-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261204100702.047403948@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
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
X-Exim-ID: 1xZoR2-00000000l3q-15Nv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:42730
X-Source-Auth: re@w6rz.net
X-Email-Count: 17
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLFGwR4cCu/owxCF1zQLS2KVfzegcwm1nnzYGmoxHnibwJAubTFUf/LUfc3Horxm4tet5u9StmqGPvUjmUUQDKveAiIZuj1wk5yug8cFW5ivOJ7cn1v/
 HVX43PI30YuenCWrdy5M+rLAXvSRFeTvi3VzCWoyE+U+GsX8mgtwrDud2pEeD2bi53TvwjLk+1E+sn08LJbAinS9UptacjnOtYU=

On 12/4/26 01:50, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.6.164 release.
> There are 1167 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Sun, 06 Dec 2026 10:04:56 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.6.164-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.6.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

