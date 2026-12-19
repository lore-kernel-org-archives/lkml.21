Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722164;
	b=mbOZeV8VvbAdP5pk2fF9Cmc6N6xM83kq0iFNtiPXET0AJ0yQ2umto34zznGmXq5cFLXQ
	 ePKjO1vSmnqczhqxzzdQBL753KlZmKRP6zG6EaCJc5HRQ4XVrqXBf44x6dgNwle+uZZ1c
	 pmub9mmi+y5TDxp/NZT9G8l6T0kjovL1jFn+1+fO/uj0KBqVcUZJ5G0Ik2hOKoNi4lYlC
	 jlJFj5FU7QKPu0Bq4hs3tHGm6t3k+SCoVf6bXeDRVqhGvr+laKCwKON2VKEojwEyCSiJO
	 tW5y3wBierOsjXj4C7IGTIvLE4rykFIEP5XXVq8gt+woi9tzWAfELYbbr+j88iS2txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722164;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=2/5Gm/Xer6kXbeYdathyQHCqfDQyOV7rTvKYuAI1X3A=;
	b=b9ajk5iJU7pq2bJkmMgcJVW0vrAWCQvZKo5gi5qQIUtYaE7LPe9CEFRi9tzfoAIB6Pf8
	 Ojt1VKXekQYmNe/M/B2BsExIA91UgjO1TH57u5rsctzVLP0xZ1WQaVuzYdYonqyaicJQl
	 XjbiAkk2qfe9xoH77W8hMel+QZfDTyEtBdE/QknubhgeGSm2HmVQi9xnoGsbJBG+CjEke
	 u3QXpSssMx7CAeAlKR8+wnCJ6HCtdUSSjBHLehn8zQWyntFzm3uWMu7pyCqNSBig5HfCa
	 GYrGl5E5pjBdKgL8PGpzRRbFeGs/TlYJORe8xqHJMtqgV9sBnLXcXNDQhPs2qUahvig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b="ra/KSglo";
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A63606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=ra/KSglo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797722162; bh=2/5Gm/Xer6kXbeYdathyQHCqfDQyOV7rTvKYuAI1X3A=;
	h=From:Message-ID:From;
	b=ra/KSgloj3Tm8WYcDyhHXZmMM9OFIW/bM7zT+J14XNcszglt4U40Az2y8/hGBGcmd
	 223nWhxRvddhD7c2x3Py5mNQ1rw93eTQz7FnfW34kZFBwQ58Q0RFgebZg3f9uauMKt
	 BMRnQFtp9RdvhOia4OO8386E74/f+6eRctqOeU4M=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 6217DC06AB;
	Sun, 20 Dec 2026 00:16:02 +0100 (CET)
Date: Sun, 20 Dec 2026 00:16:02 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/6] selftests/nolibc/test_mmap_munmap: unmap the correct
 mapping on failure
Message-ID: <aycQMsFqaXHkwhjy@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-2-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-2-8152e297c9ab@weissschuh.net>

On Sat, Dec 19, 2026 at 11:28:03PM +0100, Thomas Weiﬂschuh wrote:
> WHen mremap() remains MAP_FAILED to original mapping should be unmapped.
> Currently the MAP_FAILED is unmapped.
> 
> Unmap the correct region.
> 
> Fixes: 55175d8659d2 ("tools/nolibc: add mremap()")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index 249a4e210cb7..dffc531c09cb 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1321,7 +1321,7 @@ int test_uname(void)
>  int test_mmap_munmap(void)
>  {
>  	int ret, fd, i, page_size;
> -	void *mem;
> +	void *mem, *mem2;
>  	size_t file_size, length, mem_length;
>  	off_t offset, pa_offset;
>  	struct stat stat_buf;
> @@ -1370,14 +1370,14 @@ int test_mmap_munmap(void)
>  		goto end;
>  	}
>  
> -	mem = mremap(mem, mem_length, mem_length * 2, MREMAP_MAYMOVE, 0);
> -	if (mem == MAP_FAILED) {
> +	mem2 = mremap(mem, mem_length, mem_length * 2, MREMAP_MAYMOVE, 0);
> +	if (mem2 == MAP_FAILED) {
>  		munmap(mem, mem_length);
>  		ret = 1;
>  		goto end;
>  	}
>  
> -	ret = munmap(mem, mem_length * 2);
> +	ret = munmap(mem2, mem_length * 2);

Here I'd suggest a tiny variation to avoid mistakes if new lines are added,
because the mem->mem2 dance becomes more difficult to follow. The idea is
to have mem2 only temporary until the operation is confirmed, and switch
back to mem whenever the result is OK (it also avoids keeping a dangling
mem pointer):

+	mem2 = mremap(mem, mem_length, mem_length * 2, MREMAP_MAYMOVE, 0);
+	if (mem2 == MAP_FAILED) {
		munmap(mem, mem_length);
		ret = 1;
		goto end;
	}
+	mem = mem2;

	ret = munmap(mem, mem_length * 2);

Otherwise I fully agree to fix this common trap.

Reviewed-by: Willy Tarreau <w@1wt.eu>

thanks,
Willy
