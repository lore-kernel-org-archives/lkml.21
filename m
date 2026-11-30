Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042072;
	b=MX6BeT6S8naAiwjYmjvMDujr23q4gPOihpZ3f3Yo51cztpRq0iwic+pKdYSWzJnRFfnl
	 P+w1poXf18BFraM1o5CSnypZClGBR0ZM2jYP9qtepz9I1bsLkF1UN6PxghyXj2dgSbAEr
	 iTRR4KiHZ+99rLNVnnRLNyVnNE1Oo8frL9IBHuM5P3eQT45/bQ8xebUlxNCqu9u4nK9jS
	 gXy+U2MEfb7VDNPLSGGDNpbLMhY0FUmGZrdrelHedNVlmap2MKN+6rJsaXLMbnZ6sJoQk
	 tAzWmMzJZ4bjFbi5beudsE59GZnI/196nfdQmn/HSSDA9o119ZByv3xCd0RbBZDStFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
	b=UEvewi0PjbF4QKxonsrFo8rA5PwJEp9P7epQXH5Di/oVXoUXkFoaYeuZoSl4xYPVX/3E
	 SVkJhU2GQIbbuYtKRXETMu5kBvKu3Cqv8C8dlrivo2Rv7dU9Ut+V5C6/ZCIpJtqn0FrA8
	 Kzv2ALZtl36syBuUKSkDjp+8WTDdGqZw8AQxfMaQdD9NrH0GB9sqNaJ/R+grJt/t6X4BZ
	 o1Siax/spe6sS0cXTdgGnqTDSCRqQtIlQ+xQ3j+jbGxuL8kmdEbl7AVzi3zuxH4S0MBUG
	 Wk+X5PciSW5QkHwcdotvsmfAxip0Oq3bnGA1gOxRMlf2XCUfrf4XHSCodfv0S7hBOZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPCiVpKO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB39606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB39606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPCiVpKO
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so88918015e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:34:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042071; cv=none;
        d=google.com; s=arc-20260327;
        b=LXBmO6PukE4+CtNkJn4XG21WgQnmS9tFyV88vVf8JPqcfOgcpybPSYHnrM6Ur4svQ6
         uHFudwERnSq1PveP+i0h1xbGEHqUMdRoJTS2Pz+ePQXAy/bd3A6PQrpyFGljJxuC2vP2
         paKRzetVFDEu+YaxgBBChS9hV4pLZhTpZjcxVCH3oJtDgQ+Rqs8Y54d+h50iyP5zn+cT
         Mcv37icfCjxnJ6QfsvHyY0lxBf2/aWX3iBucvIhill/qzmv+NVOtBOP2+L5XnJONeWCN
         nwCwtGwuYUJWhgwnTpoLwFG2/z5VwrkG68m1wKcc7P8UMMtlllliRw6TzxfiDNr53YhG
         Fz/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        fh=POcP9tEgbAUy+O1c2ZCqy7LqDrJ+odBlm/INYVAXYJM=;
        b=hCW80IpboG7peqbGB3i/2jjvmL5XZKQWYGXrgb28ajxhO/FVt4qpZEXrkdRZXseTL2
         2ShOpqV50BqSwQndfa/mLMoKpJVz9CGHpxGUIBTkiKmggdaCPtrE/wKDmo3xSfKF5ICf
         Q41AF7MV/avPClXCnEdwPAKldDi9TfEuM59fHdM8lDvKIWCZVsj+l30sE7HAGSnAfAD2
         SXW7qDeYcByjhhk+FYqh6ZtriLKI5/bitkDpTIBPZgiDEBVxW5p3vn3MyYRqJqremtRJ
         rmn2iLiE+LLocTQwbb9Fu1NX5YQvUT+ANJd0dVlFP0sOgcX4QAJBcUTm9gOZZzPgbBVb
         0NFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796042071; x=1796646871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=CPCiVpKOTYV9W/YOepRFDWAMV//w8JBovYryUpl9X/b9ZlYl1i5mZll/7LzM7BFL/l
         u58UHGZaf5cVq54sYn+CesFo3IBPFgSrGg24Rwee5cqa3M+yVsvT2pNRHpndQmB4WNM1
         S5QGrkRvA0tnaO5axKUoisSiCz5a0IXJ+wBmjSySUdk3LOE0RFfzd8AEKK/9SedGacbE
         HDzrg4fBHpx4m+HM3lED8s6pvO9ZahQ8tCQ/p5FWbPp2SF37OI/2N++AXSwpUiJRS1w6
         17iB6ekmcvVU6j76KqGFfFy48X0RA9TrK8WyEnepEN4vhec0p+sV4TF4RP9YvvX4b7Yn
         uVJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042071; x=1796646871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsOl4LqrqtYbbt1ycjycxOCQitHRWcCqidNTjXehg10=;
        b=xGhyXAKDoeWsUAEXG4dNONxL1BHilg51I/3F/uqFDpeLVVJ+kDVmqYh1+cn518NhKJ
         eURYQ5Xn5pae47JGE6LeFbr7sqAbeBZyNC8DiiSHPr9J478mFyelAdPOdwLOdQuf0G8e
         kiRjHdMGn3qczxxNQW+Ocyz7cPK7rYQ/LHLA98fZPz5Ff9NCWkMUJG33xJ7ZV5ovIYq5
         YCoODAZZQ9oN1C8ciqW0e3nKy55bmK6yJ/Jtxete8T4NRbYQBszGvUWHhQVsXvXK6RBN
         sBVaCRW5BBs2CsiRTygdus1K8ztEEitkelHjfxRf6frcmTG2FVdxNZQ+6WtWhCkBOSuw
         fBfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7BvDEvMR5m6c5sGQcm1g5p5GzspA98cgL09vA2b/mGPZNYEmAAkdvTV8YFWmK9jTrz2O8oOEfT4M62AU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rzbYTMmvqj4uSTZhN0pev7oUinrzjcSQIRCx8c1yGxvcNhNL2
	Q5xPLRuRM4mXvHgyFaXn+PHwHAXeU1rMk5e9Et3RPCgdqlN1VcflcjQNpnjsx5CXau577Moaa/4
	ozUhcHqF0XsQvhn4msAsXR9pO0Md0Pyg=
X-Gm-Gg: AZFdTZdCkFqZP3dC5vaXKc5zuO1Q5xtQpAX3Rw0iUr9HzuF+8CAbsgMNWMrX4F+UgG1
	in60P83Pr3Lcba8GcaoPBkEUxwSI/WenFgULBCJ1qiaJ7Uxyvg4feEh0curGnCecyQ3by1XnfHE
	595Iipwipmg+X4KhOUN7g0g+5J3UXGSrKrNTcKElIdBV9kQCvX4junyEGJPDxjeH9nL9wV7wdIs
	ipT0dCPvr4i11mTc02zpUywLIlyRL7oBvzmKnT/iCe67XOeCcpssEmzjqpgWBQHXsQ4dFf1myKw
	tZe1D/4jIlMK8oD7V4BKKC7VgMOHTGlPfVNEZZBFuRIgKmkUQUBpyeiB3RefHW6J+qVTJmcZHOR
	NjajYwxt41WhY/LwnRVe7hXps8FEsRp83ySXYKCYig0gognSaCAGOy6mu8/rlcI69IFWGxuUGFt
	LOVbTxhCf6hrkpVNhd8abgbqCPRLNrNQ+oOrWzy7CGzJX7a1qr+2CEnn0UuvcGMfYBB1mlh+cdL
	Nw=
X-Received: by 2002:a05:600c:64c6:b0:4bb:6a75:d04f with SMTP id
 5b1f17b1804b1-4bb88807d96mr638718205e9.8.1796042070524; Mon, 30 Nov 2026
 04:34:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com> <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
In-Reply-To: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:34:18 -0700
X-Gm-Features: Aa3M54pOHMEaPFNi87v3n-LiMcjQpIuVhpYY_iveN19JBgbfKo2MvBtAr8fQgrw
Message-ID: <CAKEwX=MzMm2sh=PQO29vA-jCE07TPA8-Gv57L4=T5zAykoG45w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:26=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> I think swap sizing is still the wrong interface for this. IMHO, it's
> a crude emulation, with some downsides:

I read that again, and it seems like I'm using limit a bit too
liberally. Let me clarify a bit:

>
> Say the desired logical memory limit is 4GB. We have 2GB of physical
> memory limit, so we emulate that by setting swap size to 2GB. Now say
> I have a hot file cache of 1GB, and 3GB of cold anon. That should be
> allowed, but you'd thrash prematurely or OOM because you can only
> offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
> 1GB of file cache does not fit in that 2GB limit. If we can just

limit here being physical memory capacity of the VM.

> compressed a bit more all would be good, but this requires knowing
> apriori compression ratio to properly set this limit right.

limit here being the swapfile size.
