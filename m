Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670314;
	b=Ji5bnf9g0bTbEmP0HTqQQmA31PShPtq8IclcbJiG33qHctKzZVAyo/EchFV0Q0KwKyoT
	 Tb5TeXyuiEqDV05tms5WtqsvTSBPLrFuCLhaNk0rHaQcaSrx3uIFyqvBnJmKp8F2a2eXp
	 iP+f4NYqULibb95ETMwAesu1k9Zk7YO6eI1hIwGiY8lp/fHNknjuU0Z+26BkfQP++Vebj
	 KvSCd/ANPb8aJAkMoJC3P0zSyP3XHQSL7Jcd9cg5oVxecymudsai565RZfwKJrZL8qSMr
	 fAnXArEK4v5YsaqaYwj5BqczMCwyAK/J5riB20IWCmKQDXpLgSVBJN2DID5vd9jtD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
	b=j0eM03XF/O0UQrTpyfAaSTTpbx11L96bpgFDOaleHcjdcAjui7tb095Xa0/ABDmVulX1
	 hyPGSrIyOHdKC10FxJ5P292XBrXFWSDdKjor1cXECFuo59ZRvOO65PA2qR22pwUna4v9C
	 SHuPNXjHG8Vwd6d4WrNET3GomUq+ZVLSjC90nKKGNoWkTMWOo8RFSQ7mmuNxWLmk/Lc20
	 TjKRwHoC/yi1Ut3DQ3hUom27kvKbf5f+/oUEIHhNJFg4wWJNqd/wPSXSoMTfERfCAzMV9
	 9IHQ6UprOMSQet5+0xwPdrLbIavaMquyQCDNigQByD+pJSyE4Ly8i2OHcYsbj5ZxHiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E78B606A693
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E78B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-68016b3c93eso317015d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670313; x=1797275113; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=raT8T+p36OxjPZDy2P07EP6cGUktT3i76EcA5haXs4wfHPwdjOvJOxp9tSrzwA5orH
         JbLpvHVo4Q7zbT5j1IBaMIYKM30+5q/2yYcjfVSIDD+xyIZ7iS+53XiqxUhnNlhUDcWX
         mp4sKK/4e/upqz8pcNaeRiwe8ykMk08Yg6pQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670313; x=1797275113;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=TXMDLpw8ZlgV5veU1nVd2K90NpyJWI7QtzASMi82dHQjt2cWOsIrB9nKe1ThdI6YIt
         ehH7oy68rADqPN6UA7lP+FclOQehkh+XOHlmpVlepIQ0ON1kSlt08nT/lbi5YCQZ4NDY
         wA07RODiIRWj1wmct8ySPk3PM8I3QQunaBEXqDfvDk2PRaXfp1L5g6sQi4VVe3K/A7fI
         +/RFbMVPMK2wMtprkl0CspTNET/5GOATxOg3kxbST/5aNA6ZhIqzfgbd4IYKTrE4cGeu
         tTbZ9HrfYaeu4dGUsFy1YOhzN37uLZM8b1vXh6eFNb1TBmtLhluXz/d1byjE8kqF/W8b
         mz0g==
X-Forwarded-Encrypted: i=1; AL+hErEtIO8HD40gZFzHgdpmOhfVART5x6PnVe8uS/FwjXRH5U63FFWKs29miryRi6F3VckigCkBQlbtNkbAiKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcHJr2gEAiEHJg860X+chWwFpEcNkq4b5LlM47FtC0bEodiHYw
	XaNJi38VeeZz7n6zbqVHPXw9Je88iYg/SL4TLRIQan+GZCdHVCOnBKtNXsongLIf8/I=
X-Gm-Gg: AZFdTZcjTDSR5Uq2uyOQlpKXsr0JWRi0Qo+tM4T1QwE3uWeiTSIMFTfXWtHyV2BemnQ
	rjmjR57Bo5VARRmJyO0McFfhBtIjtj9a7m2JPB1BwokUKydWl9B7nk6IgDBsj9u7YrOKoePVHUV
	IVmJM5xHzsBTKc8nwAUsOI/8N/vLitbLlelpkQG7KHkTGvVhPyogVoI/RRzfPOiQDczLMQLZpO8
	q3wgJwgWl3U4GqLpAD/gNLQNzgpiEf0W83Lh7MfG8188eH57ely+mhP1VD6vA8jPss+BtkV/nhU
	wek7X2brMTeH0IlhNcApDF5D8pwqM26z/P6h1usrSeCvo/l0ZUrzkMQaiNaTexyt1cW/SXe4V8g
	u5yqtzSN2Jf9KWEIatcpK7s9baUsIaL9+4MeDMJVTat33NRxHYVbV3BxPeKYmCt1JEhOH0IMbb+
	hTqEqsKBhPGDrYgT3zrkV32UNSZLoRaw5uxlan5TD29KzaDpHGAF7Hv9qsHK0aBoLvFHKxsHF2S
	+Zrt5rCUq7FmCDADx1c58oVE83vlBO8pHm4r6kjXnYD463wieO8+40xG0AWyvRnHsRhdBCwzlzd
	4K18Mdh6YyAuBucTE3PPHO3Ff356a0b/ypyxb0WjZXE2c82LC94be3moBKPbOYkxFWTjkSgFWHk
	spaq1vFxDpY8aEAi2uQXdbWuwhETPbA67WwcsRqWWhDNPMgAVIIy9vzJVgkLgTlnqaOpEnbaCP8
	ee2LlGjUpGegwDZDMd+ewZEKY8o1Q7w93vfn8KTGhh+LeYVgvEg+R2yTOyQUB2trUfMBl1Z8/gf
	S/Ualz8nYGJgzBQQX3iW+E=
X-Received: by 2002:a05:690e:c85:b0:67b:f3b8:aef2 with SMTP id 956f58d0204a3-67f72437888mr4369592d50.25.1796670313329;
        Mon, 07 Dec 2026 11:05:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4651011d50.13.2026.12.07.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:12 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:11 -0800
Message-ID: <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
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
    kernel-team@meta.com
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

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

Doing that then leaves obj_cgroup_uncharge_pages() having
__refill_obj_stock() as its only caller. gcc then unhelpfully inlines it
there, which made kmalloc() and kfree() pairs 1 to 2 ns slower, so let's
also mark it noinline.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index fb766ef066e4..d47c1d98282e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3273,8 +3273,8 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
  */
-static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+static noinline void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
+					       unsigned int nr_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -3348,7 +3348,7 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3366,12 +3366,11 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 	struct obj_cgroup *objcg = page_objcg(page);
-	unsigned int nr_pages = 1 << order;
 
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

