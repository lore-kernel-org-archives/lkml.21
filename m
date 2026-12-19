Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722003;
	b=CiS7X6jXYK3nl9DHISmmDW5EAaSEduikqCfrPNozChJEwl3RzYxF5ftIbePLtGLfMr8Y
	 MAKLmpy5qsNS6ygfTS9Rnou3FCfVbuNat/55e2ZHSwLTne+GcME9i7M2YAyk23ccUf3bt
	 Hq0/CioN1Rnhs76VEwdOLNMjQGJdeRkgixV4AP33rFg8fkLlAs85VFEMY5o5c+ii219Ot
	 hWz8ZU99oqicfQ72hWt22SqSwNlrh54r/hRadBOtHhydEJFFVVyVSRkyk9gXhG3nVJD8e
	 7wzu+azFZpIEPx2C/qovdtsc36uGnkNDcrLP+hj4avZueIjJ8dzp2ROA6qotXs9OZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722003;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MqdCTlrJu4cd7BgQPozgrzUBnah6PwBRRIC40QvOFAY=;
	b=AUQrGYRp+CGXU7Ae660GIBR0z3kK7g6KnMIp37TCm9Km4uxG/XZlLWyNytobO3ieoMaE
	 o8yFunoKB6tXDBQditq9glnK0hD4qpDi6DZX2IulM1i0rRERVxnnhRkpEIk1qg+db+S2Z
	 gh2DoXnRDNvkIz1ollQ1l8z08vXjH49CunZOARUt9y2yjb0jxnMGPkyXfzIEosUz+hUNP
	 kAR8rXe5ZBCNDkYu4IEtyk3q6rjoSUxFNVKh0aPxLkGv98MGgMnoLQA3tChVihX4RcqaK
	 6CrFGEnG6txuK/ziC54DlilJwBQCdpGKdkIqxDzJAIqcBODqYCmUBbZ2q6mAarnJ7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=U0DMomE3;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A74A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A74A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=U0DMomE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797722000; bh=MqdCTlrJu4cd7BgQPozgrzUBnah6PwBRRIC40QvOFAY=;
	h=From:Message-ID:From;
	b=U0DMomE313xA0IMpXxYgcpKc1cgOcnFH+j5wN+KRzGSnCyk4ATN4BUhZPaojFybeu
	 qt4L7OA4pqpBfcyF7ivosnGv8gqNh1ejocojIEnmQdqDAL1bzkVuPTH3Ajy7l0G1dj
	 0JE/fOGhYbtpEXMEtZ8NIklpgikuP3/UElyNg9u8=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 78D55C06AB;
	Sun, 20 Dec 2026 00:13:20 +0100 (CET)
Date: Sun, 20 Dec 2026 00:13:20 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] selftests/nolibc/test_malloc: always free array3
Message-ID: <aycPkJCAJNgfbvPu@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-1-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-1-8152e297c9ab@weissschuh.net>

On Sat, Dec 19, 2026 at 11:28:02PM +0100, Thomas Weiﬂschuh wrote:
> One error path missed freeing the array3 allocation.
> 
> Fix this.
> 
> Fixes: e70a7bb57559 ("selftests/nolibc: test the memory allocator")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index a924d53260fd..249a4e210cb7 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1990,9 +1990,12 @@ int test_malloc(void)
>  	free(array2);
>  
>  	/* The contents must be contiguous now. */
> -	for (idx = 0; idx < sz_array3; idx++)
> -		if (array3[idx] != (int)idx)
> +	for (idx = 0; idx < sz_array3; idx++) {
> +		if (array3[idx] != (int)idx) {
> +			free(array3);
>  			return 6;
> +		}
> +	}
>  
>  	free(array3);
>  	return 0;

Indeed. While leaks in a test program are no big deal, it's better to
address them if they trip on reviews, and it also helps contributors
figure whether they added the leak themselves or if it was already
there.

Reviewed-by: Willy Tarreau <w@1wt.eu>
 
thanks!
willy
