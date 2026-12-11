Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998470;
	b=E9+oMykDWTOvRZondiJB6Z9fRSPwI0xtTuYJUqZ5/otWnHxM301bUINQ6Z7mn9kPVQkO
	 UDXAHPvGHRHgN7HZmJlnnUvT7mUqkgqtTuC6CwxUlQftdwg0sPcVfcB0jBg4w7hV6S4Y6
	 YqZqoiIkPSNkkAoXNcv8kcFGD+fCe6Hv36ZLtrv6FF6kT3JypBVhtwFUeytB8PNLHnNIB
	 2zpGQIFqDyHj00n5XvmUR0QRChp+TpQe0Y7Dx0UgFUxUO0PYEEFSOHVeUemGik8XxTsJ7
	 Elh0kCPtnBCmwV4SrxxvFaHX903Yna6HtcZJgwWgfE0/6fq8z5i8BkAZ2J00iARpCPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998470;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=2e+c3ZlvSPOeti8YPYfORt0P/XoJp4zjmQNO5ZygEu4=;
	b=3RWQJtz8d2vZavcT0IfZV3QO7cjO7H4W69Pvv5lgLT2AxXPUDvToilHwkEPIVcJ30phg
	 Pvb0HJsPaoD7C8htbl69FD8Smqo5mTOOlXhI0vUtV2EM6SkFw5QLEbONo/QNDEZCDiGYv
	 hR6gRbAwS6ZSvmWy5/j4xJfCvWDMTeKhHNNgR0e0F383FHCaQiWLX77oSO5t8orlOnLjX
	 VUtIOvwtdjOh/tOKyybF1g3EkQsuH7Vws/6m6J8vJwJNwUj+LGHhYC+g8csqcP2TK6Ul+
	 1gumjR+lO8lCVcll1Iq9Zj87Ggp1zDWe+QVg1631ai9lNeKmvikpPnMhRAtqu/ncx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZLkGVVFm;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77580606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77580606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=ZLkGVVFm
Received: from eig-obgw-5005b.ext.cloudfilter.net ([10.0.29.189])
	by cmsmtp with ESMTPS
	id btfoxjRXpX1kwc1OIxIKe6; Fri, 11 Dec 2026 14:14:30 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1OHxp20Hl0cZc1OHxiLMV; Fri, 11 Dec 2026 14:14:29 +0000
X-Authority-Analysis: v=2.4 cv=JNI7s9Kb c=1 sm=1 tr=0 ts=6b1c0545
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=EgahoUkMAAAA:8
 a=mYqEo3hWpXNDBBcu6aIA:9 a=CjuIK1q_8ugA:10 a=D2SkTF70-_n5gOfERQdM:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=2e+c3ZlvSPOeti8YPYfORt0P/XoJp4zjmQNO5ZygEu4=; b=ZLkGVVFmbuVgDs96m/mDMezrWq
	RYU7mUJU5ovsH6cORAIfkkMP7AidsuzttwFZsx2E5uZVWmx0PhDnRfUpdfFyuf8e/QLsDJWVccoj1
	5HvRQ3sAAsuyVT0URdKiY80BDfy7bmsqYQRDUXm+E71D1tkZiFo6qL3GfMXR0jpTiwEVD52/f6oNc
	T8NhssLejb7ekCeuUxJhHT6yqqurlLP4yrKwpZtdcAlKg6LqEatr9ffXjMktsB4OV4bc2XVWQEGr7
	l8PqUZ/97ObdgQ8+0FDDqV1TzH8uN0eCSX0dsFXGKDOM7F2Kcd9VsKaaz8N5jpfTBrAvPiZ6DoJTq
	utETBFJg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:43564 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1OH-00000001OMY-0JBm;
	Fri, 11 Dec 2026 19:44:29 +0530
Date: Fri, 11 Dec 2026 06:14:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: wim@linux-watchdog.org, guozh23@xiaopeng.com,
	linux-watchdog@vger.kernel.org, joel@jms.id.au,
	andrew@codeconstruct.com.au, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: aspeed: bound the timeout before programming
 the reload value
Message-ID: <bd189864-6c72-42ef-bcfd-9715b8f1d55f@roeck-us.net>
References: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261211101657.1859918-1-zhugl3@xiaopeng.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1OH-00000001OMY-0JBm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:43564
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 30
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPNHoqa+fCV+GaTYVgPHn0vEkAoAGhXRIJekQCesQzT+Ni/hH4uYgOWQsmhfa85C4UFLDNIY46xu+JJNahIqbVHycQMzyNf/y9L83MKE4gh24RXjhZSk
 cb1Cu/nV3qncBuVedD8P+cwKuOOxinr3Yz6t/Q2iUVW5egPBocme2aiRX4BrAu4eOHTirZeXgj2mG2tiBoClkLp52cub4kN2Qs92R65RyD+ljrroNtULeNad

On Fri, Dec 11, 2026 at 06:16:57PM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> aspeed_wdt_start() programs the reload value of the watchdog from the
> timeout in seconds:
> 
>     aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
> 
> The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of up
> to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
> register holds 32 bits at 1MHz, which is exactly what
> aspeed_wdt_set_timeout() accounts for:
> 
>     actual = min(timeout, wdd->max_hw_heartbeat_ms / 1000);
> 
> aspeed_wdt_start() does not, and a large timeout makes the multiplication
> overflow so an unrelated reload value is written when the watchdog is
> started.
> 
> Clamp the timeout the same way as aspeed_wdt_set_timeout() does.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

Applied.

Note: I added Fixes: tags to both patches.

Thanks,
Guenter
