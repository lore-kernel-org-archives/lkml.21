Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778614;
	b=3kOa4K/BzXfBG0gdwz/e+Vb4Sf/m8NRfdrjQ9Qe980thWnn5QV0F/6IUyYUGj8pPjBSy
	 SyHNp5BO4QF6xCKYkru7TylvbqxCtVA1AIzBOc723O+PToSridwKUX/1/wnxwW0pyyN1A
	 WuXdlJJa05tlJmYfJPnan7TtPbihAjwK03jnUHBlNAaor/ZL2+nfJbmIzwHnLS9BeC7dh
	 z7sDmMuA5pfKIzzCPHb4BnYodVIrf4xlv7WFiyCXifXtN+mpGViRZQ3NkWJt5UQn9B2mr
	 +45TpPBoogbt8Fh7LjMtjlgv7m/uCz6ikp9OdfTNGiqcG5t71beUkWVAtk3olACVUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
	b=qTfLD/NcwoNSGyel6qmtQ4sT9qm/DYe5ST63H0mU+L/8XDGwOtRE7wFBm4PoiEZljScg
	 auG2n6hHyQ2xPYHwM4cdbqazMMI6gBBF5KW9U3hXDIKOjWZQlevQU6fXmvDmy4TNij3XD
	 y/QwKfs8E10B6tV4lU+Bk6Qg8dF4f1iMQ1ER5icCkYckTM+VzppvPxK8O2cLA4H9NLxj6
	 qpqLJkvU9ySz6mhxtsz7TUpVqd7ymAbIIGnK3TfM5b5KLgM8vR+hIK0IkJ34xlHrVHnar
	 nIEbV2B/WHFdkIaTs08m6rm3DWfdxYtdyr7QQJuF1GZu8AtRLtrWXWpKq96JX4fGxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1611606A6AF
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1611606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CFXv7+WL
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b335eeb340so4236207b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778613; x=1797383413; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=CFXv7+WLbhnEQzzEvTwIXz5UJU9vAbzL9i6EJOhJ3Iw0PnhKpB/2YPU3hju0d1tuY4
         msEt65mVfrTadm/qbgIaHdgCHtTdFYZyj+e7rn30c8v35E0gN+6MlLVpyevQ8gk2fT9T
         s2QKOU0W2neo4RRFv+L6pS22GQh4alnWrAWUs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778613; x=1797383413;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTkGSOKDyYTxp9jqlw2Bw+A0AsyEykVIk3W0aHk2b0I=;
        b=ffLUa0Z6bZwyPfHs0dmSVSAyYnq4MMjvqBoH9qnzEUVYWc9DSj8Koq7ZtBd41NVOTz
         aV4EVqkU3XTX194F0JQmd861/8CA++OkBagknyqBxcaniZc0YrRhIpg9cS6hkoD66TB0
         6gHOEjuM27bUVne6aVtyPEkrFM3qLta0HVqwnwhVhdWNTa8tRTW1GZ71AdxMcOqkoNRR
         CnkdomRIhNixSvdcuz4uPCiiCMMY6Bh+ysmbTkbgNSRRtPmc6/48kDRlqCRj0DexB3AC
         DEi/yjTqOhx+ClNe4O6IuIS0kUqKn1r56p7OfXe+b0BLZDO0NyGhN9BiWEpb4Mg4J9YT
         58bA==
X-Forwarded-Encrypted: i=1; AL+hErGVSg+XZSJzpmXv3B/4pzHoIgG9d3/1yurVfDR4Z76KLBS5t1PefvUzyXi6MmR5TpMLDpEvDADgyqWooL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFpEfDAHCst2buxzNXO/CYZRJrl4hAkEXIpBD3Vlv0gYwpQ+rs
	oGe+71Dq+kwNee6Eev32GmES7MqLhtbzUegKVF5SAOqzhqpsv85c+FYZ9esekQsnUNo=
X-Gm-Gg: AZFdTZcs6XQZZB9RdxUy6n0ifmvwkyNNvp6eBNL77Gx7hikPnMBPqNj9uUDfjcFCwRo
	6P3HLTqCAqvhFrjxTGNGKfNRL77MJOh+pR52gMsWMOpQRHMw1zxYHWVMjsr6QLpEMpapI94NrPc
	e/NvrxwMxXh/QCEwiySM6KAgFYx4rj51g6sZG4A0W4A2fgutSOy52HReIyD/gH4kNgo5KbNKWmn
	RHUar78KZLu6PvvP61w+RMxhCq4fr9QZFjCBclvh33wuJfvI71/Hbl1TH6BsLD8w5rwvMzO+MjU
	ksc++rUOJWV0KDeyocfyHwL/3QA1XI6iidVt4F0adfyZ9dxxmwzKkhk0MoWYoaVnJIz27P8Asxd
	4pcVQfQx6jMcjh3bzrEoD6lzuve97Sqea/EdWB5BWtnKES+d7cNO3evQPZ1qc1vBfYShsIr4DqV
	LkDk4auxkA4oLW0cDqRLHRalU9vPoicJpgSQF2ipr44gW/nceuy0ouaRxN1ualVIjwBUI8wcGYT
	E7ujwbrlwBeHopjH2AoiNbUoCvCFvgCfx/uXkxUGeyWFRhwRoLT/gucNpL8+NYPh3p18PsYmNK4
	BxiLP/ITEPC9JeDWcZsmY26Rx8L1GK8vgSbabIlZdIJ+SEQuA/y7mmZ4JusZMMJv6Lv2PZ2jkkc
	vPPxjTelN8nlTzHbndNOPvsKBgTL5EjYZs77UMQO6cVx6AB5MwUVVzGc0V4UJlTjsV5pKrW0Rvl
	9uZXHU0+G+UEPKxdgKtnfcHJx+pQlrhmS3ITEE4JwFLq9/YWHRb5cup0FtrT/mSZUngCjVTwIyc
	ri1jZU24u7jNoj4IpM=
X-Received: by 2002:a05:690c:e3c5:b0:8b4:c469:bfcc with SMTP id 00721157ae682-8b735b26885mr3593757b3.65.1796778612939;
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm3589177b3.37.2026.12.08.17.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:12 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
In-Reply-To: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
 <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
Message-ID: <axiqcjNaRWZNe49Z@chrisdown.name>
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

Hi Joshua,

Joshua Hahn writes:
>I also took a look at the history to see why we even had nr_kmem in the
>first place then. It seems like it comes from 5e8d35f849b1 ("mm:
>memcontrol: teach uncharge_list to deal with kmem pages"), and at that
>point page tables were batch-freed throgh release_pages() and could be
>batch uncharged.

Thanks for digging that up, and for the review!

>I left a comment on the Sashiko review, I think this is fine too.

Thanks, I agree with what you wrote there.

(For anyone following along, slab already behaves this way anyway. If I
free 100000 kmalloc-256 objects after removing the top-level cgroup they
were charged to, the root's counter keeps their pages, so there's nothing
new here.)

Thanks again for the review!

Chris
