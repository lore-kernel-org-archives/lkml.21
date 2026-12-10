Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933601;
	b=sL+8438BjAyF7ryOe1SYha+xHIzlK4fUHpUO1WlPU1crXUSnm8BHY1vdQIWZsmv1+HbH
	 JAeL59clSHQjtpj+6IzHIxeNcH8B8j9jqRxMspI8Q1ZyT3ew4HGd1YE8Ccyx7gwJjQund
	 wtRB1p6xb351KSfwEferaXTd+HLIHXjcf3fsvHhhBr4Y+PfjB6vc+3PQX7e9jIB6Tciw0
	 TP4L3y+JXsGUzPt5TPR8pkjPuKhRdMDg8A19rmcX3zWM3FfaBzZMSZgCX9paL1LT5GU0w
	 jHSR6uPg5qgZjqMuDvaQpY0AlZ6Z8xyh9uRO0y/9Ic6rnMiMy8G4MH++YLn6BO+EXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933601;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=10rjZT6rlDQWkepOOT3huA0WNQ1S2H5+ZIOvN+ycBWw=;
	b=HwRFsbWaWP3QW0Qltdzo0P/MvlsbP8Zs9s4Nw0oOe4rbsn6vYeCSSefV+Y3zzSoU+d78
	 RO/2J14qZ8EAS9iiQaB3QeweP9CORx3PbHA1TLifbFbA6tTlXH7zUlKRVS/oyYjv46UsK
	 U14RNMZrGP7L5lXUahO9OiCCWIAiPgCBoiqc8Bpc/XnzT2ON0GUfxzTccLo7VyCWu6KZp
	 4gIf3pQPheA2e5fbf0YpFs3Pp61kDx7JM9091RSxYgtGQVRoRzOyLCUHczf3MTZELkNfB
	 8C5ZPs5IKXHZ66+vlsmbZzjbl1UWnPydhr2EPgRHqlW53SJqBUYeqbQwU50h9cFfRTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csvVKSet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D967606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csvVKSet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2131F00A1C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:13:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933601;
	bh=10rjZT6rlDQWkepOOT3huA0WNQ1S2H5+ZIOvN+ycBWw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=csvVKSet0zP3cuFubEV98teAx1E/aVaHoosykg8Z5Xc0OAfopwyZglqOEGdAkEtqW
	 HqHUlpRnG+BjqiTdIqRvrs3URD4BddwARhd6Cno1akXzjeSYVf1GSiOQIyJHU40dQu
	 MUOAz2rqLas2IJfC1Yh+aoU54vZkkF6+8Jj6sWBKikaOwYSFbvohaHOXDW398z+vAt
	 ypvtofloqrjJxO0edl4dZEIbZheH5pjQj4Dl9JWRs8A+hdD9Bx7gvdvX4XZAcyYHxg
	 fAAVsxi61NNDOR3MG/nihghLG7BH0ITyw0oP72s72yobhR8ZNl3YnZIKZS+w5eRtE1
	 pprTKkb910ZXw==
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91c847584b8so2292316d6.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:13:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElztfYAgnjbVknL2/0x+pQZ2V2QOt/rEXeGm87sWfU39lwgCSTT7aSvyHhOcujdo9qgzHMRRzimxmW3BU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv84ME5i/lY6B3XGu9dh/43q6ahrLeCpYoyppjtwUNqwun1sQY
	NvCUnNJ5RmLAC6Lte6tRT1hcSsLAyW72sVYUy1K9GayLUprm5P9JaAdy6Oh8Rt0ocaiTsB5BUvb
	n5pDUd0SL0XBcCcohJhHk5eYC8viXrDE=
X-Received: by 2002:a05:6214:226b:b0:91e:85d8:f3ee with SMTP id
 6a1803df08f44-923e49b8942mr3360336d6.3.1796933600462; Thu, 10 Dec 2026
 12:13:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 04:13:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yMKkMopFsKSZH6udT+pmX8XsNVD9qoEO9TrvfP7=hKLA@mail.gmail.com>
X-Gm-Features: Aa3M54qQSG4_A9dxOsYnbT3l86Rf21ksN3bE_VOU0Y7KEXYMl1t49W4h7SyXejk
Message-ID: <CAGsJ_4yMKkMopFsKSZH6udT+pmX8XsNVD9qoEO9TrvfP7=hKLA@mail.gmail.com>
Subject: Re: [PATCH 0/3] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> This series fixes premature OOM kills in lru_gen_age_node() when
> min_ttl_ms is enabled, following the discussion with Barry Song and
> Bo Zhang [1].

[...]

> Xiang Liu (3):
>   mm/mglru: skip lru_gen_age_node() during boosted reclaim
>   mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
>   mm/mglru: clean up redundant set_initial_priority() and max_zone

Thanks for working on this! I noticed there is already a bug
report on Sashiko:

https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0

It's nice to see you addressing it here and helping share the workload.

I guess we could also add Reported-by and Closes tags for
the corresponding Sashiko bug report in v2?

Thanks
Barry
