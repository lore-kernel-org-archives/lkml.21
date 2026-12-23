Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012037;
	b=Ulv6319RnN0XwH55qR7ZGj7YiT4pYx8fUPxEw6yA+hp+7JB7/+9gHFpMYn//InX4QlVN
	 D6ydOQxGHEIXks3xsBPik4ckCBv+pdwbd/lsOk225Q/1jlvhUK0c1wbArt4M5XfBpUuE0
	 mVOM8BpezbhczBaXzsVvWPd1ONfj9Kw1IQLLJ1DE60v5qXDYJzfPY6+i/QyNDDV0spNL0
	 r4CVYZdRCvLGj3NvleJ8Se2FzGD0g2kNN2OPwkipy2NwPFORlnazbFaUayME8sZ6CCzoc
	 6boJp8XWDq49NpjzmFdaSu1igTqDxGhiqW4qMhmBN9rVWnbQOYPJi/HdEfXVQ4CuBJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O6viXhb1W2kNS2hZ2I87ajeNEKfo9ncfUPl2YLy4lBc=;
	b=NQVHG3pMWpkD5JFe6kwdzoTkuDM/pD1qVAD+BEHcsuwA8zh94G0ygZoRiT43jSr8hpvC
	 PHm5chU++c41B0D8aJEnSYmcdBnhlhsN4Pl+n/268juMsp51Hl51/ne2QNwGlEbiwoLPt
	 hbSp5WD93xIcfUbE0HYIwGPpXttM9GMmriUlRRL1Bv5FtJKHaIrrNMFLtO+blfSK4nqJe
	 WtCuMuWjdslTh1Gv43IXsRFH3T2pN1R+gb8seZJVHrR7uY57kVRweVFdIXZIiGFlRJICV
	 9iVipREbmBEFsQpTgxj/whUMkGur2PYA+rG66v3+y3MZsVHYmZ78zSNXHx4qPztA6jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jJ6l1WC8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5441B606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jJ6l1WC8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E3C41F000D9;
	Wed, 23 Dec 2026 07:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798012036;
	bh=O6viXhb1W2kNS2hZ2I87ajeNEKfo9ncfUPl2YLy4lBc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jJ6l1WC8nzSbiKvTvSv8pW39Xk6FQU3L14SWBtf9JKzt5ZrGjM1b13dSs+M5YCIH9
	 pYWhMAOmIAyrBQ59S+kEQ7IgNhwdxZUHsq46sd8pSNHgMpzoqY4wNDEwEgMwiFedJN
	 j1PTMtWzOHx+n1VW703LRtkgSHtE9eRhNXZx9CRM=
Date: Wed, 23 Dec 2026 08:44:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Li Ruijian <li.richking@gmail.com>
Cc: Jason Wessel <jason.wessel@windriver.com>,
	Daniel Thompson <danielt@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: Re: [PATCH] kdb: fix NULL dereference in kdb_summary() before
 bdev_cache_init()
Message-ID: <2026122356-flagstone-channel-eb40@gregkh>
References: <20261223070203.461205-1-li.richking@gmail.com>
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
In-Reply-To: <20261223070203.461205-1-li.richking@gmail.com>

On Wed, Dec 23, 2026 at 03:02:03PM +0800, Li Ruijian wrote:
> kdb_summary() calls kdb_sysinfo(), which calls si_meminfo(). With
> CONFIG_BLOCK=y, si_meminfo() calls nr_blockdev_pages(), which takes
> blockdev_superblock->s_inode_list_lock. blockdev_superblock is created
> in bdev_cache_init(), called from vfs_caches_init() after
> dbg_late_init(), so running "summary" at an early kgdbwait stop
> dereferences NULL at offsetof(struct super_block, s_inode_list_lock)
> and panics.
> 
> Even after boot, calling si_meminfo() from kdb is unsafe: the spinlock
> may be held by a stopped CPU or by the interrupted context, the same
> problem that commit 40b90efeae9b ("kdb: use ktime_get_mono_fast_ns()
> instead of ktime_get_ts()") fixed for the timekeeper lock.
> 
> Read the lockless counters that kdb_summary() needs instead:
> totalram_pages() and global_zone_page_state(NR_FREE_PAGES). Print
> Buffers as unavailable once blockdev_superblock exists, because the
> count cannot be sampled without that lock, and as 0 before that, when
> there are no block device pages yet (also when CONFIG_BLOCK=n).
> 
> Example on arm64 (next-20261221, TL3588-EVM, early kgdbwait):
>   before: NULL pointer dereference at 0x540, nr_blockdev_pages+0x24
>   after:  MemTotal: 8083544 kB, MemFree: 8080360 kB, Buffers: 0 kB
>   0x540 is offsetof(struct super_block, s_inode_list_lock) as encoded
>   in nr_blockdev_pages(); 8083544 kB = 2020886 pages << 2.

Please delete all of this text and write it all in your own words, as
that didn't make any sense at all.

thanks,

greg k-h
