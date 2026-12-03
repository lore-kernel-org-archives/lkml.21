Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315156;
	b=Qp/icbMO3PW0GJEsMIPJO8z2zFM8bG8Ivr71hlHk+pDSvY3BWrY2+wFE9MZtPtec7DX/
	 RY0tb6Al7wNHR00j+ONbGXX7/PiSA/3Nz8dXzBTryvlUSF6Pphc4PyMA52nIU3fkrb/Ww
	 UvqqLDQ5YckYw6iVxDqIOtrPcdMazhjdLx9NMWmj24EoMOLCn1eLGa16+7nAvBpC5sRXz
	 2U7QYgljtLH4u+9sZsrRXfdQ4f0MtUK89Pebc3i8fTNHTQvlF6Ndpclgqzed1nTJsg/+f
	 F9YFWb3q8h1C9YNBkXAoWlPowEBuG90TE/+WkUZEQ/N08eQZaGVUzOHSG58LK2Yf8QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315156;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=eKbwwHY3FZxnSrp6cxDXpVBy8jDsomZMYquJ5ZK8PaQ=;
	b=YBEVEpvv5rzEbQO0DPjLFrqn5FtbJDM+xd+XAZ8N3/zx88Iao9meEvjEJzYDJMr1De8B
	 DhPb5GnESy/U3YTk69BUFN2i1N9gE/QLScMXc+kY+AS6beJ6sOPgYk8P9epu4NKtUO6ya
	 SXPp75QWNhlz4DAHkMlj1g1fX+APzJFIHzToPsXGEPTDAdsNuN0Yk/QpoX+Y7t8p22DCD
	 2DWLX4n640XzHFfvSofSlYbOqLdbvZDKXFRUht0Q/a3+Hg5jF2V6iXbt3d4n54CBtJUL3
	 l+WiV9RbKkLq8eSXKLR4XGC6YxrNltKtNKgB7yng5qrJ5SR/Ajw/MYOANnAF3D47G4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YThbrZzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3BB606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YThbrZzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8074C1F00929
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796315155;
	bh=eKbwwHY3FZxnSrp6cxDXpVBy8jDsomZMYquJ5ZK8PaQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YThbrZzyJrf2wxemihUeJp/sh/iOpKDaD8D8GlDaNDJJyokV1Sm8geLr5uZrcbskD
	 mjKZTIg50M4pap2lzHKp/2zx4zJSM87r9cxdj9lr8u0T+l7DYK67G1/VrajMtq54Jl
	 UwXPjjIFsz3OmZCgxS5gNq+zXQ7AwTtat/dDqKf8xSiwK/oetiwsGtyvHxVwPmy8hf
	 znOsgdni5A3vKDPCkZeXaKiP8NDPqV1X8/oGdNYzHEHHuR2euiMg2SJ8DDaz3wbGfk
	 QIdYbU3f+EH3zcwNoZqn/fPQFT1R1KO6a5396O9brBOHl2inmmiqdeZZStrUcDOu+h
	 kLUeTHZ6FR/MA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso1147166b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsM+F+z74HAlhA1J9GZW0mhL9ikZJKC5q4FPOIn91EirtK8fjjyBRNHHPN+2uQkT6rcQEsO/VEUkLiR6s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fz609BuRx17kQfPm0ZpRaRsqo+66inEC5BSOUlGlMoRlg1ZPi
	1NYGn0XAdgcLE0i2mm3fHabewqXICsQkYc7WLMjb2/kKJAQN9EsQwaFfHI36usD+US0AbeVSe2I
	aszNgMFbOiRE1Paew2vLs3kES9Zn6ac4=
X-Received: by 2002:a17:906:383:b0:c46:8b51:c17c with SMTP id
 a640c23a62f3a-c513a5ea73dmr2511066966b.17.1796315154440; Thu, 03 Dec 2026
 08:25:54 -0800 (PST)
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
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
In-Reply-To: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:25:42 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
X-Gm-Features: Aa3M54oS64hRiIQUeon5R74DfJONNRAVxfN5Wm02OqdcoD4nsS28cNbJTLh9np0
Message-ID: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Chris Li <chrisl@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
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

> > Thanks for checking and raising the swapoff case, that is a good
> > point. I am thinking zswap writeback can just add a reference count to
> > the swap entry for the writeback and release it when done. That
> > ensures the swap entry will not be freed during writeback. Then most
> > of the races you mention for swap entry shouldn't need special
> > handling.  Swap off is different, draining the page table is not going
> > to free those swap count own by the write back. Because swapoff is
> > very slow and writeback is very fast in comparison. Mark the swap
> > device as not in use then wait for outstanding writes to complete
> > before trying to unmap the swap entry, we should be good? Can you
> > check on that?
>
> I prototyped your approach with my favourite llm to see what it takes,
> and three things stand out:
>
> - the zswap entry has to stay until the write completes, so every
> writeback now holds both the compressed and the decompressed data at
> the same time. Since writeback is called under memory pressure, this
> is to me the major negative point.
> - struct zswap_entry needs a refcount (a racing swapin must not
> decompress from an entry the completion frees) which makes the struct
> grows from 48 to 56 bytes

Increasing the size of zswap_entry has to have a *very* strong reason
behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
the compressed pool, which could be gigabytes of memory on a large
host.
