Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722273;
	b=g6345KGuN8ZZj8PgxkrfO7fbJD9subBbVeG9mtOkq/UEI2MP689yu7bmGDhhYnXOzUAJ
	 XgIyYoqNIbiSyalB2JvoB6PqYUfF0FLHHYOa9BTsRT3TDrn/xW0Gb3dEgArJobwFzhGub
	 /ewIvr2Kn997I7/RK8VEbeSsFVE6GlY6fcJaxH7R0cmUdZzjPUBGsYS22uTgkKA6uwcec
	 vqG6jbfePV+uixdAXe3RxK6rC2PHl9mnWtaImhoMBjVufOUU3xP3Phsvoa9iA8sa1Fv42
	 acgnGuLxIqmTAJhi86oDWwdUJ0aCFZMd64O9vvfmiLVO4pOaxcfA2aVrSKwHEwtLpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722273;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=h+Gmbs9fgxaGBFCnCmPyW2rKBGCcmNkdwEJq/LkK+vE=;
	b=317kqkX0da4R3cTe3ktSY+QRcu9pOAr+SZfI9eb6u+nODDgpKnHDaYwIOYKvxZzzyk0j
	 uID/PfnJNKKzmvgF6pYLxZQrKblu8A6Nmc2xB981pwazTQQrDNWNQnYr8ZHaDvcjIBvjX
	 EVt8kumWHjTuInVD2akHRD4XcXmohWeYlND+A0qBGoR7C6JzpE7pOSIXERNDBZe85k+P4
	 cesJscMpQa4Zj6Orw3GEmp6H3fHk6ofoUToI3280t6t39nT1JZhGbJciuif6ntFQBoCpr
	 5+E9goVGJuG52KGUJ9Q4A59cbzXR2KpCViFIs+irrrLXNjuc6XM1+djmJXE3SJAsJZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b="GKqHg/vZ";
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D2F606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D2F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=GKqHg/vZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797722269; bh=h+Gmbs9fgxaGBFCnCmPyW2rKBGCcmNkdwEJq/LkK+vE=;
	h=From:Message-ID:From;
	b=GKqHg/vZ97uqc3Ocs1xEj4qPWFPpuScKgP7jgeAGgtH77BWDRfMbwBSLprgfGnuly
	 rGjQeVwP3GEJG9yLabkUn1sjXHMrT/PrVuvAprojkW00hgCeYcNjkJB4ww706QgIyH
	 Rv+Vm+QMfT65GZz80eWZxd/fk92HcJoN1OQAEYsI=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id C6255C06AB;
	Sun, 20 Dec 2026 00:17:49 +0100 (CET)
Date: Sun, 20 Dec 2026 00:17:49 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/6] selftests/nolibc/test_file_stream_wsr: Close the fd
 when fdopen() fails
Message-ID: <aycQnYuMrX-6ZvKH@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-4-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-4-8152e297c9ab@weissschuh.net>

On Sat, Dec 19, 2026 at 11:28:05PM +0100, Thomas Weiﬂschuh wrote:
> Avoid leaking the fd when fdopen() fails.
> 
> On nolibc this can never actually happen, but treat it like it is
> specified.

Ah, I was just wondering when that could happen :-)

Reviewed-by: Willy Tarreau <w@1wt.eu>
Willy

> 
> Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index 81979021e2eb..b3bdde487c0e 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1032,8 +1032,10 @@ int test_file_stream_wsr(void)
>  		return -1;
>  
>  	f = fdopen(fd, "w+");
> -	if (!f)
> +	if (!f) {
> +		close(fd);
>  		return -1;
> +	}
>  
>  	errno = 0;
>  	r = fwrite(dataout, 1, datasz, f);
> 
> -- 
> 2.56.1
> 
