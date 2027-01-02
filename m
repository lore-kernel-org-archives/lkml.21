Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798887527;
	b=tnJnNscZL4awJBpVIFZQysdpE93JPkJ5KB00AjVzuU8uSMSe+0Fn8oS7loIteNs0T1RD
	 wU2B7dAyxVzlzx9NG0MC4mPefhHKXW8LtagzSrah7GEBCdlIVm2dy9yxOHHAmoqzaMH3L
	 4+03SjQwyZrxokMAORCG1ZynJKmJ+7tUzPhQY7Zt/AqpFoDFBLltBs4HCr05Cm5MdOT1Y
	 cTQ7uULEKLqPtSOFWUur4yNhl7n20W7wsPpOk6fCFBsp28LqBJm26CPeoZ/WduTuDibRa
	 T9JUyfeoMvzVNp0iaHdzgVoemHXqwEu7mpv1hobjkL/0LhgpGHWWiA6zL6kNZCu/CJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887527;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oBPvrAFpyFQthzqioe4+HjikSjo4wHL8FX7rR95ewGM=;
	b=1X9YbLqnJ+ni8kSRageqzytyS3WXe60PSY7izVVUbTYdGQAWTdiJc9CLLlmu933s6Pst
	 Ob/WDyi86L4b7VOeI9KEmQyGBBlqzAtBlzWObIIPCsn/I5cboHBJi4eYYcKxje8tYec+g
	 PLJaX7WVIjIJ0/OZPPDGBJ/0TFwrq4edI/yjc2QnJLjyPb8mu2tHVDbI0e/xu3EI1P+QG
	 YgZybL9UBQ3C52sSbVw0lTkGRQrYRqcka2MEJJQZH3Yvd1CAYsXDaUFUJIsJIYE4mhUgZ
	 dYfYR8x0WJ6MJBZI+D/eCHOZu6TmrWVz9F6ClCaqo0E8izq5UVwKQy2jWN0Bip9bdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=YS8r5UEv;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB932606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB932606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=YS8r5UEv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1798887516;
	bh=XDuFcDLSy3/Yl7j3Ui3bFYvP+fZog6Hud3sXqKjBtVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YS8r5UEvOT0up6kNN+GPXGk+bWEiKgXL4NMYJ5eHMnp4V1HCUUNna5kgOe4rUiWRI
	 6DMub0fHSfhImTTpH9Xn0DA5ZOUmWZuocebeD6HvWEpCwE1Y2a6AKNjBkCoi3vaFYE
	 z0wxLaA+RJnBYe4oZzF/yWl+XYBR/UY5e1S0Njvs=
Date: Sat, 2 Jan 2027 11:58:36 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] selftests/nolibc/test_file_stream_wsr: Close the
 file on all error paths
Message-ID: <1c5351d6-9293-4e0d-a5d3-457a1c0c314b@message-id.t-8ch.de>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>
 <ayewjWabCw9Vk_dL@1wt.eu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayewjWabCw9Vk_dL@1wt.eu>

On 2026-12-20 11:40:13+0100, Willy Tarreau wrote:
> On Sat, Dec 19, 2026 at 11:28:06PM +0100, Thomas Weißschuh wrote:
> > Avoid leaking the FILE when the test fails.
> > 
> > Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
> > Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
> > ---
> >  tools/testing/selftests/nolibc/nolibc-test.c | 14 +++++++++-----
> >  1 file changed, 9 insertions(+), 5 deletions(-)
> > 
> > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> > index b3bdde487c0e..2db25a62cd20 100644
> > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > @@ -1040,19 +1040,19 @@ int test_file_stream_wsr(void)
> >  	errno = 0;
> >  	r = fwrite(dataout, 1, datasz, f);
> >  	if (r != datasz)
> > -		return -1;
> > +		goto err;
> >  
> >  	/* Attempt to read from the file without rewinding,
> >  	 * we should read 0 items.
> >  	 */
> >  	r = fread(datain, 1, datasz, f);
> >  	if (r)
> > -		return -1;
> > +		goto err;
> >  
> >  	/* Rewind the file to the start */
> >  	r = fseek(f, 0, SEEK_SET);
> >  	if (r)
> > -		return -1;
> > +		goto err;
> >  
> >  	/* Attempt to read back more than was written to
> >  	 * make sure we handle short reads properly.
> > @@ -1060,17 +1060,21 @@ int test_file_stream_wsr(void)
> >  	 */
> >  	r = fread(datain, 1, datasz + 1, f);
> >  	if (r != datasz)
> > -		return -1;
> > +		goto err;
> >  
> >  	/* Data we read should match the data we just wrote */
> >  	if (memcmp(datain, dataout, datasz) != 0)
> > -		return -1;
> > +		goto err;
> >  
> >  	r = fclose(f);
> >  	if (r)
> >  		return -1;
> >  
> >  	return 0;
> > +
> > +err:
> > +	fclose(f);
> > +	return -1;
> >  }
> 
> Yeah the classical trap of the multi-return function. IMHO this one
> would be even further served by using a ret variable:

We already have the 'r' variable.

>    int ret = -1;
> 
>    if (...)
>       goto leave;
> 
>    ...
>    ret = 0;
> 
> leave:
>    fclose(f);
>    return ret;

This would stop checking the return value of fclose().
I prefer the current structure with the explicit err label a bit more
than the 'ret' value coming from the default initialization.


Thomas
