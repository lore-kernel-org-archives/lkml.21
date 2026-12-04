Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410730;
	b=UI1IL/7ZpGV48xPiSFyOIJ024y2gAv/lQiWA0/tjHdroMKk43eWYzCGKM2MDbPmcHG6B
	 Ci7hLAa0Nn78abkrraiLEd4RnSeOvBVnwsE2bgHWq4BhChhcCsNArmK5+Xc339Y3BDhxb
	 lGx1a+3UQOVvbxCdW3kpc0OGd61aPWdxWK0bQRVjU+AFaknjUg87AN7TxkZvVcOxL0Ein
	 vqFGeyIgVm2Y9NEjXINPn9KaWIzgZpcvkay0cZiQFh4GlAvBeIA0wmprVKYG7n04no2cn
	 Yu6EfVTgaUR7OjW6tab4puAIgDQsLKHtJSVCY+E2wInJlADdGNOYonI/g/8byPbHd1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
	b=dD7Er/sL0+oOhjWujnPr+msceY5xaIoir0uSdfGwm8D/KKi1JQ5oNm8KCrznzCf4y+QK
	 B5gLvqFss4yJt7oeHeXVQHkk4Cu+oKJ3FuWToIf7HZ/nT1rv8zX2DO4dt+C465E7b8JaJ
	 wffHJCxQyxOnYOEfn9AmoxmOKFyJV6Eis9YXnTMBW8JGK+YEwrsRRGxd1/hLx+MCdDCFo
	 GD6tLPZBXYDfzRuikkl8m7sPkOTRvKBxuxUJeagxoJEdNWCUrWfuqq3awWDQS0l7GNg7l
	 u9C1vW8ebliPG/bPduUqbceYeBpVjsP20Tz89Wia4cV8EAFGh25o1KEGW5HooF3OU8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHu4RX15;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E3B5606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E3B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHu4RX15
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso571370f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410729; cv=none;
        d=google.com; s=arc-20260327;
        b=BRZOID7nWvKyWh72km/UM2lM/b0HxoyxXme3vhHN7UnqDudr+XQmPEV8XBt4YSU+fj
         ujXH0ag8So++Sa5YvnBlcZda1W2O//NxBC8ou7kdvlw3+O5fFh5xnw7fWEAhtsWBjyWs
         ZEXHbfUhIkdDvOItRdwlEZGtXtUDkRqBz18QwjRjL+cbnx3nj4wzxSQdprlGgKxplnNl
         giQgfOQzb8VubAVUPQ+/S9+RYivuJiYwMpVZdHRUjGbhOfXtezSdVNlNbWm8Q5eS2pfZ
         jUK6Fn+MNHT9a6mkQ2nb2+ieC4UZutCtnABL3t1Ue4p1D5iDNImPyviSUApgEzs+9qIh
         TWeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        fh=0xrxv09EgnkzFU4va/jXT+AyYV3UarFyOemJK5pi/Zc=;
        b=o+NfvVtUoALRWWGYomjE+oCiz00kSDDR9qGfK1Ynj/28LsiYqh+P5q53sYtVM5gOlR
         XU/ZsIjKZLzdpdevCpdoFJ2bmRt2P5+ak8d5WephKbHbq4CWykGVvwTKUYLZpPRqwVZ7
         TTz8Vj0elxkATDJmgnbLwnapP2OSzCEkBCNk7/t2vOihsIx311wQac21VZhNo6UQ2uWU
         JisyGxcOIhj+/KLrwVePxno1jDKQTIs/RCeecSWOQ4FsHWQAaexN+gDJIX9ny9f2Iwqy
         8+y6krycXBpbCYaii+jcueEZt6uQcTxV/l83xakO9p9I2iGyzq9wYitg3Qz2aSecWIbm
         0CMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410729; x=1797015529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=UHu4RX15s6wmBPcKMzv9PVQBnFtY53BToOdGGGQPSyPzBHJ5lKN+1e+CTfJUICTKh9
         c+m3wVBxpgYyz8ykNzO2Hnwo76HyigiGMJRJJodR2YzIG3FIv1pBFydEAXfcgNrfXfRZ
         i7P/+gCs+Nl7dbeshl+6TxV4ltC3RQ/8t/1LSSm8qrly0EXu7NxME3BjzHdBdoS0jY/o
         8SZPAjCCEhCocQBRPIUXYxBfjs3cXdCGa+znzM7HoYHYf6J6UDnssRvaJJcJ2hcRi1lf
         wJXZPeBztJVdbs1mFQS25p3ub1HPXeaHbLBS/UyDOaqR/WH2Sc1vnjUvdynM1pH+Xb2J
         m5fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410729; x=1797015529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2sXwCbVw2VUr4QtThVYwLqYzDCOf+crshh3KnN+qzLI=;
        b=nbVzahdko6FrryxsRtH6eDRGytguxNg0ueknGcT0VEeZPplMlo4uGrqfxn/LkoTSCB
         M/wrslHjKk3zFenIWndoKFTXXN7KNCxtEC4qS36dXGK/LpETpuy8s0K8usmbq8E0cl9q
         2rtPJw+8wCr5LH5k1ps0LoMqfsJI0sQ0rKfKsYl35Zc/fiPdNSbOcZOBn44b3/9ZNVxS
         TY/0isBtLcTpTW8Q2yXAhRPtsZOj/LiF46VYblTQQ7UR9RtkLp5RQOUXLF5DzcQhFjg7
         k2qWdKDm/HI0qJn5RX4vI/HwJMu4LWvXJaiSi+kwROocyX+eBa2dvCcfuTbvjsPs4DTi
         gLYw==
X-Forwarded-Encrypted: i=1; AL+hErGIJ5bs47/hCoFadHl6U0UQn56E/LaKUcq11DaaPltwc+slm3nDeAT3SplNE+VFxf8NW1aLN8BMXeuNa5E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LuO8tjrHpIewMH+j/C88Atwq3nRzy4aVTEnHQ1dEUwUJDe7A7
	jdUceMUhFfVAi0FXVXiLk1I2uzXVR6Abm/BXoLuNJ5ACwiQWVR98+2sbaKFnMsgCD4qpuUNw+qS
	K07ddQhS8xSWd4B08eTGlig8ZtNTE/X4=
X-Gm-Gg: AZFdTZdBZm5VQagtvAXKPnBLtG1FVLUBEOV/U/jePorc0/4oI+a23jExlMjxwLA2emW
	mmXv+GYJacHmpqUZ4gfLo892iBlf9r66hNLFNRlezfNlKM8JmTTGtkg0U0LQJKmzvr9fPO54TX5
	J6g6NqBDndflCLsXV5xGlnlJ6JK5iVstYTlAVUMMkabsIEL+3WJEeVnZY1B+ZKSIXpYRamCWAcD
	TlzK72SOHFJn8VqAk6Zn99mnTkEa693S3x3gcJUsvExXNNbgZiPJO3UsEYC2mVi9isD6iS3KM8I
	2g8eRo+8vil6vqEFaBnN8hRrTtIuCKYTAB6JE6gdBN4YkF6MjVQ7JXLBypDdmOc6LSsF8/f3r/M
	Zj6XlKw0LM/9jhzRqLs4+yRlgtLctKU4boUTdXvturt5v1K6Nr9woiiqLFCDR0Mc6HRhA9vEJ8i
	SpURolGhpwImV2koO6EZbj+VayvPG0tou0o5mT1ecp3zOelxwlimdVpC9h+NEPVPea05CSFw==
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bbeb8eb2a0mr40824925e9.26.1796410728634; Fri, 04 Dec 2026
 10:58:48 -0800 (PST)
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
 <awfLp4H_pyefSM5v@fedora> <CAKEwX=O2d4KKzvmReuv3x4TPX+NGSN4WUmuWY-OtANse+=sNVg@mail.gmail.com>
 <CAMgjq7AAQT25Xmdua_+HjgwsAOJifaZj4PmhMBeeRmqPF+ODtw@mail.gmail.com>
 <CACePvbUZ=FqqMaomj7LK-7SMtPQDTw7hVJg_prtcBi3X+QfK8A@mail.gmail.com> <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
In-Reply-To: <CACePvbUtbMyqvVtTa4AdyiTqHfSUekv1FzHOAKPaEDh6v-B4Lw@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Fri, 4 Dec 2026 11:58:36 -0700
X-Gm-Features: Aa3M54qfCr_sJpgpZG_YqrITQ0MLcPnEwAMj3KwKmEMtpiOefzieuqkWlWrkZmg
Message-ID: <CAKEwX=MK-YxFNhmTB2j=LtKq+DLyPiMpPvAjTD2YBAAnYsaw3w@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Chris Li <chrisl@kernel.org>
Cc: Kairui Song <ryncsn@gmail.com>, Luka Bai <lukafocus@icloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Barry Song <baohua@kernel.org>, 
	YoungJun Park <youngjun.park@lge.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	"Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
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

On Wed, Dec 2, 2026 at 5:47=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
>
> First of all, I want to apologize for the spamming created by the
> repeated event invite. Bad idea. Never again.
>
> For tomorrow's discussion agenda:
>
> Chris & Kairui: SEE principle:
> 1) Simple: Keep things as simple as possible
> 2) Enablement: Enable and serve more real-world use cases.
> 3) Efficient: If everything else is equal, faster execution and lower
> memory usage are better.

Hi folks, thanks for showing up yesterday, and thanks Chris for hosting.

Regarding our resolution yesterday to come up with a list of core
usecases and feature - I'll reach out to Baoquan to see if we can
build a consensus on the core set of features first, or at least the
non-controversial ones :)

I think my earlier proposal (the phase I stuff, which contains no
design or implementation enforcement) is a good starting point for a
core list of feature:

>     - Decoupled zswap: Let zswap operate without reserving disk swap
> for every virtual entry.

(or decoupled backend, more generally).

>     - Physical backing and writeback: Keep disk swap available as a
> backend, including when zswap cannot store a page or an entry needs
> writeback.
>     - Charging: Retain memsw charging for virtual entries; keep
> virtual-slot usage out of memory.swap.max. Actual physical swap usage
> keeps its resource charging.
>     - Usage counter: Expose vswap usage so users can monitor
> virtual-space consumption separately from physical swap usage.
> Essentially this gives you a method to estimate the logical footprint
> (memory.current - swapcached + vswap).
