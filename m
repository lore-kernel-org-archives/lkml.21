Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468259;
	b=Z0d8zSc9A3RDHoL3BBlYRj8e2HrYDGSwfhade/zS4c8EinX3h7lRVaSuKq9ZkiuEynUM
	 wA+RS6RZTmIk2qEZXBJFshTQUVX7/6G0YMWSSIQRqdrO1TjMjLcO5f3v5twsBuM2rH8Vq
	 HdvJJMhOyWF5TPa9I9rVs6ku70IMPLZ4DxvH90CknxneiAHGimH29eI3CoyyBY0SnWLAr
	 MZOTQ42WzbmrucEoMux1+kOfXliZdeO+ZsXL6b9905e2umNL8CETscbYjotmktcWVLOAb
	 dreCu4xWY0+p0Q+zMtdNFayCHmQuLX2l1oiIHpLx2OyMDOwmTLfoaXlkAsAX4GYPIjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468259;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g4ZlT1GRQ06sfTKhaPf2atoP43UlahojGYL5LieUN7k=;
	b=2h+U2dyhVCnj225plqM8+sWX6vB885bkMJJ234OMJYF2HMTAEWPGw5+CFrIlNjLKGrfp
	 WvFFKsNfVqHLvWMf2jE8G4yZ0tmav71InZFido61Dn23Rs1gi5ExVBxB0XYfectMAjA0+
	 JiEL7YYtS0L76FFt30X+ki20l+63Wsnkpm/Hd8QL+cfDaBkburkE+X6TtKd4enYhNjFlR
	 GvdZg0dp8mET9mcK8Fs0OB7P3C4rXNqSLr5hQVz7hEkOfmfPtgbPutX4Ik6juEhDHbvTG
	 nDp12Z/SaKj6Vnljb5qJyMG/kTpNVdL2XQ2PrwfBpPl+f4FpjnZbBTRNH7KrnkxbOrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DyeQq7DV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC71E606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DyeQq7DV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70A51F000D9;
	Mon, 28 Dec 2026 14:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798468259;
	bh=g4ZlT1GRQ06sfTKhaPf2atoP43UlahojGYL5LieUN7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DyeQq7DVb5jWzRmgLiLUFIvPzaYIGUUNc3m8zMm4InHztX/t3qykcubKielVoxE+N
	 10Yj7Io0WKIxcakAlNguhPxJYjsgiFRwKlOMfOPifJGRoxXL2ma/rok0I3ihlO6YAf
	 n+J8iIIDbJt0h6wvwRWFxvDOOBNpp4MfNN8cqkgQ=
Date: Mon, 28 Dec 2026 15:31:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Li Ruijian <li.richking@gmail.com>
Cc: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Daniel Thompson <daniel@riscstar.com>,
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v4] kdb: fix NULL dereference in kdb_summary() before
 bdev_cache_init()
Message-ID: <2026122813-sloppily-transform-bbe8@gregkh>
References: <20261228095814.4023083-1-li.richking@gmail.com>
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
In-Reply-To: <20261228095814.4023083-1-li.richking@gmail.com>

On Mon, Dec 28, 2026 at 05:58:14PM +0800, Li Ruijian wrote:
> Running the kdb "summary" command at an early kgdbwait prompt crashes
> with a NULL pointer dereference in nr_blockdev_pages(), because
> kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
> blockdev_superblock.
> 
> Calling nr_blockdev_pages() from kdb is also unsafe later on since a
> stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
> totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
> kdb_sysinfo(), and drop the "Buffers:" line from kdb_summary().
> 
> Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>
> ---
> v4: Drop the "Buffers:" line from kdb_summary() (Daniel Thompson,
>     Bradley Morgan).
>     v3: https://lore.kernel.org/r/20261226051836.194855-1-li.richking@gmail.com
> v3: Drop <linux/fs.h> and the blockdev_superblock check (Bradley Morgan).
>     v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
> v2: Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
>     v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
> 
>  kernel/debug/kdb/kdb_main.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
> index 40c332d2179d..ffb497fbe9a7 100644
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
> @@ -2412,9 +2417,8 @@ static int kdb_summary(int argc, const char **argv)
>  
>  	/* Display in kilobytes */
>  #define K(x) ((x) << (PAGE_SHIFT - 10))
> -	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
> -		   "Buffers:        %8lu kB\n",
> -		   K(val.totalram), K(val.freeram), K(val.bufferram));
> +	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
> +		   K(val.totalram), K(val.freeram));
>  	return 0;
>  }
>  
> -- 
> 2.43.0
> 

This changes a user/kernel api, are you sure you can remove that line?
Does any tool require it?
