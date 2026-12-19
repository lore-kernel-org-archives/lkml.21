Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698928;
	b=Hi90Nd5ugS3Dh2nec4fr0UWTg5LrFY3vuwxhZyku5AqCJz449PF5mWh/EWQD5aakDvFj
	 rqbO0mfO2p8ADM+Y9Y/34377jxKsdjA9EGvC2mngeKyylIFRaf1y6yAOne9V/USOlromO
	 YbZtWEIKlAFZjkFceEK4kgEPJQsW6+7e1R7eIkx1hD3bDZHgW4QG5RcddxBgT+R8rHih+
	 CfSEv8E9b6pUAHi9VSH6ZRWBjRjk2nfvN+fC78UrAnyckO8+mLU07qgymHYb6m1WY5J/T
	 Fpg24T6AwsqRa2NyxZJvdsrP5HsUqkCAq9aSLjvJQxj4T3Du5U7VC9fcQ+ZElsKyi2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698928;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kTERn+w48q1gGuAfXTwtXCHvj5e49lN14NlJquDh03c=;
	b=ToekmXXtQsX9p29r8+iKHsDUF4P1luM8RZYNd2N3eI0WMV9LdribcVzMKYbn9e/kMXfg
	 ZtcVf13O7oTe3IyGvCHt70cBnnlUHb/vbi2+qk/LwAZHRlMcdMWFqBvMDKClc52T/sfW1
	 fIdKztOlgeNnRwPR9bqcSF+MaNZNyF7wH3hJla9gu/1nzxCTuGHeDsVIMT/9VI5DN4Xb+
	 Se06EKTMjYNIMS0aUN6jAopRXnRnKLjnDlooTEFFpxmPCJ3ndl788L97K1AGkubxvYi+j
	 C6/iJNDO2SqMVMtSPRcmrcKAfd3EbXD/dE/Se3rgLD58E7oCSeoZiJhtVzQ7RwxqaYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=dVIwsqBB;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA206606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 16:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA206606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=dVIwsqBB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797698925; bh=kTERn+w48q1gGuAfXTwtXCHvj5e49lN14NlJquDh03c=;
	h=From:Message-ID:From;
	b=dVIwsqBBdeGgxjTITeZyKmt+Bv5ktVm9ZfQ9azbjWHoxMZlEi7K5LMGYlT4puVPH5
	 uZ8H8tCZkCGini7+l7OI0adWhLAfIaoa5n+LozLEnNDS6zfi5dkwp3PxuKwrae/A4p
	 966gi6EegAWB0vBDNlCQXucDmVmT40rKj6tvlNL8=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id D8BAAC06AB;
	Sat, 19 Dec 2026 17:48:45 +0100 (CET)
Date: Sat, 19 Dec 2026 17:48:45 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: allow NULL fmt for err() and friends
Message-ID: <aya1bT154b62vPth@1wt.eu>
References: <20261219-nolibc-err-null-fmt-v1-1-44fb8ffe0e65@weissschuh.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219-nolibc-err-null-fmt-v1-1-44fb8ffe0e65@weissschuh.net>

On Sat, Dec 19, 2026 at 11:16:23AM +0100, Thomas Weiﬂschuh wrote:
> It is allowed to pass no format string to these functions.
> 
> Handle this as documented instead of crashing with a NULL pointer deref.
> 
> Fixes: 9da0f529c089 ("tools/nolibc: add err.h")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/include/nolibc/err.h | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/include/nolibc/err.h b/tools/include/nolibc/err.h
> index 61978d537ed8..7f9bdf5f1896 100644
> --- a/tools/include/nolibc/err.h
> +++ b/tools/include/nolibc/err.h
> @@ -18,15 +18,19 @@ static __attribute__((unused))
>  void vwarn(const char *fmt, va_list args)
>  {
>  	fprintf(stderr, "%s: ", program_invocation_short_name);
> -	vfprintf(stderr, fmt, args);
> -	fprintf(stderr, ": %m\n");
> +	if (fmt) {
> +		vfprintf(stderr, fmt, args);
> +		fprintf(stderr, ": ");
> +	}
> +	fprintf(stderr, "%m\n");
>  }
>  
>  static __attribute__((unused))
>  void vwarnx(const char *fmt, va_list args)
>  {
>  	fprintf(stderr, "%s: ", program_invocation_short_name);
> -	vfprintf(stderr, fmt, args);
> +	if (fmt)
> +		vfprintf(stderr, fmt, args);
>  	fprintf(stderr, "\n");
>  }

Good catch. I'm even wondering if we shouldn't do like perror(), i.e.
only print ": " when there is an argument. This could remain cheap
enough:

  - 	fprintf(stderr, "%s: ", program_invocation_short_name);
  -	vfprintf(stderr, fmt, args);
  +	fprintf(stderr, "%s%s", program_invocation_short_name, fmt ? ": " : "");
  +	if (fmt)
  +		vfprintf(stderr, fmt, args);

In any case, that's OK to me.

Reviewed-by: Willy Tarreau <w@1wt.eu>

Willy
