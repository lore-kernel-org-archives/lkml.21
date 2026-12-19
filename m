Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722228;
	b=a+obJbIqIFs5gNRXIj3NYYwSo+9XAPH5VCVXuFaIMP5EtJ9wMsOT01UUb5lij/F3pevb
	 4wbu+gir8cCTN4KyDlV4R+M+Fxd+zbUOoqZBRUsTnpCWzCydLs/b23/BCg1xbY5Fwxp5g
	 aHmyXMEe1gURyQ0KEBhdK4ptiX2XKdZpxff4fxN9l3AUsWcJOkV/SUuyk+xUAhe3yUrTR
	 +/oSvXdJ0IDas4FcCzo1+MenJzrSzOSEDkzs9lS2M48uBGN3XTsrtXQNJ7EQ89B0URuOM
	 LV0J1vmsHefU7+7XI47fZz1r30HYZ02eflqLDuM1ZblakQWZTfBEKxeJCe4Uk/yfvew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722228;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=AWMAjS6oXSi0G9byvGIl2DekrtIdlnwc1Jy8062CnYw=;
	b=InnAa2NDNJG78bz/Y5yXcKYzhjCs5RlORaTU+jOSzJX5eNwuCtQl+YCsooq2jewZQ11q
	 LRcGWNQBK0o2lKh3TddNIJqFrQKA5BDXBrikygstZxORy4YuU50y5bUsNqoyrKNigmN0V
	 4dZbmo3ktM8P8qVCYRqMITrIaz7yni1mVHLO31HAB2Ggi79CA5h38f/nvf2ZftP8B2Xs4
	 C4RxraZXnxh7dvxhkrrSQOuZ4E3kr49bCmOAqaJDeipGXNCnrvL/HrLkqTcw5ektLybSU
	 FxKIE5xMxnC8nb5H2HlDWGu7/Kj/KiRO4Qxz37r9yA+DzncrTIn5rRe9Pfu1jYD8CFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=gYRPCDow;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8724606A688
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8724606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=gYRPCDow
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797722222; bh=AWMAjS6oXSi0G9byvGIl2DekrtIdlnwc1Jy8062CnYw=;
	h=From:Message-ID:From;
	b=gYRPCDowhyIgzGAK9Ueqb9WQeAGw3ss3KuiL2IShIflfveNUYwRRwOirID2vxbAmt
	 fO/iufWWYHYhHXkqMCbHEirs92A+5VSX7/gAQe76SmzpbUMOuqfvSeedc8J9dCdAfk
	 0TRDzCTO4sXtYFNbJj7OSn9KUPtmiZqDkdNTeOu4=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 23E0DC06AB;
	Sun, 20 Dec 2026 00:17:02 +0100 (CET)
Date: Sun, 20 Dec 2026 00:17:01 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] selftests/nolibc/test_uname: always close
 /proc/sys/kernel/osrelease
Message-ID: <aycQbWovdQes2YVw@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-3-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-3-8152e297c9ab@weissschuh.net>

On Sat, Dec 19, 2026 at 11:28:04PM +0100, Thomas Weiﬂschuh wrote:
> When the read fails the fd should still be closed.
> 
> Move the close() up so it always runs.
> 
> Fixes: 0adab2b6b733 ("tools/nolibc: add support for uname(2)")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index dffc531c09cb..81979021e2eb 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -1299,11 +1299,10 @@ int test_uname(void)
>  		return 1;
>  
>  	r = read(fd, osrelease, sizeof(osrelease));
> +	close(fd);
>  	if (r == -1)
>  		return 1;
>  
> -	close(fd);
> -
>  	if (osrelease[r - 1] == '\n')
>  		r--;
>  

Reviewed-by: Willy Tarreau <w@1wt.eu>

Willy
