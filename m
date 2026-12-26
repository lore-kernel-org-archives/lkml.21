Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798306073;
	b=XjFwDxAksvuxYV2rxgQoeLXkgdf4qa5JBpjUexcEFIqEtxOw1zNimqTCy6BF8x5qUXDG
	 3pzZPnuldppgDB+PPwz73sKmXI7QmlC5r4ob1m3YnELbwDdjEBGcUsp3gqLBjIKPoc0nm
	 eseOAkfB/Eayr1rfJYIZXYIgnkp3UtNzJPiuvPx6lMvSbh2eKvqZL34E33h+o+CKm1KzK
	 00GRQPqKaLIhLGxWSuyJQJGA0ILQTC/F5q5a2xJAb67hUpU+1bj8bU0i7Qs+wHRmlD18+
	 uBAdE8xFAeLXfXrrDEn6gLkvJ2DghAo6flR04CqJuXW9GDelZgc1GQ/+PMpELh5SCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798306073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=clmwyZ7wYeo8+Hy/rz3cRk2lknpg1c/qpZ6rDBSSXO8=;
	b=bd378CwEYcvf0GBkawnrbvqz+iO7uHOaSFunWR2KiM+nO5OAtmAkOUe24Tx4wBcGNE3w
	 5kANYMChNgKvKOwu9zlTathqYUceT4UGv/ofq+l+iKF/04J+5eX2iMdW+qfjbyy+QjnMa
	 LxUWinQVYVuKLEw3nuzIZriOvs6ttwU+QmryRbOXg8DEtEeUf9YHwdJu32hWXKRVIpj0c
	 PD80mOfImfPc1A/PNsSFrSbEBD3W+AQRgnboaB0yEt+OOMKKcuHxpwq3CdzlBdM+fFv6m
	 tnCQHu32DEdVKwmFXC7cmH3zbJCI8atum4WdUhqfJ3srtEgCUpcO2v0qwRmPsx43QIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ViW3ZQNf;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C328F606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C328F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=ViW3ZQNf
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2029737f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1798306071; x=1798910871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=clmwyZ7wYeo8+Hy/rz3cRk2lknpg1c/qpZ6rDBSSXO8=;
        b=ViW3ZQNfnDiy/2hdYF7W/3b/Xu3xVXarRpICG6uIwaLuQtxEsgwOjYcTsmnPJ/cnQ2
         ixr9cc2o8S1rXYr2tHjJFT8I3AjHJSnDF8gdo+QNJHl5J7JtqmqQfL1v1lbHpIrXlWxO
         TiM7EsGjzLCS9tkaxCcNN3grxaYHljwYW/i8wXdn+i/34hYOzJdeQIfJINn5n6TKPNzF
         RshkD9f4W+BEHNHk6gILimi8zUTVry1t9tseQRGmBafFAzy4rjEwbB2uEEyJ3uvXZk/S
         JtsiQ06PonEMZbmYo60evN5k0uA8HGMA07I1fTccng+Nx8RaL8EraHhTqp0AqbUFs0XB
         VKMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798306071; x=1798910871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clmwyZ7wYeo8+Hy/rz3cRk2lknpg1c/qpZ6rDBSSXO8=;
        b=lkI4RRqFmkNYMcRXKnJVgQBeNmw82mpESngJWtjuwbuNmucZ1/so6HRX3gmw5qG8GA
         BrAjhl8pL2k0zgYRiM8KrJD7vDAc3inW+00g9V7vK1a84k6oTTt4CInwKaP8n/E+Dyzr
         lkseecbFNhMgNA68Uqi2xiAqmj2QidsQtXe7kb0BS1bvfpvEkjTqYbn8FUQsGxLDk+y6
         /dltvlcTgQNkwA9m3UGZRDUHV/lnr1VG8fqUSM+G74egxeq+Idoj6a4R75TUyNTNoBtH
         wFMjR19j+thkDUVt1cyRVM4QFi7Rzf/wVb2bsZ9KL3twnY6EYufvRrCiK6JIkwYd3yNO
         ASWQ==
X-Forwarded-Encrypted: i=1; AL+hErEFjOd8w9lKnqMXnxNHDtqmuq26PWWM+Dsxz0L5DEBSPofiQiSofCs/GkpI44eoXwnzrQh5yf3KvXhntyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn9wGqj6ThWg1uk2wW7D3BxBxqTgCtpIC7RUsM18wYxyati07i
	e7r2f3/Q0gGHRpom+uvMOCmAGHJsJfHT1G4ugIPjpXYIsHIkMtu5QkiTlX54UeALTmQ=
X-Gm-Gg: AZFdTZcb8USPkUTopcb67pU3c7bNmCZWsEZeDtX9EqkwROc8XjRJeRgtTuRRgtbpM6X
	YaZ73Zuw6svs+sdz3Hb2uTAQtvX5b/+3DK41fbVDcAROSw98COvFCBZrij+9VM9V3NBgmnMQIP1
	pAMu28+fUms25rvalPmPrIQmsvbbUR4lU9hKk9i69OroaYGDdlZtCrCzp0DJ8ea0flSupLV+Ghe
	c5MgSsRbVl8lkTy+hxy6V7cBsLyT6Alvh1S97G/+zcodx3klR4lsKWWy+FRsFQ08EzuMrDLieFx
	8z5Er81Z3L5wW5tQT1lO2BSwX2cRiCGIHxwaZXady5KUQczEcxzuTeu3FVeFwYSdow9yZCLJVtU
	QIRXH1ge5Ez5xK1coCC++ybAWJBJaNwBHEABuzr2Hull1TykZdwB/EwjZJfTZQaVbwRfhARTxwU
	VkMBcItwVYfaq3M/+gfN1Z5mgzBHed1860sMJ3ksrGtAhqSjEjzFjWu5S1Bm0Q4KkRm7FGYbOGT
	ICvyFcs4kzhygk6yBAzepqdhHfdD3YgV9HTIyHDsnoKDRRkZ+2ZdtW+N1kle+ItsmxRJJlwJNso
	RxiWrBRfTdsgJn7QGRUUE0JUvce8P2Namok4Lfk8NKE9lutrY5dyrN+XWd3DDaRuCjg45VBREeE
	wwGoOObAif1rMpEcaBVew3JNNDfsg6Rhz0FYz5rFZqz0D9HpMCCxSXEpxbh+KlrCfjNGqH7Knz1
	NmOPhMr7RQdgRRGbQD2PhlpXW6Eukwcyay/So=
X-Received: by 2002:a5d:6f09:0:b0:4f1:3775:15f5 with SMTP id ffacd0b85a97d-4f137751901mr22828375f8f.47.1798306070942;
        Sat, 26 Dec 2026 09:27:50 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm26482365f8f.52.2026.12.26.09.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:27:50 -0800 (PST)
Date: Sat, 26 Dec 2026 17:27:47 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Li Ruijian <li.richking@gmail.com>
Cc: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v3] kdb: fix NULL dereference in kdb_summary() before
 bdev_cache_init()
Message-ID: <ay_5E7RFiSxsN6DV@aspen.lan>
References: <20261226051836.194855-1-li.richking@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226051836.194855-1-li.richking@gmail.com>

On Sat, Dec 26, 2026 at 01:18:36PM +0800, Li Ruijian wrote:
> Running the kdb "summary" command at an early kgdbwait prompt crashes
> with a NULL pointer dereference in nr_blockdev_pages(), because
> kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
> blockdev_superblock.
>
> Calling nr_blockdev_pages() from kdb is also unsafe later on since a
> stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
> totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
> kdb_sysinfo(), and report "Buffers:" as "unavailable" unconditionally.
>
> Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> v3:
> - Print "Buffers: unavailable" unconditionally and drop <linux/fs.h> and
>   the blockdev_superblock check (Bradley Morgan).
> - v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
>
> v2:
> - Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
> - v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
>
>  kernel/debug/kdb/kdb_main.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
>
> diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
> index 40c332d2179d..4ea0e835cc63 100644
> --- a/kernel/debug/kdb/kdb_main.c
> +++ b/kernel/debug/kdb/kdb_main.c
> @@ -24,6 +24,7 @@
>  #include <linux/vmalloc.h>
>  #include <linux/moduleparam.h>
>  #include <linux/mm.h>
> +#include <linux/vmstat.h>
>  #include <linux/init.h>
>  #include <linux/kallsyms.h>
>  #include <linux/kgdb.h>
> @@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
>  	val->loads[1] = avenrun[1];
>  	val->loads[2] = avenrun[2];
>  	val->procs = nr_threads-1;
> -	si_meminfo(val);
> -
> -	return;
> +	/*
> +	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
> +	 * blockdev_superblock before bdev_cache_init() and takes
> +	 * s_inode_list_lock, which a stopped CPU may already hold.
> +	 */
> +	val->totalram = totalram_pages();
> +	val->freeram = global_zone_page_state(NR_FREE_PAGES);
>  }
>
>  /*
> @@ -2413,8 +2418,8 @@ static int kdb_summary(int argc, const char **argv)
>  	/* Display in kilobytes */
>  #define K(x) ((x) << (PAGE_SHIFT - 10))
>  	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
> -		   "Buffers:        %8lu kB\n",
> -		   K(val.totalram), K(val.freeram), K(val.bufferram));
> +		   "Buffers:        unavailable\n",

What is the purpose of reporting that Buffers in unavailable?

I don't see how telling the user of the debugger that buffers are
unavailable will help them. It seems to me more like it will
make them waste their time trying to figure out what they must
do to make them available again.


Daniel.
