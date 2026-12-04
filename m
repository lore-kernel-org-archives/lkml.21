Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346263;
	b=HgBm0VV+GxJwOT/4TE6Ik0K+4eYnX+bIjmztBkmBwIW3WetidI/D2h+reKkGmRT9YYsr
	 aDVTcVlB8njwjMtGWUnzOXqZxS5sb6yJqdNRmN2IugkiQOWOyguebjqqOnz6AECSUyyU4
	 V0NTJ3sXqOZftcUWDLRvFlrCMaX5xYJefIGlHB/3jhM0fqFQbEDuPmLRgbdUWBwhkgtfj
	 dAT4EX5hj+cOzmRY/HtMpF52Ha3zhR3P5ShFSSznhkJRRh3NRQaYSxiU6StxdufEELOzV
	 0gQfelu5A3VrWWpoQ2Fe5gaUHZFfD9zHLU6H4cNpAJZyng00FIhEiqJ9cbF7JW+bd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346263;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=ABzkTcav8fSf5gO70Au4GAGbpKqG+BVU4ul5likshhI=;
	b=rIknhL0xgj15nB3VgeD07xEYsM9+qacxpi/a0/NaQ11jPSGgkBn716AzEI6uwn5x8RlV
	 yqG8skf4IzkpZ1zlB54t/kDbkX/Xlg0jAOCcEpAKkCHc3sKBiVwl0whfHjR3oZcMn8Y9q
	 e4Q+XjgCooxZINLPUFZH+PjoccQQG1IS6nCY+aDx/uSpbflsWp/A/vR2bnaVdEHYxoJUG
	 wNtNqmjAzH0BMtn0wo4JC9tvD3jRqccrgv0f26E5OCeNPn+i2YSzbMzfrGwfwUq/EYgpL
	 M+nPl2JMAYpxXSimuf6eGdh0lWGe+bU5J0FDrVwDuNEljxyNUy1SjsosDCCwmbxTsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EVhKJuTB;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C080606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C080606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=EVhKJuTB
Received: from eig-obgw-6006b.ext.cloudfilter.net ([10.0.30.211])
	by cmsmtp with ESMTPS
	id ZDuMxlXWbV16IZHiixLwhy; Fri, 04 Dec 2026 01:04:16 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZHihxhD4WdTimZHihxBo0M; Fri, 04 Dec 2026 01:04:15 +0000
X-Authority-Analysis: v=2.4 cv=VbD3PEp9 c=1 sm=1 tr=0 ts=6b12118f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=pYUB3rPNxVkG2UVf4jEA:9 a=CjuIK1q_8ugA:10
 a=GvGzcOZaWPEFPQC_NcjD:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ABzkTcav8fSf5gO70Au4GAGbpKqG+BVU4ul5likshhI=; b=EVhKJuTBEW+RdxPDdIRUzDJpcH
	PwqHeGfQ9kS1oq8MTCCYE5ZXFekxkVuKkmgzUZA7aBSwgWQsOXW6R+2nnIymDyp3cFYQ9Bz+sfD/A
	7W8zSMzzZnW5IRnPLHN+bAkK1VL6tAHhrBgE43lAgFxsyLZb12oEyYLKQ0/7yUli9frvC1rJyG7Y3
	i5HrUvfyPmKCNWblY+lKH2mpBFPzWZxygh52TPdV4tIty5tlfBLlpKY9uEmgM/AReBHPYuL6Y880s
	lphD2iyzjknF7tjJhFuFgxhWtrx59AKW1nFy+gMHeYEk4yie3gnDBXcJ9I9kPFtcfYWmEiFIkEG/e
	sPpvEQHA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:34096 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZHih-000000037d7-01VS;
	Fri, 04 Dec 2026 06:34:15 +0530
Date: Thu, 3 Dec 2026 17:04:14 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Lee Jones <lee@kernel.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	linux-watchdog@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] watchdog: rzv2h: Avoid 32-bit overflow in
 max_hw_heartbeat_ms calculation
Message-ID: <80890e7c-5d8c-46b5-8948-87c89361cecf@roeck-us.net>
References: <20261203173039.1142495-1-lee@kernel.org>
 <20261203173039.1142495-7-lee@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203173039.1142495-7-lee@kernel.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZHih-000000037d7-01VS
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:34096
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 27
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfB/jgH6YRd11RvCWneFjPKwzkcEB/Yj9GtlJ51pnoiYMagBZms6Vtad6MIu93drmz/6u3K7mTkoYtLLo9AVxwXCRVTNTDQ7k93TXytPMgW4F8hEgJ2zR
 Gx2SsKProdZiie/T7zDQ71+Uir+2N+4SNabg0EO5HrKg6NY2qM8SvHS+eafVmb6lLN9imUYhS4Udu8akn5uUctR1DZlKRP1sdJySYD1FBXmriiLGQvxr9cbT

On Thu, Dec 03, 2026 at 05:30:09PM +0000, Lee Jones wrote:
> For RZ/T2H SoCs, MILLI * timeout_cycles * cks_div equals 33,554,432,000,
> which overflows 32-bit unsigned long on 32-bit builds.
> 
> Perform the multiplication in 64-bit arithmetic and divide using
> div64_ul().
> 
> Fixes: 2b2069763527 ("watchdog: rzv2h: Add support for RZ/T2H")
> Closes: https://sashiko.dev/#/bug/linux-441577c6-bf0c-46ed-bc43-676afdcc85bf
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied.

Thanks,
Guenter
