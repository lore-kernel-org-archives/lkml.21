Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541285;
	b=dovuTC79et27flWOzUYB5wrSES9qhgLe3JTrFg92hZuIYI0i5e0OKHeKCo9ZT3INPe2m
	 TK5OKXv6bhvCjRPV4h97fSJxs+JcMahN35EMl+LQ2DPXEAvrUdcvFVhuV9cfu6tPcr5dI
	 gTZVgmrFk3fXcKZ1OWpnNOswSifxI4uoWVNbooI4pMiL0x6lD+9FrPsEzfR3ekoMFqKe2
	 5soR8IKvOszijsW4084sNeiQ1pWOeEYKvMZd4EDhzjn6MX18q80MAijRnxzTQuBn2+mkg
	 iF0f4Vw0+G5srwRHbfjzZKB3eWNFTVi7ooyGUah4qW2YvaVx35dH+lp2W2hgsOGFSlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
	b=WyK32UuSChHjINxPUEPU+/C0ka4DhxwOT3n0qm20icFdzlucG0RNYgaHX6MoVG/CHTAU
	 fYwO3ZAFYbFVEATkg/xgwQBjF+RkdhMwGmliESQx/tMYjPXa3bpZ+7vnUHZBzCYOTHHR9
	 bAcwlaSJumV2UAr4v5JNLdnzDry4Vhp4GwalCBrPTTe4Z5DVBBJ8b7SFyhFmhuV5z/11n
	 Ra4a63GZV79XPcabMT0zcfBMxb1JFJWZMlCJP0JMlhrpm3ypWzKaiu+yDzcS4ia4ihENx
	 QjncpkXfVQCrIXZFQRxq4RcCRyfKiTsewZ7qrvxHlJQtlDXcsAuz0QvlFJIENSXVhLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="e/r3ZcB9";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DFC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10DFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=e/r3ZcB9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so738548f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541283; x=1798146083; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
        b=e/r3ZcB9Mf1k0P4n3AJBsDeBFpZs68zshlC8Na+MkigwyFqV+HK0c+Gm6ujJaL20/r
         66zx+wEllIbAdvQfQZpxab3WExyEzCgB3ubvNpCn6A5Mf4tEuxDjetzyOPeYzzTBjF9U
         QS7cuLkdFcor2ZlZYpzzTaa3sQA2z02pMaidI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541283; x=1798146083;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
        b=dLr7zTNx0dIsylnveUfkkHohEQAYtudplaIfvGqlkqadhtM+aJVAg4lOKQa/nY7Pcq
         7HlKx9MwXOl7uQldkHLUZhE/oGyuxNRIBZM30O5hewWAgwWgBPKvosbstIwfxCw5Eg9H
         Z+PqPnZAv4XnXJ5FvzfotA9+olNTVgIJ4A5XxBk8acexrY0vNXJNFvmbW44FFx8YhkMl
         lvtfUCqeJI8hpVC3AWBxo5zzlF9dsosN5fFDUDBhCqbRpyDqjG2DsRT2/U5iaHvZ618G
         krfBVrQLWavSkPVfGOjE/Qa/YgA36g3687E6jFvIX/7okUlyU3MNyTfd75b27opZMwlo
         KKAg==
X-Forwarded-Encrypted: i=1; AL+hErGKEnaS6RU2nIoYTxtfrcchkkG5Z4T6K79agspNaWo0REjofnvxZHLMT3VqPetDJvuTSGB8C1cDF9l10ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlcF+kQBIgLmSHrkguQVJT8Oh8jtOM1cp6xoz0iNzsmLQflTvK
	0ZiKh3of/yRH5QvyUhMm3LpEdrUjEJPwHCTuvFnihIj9PSDcotuINEX5/6DjEhTAmvY=
X-Gm-Gg: AZFdTZf7EE4E2BWv7cnJ4nqVztUkvDo3JQUpG6Qcd94nVI0v0x7L39Gex42RzOVJ7nF
	BfnaYQbJKHMqK784Bu58Tspg2gyxnVqoCr8/NBC74IQg8KtPjT5C5CDCU/YYAaNexhVKJYK33KW
	FPPmCQi0znaJvnj1hqHbm6sYsXGmCU0pxGArVkXIUP6g87O68IhkqMiCCy4XEjePJWMmmarsMa+
	9sg4JTheE7s7K3kGQLS3bxv44Y4t4Aj3a5B6NvRpwKhsZqMPutfCigLwaHStBOqtmLOGjgZlLoZ
	Ge4umj/IBRIpLai4xg2To5YQ00B9H49XtUKBngAuK+JyNfGJ5Gtbg+oK/E+ak7u4xoEbywnDY2+
	N5ljBqligjNr8Lax7vqCIaVDQvulMC13pceNpguO/LW+RZe72sKtO6j4HH0udZuV0TZkxh+uUn9
	/i13/cV9SMOtepkpQeXA5yGML1tpV8oe54IYfQcQ1mfK/XRSZrlJibp7u0ViOMfJdSrq/3FAfnM
	pC5a9TY0+fnLmlSQPY09uC+lK08c5gdY+AYPNVZepdmdnSgxQZeEvmrYx6VGqMq/vLq9xSxqi5t
	P/hLZ3HmWvia6F0kbppFGA12t2lesGf1XCj/q3p633mclZdQ/fPV1H+BxdQMsMYyzOdaVsijsxY
	lzULvzCrBfmw7iDJde9iRn6Dnj0Hy/ZEqnQToZdDKTfqg8YE0OzidR8qmIjBThKB0gZxKvO7eWH
	V1ZR7YzKlQ0OHFzDRW/4cjblCilHsBaEDxHGxypAXusqoGz1E368Apo5rBrFxbuUgK+3baINKeL
	Z+iPdLE+Eiji3l7Tucd/INjLH/F6rChafAiwgIlkahpdc2iSg==
X-Received: by 2002:a05:6000:2503:b0:4ec:5a17:5ea8 with SMTP id ffacd0b85a97d-4ec5a1764c3mr4671036f8f.57.1797541283470;
        Thu, 17 Dec 2026 13:01:23 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm15069063f8f.24.2026.12.17.13.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:22 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:20 +0000
Message-ID: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Kairui Song <kasong@tencent.com>,
    Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    Barry Song <baohua@kernel.org>,
    Qi Zheng <qi.zheng@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Axel Rasmussen <axelrasmussen@google.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    Michal Hocko <mhocko@kernel.org>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Stevens <stevensd@google.com>,
    Ridong Chen <ridong.chen@linux.dev>,
    Thomas Andersson <thomas.andersson@gmail.com>,
    Yuanchu Xie <yuanchu@google.com>,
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

memory.low is supposed to be respected unless reclaim has failed without
breaching it. But that's not what happens in MGLRU today -- memory.low is
basically not functional there right now and we are misleading users into
believing it works.

For example, in my tests with a cgroup with memory.low set to 300M and
holding 200M of page cache while a task in an unprotected cgroup reads a 6G
file twice, this is what ends up happening:

                                    THP              no THP
                              left  low events  left  low events
    classic LRU               200M           0  200M           0
    MGLRU                     0.6M         508   17M       10919
    MGLRU with this series    200M           0  200M           0

Patch 1 makes root reclaim visit every memcg with mem_cgroup_iter() once
do_try_to_free_pages() has set memcg_full_walk, as shrink_node_memcgs()
does. Under MGLRU that flag seems to have been missed.

Patch 2 makes shrink_one() skip memcgs below low and set memcg_low_skipped
unless memcg_low_reclaim is set, as shrink_node_memcgs() does.

Chris Down (2):
  mm/mglru: actually full walk on memcg_full_walk
  mm/mglru: fix memory.low under MGLRU

 include/linux/mmzone.h |  4 ++--
 mm/vmscan.c            | 20 ++++++++++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1

