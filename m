Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763216;
	b=NNTqKzSyWHnoA2Sbbh/dYxXz4swlghMBnbGnWZ+dsRCjr5jqbrY2HIxBF6hFU0+ZnvRx
	 04Gte3pC+nzW6ZFf5YvnCw2yHCV3ILzfvpIadAbGj8sf7PmP4LDWDuInY8h/hFUpmXo71
	 zz7A38tVOYtMek6n5kEP6HP1VvYOKY/MjdSGERPsaucRFnNFucgakT8KT8sUOrCpK0BXu
	 213WzWlmXmZsz0O/gfQm7ljfOpF0Jxzj4+WR4dIDxN49FTGZzKE7I1shEogf+bkhzkB4N
	 +GlzRheDoRYGfNc2iSiFvQZtllZfSGzC0fTKMzKl0ay1BpyHcGUfduWOH2WPAGCNs+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763216;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=n8eZWCZRS7/Qs0h1ECTW9JvVxKb6P3ZQgaZoAMfDqx4=;
	b=PtKI4OY43R7Q2FWazyIQbiPPLulqce70ioBhoLRsOnHd5M+OVcbwD2U77qvvtezbGWNU
	 +9JiRAElGWnR6K5b/FRaHP6QMtjjZVYx4KGckTIVOeMQJhIPdkfXc4Z08Fc+XuFsZiLXr
	 SBlYUHq3qh2/278/HpGx6U931qr89KU9R6syp3S6LclC1Oc6ay0rgrfzOMOE5Z+7gsL48
	 EyibMuGcWs3xayqWL3th3KcFC5+EjMd+CL7LbUBruZzngNeNcyk3aURddjRPEfORA69lJ
	 eSkW+y3C8lwgtI110INmGWiXslHzl+4MjbqnUqE2OP9nXGMENNao/XXTKQOKB5GZYnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=RebSn7AR;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E19D606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E19D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=RebSn7AR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797763213; bh=n8eZWCZRS7/Qs0h1ECTW9JvVxKb6P3ZQgaZoAMfDqx4=;
	h=From:Message-ID:From;
	b=RebSn7ARCrrCeKdf44o0XENKEHgq9Oteg9FoEtAh9dq0faMaDC7QSlXSwF0uIqtsD
	 mS7wX0QfncQqVe8yxGorYnIl7i92dIvCGMp+ps6TpPq94Kx0Kk+pw5hA0MAih0cVFL
	 RoLW2OJUwmrt/m3Sw7qq83QgdnSwI2MciOACQSdM=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id B3AB9C06AB;
	Sun, 20 Dec 2026 11:40:13 +0100 (CET)
Date: Sun, 20 Dec 2026 11:40:13 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] selftests/nolibc/test_file_stream_wsr: Close the
 file on all error paths
Message-ID: <ayewjWabCw9Vk_dL@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>

On Sat, Dec 19, 2026 at 11:28:06PM +0100, Thomas Weiﬂschuh wrote:
> Avoid leaking the FILE when the test fails.
> 
> Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index b3bdde487c0e..2db25a62cd20 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1040,19 +1040,19 @@ int test_file_stream_wsr(void)
>  	errno = 0;
>  	r = fwrite(dataout, 1, datasz, f);
>  	if (r != datasz)
> -		return -1;
> +		goto err;
>  
>  	/* Attempt to read from the file without rewinding,
>  	 * we should read 0 items.
>  	 */
>  	r = fread(datain, 1, datasz, f);
>  	if (r)
> -		return -1;
> +		goto err;
>  
>  	/* Rewind the file to the start */
>  	r = fseek(f, 0, SEEK_SET);
>  	if (r)
> -		return -1;
> +		goto err;
>  
>  	/* Attempt to read back more than was written to
>  	 * make sure we handle short reads properly.
> @@ -1060,17 +1060,21 @@ int test_file_stream_wsr(void)
>  	 */
>  	r = fread(datain, 1, datasz + 1, f);
>  	if (r != datasz)
> -		return -1;
> +		goto err;
>  
>  	/* Data we read should match the data we just wrote */
>  	if (memcmp(datain, dataout, datasz) != 0)
> -		return -1;
> +		goto err;
>  
>  	r = fclose(f);
>  	if (r)
>  		return -1;
>  
>  	return 0;
> +
> +err:
> +	fclose(f);
> +	return -1;
>  }

Yeah the classical trap of the multi-return function. IMHO this one
would be even further served by using a ret variable:

   int ret = -1;

   if (...)
      goto leave;

   ...
   ret = 0;

leave:
   fclose(f);
   return ret;

Willy
