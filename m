Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596433;
	b=ghBdC7jFcf6YyuJIrUkgd8o4KOk5IaP2E5QnOTABFfVECjuCyoH4YrtMCGJlIVWHbOZv
	 pJdlZVOJ7kVkKWp5YOfvgk3MrOhS2bzDGIKLU0DkLvJ7BqCZYFKWget4K40QAVMuK5qXg
	 b6aoRj/j/W8b3qco1YgI98QTDLuf7ylVylIe+tM2+VfQIB4DNKVnHiHwd0sUkOhx/Jw8I
	 pSCPepwziF6RHunvEKCtb8BUnTxdsAbRZJj21yUPYqkEl3sTBI8iXGF5BmnO/cg7qHISp
	 G66O3chtQt64xW9pj+ieYQLbxQg8IBpaMZwyxfhHk9K1AogHy/9liBIkw9EtDYdR86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
	b=vFpW2bPM6oPZoy2s+NQzsZ8CMlp1HSG1tnq6c4ZMz6r8wU/h/tcgBoUfK1IQqhMHwv9k
	 p2zH6+tlxHX3q1MS/qaEjJL1FipwUfgRxzM+1v9qfAocHGbha6J7NGnVJZ4IJ9HXFaECH
	 qgZOh51iLB4fIkrvt4PNCqL4Ea0hArGhQGBst2qt6ip0tGoEvyZsDhCx9vo2vkz7Z/ojF
	 Lgu9KBjqqwH21SXfdN20Ro/drtJKxVvwFN9xur7uMYqSSXG/rZIgtjtWymnoS6sRLg1Vb
	 BNJkJGaAd3Y2jUFefj+LNdcM2k2beoXZV/LhXmouvGyMVike44J2V15gzZmW0FhDCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s0PXpfK4;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133FA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s0PXpfK4
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b51389f58cso26650597b3.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596432; x=1797201232; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=s0PXpfK4P4YGQzrfxLQdVC5KjvrkmyONtz4Ozy9leeWYl2oOttPhitGKkR1Le4bdeI
         OrFcnjOVEXZSFYxkV9Zipy0bgqtbwd983yifNzW0aIsCWJ9HHakwLgyFvbLdDHdwC9ui
         dUa46THbEkaLYhKOlcIILuRaRauBGS3r6IJyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596432; x=1797201232;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=LCJiYyidQ7UZOQQ0QQowz5pkeCoipJtapfdmFYbAEXoxbqpZ+2LqufCiEUmo5eoIqo
         9z33AKHz+IEtwdbt2beMDhQkROnqEVWKWv7kJBeBbsUXKDIbPWIMPWphnD79f3lPKmNp
         8QnunYi9nU9Mf46wyp0ml9MDNQfqVPeEtI24Iq0xjyE6fvOZ3abAztyFtljT2atGXbiC
         LNkihnLq6ed522zJggo70tfkSk50kj00/gTEAbVzomIRVHIKAW8Jumf+Fx4imLAVUCR1
         gpZNyyiz5WWCiM5pMJllG2WwcN3IbTA4Aive8X8PlIsGJO+6X70zOmcmpPQB2yaSa6qt
         PkYg==
X-Forwarded-Encrypted: i=1; AL+hErEDd+n+3Qf5w2BQ0ZY5ldlGfNMLiG/E1X8/tnfJVhvAQ5jrCvna6msVKSFvWgJykTsUh68Bsfd0yX21mVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fPgTymNlIn+ji2ZW1L6ucoJTY3AfvfDL+I3AQ5CxqiZ4xeYd
	Ndugd1y+Xb4u6RrlTkAVSMd2txL5Yzo8PratFZ7ykBg6b2yeK1MOeRR1FbqpB3q2G0w=
X-Gm-Gg: AZFdTZeRzJXJr7MG7pyGe0qoWEzqyhWtzhikJE7VJIh+0+gFiSxWDSqIH4zTk5y59NW
	9DQbgH6SFW/EOj8bRWbntE7vWC1+Np/6MX9mVQ5L4drHyLnPmACiFhIh2Od2Dg3OlPzb8FKRGk1
	u42I8yhYeZ6TZw995pdbe43VKHKIFYragAca4Oj/mgcF/O1PkfOlj0tH4Jl9xa1rl8I0rZBS2QT
	M2XMXzKqk0Z0qR0K5iHfScHS2K8YSlmSz8A/5Dh/gxUF/wlVRZszKGxIYLaG8obmeSzR0SeWAU+
	E5GmN/WphxF0yd6mxKNuWDVFx6LJAEquoKRd7TXeD8gCHbcaK3/zaWP8ikJhvVpga/oD5vXN0Q1
	Vt1fxkSkQ1toBhh5HyxFplQHtVAAq8Q23//OblY2mqq/FGCJRKChEjEPyawLo1b8nXjTc1ORyGd
	jJrVYhw38kki9bsoUvJDPtl4kpkM6qebOUarFj8Gvml0tcakhG0BwaZOj8ziABqV+7WdTYcvHPw
	xBAD7VKqwRfXLx85eU8+h/wbqhbDCHEzHIRiu3RUqJazEHVCveq7rRCyet3EfvYcOqNApZfsdw3
	cvm+KuS7jFt4euL30Ha3aX3WrqbvCNwIOCXSLJi80ASu241C38IUAUmJMxMsIkrRNJF64xmzy2u
	g7fOTKWHfyJYiUJwqxvcFiFBE1SzxBETUYatr0CA8Z2221SuyyEQdHqhcLHTLx7seIs/3S+9JSU
	VQ3Pd6P25fRbzxTJ7CXXrLxX3XgRO+/R5re30NuJSlyTBn0ZJVfpwCLlX8AU0rHt4TSw/fOE1Xv
	GIyH+pP0F4lAVJm3r6WNWMz
X-Received: by 2002:a05:690c:6f8e:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b660d5a793mr33309567b3.51.1796596432122;
        Sun, 06 Dec 2026 14:33:52 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547ffsm38380287b3.16.2026.12.06.14.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:50 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Dave Chinner <david@fromorbit.com>, Kairui Song <kasong@tencent.com>,
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
Message-ID: <axXizDYakr9fde5J@chrisdown.name>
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

Thanks, I reproduced the leak and this patch fixes it.

Johannes Weiner writes:
>empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
>page cache allocates a node under memory pressure.

Hmm, the page cache path stores into shadow_nodes, which is never
destroyed, so it can't be what shows at umount, no? I am not an expert on
that though, maybe I missed something?

But my confusion notwithstanding:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
