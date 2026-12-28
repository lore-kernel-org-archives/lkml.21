Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488436;
	b=5lIqdKHH3HTeEoyDnD1RoDapuJAaGifPOQu++EpqJt2Nfq5AKl8umSh+btU5SScFoWOE
	 qiFLNbl4RB+iIN2KoliQ+5HsRC1mnVUUBbr49UgtBV/sXJ02EqqIelsALYhqur2StPMKi
	 MgqYie+ROQPeofoaQOeTEpRLytR9618YO1EGjXK1u8IuF9lozuaYgkmnPHvoSmn5YwEO+
	 1t6fW5xOOcvLGqNiTwsIGgNjXhE0djK4tVWjazQjooqkUt6b9uO1T6XVN06e6LC341x6J
	 XyVKFIw0aqKwlF/uglVf7xqNfxN6DKklmsi5Q7/lqtnOvTq/pQVclZvsr72z/+7TxWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eSSiRhX+h7GJlPUYvnhkvxEiTb+8rV/6cC+9X5dxGDE=;
	b=AHqoM7fG4mNeYUoaQMSIBRW6Ef8r0326/beUn3tmQwOsyMB4ZYeeNvwlOIYO02NPCSac
	 QB/VHtV1OOTiFH46dqB4oWdLvQrQmgyJVUCPu9YeLZyN8U5tjbrVDUu8ChAaRQhOfXnlh
	 jbWqZdC+kv/fQvyPxzC/aPN5hYw9m3N9o+qbmEs2NRFE0euy3tvZuvCA6TR70tNLsy+lS
	 lh64ACfU4RiO/G7Z8VRB/KRZ+r0ztmBQN18cLsoTwLEIPP7duhf05jDpjURQdqKxv0cUF
	 6SmMvZLSP7DhUJlELFTFG2+ZuUtp1Bx3v9Y6mkGaY+WTbLEIYws2mx3Sw8m7mW7jIVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ig1gc/5n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3A1606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 20:07:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ig1gc/5n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4BA31F000D9;
	Mon, 28 Dec 2026 20:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488435;
	bh=eSSiRhX+h7GJlPUYvnhkvxEiTb+8rV/6cC+9X5dxGDE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ig1gc/5n6H6NscEkD8h0Yk4O0ulaQvyyI2j1u8KcvHbRTWvhuGYUC8F71DzkEiWY8
	 bELErHKmZHmF607CNSLb4Uqu/PT3F4SLa2olA++0pmmKfi3sB0iBZgIF0GZIyO5kYZ
	 gIbYwe758czc2DYazUgBEUQZaHP5PByLoAotipT1vU5Xs3aTmNDZO6FLa6fIyC4U1w
	 FoojewDb5pYjARneqDwqicHBJ/zxjiuXyavtidKkjkCnprtbio35J3rD4ETPFMj0CZ
	 paHfUdbDmnQiLYnuEIy/L5dPF1dL58V/H5k7XOSuJ12yHrlgs7Cgij5v/C3uGZU7jN
	 f6/waiyiNhFkQ==
Date: Mon, 28 Dec 2026 20:07:09 +0000
From: Daniel Thompson <danielt@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Li Ruijian <li.richking@gmail.com>,
	Jason Wessel <jason.wessel@windriver.com>,
	Douglas Anderson <dianders@chromium.org>,
	Daniel Thompson <daniel@riscstar.com>,
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
	Tim Bird <tim.bird@sony.com>, Jens Axboe <axboe@kernel.dk>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v4] kdb: fix NULL dereference in kdb_summary() before
 bdev_cache_init()
Message-ID: <azLBbQnJuCZvz3GX@aspen.lan>
References: <20261228095814.4023083-1-li.richking@gmail.com>
 <2026122813-sloppily-transform-bbe8@gregkh>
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
In-Reply-To: <2026122813-sloppily-transform-bbe8@gregkh>

On Mon, Dec 28, 2026 at 03:31:33PM +0100, Greg Kroah-Hartman wrote:
> On Mon, Dec 28, 2026 at 05:58:14PM +0800, Li Ruijian wrote:
> > Running the kdb "summary" command at an early kgdbwait prompt crashes
> > with a NULL pointer dereference in nr_blockdev_pages(), because
> > kdb_summary() calls si_meminfo() before bdev_cache_init() has allocated
> > blockdev_superblock.
> >
> > Calling nr_blockdev_pages() from kdb is also unsafe later on since a
> > stopped CPU may hold blockdev_superblock->s_inode_list_lock. Read
> > totalram_pages() and global_zone_page_state(NR_FREE_PAGES) directly in
> > kdb_sysinfo(), and drop the "Buffers:" line from kdb_summary().
> >
> > Fixes: 1008fe6dc36d ("block: remove the all_bdevs list")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Li Ruijian <li.richking@gmail.com>
> > ---
> > v4: Drop the "Buffers:" line from kdb_summary() (Daniel Thompson,
> >     Bradley Morgan).
> >     v3: https://lore.kernel.org/r/20261226051836.194855-1-li.richking@gmail.com
> > v3: Drop <linux/fs.h> and the blockdev_superblock check (Bradley Morgan).
> >     v2: https://lore.kernel.org/r/20261224104633.3159354-1-li.richking@gmail.com
> > v2: Rewrite the commit message concisely (Greg Kroah-Hartman, Bradley Morgan).
> >     v1: https://lore.kernel.org/r/20261223070203.461205-1-li.richking@gmail.com
> >
> >  kernel/debug/kdb/kdb_main.c | 16 ++++++++++------
> >  1 file changed, 10 insertions(+), 6 deletions(-)
> >
> > diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
> > index 40c332d2179d..ffb497fbe9a7 100644
> > --- a/kernel/debug/kdb/kdb_main.c
> > +++ b/kernel/debug/kdb/kdb_main.c
> > @@ -24,6 +24,7 @@
> >  #include <linux/vmalloc.h>
> >  #include <linux/moduleparam.h>
> >  #include <linux/mm.h>
> > +#include <linux/vmstat.h>
> >  #include <linux/init.h>
> >  #include <linux/kallsyms.h>
> >  #include <linux/kgdb.h>
> > @@ -2371,9 +2372,13 @@ static void kdb_sysinfo(struct sysinfo *val)
> >  	val->loads[1] = avenrun[1];
> >  	val->loads[2] = avenrun[2];
> >  	val->procs = nr_threads-1;
> > -	si_meminfo(val);
> > -
> > -	return;
> > +	/*
> > +	 * si_meminfo() calls nr_blockdev_pages(), which dereferences
> > +	 * blockdev_superblock before bdev_cache_init() and takes
> > +	 * s_inode_list_lock, which a stopped CPU may already hold.
> > +	 */
> > +	val->totalram = totalram_pages();
> > +	val->freeram = global_zone_page_state(NR_FREE_PAGES);
> >  }
> >
> >  /*
> > @@ -2412,9 +2417,8 @@ static int kdb_summary(int argc, const char **argv)
> >
> >  	/* Display in kilobytes */
> >  #define K(x) ((x) << (PAGE_SHIFT - 10))
> > -	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n"
> > -		   "Buffers:        %8lu kB\n",
> > -		   K(val.totalram), K(val.freeram), K(val.bufferram));
> > +	kdb_printf("\nMemTotal:       %8lu kB\nMemFree:        %8lu kB\n",
> > +		   K(val.totalram), K(val.freeram));
> >  	return 0;
> >  }
> >
> > --
> > 2.43.0
> >
>
> This changes a user/kernel api, are you sure you can remove that line?

This doesn't impact what we normally mean by a user/kernel api. This
change does not affect any userspace interface because kdb doesn't face
userspace.

[Pedant mode: technically speaking its output can be captured into the dmesg
buffer but that isn't a stable interface and nor can userspace force
`summary` to run and log the messages.]


> Does any tool require it?

kdb is an interactive debug tool. We don't normally treat its character
formats as requiring long-term stability.

In principle tools could be written that automatically run the summary
command and parse its output using some kind of expect-like wrapper
(in fact that's pretty much how kdb is tested). However that such tools
might exist doesn't make kdb character formatting a stable interface.

It is more important that keep the output of kdb useful to it's human
users and this includes removing info from the summary to make it harder
to accidentally deadlock.


Daniel.
