Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778610;
	b=sfnU9zwPujzfVjwsNRMozEZYZGL1vxvsG/HIHwjTenpSrF/0APnDMSG4Ot8VsJkYlFGX
	 lFIfBjGw7cRv/qwBYNcAmWb1HHXWGN+9lB1m/Vy+NXqCsu0k532GyypOZdoW7P4LOlRZU
	 RMZW0GhKZjV1F6+bKus2w6BTBLBwmvxyyqN8atho4Jc98FAedMKH8Bm7V8jw/X2woWwfX
	 qQEddwQzacX4qOWY39ZDuXnC5bj9n2NIR0jVUqiEWdlcJ8bjr1F1D0EkDVukhbLoZKfnW
	 DwJfQfTjQOwHtHITa+2jO8PBerAmN8RtNntwk0t9c+7gAGFrsghONqW9XoZG+EXvAyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
	b=XdXFbvdk1h3ylbCVS0WUw46unm6VHqk7WxbrGqbp88itwJdMMS6vQEO6UsEHujpfzStE
	 TkRoZz38S3Vab/97LavA07vEm4/lHi1mY6e0FaDt5XQUYsTTUX/3k6V5Jp3dLiJxuNl5+
	 bQNiExEPdY4FYBOc6etoC00CWTB91ETO33SOTT3nJDLuoCCXzqKg2RS27mncwo5TOjkiz
	 4aFEsxYn2c1LMUDk+5cTTQRCas3BscciKfgDim9P9yBN2rYG8tBHkFvo/VmpuF2me2LL7
	 RJl2GqgD6Tko7YFaaFhQ8/mHWiPohktxjVnsl3hEkHn5lYSCemq0XBIaqVnt7Q/XKMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00CFE606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00CFE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da69e7c31so488641d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778609; x=1797383409; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=atbzKtFDrknphE4lgm37ntjg3KYvVnqJc1dDxu9s+WZT1qWyqFWVwu1NNtnyzUr2JT
         Wl4F1EQn3q5Rku5gvLUgExKu1vGA122d3xWYugtnyQmegXhSL+F8l54/6299XXqWBk0W
         vRdzej6HHXEFexw1mqUlQIdvAEzD+JROAm4xU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778609; x=1797383409;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=lHmBvk3IVCu744eRml+Q56DDW4YNxGQZEQ/wYXT4vN/8gruF+90i0Qc9CVvP6TnbI0
         17V/xqyTqex5oeca4dd0GcXDZ6ZHLuvESt4PW+giHKEfcNG1S1u1cmblwZ71Tm4gO0MJ
         sWp5qbbwR1IT+S31FpVN8w311OXoEkSeksDMoKqwKkDN4S9JV6cZGFYOLzwrxBFEpzMr
         4AbPBLXREXmws/RBr3nfdoWsPheiQ5p+f07IaedJttARWWftj0NTTCPKYq9BQaX/9Fbp
         novwpx17YKjjal+RyGHG6pvCuTsn91LScXBl0jSnrw63fS7ZA4YTnjCZ1f78ZUETNSuv
         E5MA==
X-Forwarded-Encrypted: i=1; AL+hErGXkKqGLFp01eudbJppopk8p5i3U3BvqEIcPD2XvrAHuVt0NrupVnC6yTgpqcwmIlgSYGNtQyOjVJgzhHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlqIB2ciRqKBxb1S4/4A5OZLMBSq2dRdm9cemsdB0nwZ0hdyjL
	JL4lcp/MXr3IqNwnRi8OzykzlJl51qP7DfRo3AfoieEWkytMvMim+UUqv2EKJuK/IPk=
X-Gm-Gg: AZFdTZeUf/gIiFnlTsdNqETDEYjm2aFnny/r7NviKiQVpB83c/Ss5tC53ZpmPwxgNpW
	2RWHjEB0Z3DRSoYVVdPgEn0Fcue1m8ZehuBZJaLUWvmC51jQ1wbdu1igVmeJv54jpwKxuvYxzSw
	6QxRoaIs6nSbuhIy6UbFf7XwgAz9I1R3dve7roHBI8k5VTuUie+pcwGd9JT76CM3wXfcqf4YN6h
	JNn9u1yEG+VsXXlMYeZLYiXC93vQz9fN0koSFIDpHbT8ZNrkGLOe9hDw50sMTUxVHzPFNG6BP5J
	bowiJVEftOUlZhPKODuipl6LXWUptkn73dK+lqtRvaZD0kfDnD9EUcZm0xjbgetlkUQEIcjaqaX
	BhhrcdE8X8FqabVsFPOFeZSfS7y7qGgr88H8KYLxmFbQndyfcokQgYoN/6m/suL9rumu77TOE/Y
	BIfk+zHhqq9MiOZesR5vifraBacmb+7uC4eicahdIEqGJ0Cuntn4WpRbqHzMhdmtbC9YIGBIsV4
	HYznHGqmjMHESO1z9aB5oLq2rcju8Y6eyOCVJL/EjkaV52qejRmxjibBZK5BhjOFmTQqgjWY6yO
	LHK5pMCOW/ZumhqrYwOHyx7Cak53VpKTY0GTGYofUyS7+VpMTSSnxMMzq2Ktwjk3aSZj2jplvUE
	Fh0UoVyIlxau/YcReHXexACMGBErlOTiApFZ+1YuQXidSJ/R8QS2EIHCTU9wgMLF2m4MVIxGbZL
	XJewiDnrPrpnL1NMKb5k2sCwI0N3gbYWDW2dsVdb0pt1Ujf/iJ3iQJUPH6uzjx2M/yqaBF3JkLp
	g4zKjy4pPxoD3AYESjhawHuiG4JGD7JAjJMYoFN
X-Received: by 2002:a05:690e:4090:b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6802da9b8admr512719d50.28.1796778608928;
        Tue, 08 Dec 2026 17:10:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm639855d50.1.2026.12.08.17.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:07 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:05 -0500
Message-ID: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

A kmem page that is freed with put_page(), such as a pipe buffer, is
uncharged by mem_cgroup_uncharge() in __folio_put().

uncharge_folio() has a branch of its own for such pages, and
uncharge_batch() then uncharges the page counters directly from the
current point to the root of the hierarchy, whereas other kmem pages are
uncharged through the (much more efficient) per-CPU charge stock. By
comparison in our case put_page() uncharges one folio at a time (so
there's nothing to batch), and tasks in the same cgroup unhelpfully
contend counters on each page being freed.

Let's improve this by handing kmem folios to
__memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

A couple of things worth noting:

1. These pages no longer count as cgroup v1 page events or call
   memcg1_oom_recover() when they are uncharged. But that said, no other
   kmem or slab uncharge does that anyway, so...
2. The root's counters are also no longer uncharged for a page whose
   objcg was reparented to the root, which is how every other kmem
   uncharge behaved previously anyway.

Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
pipe with write() and emptying it with read() in a four level deep
cgroup (numbers in MiB/s):

                              before  after  root cgroup
    64K pipe, 1 task            8800   9526        11011
    1M pipe, 1 task             7052   7758         8527
    64K pipe, 4 tasks           5999   9597
    1M pipe, 4 tasks            4822   7426

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b2bbc1c0fef8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5529,7 +5529,6 @@ struct uncharge_gather {
 	struct obj_cgroup *objcg;
 	unsigned long nr_memory;
 	unsigned long pgpgout;
-	unsigned long nr_kmem;
 };
 
 static inline void uncharge_gather_clear(struct uncharge_gather *ug)
@@ -5545,10 +5544,6 @@ static void uncharge_batch(const struct uncharge_gather *ug)
 	memcg = obj_cgroup_memcg(ug->objcg);
 	if (ug->nr_memory) {
 		memcg_uncharge(memcg, ug->nr_memory);
-		if (ug->nr_kmem) {
-			mod_memcg_state(memcg, MEMCG_KMEM, -ug->nr_kmem);
-			memcg1_account_kmem(memcg, -ug->nr_kmem);
-		}
 		memcg1_oom_recover(memcg);
 	}
 
@@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 	if (!objcg)
 		return;
 
+	if (folio_memcg_kmem(folio)) {
+		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
+		return;
+	}
+
 	if (ug->objcg != objcg) {
 		if (ug->objcg) {
 			uncharge_batch(ug);
@@ -5588,17 +5588,12 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 
 	nr_pages = folio_nr_pages(folio);
 
-	if (folio_memcg_kmem(folio)) {
+	/* LRU pages aren't accounted at the root level */
+	if (!obj_cgroup_is_root(objcg))
 		ug->nr_memory += nr_pages;
-		ug->nr_kmem += nr_pages;
-	} else {
-		/* LRU pages aren't accounted at the root level */
-		if (!obj_cgroup_is_root(objcg))
-			ug->nr_memory += nr_pages;
-		ug->pgpgout++;
+	ug->pgpgout++;
 
-		WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
-	}
+	WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
 
 	folio->memcg_data = 0;
 	obj_cgroup_put(objcg);
@@ -5614,7 +5609,8 @@ void __mem_cgroup_uncharge(struct folio *folio)
 
 	uncharge_gather_clear(&ug);
 	uncharge_folio(folio, &ug);
-	uncharge_batch(&ug);
+	if (ug.objcg)
+		uncharge_batch(&ug);
 }
 
 void __mem_cgroup_uncharge_folios(struct folio_batch *folios)
-- 
2.56.1

