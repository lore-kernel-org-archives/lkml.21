Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221753;
	b=eDOzTxwAV4XJo2/JMoZv+mq89FyGxGSc5C9K+slBVbEr4wUA14XiXPdPfnGJfWu3l1k0
	 P8WW1Mc0Gnk//32xYJ2EDzJ2lpymDhJ0mNrVETiC6fx3Fz2hbGHOh2HmvrIsol/EgV9XK
	 wWeVTGV35G8wK+ytiucCG/RqjE91UXESj9qNWPrNLWtd94K15K9kr1y3iELVV1DdMDR80
	 s87dd+2rcbzOTTbhENC/O1uOYy7VDvk9hDrvFCWD4lcRylvtg7yvFtfFZGB8JVlCuArT/
	 JZu5eWJz+uvRpvAxWjylux5rtt+D7wlgobQYkc3htTR2aPZ8mPfWMIPAbhA+3KNobgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
	b=QYjByefMCHPSDpCin/5VsJ/MQy7lWbdbcasm3rJc1kyOVsqWu5JYCzY1TpIX1eqVVm52
	 0TgNhtQXwfXQHPJW8GQ7YUgJ0M3yeOASgzZy9xHKWIK4d8QrzA47n9Umi38Qi0zHLEHVD
	 Gyjtb4Q6h3IGCdrJuwARnmSjbqIa4d/RZE5OQf1l3L9z5EQuwTsXm2mM9Nluj91E34QMm
	 M93NG1SdIK479u03JbD1srimEydaQVwiZl8YgMqizrrjLOgM7xfjSOVubI6Z9yT+EpEwQ
	 BDpymo4wzUCZoGLos6Ue5c4sqa6DPYC2VsqY4mOr84Fg+jwSUhh6yzVCJxYXCBD+hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjgQiSD9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CB9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjgQiSD9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413997581so1562717a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221752; x=1797826552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
        b=kjgQiSD9h2191ySOvv1hEZKi2KjXMFyPVgQ5E7yMh0TIDlJocjjpMY2upTI69euF7F
         UIOJnw46QUwmDQmr1tCrezG2plp9Ml1JMF7iYiv0mykHIp6l1oBQD2M6pnhZ0MId1mpD
         XxxqNiZIexVrk2d46XIwfg72kaalYf+YO5JdMgH7826h8bRe7YkAJ5I9nN3EOiGhnV+Y
         mDTncdsHRonSvkBD3gril9iN5BaPRtCMKBGWexlY1tuK2qzmPQzpeO/rlo/q8gxAZPLX
         wUuWAcZ7nqRV5uB6C6UhazfR073sEZPDw7+7zL0OivUkCcqO/kFQBHmykggGxmz+9LS0
         bAyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221752; x=1797826552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zvU1kUJLuW5qgZDWRsniFukzvLwKEVGPPCgv1RSMgQ=;
        b=zGp5B4EZZJitGjP5wfghWbh0Bl9WSXGUQlGoFrQjTR5cXk1Ya+mANNphtFUSEHAiwq
         zgM1teZn4ZKKcsY/Z364ke3kWeNNX622U2uE4xTsfVYJK878H4H7/xRi0JNBAVVbw8Jb
         X3SrOzkG9zo/LgQxRJG6afk2rHpg0KEIAonW5QFhh9IkluHYHn6kEGCpW5UneoRKKhXa
         Y81a4iuyNezIl+AMKUhklc4m/4XXH/f/pzlYPHeTzyDmvMDzWKObX65GXwhzlhVSf0SS
         778UhWCdsZ8w+oTyPKun8cnr6yjAQA5w+yk7OG3OcsK/Kb1HS3UiOBmgkUx0bi+B/LER
         LxUQ==
X-Forwarded-Encrypted: i=1; AL+hErFPZwCb8AlyjxpO/7i7s2A/swCCrt91fYHxS1gkPfuWYBdFUCFCAzzxH058+9JRGhiUDrIwGz/ZkCvM3JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdVge2GeQolh9Xmp+K2bsvt0fqfcJXtto/+Ze8t/1rXikxGqP2
	A9XZeTd9UFrNrz9UU72pKlVy7I3t7u5xfexULAr+2bf0j1sdIgGUDNuv
X-Gm-Gg: AZFdTZc7+eD7Tq8lx9gjSB7t2Bc6d9q+HfLqbyJCIexYLGxlNwvRrl06np2RYD8kPBO
	ThRozbeej1G63tStqYM3UWS0hJWXRs0nOdLAZn2iXI9dwj0kgDzCshOIqHzHSpz1U+y/HP648RQ
	/4w/WOfrApiUqHyGpcJc0cNSf9a1TtmO8SR1Ay6OSwW3h27ZOn/f4yuzM57PhHRSTjr1RJspT6u
	qO2zUbzV5CChBrDdq9sxOBfzRf9KOaM6c6q2881i1Cvtw+BNzlLw2o3AhmIrg1w0kyDJ+9kPLm8
	M/OP3Pw6SRJEFdSYIchupHE69M/lyrdvIPKeqCDTR7dPPWuTq096G825ZrBd8syYG/i2+mVRXuh
	Lde9xW/Yjavzg3kkCKii67VJfD/0EAx7BMUF4W4APaPvegATMNX+zc3ZHZn7ySc9Rc6Cu9/SWZ9
	iXfDgaA+LkPg9mKkaN7uL7xVNw//5KfeItBglkhZzRddlJ1s+R+1g2wyTYYsQMvH5NIsOHDz92F
	1WLfPNBtHpLbJWDg+G371s29T/cLoBiixwhsrchaqKdePjdxT4v5sZYHjV4ueK2Ih9Nk1+PyTZx
	DQjUibp1V6SiBbO+E8v4d/+ZqU75zvEr+GYMRGf4EgrdugTzBzyDYwFEF0vpO6JM2UmQztrWp6P
	d/C75Dg==
X-Received: by 2002:a17:90b:4a06:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3b8e03e72fbmr4130311a91.6.1797221752412;
        Sun, 13 Dec 2026 20:15:52 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0c58d9sm14424120a91.15.2026.12.13.20.15.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:15:52 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting memcg
Date: Mon, 14 Dec 2026 12:15:41 +0800
Message-ID: <20261214041540.81329-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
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
Content-Transfer-Encoding: 8bit

Hi Ridong,

On Fri, 11 Dec 2026 15:36:11 +0800, Ridong Chen wrote:
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.

Makes sense to me. This also fixes the accounting when a folio comes
back on a different NUMA node within the same memcg.

Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Tested-by: Lian Wang <lianux.mm@gmail.com>

> The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.

Separately, have you considered feeding recent cross-node refaults
back to the evicting lruvec when the memcg stays the same?

IMHO, this could help with memory tiering, though I wonder if we'd
end up protecting pages on a node the workload has moved away from.

I'd be happy to run some experiments if you think it's worth exploring.

Thanks,
Lian
