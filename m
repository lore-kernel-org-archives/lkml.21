Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524606;
	b=V1Wlk0gtnGVauHyTl6rasgGeGMQLHBDKjupL2MWwaJcar2GZOlGWibMy97sAhohtMhiA
	 plXb1JqiodjgoqONmtZixvFLIQNUW1FK7rY9TPOCAjg1UqJ6GMr3GA6qb3yQ/SNv5D6MS
	 EYCcUXKH3VeJ4zXN0UhPmErPA2dnv/4AWvC1wek230pw9Ko7THodij/+4fIhmNtl1d0yo
	 8NCwfYVh1d5mhE2bm88F0BG2ETcZhHrt9AzsPuHP22LfLdgjfQk3lgJRXYRtRwvNFZ8IP
	 Tk26DNKXGV15379KTqkMOIG0U1cXNB/W44GRO0h1dg98vo4/yJP5icG6vcgr6j9447w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
	b=Mdzb6DxxYSFIVth++MPVWqDBi/U125qIUyHewPAlHA23hW7rcSe3G3GDeHuS6ooymlHW
	 I3HxEUiPw+4KR7J6GIHD+T+eezG4F00XhmibLZ2VGl6wcv9fa/YT6OU3KKatVD6abyoI1
	 LL0QJpfGkgeC/zNsiaTrmjhC6Y5K3Jdu9pOCD8Hq7rmAttPG7WJvoHskxQf88yAQfj52I
	 Iafw5AZnxA/0TxLAo1cEBBCUQrxHULoTugwaaLFXhEUpSTkJxvqdlNIZqShQGuxKjCDBc
	 tPMCfatc+DkcRJOWmTc0dKQ7dj5P8idia5XNsLLL9eaStuksHgCjT5JqDXIXVqUPo/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK9vF93M;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8943F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8943F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bK9vF93M
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02f04a426so7026845ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524605; x=1798129405; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
        b=bK9vF93Mca4zybktfO7XiYxMOmEfOQAjfJsQamOdjXLJjKW+hsjUU+rgY3GO3kRT7M
         Xr8oHi1EwqoDTXo6wi0uIZ6ZF72HJyh+RarLgeroZauU3ztqBtsS85RNkhl7698EAYCW
         m43y6cUxf9d6ZeDtNqFyyaGvtfnMF+LhJnlpW4ZFWP3kfIOka+7tITrrdShoHxbm5POK
         dkjc3XteZ6Zj6uh5tDY1BdcTYhc/bAHZLZKUfyofZNE0+YWm2ZF0AMGajV1AEiJV3dei
         ZQ/iIEZFNMkcEpLQiExgdDlWc+gn/vDjD0X9MOsC7kd6ptO387FB8kgu6ZGWFoEtYnQA
         VUog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524605; x=1798129405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUg2t6hRGtD8ed4u/CNlF8IAqaJQ472syqhDaNagGCQ=;
        b=RXXA6CSV0U25nCnpzc/JNIUVRPw7X8dW+feDV1Gy/6XTVhfPhlgqBEPCR0xonuWfeV
         y6lBlGuanqW5j3ActfCW/qDdd5s14V2HTqy28ABTwINNaKpvR5r0BoUh7fhfm6E1JAAQ
         KhXYO8yhTxwYS4xw7IUQoYQJ7jtyHMN/5L6NCROSEYiUYmdsYQR1yhynwSCJz2Eh4hSY
         Xwy87QH0Nm5CnfOTGLA9NKxdRCCGu/5BTDtHcmOJvgfvT3VOLoofanRP2T4aeF2qrhqE
         9TRI5oKTciJ3Cu00MFarZEv1wCTY4RjxDI2HaBYcRhC2QKaXOa071A5PT0SoMVucR3Qi
         ebSg==
X-Forwarded-Encrypted: i=1; AL+hErHhlQLiW46iMO0iryBIKZ8it8NAc5vYE8CN2O4pTCBJb4iiB+nMub81pcb7/khvZIlZu3p8taJeJSPXqPg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdyqGgrMqnUc/wf8jFEE8dJbkXAB8m6LvObts3/+zTK6IOUfxx
	5JiWFs1tgLv7PyQtFa9HxlJqk5MBQ5xs7iutaEdpGUgdFKjMK9TyFvVR
X-Gm-Gg: AZFdTZfYe3cM/CZtl8hk/Cu3lSwK2Eg1KrFwqU+xPQyRkwASqUyH5AMeQvxdfXo2cmX
	peCpvH1ImBwQ62FfpQhFp1rvO8Qk/m2KYnAaQ78MV+coH2SQZRKGLo9HAgVEHESyU0YYsPzorO5
	CLyOYBcPBPSdOUT0dCxc1jzLQIV1wTACFzo1kltDCidlO+qkttup5rsAevG6/Jcik4fyhcF7sW+
	jeOM+X9n09N+EVt52xB1E0XiXQuEuBFAKQ+6c2jywq/ceM44Eihb5qdWPMJ7/NjsxGcVnsHvSde
	9g9rVlHnOE9xFTpCKHCDXolxZQRahdJtev2gXbLMmlyNK0wReOiKjSxWoBKTfUpG7sRjYUOMU96
	uyh7HNy3oTXeKWm6twQEKiGlqyr6TDOZTD1F82DOsqlRB+3A2K4pof3sK06RIbs/mg++A/HnN5S
	6I9CbzC9gXtl+s5+54pbseJNREqQ64hwpNgFp5leFGt3SMVE6fk0NXaQu9W3NJ4fc+Fjwa2uvKd
	GiyN778N6TDe6piV0EQUTf9+lHh7zAT2gtZRCWpk9+A4696mYOscSYuZjXGZdmSvR/qcKkfkLGe
	mSZ5YVtFN9TIbVpT3l1McyeSp/bLZ+Y+7DaHBIyjhZMtuwS7OVi/N9o=
X-Received: by 2002:a17:902:ec92:b0:2ef:effd:4606 with SMTP id d9443c01a7336-2f5488dc30dmr22154905ad.2.1797524604724;
        Thu, 17 Dec 2026 08:23:24 -0800 (PST)
Received: from localhost ([116.73.142.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm79172245ad.69.2026.12.17.08.23.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:23:24 -0800 (PST)
Date: Thu, 17 Dec 2026 21:53:21 +0530
From: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Breno Leitao <leitao@debian.org>, Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>, Richard Cheng <icheng@nvidia.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, Oscar Salvador <osalvador@suse.de>,
	Kiryl Shutsemau <kas@kernel.org>, Harry Yoo <harry@kernel.org>
Subject: Re: [RFC PATCH 4/5] mm/page_alloc: Keep pre-online poison out of the
 buddy allocator
Message-ID: <ayQMeaxzDKZFWdeE@acer-nitro-anv15-41>
References: <20261010162017.62506-1-shaikhkamal2012@gmail.com>
 <20261010162017.62506-5-shaikhkamal2012@gmail.com>
 <094479b1-a982-48f7-ac70-75260edc505f@kernel.org>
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
In-Reply-To: <094479b1-a982-48f7-ac70-75260edc505f@kernel.org>

On Thu, Nov 12, 2026 at 10:08:16AM +0100, David Hildenbrand (Arm) wrote:
> On 10/10/26 18:20, Shaikh Kamaluddin wrote:
> > The inherited-poison path checks initialized blocks before releasing
> > them to the buddy allocator. CXL device poison discovered before
> > hot-added memory is onlined is recorded separately in the pre-online
> > poison registry.
> > 
> > Extend __free_pages_core() to send a block to free_poisoned_block() when
> > it intersects either poison source. In free_poisoned_block(), withhold a
> > page when its PFN is registered as pre-online poison or its physical
> > address is present in the inherited-poison table.
> > 
> > Pages identified by either source continue through
> > hwpoison_boot_page(), while clean pages are released through
> > accept_and_free_block().
> > 
> > Signed-off-by: Shaikh Kamaluddin <shaikhkamal2012@gmail.com>
> > ---
> >  mm/page_alloc.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> > 
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index cca67a2702a4..57843df01b2a 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -33,6 +33,7 @@
> >  #include <linux/cpuset.h>
> >  #include <linux/folio_batch.h>
> >  #include <linux/memory_hotplug.h>
> > +#include <linux/memory-failure.h>
> >  #include <linux/nodemask.h>
> >  #include <linux/vmstat.h>
> >  #include <linux/fault-inject.h>
> > @@ -1601,12 +1602,14 @@ static void __meminit free_poisoned_block(struct page *page, unsigned int order,
> >  					  enum meminit_context context)
> >  {
> >  	unsigned long i, nr_pages = 1UL << order;
> > +	unsigned long pfn = page_to_pfn(page);
> >  
> >  	for (i = 0; i < nr_pages; i++) {
> >  		struct page *p = page + i;
> >  		phys_addr_t phys = page_to_phys(p);
> >  
> > -		if (range_contains_poisoned_memory(phys, PAGE_SIZE)) {
> > +		if (range_contains_poisoned_memory(phys, PAGE_SIZE) ||
> > +		    preonline_hwpoison_contains(pfn + i)) {
> >  			hwpoison_boot_page(p, context);
> >  			continue;
> >  		}
> > @@ -1652,7 +1655,8 @@ void __meminit __free_pages_core(struct page *page, unsigned int order,
> >  
> >  	/* First: a block parked by __free_unaccepted() never returns here. */
> >  	if (range_contains_poisoned_memory(page_to_phys(page),
> > -					   PAGE_SIZE << order)) {
> > +					   PAGE_SIZE << order) ||
> > +	    preonline_hwpoison_intersects(page_to_pfn(page), nr_pages)) {
> 
> That looks rather hacky as well.
> 
> I really don't want us to have various source of poison information that the
> page allocator + core-mm has to mess with. It's just very bad design.
> 
> I made that clear in the last kexec attempt to do something similar.
> 
> This likely belongs into memory onlining, which could online only the relevant,
> un-poisoned pageblocks.
> 
> Not sure how it would best retrieve that information, but we should definitely
> not add more shaky hwpoison sources to random pieces of core kernel code.
>

Hi David,

Thanks for review.

Agreed. I will move this into the memory onlining and drop the
pre-oneline registry and __free_pages_core() hook, so the page allocator
and core-mm will no longer need to know about CXL poison.

Thanks,
Shaikh

> -- 
> Cheers,
> 
> David
