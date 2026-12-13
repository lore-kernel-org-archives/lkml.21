Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797190017;
	b=Sv46XlVI/46XM80gdTmOHj1tZP2ryYpfEAbh6h+46OXKlNcPEeXvPTyt4PPOR4dJxjsu
	 0u53a+txzPKm2kefOxUpG+dy+8T4A3rFRG3XAp3dczx8bKTXIKYkyYVV5wgJS/2qh1v7X
	 RaeG1QT3YEG9QTKM35nTFAIkE9O1+Ebc0eirR0im6eE88zhpg3l/z9/LzfWotHANEAa9L
	 Ey4nMJozk2HTuNTmz5deCw8G0Cgx3zmrJHkyPEyV+cKodrZbI+zWk5H5vSSSwY1QyWav6
	 JefywLErNaDHwdrWm2jAV18wCmH9X/OplngKGWC5e9mGEJejLpOTX3cO92nGdFVGX7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797190017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
	b=js3oxxIJWWtTeI/z4vVzc9NZ9ml1ukng4V5N7H+T38ThZ1WnUImaXDUpzrhpJCMEDwBK
	 qwe6sevSq0FV4De0h5WdK8M0hObUgiO45uRrmKVRxOIuZUyeB0dl4qPD7bn29vYxacgzZ
	 Bl1qXi3Nh/+lbE/N5zpiWhKKLxocPlryUXnrkmIQkWqyzmd6noSVR2cngigviuYIROgNM
	 HSpSdjwNKNxdnw/lTJUVwtnUaxjb0Fs0/oxS/DJaDU7hFkLWLQ77Su7Zv/xo4HZYe36xC
	 gqKPruQOYlc4c0pJH8z+76pCOvAw7UO+DOW4V/7xPdBeRSosQvJnZcV2yklkHv7viZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GjE658Ho;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 87338606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87338606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=GjE658Ho
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so26105655e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797190015; x=1797794815; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=GjE658HoliQaO7nWCButrzHFMOKrYhlYPOHXKAkXC0/lD3Eb+1f+X9cPWKFZt9JzZk
         V9qMzM2W4XfVLciRsA3A3W0pRMgeMjGlx0PHRZIu7QnTpCI09a3gyrcSeWyzuNBSTpnM
         8Xe8IYuPAO5c1hVW2zHTsPSbKIVlXFoCe7z7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797190015; x=1797794815;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q5RNeSlOfp4XEBGontPr+zZBRPt436jvN9WOnyMcPpw=;
        b=RfIXxleLohPcf2CBlHhZiaPguK1BvVhKcJG1r73HX3GKVpi0gqCFU4CuV/BySiS1Sg
         H12Vmig7JvQ7O9Wm2sE1ZSlPNJnaXVunGdxtUNXYiTZQWuQG5cWFNHV+NzY+iN+BtVgX
         u469vudSi3lfqQAm6rdO+OEs54xC99lwKaK7Csxv8pp63JM7D9veBwvkRHZeAkmo8gBG
         7qZkM88B+xSOZ5JhJ79ALP1Z8RvEmp4tpdoHHje3ysXqhxSz2LKuk/C033H6YxB9GEmq
         9UXN6pvULeZOT1+jBBexMdI2DDohBhEBMnEFewwfZm+IpQA+ZksukN+lO4LfsqE2HxHp
         puFA==
X-Forwarded-Encrypted: i=1; AL+hErFEPb0JsOMG3Gfk5quH9AYzEeTcNr67yEigh6oTuAwDATsPKmOlR8CoDLOk6EBc0lscqBHUZVrwc8k65Ws=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K9plpJ6DJ81sExDa8QuU4zYW3QVu3Hqp6A/wv1+7zkg1pK+uU
	6bEyscAO6+81vdmsRUpdgjJ7ks7NK+5ORTbSdse8t2jU+gtxCSLojtWxyI+NCfUB+3M=
X-Gm-Gg: AZFdTZf7hOsR+5As6l/dPnRmsAVzsVdrpek8JxLJcwpEnaxxFrjw3UcQVESFi81KGzG
	/G2OlIH/HUrHyrkmU0DXAYsoWrH+eKMq8SIjKCySNTjhdJfI2xHca4bkyXh4bXbDlWF7WDLjXU+
	cbgLHJTUEl5KgrugKvxY9pItmc4I8+LywLDrFs1g9bBzj9TjX+qExq/Vl0TXxDLN04X62X7IzmP
	W8LG39larKgE+BmWgtEkRDwU0IIYz29ounmGWgiJqh+q2KrIQKHEtgpdUQDCpHrPD+D1cHkpZs5
	lJWyQEXWj+FzTkIsfTjECgt7Qbw3JUGg4fK9y4sZfZ7U/qs9lQIVf6oUKLQymEb8IX+rliibIdq
	tXfqA4BftXkldvmuNsRay2meTKzBXkeAaMsGFKRG5bR+mFMJcDjVdjVMugthTdoRvksfI3IMyEX
	O6NwW3ARXaZUHQjNpaWaTgq0RRiuliwfTu9I3K+iayCozjnaVmaZ1NDecOdi3GEVgo/PfdSGVFG
	PK0X5HZfRgx+OYW4RAGau6RpDHmpugm7SnjipIFrXTFWHojBXqJvviZiFfCxM2AyFLvPRa94m56
	qBHPLnBwY0nU+teuuXnr7lPzNsTlWR3ku6ndiDUb70pzxdx91rQGMboiNSQO8WOE8Au3rxMq8SY
	QIkOuAvaq9eo2aHy7Ar/O1AHHu7QwCyId6N/JhlgRgZEKWIJSap0q5/a4jcezKmB9jDatIxyHID
	XTI62WaVdJx7LHMTEGSaR6KI3Uwx1U4zHFos71vlYxeWfUihRDF0gIalA=
X-Received: by 2002:a05:600c:4e45:b0:4bc:1355:47d9 with SMTP id 5b1f17b1804b1-4bc3689f47dmr76036305e9.26.1797190014858;
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4960absm291227205e9.8.2026.12.13.11.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:26:54 -0800 (PST)
Date: Sun, 13 Dec 2026 20:26:52 +0100
Message-ID: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a data
 race
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Muchun Song <muchun.song@linux.dev>,
    "Harry Yoo (Meta)" <harry@kernel.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Tejun Heo <tj@kernel.org>,
    Michal Koutný <mkoutny@suse.com>,
    Hui Zhu <hui.zhu@linux.dev>,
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

While working on another patch series I found that freeing memory
charged to a memcg while it goes offline can

    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0

    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
     css_killed_work_fn+0x76/0x320
     process_one_work+0x59c/0xc50

    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
     mod_memcg_state.part.0+0x66/0x460
     uncharge_batch+0x17d/0x2d0
     __mem_cgroup_uncharge+0x64/0x90
     __folio_put+0x12f/0x220
     anon_pipe_put_page+0x15e/0x170
     anon_pipe_read+0x2b6/0x6c0

    value changed: 0x00000012 -> 0x00000014

get_non_dying_memcg_start() and __lruvec_get_live() check it under
rcu_read_lock(), and CSS_DYING is set at least a grace period before the
memcg is reparented, so that doesn't matter.

Other callers only use it to stop retrying a limit write, reclaim, etc
once the cgroup is being removed so it doesn't matter.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memcontrol.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 968789451035..e58506977552 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
 
 static inline bool memcg_is_dying(struct mem_cgroup *memcg)
 {
-	return memcg ? css_is_dying(&memcg->css) : false;
+	/* lockless, callers must be able to cope with seeing CSS_DYING late */
+	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
 }
 
 static inline void mem_cgroup_protection(const struct mem_cgroup *root,

base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
-- 
2.56.1

