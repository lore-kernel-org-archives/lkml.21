Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504778;
	b=GKBckbyIZAFyflIRWzsxvcua8V4PL51KxP/9uZTjIc6lyXcdiP+VUg2cAlCK8KboqH+U
	 z0k9YW1uqDdO7P0ke7on5K8BnCe/qozNHXq7XMLDeoVlJzv8jaV/t3unLIznowB0ZToUa
	 18MqahGpmn3YA9FlHdqZMfh8HeJlrt0ZNxQYgu8llm8cw5dP3xiDq9dhbk/wJtjMqPfwG
	 5en01JWOnhs+7TbJ3XkhXQlWOsEYtVV4tbYK5og9vr0V0imG4633AXMkNwYcDnzT8hoTy
	 fu3zRlm6+xJkFxa2JktVBQ+snzbtWibyTGKjf+Q1RnbPJOIIVQQm1N5NgbMxu5Id7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504778;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=UlVixyrAsG0qwOh0QOVKSDYb2JOozHKv5sTh3JUV/5E=;
	b=2saIOR7Y66foMhS6q/PR9ldSza0eB4kStHUzXghskaPoujPD54t4r6reSKhugKbtK0bE
	 8MGdxHYGRbpu6EIq6yTUpObQZVb4SYp7xHpPGin6gAjrwodRpPxgT7FDE+94Vv7ydM/VD
	 U0Hcn+MDGrLNgEozhJX7UkeQ4FiaH8lzewFLs6vqSAZZb51Yg2DuFkPNBxd6fF6Zgr5ne
	 VnyxvjyRgKtq5JoTnFXguL+fEob4mbPhX4BurLfk6divUGkF+6xDXX8jL0KPBiidlv+4c
	 QR/Sj1ejDxe+o0YvfMpJxlz5PImWQ6yUus0QEdd2QDWUTQKWGa94fzmOsbxbjmLzmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=w6rz.net;
	spf=pass smtp.mailfrom=w6rz.net;
	dkim=pass header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=c5eX+eqo;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2939E606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2939E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=w6rz.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=w6rz.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=w6rz.net header.i=@w6rz.net header.a=rsa-sha256 header.s=default header.b=c5eX+eqo
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id e69kxFiMwX1kwe96Wx0do4; Thu, 17 Dec 2026 10:52:56 +0000
Received: from box5620.bluehost.com ([162.241.219.59])
	by cmsmtp with ESMTPS
	id e96WxHJGdPGlCe96WxElw3; Thu, 17 Dec 2026 10:52:56 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b23bf08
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
	bh=UlVixyrAsG0qwOh0QOVKSDYb2JOozHKv5sTh3JUV/5E=; b=c5eX+eqokzN61y/bbZFvZ1I4dW
	D0lS70NGe5ZCuh0jwGTJWz3s414GqV2q1rPmKfWDz7NWGw6dmBL7UUHDg7RgvFzllP+Ao0AX8kpeJ
	zxICMow7rJKfNTxBVYoo4kug6L+T53PWAJsvxfOAceIpgQnyl/p5Lt942NyHOckVOEDpm29hIi7HB
	FHtNcqOMImPVZ2dTtS7ZR8dDCyoldV9bprawrGwoCR1oDrsQmoSR/rltFQOneFMmhP7xmi26yA0v6
	krciDrEoTNziwfZWxyfJ6PGP5WsbZHxnJ2F7yyep7dbVfcpUlM83pyaUJUwiLyafgRg/0/XvKj1EW
	pqRncL9A==;
Received: from c-73-162-206-103.hsd1.ca.comcast.net ([73.162.206.103]:59744 helo=[10.0.1.180])
	by box5620.bluehost.com with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3)
	(envelope-from <re@w6rz.net>)
	id 1xe96V-00000002jap-2x41;
	Thu, 17 Dec 2026 03:52:55 -0700
Message-ID: <d0b26b74-f095-498b-8adb-a8ea62581d4c@w6rz.net>
Date: Thu, 17 Dec 2026 02:52:54 -0800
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
Content-Language: en-US
From: Ron Economos <re@w6rz.net>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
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
X-Exim-ID: 1xe96V-00000002jap-2x41
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: c-73-162-206-103.hsd1.ca.comcast.net ([10.0.1.180]) [73.162.206.103]:59744
X-Source-Auth: re@w6rz.net
X-Email-Count: 37
X-Org: HG=bhshared;ORG=bluehost;
X-Source-Cap: d3NpeHJ6bmU7d3NpeHJ6bmU7Ym94NTYyMC5ibHVlaG9zdC5jb20=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfEmdVlnNRUZ7NZykyH/e0nEfP6okhi+gum4UUrdUA079f13rfuhgG2CyfZOeVncN7qtzoE+IEht4L94orsLPn+6dJCPZ75yLZcDZ+KdnMImsX8p/cojW
 YSa5VERwW4l9ov6rRyFXI6Lfe8H4CatFspGWEVTYdEnVngcf/z+shIiz5rlUChJjYcau4Wn1iK9//JHv3C6+3UVv7XPVEfJV7sk=

On 12/16/26 06:37, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
>
> Responses should be made by Fri, 18 Dec 2026 14:51:43 +0000.
> Anything received after that time might be too late.
>
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.18.69-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.18.y
> and the diffstat can be found below.
>
> thanks,
>
> greg k-h

Built and booted successfully on RISC-V RV64 (HiFive Unmatched).

Tested-by: Ron Economos <re@w6rz.net>

