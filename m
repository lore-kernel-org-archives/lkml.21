Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763529;
	b=dUXRc9h/pFpEdyekrim8w053TysZFA5VUaaMXz2BVFqsNZPoZ56hIksJ93bze5ckZsCe
	 JyfVAdnU1nL7OEvxTU+LcisKd8f7OSreNdkg744EF8Dj8B36FmX8bzfXTm3IPOilynMG8
	 B++Ww+DYq+zH+GmuKgXBhghe1VenyAyQV4SW7CM6zN2vLxlpQzKrk/udOXGxVJi4/8wT7
	 JU7RYNcpHB3l7RHuy2ujlzZkLcZjZqDAs38zdWESVAHZ9PeLXuPTh+VNtnGMsnYitB9bN
	 icco1yXg6IIB3Wgw03fTu97cqu1UKJdzgVOGbmv+L2XyMQCSzTDxUsxJguXApT2HTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763529;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=5iGINPA2pRlwdZ4uxk4vij5GM8BnwDX6U041w4xNXCg=;
	b=4PjhyNrLDwWSSS4DTET8T64zy9+zX5zoA5y/x96PYoIoI2VWzEvww6hwxrkMB8E0BVVt
	 Y7cQzuhwhwcQYju0EJKIUrZAbaqLrUWv06F9QBVAUC/Ddqju3j1kAFokoIuwpEjjeFd7T
	 GfQK6elLTH1j6f/WuquRhykJ3e38G3QzrbGZ5EDb7+tEVcpUZ+VXHN7nJX3yhwSwFiJpa
	 Rerp/Ad6umJj9F6GzGA4w+oRFDZrPgZjqDoDMf5428aoH/HS33v3jv0xjXVPr8FG+BaB7
	 sOEyJAHzKqe1/vVWpn/t0jdPvwyCRzDI4GJrsaKoF3BUlUgaxqAXMzHJTGFCSAFjcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=ByLi09iy;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA81606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=ByLi09iy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1797763525; bh=5iGINPA2pRlwdZ4uxk4vij5GM8BnwDX6U041w4xNXCg=;
	h=From:Message-ID:From;
	b=ByLi09iyFpy3ZXUOu8IG7ad0zfkmL918ybgyOewP87MCr2YD/X2fAyqbuVpv4/Ig5
	 kRCzPcjUwdW9V1JnFcFgB1XyPO2pH9cDm4K3kxGOz4D23E+qp/ATNDq+4zRPJbANN0
	 bJvTo2RwPLDSoO7GOnSpVcKb5axkjEjOl2+h4c3E=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id E54CBC06AB;
	Sun, 20 Dec 2026 11:45:25 +0100 (CET)
Date: Sun, 20 Dec 2026 11:45:25 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6/6] selftests/nolibc/test_dirent: Close the directory on
 all error paths
Message-ID: <ayexxR5DfyTwjpyG@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-6-8152e297c9ab@weissschuh.net>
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
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-6-8152e297c9ab@weissschuh.net>

Hi Thomas!

On Sat, Dec 19, 2026 at 11:28:07PM +0100, Thomas Weiﬂschuh wrote:
> Avoid leaking the DIR when the test fails.
> 
> Fixes: 665fa8dea90d ("tools/nolibc: add support for directory access")
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> ---
>  tools/testing/selftests/nolibc/nolibc-test.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> index 2db25a62cd20..a75d56880606 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -832,8 +832,10 @@ static int test_dirent(void)
>  	while (1) {
>  		errno = 0;
>  		ret = readdir_r(dir, &dirent, &result);
> -		if (ret != 0)
> +		if (ret != 0) {
> +			closedir(dir);
>  			return 1;
> +		}
>  		if (!result)
>  			break;
>  
> @@ -843,8 +845,10 @@ static int test_dirent(void)
>  			cmdline++;
>  	}
>  
> -	if (errno)
> +	if (errno) {
> +		closedir(dir);
>  		return 1;
> +	}
>  
>  	ret = closedir(dir);
>  	if (ret)

Similarly to the previous one, this one would benefit from a single exit
point, something like the untested one below:

--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -826,17 +826,17 @@ static int test_dirent(void)
 	int comm = 0, cmdline = 0;
 	struct dirent dirent, *result;
 	DIR *dir;
-	int ret;
+	int ret = 1;
 
 	dir = opendir("/proc/self");
 	if (!dir)
-		return 1;
+		goto leave;
 
 	while (1) {
 		errno = 0;
 		ret = readdir_r(dir, &dirent, &result);
 		if (ret != 0)
-			return 1;
+			goto leave;
 		if (!result)
 			break;
 
@@ -847,16 +847,17 @@ static int test_dirent(void)
 	}
 
 	if (errno)
-		return 1;
-
-	ret = closedir(dir);
-	if (ret)
-		return 1;
+		goto leave;
 
 	if (comm != 1 || cmdline != 1)
-		return 1;
+		goto leave;
 
-	return 0;
+	ret = 0;
+
+leave:
+	if (dir && closedir(dir) != 0)
+		ret = 1;
+	return ret;
 }
 
 int test_getcwd(void)

Willy
