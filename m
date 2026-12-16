Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459820;
	b=aASiqHfCuEqW6Q/EXyg7KZZE1CyqjBE6AJFrU6wpMWDU6qCOkG+TAsQgZgo8KCph/Rgx
	 waYvFavu7e6WpvTtXgQIBae8vRKQOvnLztluIA8BKdtF6b2hjg9ZaegXDV3OZBBb9dXHz
	 ub6QNVt0esjUac44mAEHEh0hmuZD8HedV14xim2AJAZLPxigUZ1wyA/NSegwq/FMBBf/4
	 keoWikydzJQopuRBqjAAqvi1gCTPEYTBAq5X5/CmfziWWPtoTFBn3o6QCPNyCw7hZFF0R
	 if3EZymBM8NI1t4+oHn4fTe7tFg4pQA6BiYmYwxk7JRas+0xJqyTRiyQQHx7CHWIFmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459820;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PsEuYV7xj6Dnh9g3Jig1QgIJPl4XKXsHKB0PrEE8fxE=;
	b=afmEXmj95W4hqmhcgJHa2dcY3utsEqTcZDNLEmA9PkzndEETThuh2GSqJe63CTx8p+pX
	 L1E1zXqCwXS6Bun/h3MG484PVkkW6NRguUCxEYbaIU4wVHt8hJsvF/vAWD4XHntNmhea/
	 Cv4JRsSaVzE6Q2mwvs2y409cDdOAHyt4FXRMm55EwY3qPKz4IkilN1V1Snvsg38ueplkk
	 h4W7xFFQyJ/vNNRG4V0GHfQiChFOB5PHUBNe+LsHxwZkUm2FLTQKwcMzn48CnmtNnCygx
	 k1z9Rr45W8RaZ7kGbsQvYmEsAID55Us9GYknCnqXo4vWhVIUxviCogv9YUI6IBcJ7vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tc9Hm2FG;
	arc=none smtp.remote-ip=91.218.175.181
Received: from mta0.migadu.com (out-181.mta0.migadu.com [91.218.175.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117B0606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117B0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tc9Hm2FG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=d9Sj8uAnV5lFpE6KvG6FDr3f4WxG37n8US71t9fNIcw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797459818; v=1; x=1798064618;
 b=tc9Hm2FGmb4BjCAp2tvID2BKFQqPZf4EDI4zksk+YG3831fhjxT6eyEwSDpHNFNGXFARcm9i
 4N+SRtKzEeJZn7ksOK3TGGK+fR+ZoOHTu07hC+G2k025rYC+Qaxcr4uQAct1YeK8sjuv1Pu9Rja
 CebQ5zXTFKur2/4qtvPm+QYE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 930fb135f70e9962;
	Wed, 16 Dec 2026 22:23:38 +0000
X-Mizu-Trace-ID: 930fb135f70e9962
X-Migadu-Flow: FLOW_OUT
Message-ID: <3be6fb30-5719-451e-b868-7ac7e46e9d60@linux.dev>
Date: Wed, 16 Dec 2026 22:23:36 +0000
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
Subject: Re: [PATCH] lib: Make LIBMULTIPATH invisible
To: Geert Uytterhoeven <geert@kernel.org>,
 "Martin K . Petersen" <mkp@kernel.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 Hannes Reinecke <hare@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 Geert Uytterhoeven <geert+renesas@glider.be>
References: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <1e0a30d0d022221b407e7befd6b27bfdd7735ef1.1797412016.git.geert+renesas@glider.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 09:09, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> 
> The multipath block driver library is used by SCSI multipath support.
> It is already auto-enabled when needed, so there is no need to make
> LIBMULTIPATH visible, unless when compile-testing.
> 
> While at it, change its summary from all-caps to normal capitalization.
> 
> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>

Reviewed-by: John Garry <john.garry@linux.dev>

> ---
>   lib/Kconfig | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/lib/Kconfig b/lib/Kconfig
> index 3580bab7c2b11134..591af15b42be23fe 100644
> --- a/lib/Kconfig
> +++ b/lib/Kconfig
> @@ -632,7 +632,7 @@ config MIN_HEAP
>   	bool
>   
>   config LIBMULTIPATH
> -	bool "MULTIPATH BLOCK DRIVER LIBRARY"
> +	bool "Multipath block driver library" if COMPILE_TEST
>   	depends on BLOCK
>   	help
>   	  If you say yes here then you get a multipath lib for block drivers

