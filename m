Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252850;
	b=sks+Zw2Vnzh0bsK9eE6rJimIj+aEVTM+fVj1kSk+mfmQjSrlE0HhCNNsd+/uqGSJMH4r
	 RocPUp4KAnpFF9t8LHNMp3abLDd8WWX3/tU9FK1TTb+ndqD+fZ2N9civy4rB1cvZMeOli
	 eDWVNxwWlFULiLjWnn5dvGVXxXJejSo4hPHepvkt7E4MDqiBDVrMVjBwAk4Zn9f3XNkfv
	 YHd8iAid3RxB5cXLy+kTKn8RdRJE1gfc3smt9O7GHP0hvzBMB9+gTqB2qOZfYNtR573Kc
	 iDks/sJEIK8lzMESY0OznrcJdHkw9eKJSrgZbisV7yJ959Ja87G1lDdGkXnW/l6FPGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
	b=zr8Ye7P6VCc5ASGVb1WZAIHH9IVdJw1YyH689aeQUb5ANTZgj6LhSzosHtb2gEH7JN+a
	 olcid5wPwGMXEOzOuWY5tj/fHhwXctUC+XcWEdz2ypOPHWe2b8mbZnnPVPolE4w7OFb0I
	 SNLzpkfpHTSns8ez5amGPZQIi+FhhziiXCw249kuwPDImif9Lal9eVb7JpOqbr3TpeXoq
	 hhJIMw79Kwjr4+N5oY/oBs/J9g+IdNb4ZQUek3W7JFg5u4VzS2dIQDvLYQBFSp2/aUi6D
	 FDjsloWAP3NrRF+6YVwoslpkenN5H9Le9lfJI1un2DjaI3goT8kWzAO3zNaK4ZNVayw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mXA59Mt2;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA20606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA20606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=mXA59Mt2
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so102664887b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 15:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252849; x=1796857649; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
        b=mXA59Mt2y4Ll5BY9rKr0I/az7G0PcjJTRCqGf39gYONVTTu9KoRwtNqkAIrSVyXaMY
         hARWr9ksNfDW98YVoEwwXZ/QJRlobBXg2ff4H8XqbAiLF2wJ0FnYOY0EOLf+VtsvJZ+D
         fhhqc9Vq51HtpOInQWTZVZ9X83xlQFDmP7d9Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252849; x=1796857649;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
        b=q7/b8rwf1n5WWi+TGxjG4W/OplmdK3pvom8bg42nplypfGy12I3lmRWkvkTyDcbOzz
         4L7mjbbi+B/EOQDTs8MtY2TUqbISoGT0BbkJtrXLTwQw2ZdHkOQXuycRFjiEAALy6vfE
         ekQFAgPun9Jz2wcSsjF4Lge9Kb1ObTLVxnRBo7QXaiccYsJlpsJGCwvGbxRszwLRp2Dn
         tC0XeI803jJfVT2tif7BeN25d2L3HSvd82yQ/R6iIO5sC2V4sC/rJigX8z/mOpuCXTIU
         P9nEJ9+Hqd0fFNsB7jm7QGeSbiTz9Q+C1F8YT8HwaTCCYcU3eD65drEXvPn2OvktSqaF
         Aq1w==
X-Forwarded-Encrypted: i=1; AL+hErHCNN/7EXMl0JzkmWviNez6bqZHffLO8V5D3np+6afSgTIDVMKWxA7gIFyff3KTCH4T9ErnuAxBhvGoIlM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5NV+GIHzkpkD5lJv9bi9RBrEyezGNJwuDdh/5d42F+JkNy6Uy
	TOlVHbshxj/qiruDeuW/03X4w4DTNeOi25O+7uN++yM9Baa19m65k7UAD2P3BaVE0ok=
X-Gm-Gg: AZFdTZdriwFAUZ3e96/RZL46pE32q67Zt2v34DgubdRwCz674X3Rpgo/a17g+mRjbWr
	Aa9l7n+WcgzdpIeaCtCPswJ7vNTWRQnDQlC4piENoWJAhkVUapg/qwMzlULsuKFToy7rpq92p1d
	7tFVI4mcHd4ZEGHmuG+og5JnhavAgRfARghanH8SmvNjVWpSWngK0/zTuj93CIgP+37U1jHDpHg
	hOC763t6czG/15zUZjp6w+aVLOPCd7kQMIQwPT8wZ+M3i/d1x59IGfFkeRh69/ElSPncfjQE86d
	GzfWT/lhYhpavbysK/lrkdP1yICkav2MFJDLwNzCiUPvnhtxHAK2nwpIsU+2RQUtbvulZ/NivQB
	n6sYPYLRFb73cCMiGsfiy/P+OHTJAQOC/LEOUr68KaWFDgM+7Ap7AjwhbJBVtyS49CqKhZCA99A
	VYCeiMA0W4iX5sejmYqPe5EiYJzwY3cWS/mWdn7pRfoo/IMHq970xUWkRx29J/F1vE+7lgdwSjn
	50XAusS5De09diYZ/Nm79K5prhIVFjwEFwy44V9j2XcOqBTe6KTZa3c3cID7IaAtp/MWFKKoQk9
	Om9sciRxjPZUMsgUyiiTyPJUPom6YYfENcZBgq1/xXx304Ghy6mtuLTZEcs4KsOhPYsGBzEBgvV
	4g5e6eqdOpMrkvuwMzk4mznuhHAH4E8KQWWQ/7sJGkWAbTDxflM6qLPbP6nPYBg5+5kKnHDa9ei
	2+qB+fEHzBFZkW/Sr2vLhRAJeUNUD0BTWybWreN266kUulKkgAjH+HJDhAzSZoXH8104uZc8g/A
	AurDK4Pion33fcN0znq3cQ=
X-Received: by 2002:a05:690c:3749:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b520442f78mr211323777b3.17.1796252849170;
        Wed, 02 Dec 2026 15:07:29 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b59a06f3e9sm71675557b3.25.2026.12.02.15.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:07:28 -0800 (PST)
Date: Wed, 02 Dec 2026 15:07:25 -0800
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: bingfangguo@tencent.com, Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
	Bingfang Guo <bfguo@icloud.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mglru: skip oom killing for order != 0 allocs in
	kswapd
In-Reply-To: <CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com>
References: <20261125-fix-mglru-kswapd-age-v2-1-4cc37437af9b@tencent.com>
	<CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com>
Message-ID: <axCkraL5KIE_1bl0@chrisdown.name>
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

Hi Barry, Bingfang,

Barry Song writes:
>I'm not really convinced this is the correct fix. It seems to work
>around an issue with min_ttl for higher-order allocations, but it
>doesn't appear to address the root cause.

Hmm... the over-reclaim for high-order wakeups does need fixing, but I
think the OOM kills are a separate regression and should be fixed on their
own. Before 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation"), lru_gen_age_node() returned early for any non-zero
sc->order, with a comment saying that this was to exclude
compaction-induced reclaim.

That commit needed the memcg walk to always run for
mem_cgroup_calculate_protection(), so the early return was dropped and the
order check went with it. Its changelog only talks about the DEF_PRIORITY
part, so it looks like the order check was lost by accident.
should_abort_scan() still has the same check with the same comment.

Thanks!

Chris
