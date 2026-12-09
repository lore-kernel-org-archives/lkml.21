Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778613;
	b=3yFdKqiyP5f9B+extVqg+8JVz4glpy51mtlYkmfW2Fv2RYtnwgGMxL60XYDzbTEGtqW3
	 EtGsHHSStzGqAjxGI/eZafskazHP7WD4WrjXdOR9bD86sCsKtxb+43nBGK8Ch1sYS0j8W
	 CU0zeyyb9G7mUVnUwUVkECX7CjZ6La59Y2UeSVJNLy8pevvkp8mfi7h3jTqFAGjx9woRQ
	 T6SASEmH4xl94FjXP8SRBdYBeMKo6DKKTmIuqHC+fG0uCWlFi+2kELYqFNI6zRNw7NXZG
	 iJwXId2R/xj+iRUKatFVEJy15DcEqJ7ybmIPaTlTgwXmbOIG/JOYfCwX8aFXJXcoUFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
	b=aZ35rAHMeCmulYtywW4mLzciF2yrzET5LYwcqWbbLRFjGGUxS5ZgMIwnk0GXGafd5SHp
	 KVK2+TZqueu064lYZwk3FHkQRsLCQRxT2w7g27T/JMoy94Y/KMUMILi/H8L/rBXkJSw9H
	 g/czvf7Jw4K9vmy59f+6BjPCM/+rKCvRsEIpexgOBpdbeuvSG5118pqj7kO2MwmItxVui
	 wCXFMG0aXC4dt0VOseheT/76+1mah2py1uHQ6PYfSce7bUuCaddAgO7MHpkHg32e7pQfc
	 w9C/yruNvMDFFhSqo9cl3guqvaqqEH9BLv6Cj4SJwNcG0If4DGC16p8Loa0iwfdZhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C08606A68F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C08606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d543b6b6so3045687b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778612; x=1797383412; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=XJIIEf4NkKMETmdREVIs1/UQwXlAVhTk9ZDdZy8662fj6TH99PXcPRH0LUwbYj6Ld+
         o3F0zQ2SkpGk/2FU3wJcWecZfFEhOo7f3/pTTPZglU7V8Zzk6axWeZMTAYlxhiVvJwBQ
         rcv2rniDda9yMIa1AYq+GWAdECYZqGYV1GCuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778612; x=1797383412;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=trOnwnww0ymeiERxpDQtr4fOEdhh3/o438WyzJL8Mm5utNsso/RlhzlmVrrP6BAY8/
         yiHDs222q5WbGcrCfyg74Q4lfdGhdLrHlN/inxuZ0l1Nu7nOI2/nGT6njiKACJa7KMPK
         Bez0FUpPQQIApG+px45azFDrerc+9kSM2XPjJWGO6mdBezDfQkZqnc5KDMTykn7ifSxi
         BFU6jjxP4NuoZSDIOUkNqU7Etq5t4JZUAH5uMAPUl6/LkwTA+KJ4ApozJ2Wv6nGLogiR
         uJWhTUBQewI5lDDq6R8uE33BHyfQaDH/E+8p31Ft6C2Kkt98AaLHfy+ll+Zo1k2XPjuS
         xFVA==
X-Forwarded-Encrypted: i=1; AL+hErF5iOVSqAHL2Wpx7ayojXslQywBusjJ8YnzYWP1Sz26c1JI6Lp5ZyVxx8F4hPdm+X3qBfVbqWHxqPlk9oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8Sb2wRtOfSmGkgeFQr8/sYlO+az1s4i+iUqoxesrE0OAIyZeB
	FweQ/bph5J+WZEpVB9ba3gUF2mmOpoV/kNOEP4I5/kHWxKb+zRfxxLASsdJptG4QTGM=
X-Gm-Gg: AZFdTZeoQvDwc5q2ehvUKzM8KPQW0MhgV4UBbdm1CAmVlGz/80Z1nQ9jFSw7OqyAzR9
	AIqvEOd/Xfd95bQ+icPNk2Gb4b45CC19TDHuhCxyaGcNL+5QuBx0rKNaKIzX/kWYOfT6v+FK/20
	zfm7Z0i4mxhTsqZxqDaoAlC8wIW3WkyvRkOe3FWi0Y65+l9d7NQ7OWxTjynQZo4fBhYkS0vMt8d
	S9eSboAnUYiz/yurzGtgS21FSpjfEdrydJvg3aEXMls2ShMCimisJPtPJLIjO5QbsNGXO2+WMmD
	X3o8txrK3McanKPFS2T299l0jCn0wjzOkzCoEjGDdXNQ1RDtqAVgvnMyQ7DPsS7eInjGe7kUsBd
	5RHi5xWRpidNADdEqnJGS3kXbgdwzr80Ymk8emZK+DEpvNWX9dM27AjPwZHRZDoaGNJXkrUdx3n
	F5NEMlG0kkzjhpaG+5dQNIU72ykynYC8QBfAKRE52YmssjN1vvPYfqMm3TMbsnUYBAL3OwibMSC
	e9F14O1iGuyUDJl7Prf98AJrLHW9qwvQHe4uS1DgKrZPilclj0F6CERWGGSiwyyN7tLTJ2y9LUJ
	H8BvViMDntmuOiFG3vk0YQu+YoTA0U9xq8Y0M/sfFct7jDxco8y0oHXR/Uiq3LoWol39qTyGv60
	jEm8hfzK8h/q1J6P6th5bwgrRZ83rTPiUdBXR3ZVfA6MxELj6XM9hwnGmyr20j3lPy+0fvdJewz
	OkoLZPI3W3xYhshQqis7vxEHDY2uK+xL6hiVMvMkVhfOEM5mr+p92mzuT9vkWu+Dwa9yM1SXUj/
	24s2Rv3vBXBwg9iqH4=
X-Received: by 2002:a05:690c:c50d:b0:8b3:7782:675f with SMTP id 00721157ae682-8b735b2d971mr3917657b3.66.1796778611592;
        Tue, 08 Dec 2026 17:10:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm3556867b3.7.2026.12.08.17.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:08 -0500
Message-ID: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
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

A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
so an allocation of more pages than that would usually miss the stock
and go to the memcg anyway. Let's keep charging and uncharging those
directly.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 770153e99a48..ea34eecfb055 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3343,12 +3343,16 @@ static void page_set_objcg(struct page *page, const struct obj_cgroup *objcg)
  */
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 {
+	unsigned int nr_pages = 1 << order;
 	struct obj_cgroup *objcg;
 	int ret = 0;
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		if (nr_pages > OBJ_STOCK_PAGES_LOW)
+			ret = obj_cgroup_charge_pages(objcg, gfp, nr_pages);
+		else
+			ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3371,7 +3375,10 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	if (nr_pages > OBJ_STOCK_PAGES_LOW)
+		obj_cgroup_uncharge_pages(objcg, nr_pages);
+	else
+		obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

