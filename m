Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763748;
	b=w28OngU2FMel4L7Vi5rvEFlgsg/nBf4dvVt9ByZXjvzAgpEks+Ky/lEtrqvitJLLKBnk
	 knggRAY3itsOKQAAtnGfjF+q0b+SBJOnca+hvV6Oz6lXXmz3zOMtGuLtimkQEGyY4pvov
	 8jMABEcuF/oqfhwzRWOuH4fn5iXOkpKyHZRvnNIkmumCy140s9sT6Ax3PMtsemZFLCdhI
	 LS1B/wEBXi0fKFnk99ky4gncfAra8+raP6iKh4guJYNLpewPpwoy9eiaZ2HokXhHv0nr2
	 zJEL3LrlzqF0uuHiA1gQOJK30JU98UK/VU59R2TwW/KVL0sDoRF+UyXudug7jrYc1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763748;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+Bng/u83oiP2G69wXPSvw0esG5am5otxVSzkATWoOUo=;
	b=Mp+V+9RFbJcjxEzaHfETs5c4yBZMTA0BEdQwb63xzYM8qO3TRgJotk4jVXGjfPYWG92h
	 l3R5Jip8H27ZACcP/yd21IguQzSSZ7V1rfC2xGtxumx5MmwGsE+QYBHxKBlwAUG/nTSv6
	 qPimQtCHu/WhjxE0lByiMSzW6JoAts92qDxru8G3asJg77ap2kWAAxtpBxWSmuj9aBdG9
	 Z+46/ClBS01wPE+O/tL7OxMbhd+69zwMsVYbEWTlHy1O1IAxzIiZZeKS76wlACCQen2+R
	 ArSm9N0mP2Lnneqzlc1nvGzFzqvHsxP1Uw5RH8TCgiOhom6LxigSVEUhCCRz6hYTIVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=cim5nbg6;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E1F4606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E1F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=cim5nbg6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797763746; bh=+Bng/u83oiP2G69wXPSvw0esG5am5otxVSzkATWoOUo=;
	h=From:Message-ID:From;
	b=cim5nbg6xEk8MlVDfUdMLY6xpn8Sj6dV3TWjdIsBAErCQoZuUdULO/eMdL8KXP65V
	 B/lXNodBLvTD3FId6qplVVbRMLsaYMJjKszv8GvkDjWm4oVub61vzeiYt09kDKaFQb
	 Ja1812CWrFfx9ghS10dsmcGArSpwHzJ7ApEjaSKI=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 721E6C06AB;
	Sun, 20 Dec 2026 11:49:06 +0100 (CET)
Date: Sun, 20 Dec 2026 11:49:06 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/nolibc: use 64-bit timestamps for libc-test
 everywhere
Message-ID: <ayeyoj2RwRkaOgHx@1wt.eu>
References: <20261220-nolibc-selftests-time64-v1-1-4420bec79138@weissschuh.net>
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
In-Reply-To: <20261220-nolibc-selftests-time64-v1-1-4420bec79138@weissschuh.net>

On Sun, Dec 20, 2026 at 11:41:36AM +0100, Thomas Weiﬂschuh wrote:
> nolibc always uses 64-bit timestamps. But glibc may be used for
> libc-test and that needs a special macro to enable 64-bit timestamps.
> 
> Make sure the selftests continue working after 2038.
> 
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
> Somehow my / has an atime in 2077, breaking the fstatat() in
> test_dirfd() on a 32-bit time glibc with EOVERFLOW.
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index a924d53260fd..7f645f48e612 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1,6 +1,7 @@
>  /* SPDX-License-Identifier: GPL-2.0 */
>  
>  #define _GNU_SOURCE
> +#define _TIME_BITS 64
>  #define _LARGEFILE64_SOURCE
>  #define _FILE_OFFSET_BITS 64

I didn't know about this one, but now found it in man time_t.
Looks good!

Reviewed-by: Willy Tarreau <w@1wt.eu>
willy
