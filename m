Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262702;
	b=j6z3qRoukgLeFGa0YLYY1fwoHOS9kFGRxsmbqBXibYPwbWZTfoIvnCdNl9aFKMDS+IA6
	 UDWx1saT8/kSY3pKFnEwq2OGyvmdqZLb3oZqymR4n1sw3kaEoI4JNNuwQYXBg63YjknWF
	 gzKp87t2uxu9LWWOMSMp9zS5US4evIt+iXElCgsDQ9+NExQ5hoSa+Q0YGZr48ro4NCoGg
	 IWIn7ot9lo82O93VP0KEvi/YZBzmLGHG0jsm1zXH3yW/MG+u+t7EVTphGww97ozNiFNj4
	 +9bpD4H0xL6eRkwFsiUGJZlUOiCopjStUow3fMR94LVLz7Smj2ndVhzgxMsdI8EomkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262702;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ewbud7oJ8wlGQC7t7L/+VW5GiySS3I6Zi6yKM9CbRPM=;
	b=PjsgsJOsqhV7HyJvY3mMC6UvMMzvQriqUCVfWfotI6xXjtofgVorsnXncbc9LcE+cJ/d
	 DGKufOU9kkAU1tw+UXnRvIwZCXCt12Ue1jGD+fRsXQ4LCQNyUP5bq58RuprRk4yesFrHA
	 XEgeGQHhs3yGkRU+i1VcWVfvemIwV4xm/RAN3DhoDYeIIz+BEkK4Rwsf2Y6+UVFmzAMF/
	 iHLe+KbGafz2yaCCNL7kYo4WfARAvc8QgO9QpvmyuteXZu7OJb9R5atOmQgrScr9OHV/K
	 JeaZCMQDSsjfTN6KjbtPwMkuP6wM7UDcUAMu4jWh4qv9/BuvpyDj8SI0ugOAN2AhaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfUZIm1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E798606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfUZIm1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF03B1F0089C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:51:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796262702;
	bh=ewbud7oJ8wlGQC7t7L/+VW5GiySS3I6Zi6yKM9CbRPM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jfUZIm1E+gaQesYoavgWuO3+kEnTsPGNXkKNx/lWpsAi/hAp6s52epUckmP3WhL9M
	 +PkBXNxWy4nQaJeePGu4TGIqZyUtpvXo3BNg8GyGjmuTIZ3t2mE40IvYMhgVOpDe3V
	 vqeR/8Ruk9wlXl3YLoRkG9ZjVEusOg589nqYlmlA9MHfEiQK11NxrgQVkaO31GyxiY
	 AZHKOrAyxksSxsr7krmZjDs5Cs0NZk5GZFJdE85Ve3rquj0sDiQCnuNOhxQLHNtms6
	 QvnZNUEyht0L0g8JUC6Z9l17XkhjgBekHSsOcpXac+wh4DFxvIr5FHO4P1VWOQ3dfu
	 dfO089LoSG0JQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so1688385666b.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:51:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFRBM9JM/4dpIPDbQ5Rj1WZNP4ha8RXmzP8SbbFeoMhjodYyTu8QJQid96cu2a//rfd2BjvwPlbizCSy+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9GVgYKNnZHnri6xKs4llWkHVaf5aUNqCWRtUesnadEesIleE7E
	U+C3HtQy5JRYq7lBcPUA4u6qXsvPVODvnEuP4kxikNjzURM81NKxh0cb+Zb18dHoRRbwW/VziH6
	G90n6g5l9Tx0m/rUxHH23syqFBsjs/zSn9UgRIKwb6g==
X-Received: by 2002:a17:906:1b45:b0:c4c:f85f:aa2b with SMTP id
 a640c23a62f3a-c513a817fc7mr2456074966b.24.1796262700940; Wed, 02 Dec 2026
 17:51:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
In-Reply-To: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 17:51:26 -0800
X-Gmail-Original-Message-ID: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
X-Gm-Features: Aa3M54ry3uQTrEwZKoPbwbhRiOunbFn6CqDbibvIE3vfq9gr3x-thN1byTU_8xA
Message-ID: <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wrot=
e:
> I think we still need to go through the swapcache to synchronize
> incoming page faults on the writeback page, otherwise we could end up
> with 2 copies of the page, right?

The incoming page fault is still using the current swap cache part. So
two page faults are fine there.  The write back is using a different
folio not insert into the swap cache.  However the folio being written
back is not visible to the process so that is fine. The page fault
data will load from the zswap entry into the swap cache.

Chris
