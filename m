Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362887;
	b=gQ5w+0+wPddzGHzrMWZoONkGi3sPWihxXEqnLh57Lsw9xXyJ3UA2V+UM7cqjhSxSExJ9
	 RWmXi098G9WsP9qhMqqsvypQX2lsaCRVCfDSPwkFNAK5nMIrPJAABcVKbxkjNAjgrm3Yj
	 2htzavY/9/qxXCTtpG6Fnc1CiQE/JBIqh9vjxxPZYIHjtfyyaw39nkTpwzGvMgv/0gaT2
	 HGpknwdZTMv+q0vXj6xjY3EIgAu6ZTMisWsAHjTG3K7WIWvPgZwhke9cZOWoJDAUOQspn
	 FkO8wOS87W/pRZbMLl0a3Qo4qljCT/Z61po8cCJakMJj1YfgWJdxWJsKa6naSSFJbGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362887;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5w4em1g2QkDtGPU1odBrN9kWKHuaUwzz7wmmvLo3wik=;
	b=u82/ba/MOGya5Jc+EkNMCHFtAE3yGjcdEFRlgUaEfZToi0xGrAku1ckNvU1cBiX/0PPa
	 6Kew+K8Yy/g3WcQuworUXTG6aVS9r6/V5WmyfGTffuK+uYHLfvKbJTdyrPaLFIYpsRM+6
	 mrWhVIU/LFiY38f7ShBqMK0JACk0BVvSp8YA+cm7A9d3yZhBCb8aFuq5Lgky5jm8sJ/Lf
	 jxRsH02LzNq77o149W7GkGFkXus/gHvYqotp4NNsF1oOF/H4S/1cw93qBj/6vZLvFSA8I
	 dQ90eaAdDRsareXMktei2nw5j/yQMfap4XhW7ULejggJ5gUUU5E9/TgU9SSoXrZb1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcmbc0cY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFFA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcmbc0cY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58341F01566
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362886;
	bh=5w4em1g2QkDtGPU1odBrN9kWKHuaUwzz7wmmvLo3wik=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lcmbc0cYC00WYK3c9DaKEpqBX3m4U/nfwilMS4uCST20ICHUGKGHipyCAm0QWhbGY
	 zDwnHiP8IWNCcDZQloU2sSFbu1vH1Nc1+JHkKnfHDL/vQ5w3FvQatvhxjKFY6kaymd
	 sKu7Fdn8kzxzpq1Hy1iTbijSVP2IpPHY7qCyGdDZ1WaBfvtVma7TMgexg/h6JloXhg
	 l6BiTl3P0BC0VlbDaGzd4CuUhfQZkUvpPYL8PLwix8WmaXf5MOFGrhBnX1Kq1D5ZMd
	 yvhhrUOUakql4IynsNcZ2zXNIaT/R1hL2lpGPZK2tDUJB7nOUTAFNkTjdnQMTf8lMG
	 zPNOhnSZpLoAA==
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f026820b37so353504e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:28:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2q+Z1HePyB17oQMqnn18mod8LwrZZmZ40nc6q55VsuH9Wexc9YJLASJCnb8vm4Wkj6XWEPUyrdIoGGVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnHqcHY7w1n+SPOTohQ9QuKNoUcrSxVgez4ocg/lThOBJB1AmH
	gtPZnMunlXJnysMYjmb2jChhSoBWvzrCCUlD3qKznfgx1aLBv8axJKZyEoqEqyOM+jS4Y13omxt
	MoRvdt8VmXcl3n9nQfeUIQLYsjTK80/w=
X-Received: by 2002:a05:6123:552:10b0:5f0:35c:60ff with SMTP id
 71dfb90a1353d-5f1ab6d7f8bmr477039e0c.22.1797362886033; Tue, 15 Dec 2026
 11:28:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215131554.799168-1-liuxiang.277@bytedance.com> <20261215131554.799168-4-liuxiang.277@bytedance.com>
In-Reply-To: <20261215131554.799168-4-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 03:27:54 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wM2_LYpdJXnJNvpvnAk9i_wiVUSAd8aLwrYLLU0fufcw@mail.gmail.com>
X-Gm-Features: Aa3M54rXZdPl3SLvHrx-J8hX5OU0sOX-91v4GzZkDNsGjVdgmQN3qf4H4cmWprU
Message-ID: <CAGsJ_4wM2_LYpdJXnJNvpvnAk9i_wiVUSAd8aLwrYLLU0fufcw@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] mm/mglru: cap priority in lruvec_is_reclaimable()
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 9:17=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> lruvec_is_reclaimable() currently evaluates lruvec_is_sizable() using
> total >> sc->priority.  On the first pass, sc->priority is DEF_PRIORITY
> (12), which requires a single memcg to hold at least 4,096 evictable
> pages (16 MiB with 4 KiB pages) to be considered sizable.
>
> While per-memcg (total >> sc->priority) works progressively in
> shrink_one() -- skipping small memcgs first and scanning them later as
> balance_pgdat() lowers sc->priority -- reusing it at DEF_PRIORITY in
> lru_gen_age_node() turns it into an irreversible first-pass OOM gate.
> On a system with many small memcgs (for example, 100 memcgs each
> holding fewer than 16 MiB of expired cold page cache), every memcg
> fails lruvec_is_sizable() on the first pass and kswapd triggers a
> premature OOM even though hundreds of megabytes of expired cache are
> available to reclaim.
>
> Pass an explicit priority parameter to lruvec_is_sizable(), and cap it
> in lruvec_is_reclaimable() at DEF_PRIORITY / 2 (6, matching the lower
> bound of set_initial_priority()).  This provides three benefits while
> preserving the existing loose min_ttl semantics:
>
> - For sc->priority in [DEF_PRIORITY / 2, DEF_PRIORITY], each memcg only
>   needs at least 64 evictable pages (256 KiB) to defer OOM, avoiding
>   premature OOM across many small memcgs without being affected by
>   set_initial_priority().
> - Empty memcgs (whose timestamps are never aged) and tiny idle system
>   cgroups (< 256 KiB) still evaluate to 0 and cannot aggregate to
>   suppress min_ttl OOM while shrink_one() does not enforce per-memcg
>   min_ttl.
> - Below DEF_PRIORITY / 2, it continues to track balance_pgdat()'s
>   priority decay down to sc->priority =3D=3D 1, where 1-page residual
>   memcgs still evaluate to 1 >> 1 =3D=3D 0 and cannot permanently suppres=
s
>   OOM.
>
> Verified in a 512 MiB QEMU VM with MGLRU enabled:
> - Many small memcgs (72 prefilled + up to 176 total memcgs, <=3D 4 MiB
>   clean ext4 file cache each, min_ttl_ms=3D1000): baseline OOM-killed the
>   reader at group 110 (oom_kill=3D1), while patched completed all 176
>   groups and reclaimed 62,150 pages via kswapd (oom_kill=3D0).
> - Protected memcg (one memcg holding 160 MiB of expired file cache below
>   memory.min=3D220M, alongside an unprotected young pressure memcg,
>   min_ttl_ms=3D20000): kswapd OOM-killed the unprotected memcg while
>   keeping the 160 MiB protected cache completely intact.
> - 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
>   each -- 70 pages total >=3D MIN_LRU_BATCH, each below the 64-page
>   per-memcg floor -- alongside a young pressure memcg allocating anon
>   memory, min_ttl_ms=3D10000): kswapd still triggered OOM on the young
>   pressure memcg, confirming 1-page and sub-256 KiB expired memcgs
>   cannot aggregate to suppress min_ttl OOM.
> - Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
>   or 20 empty expired memcgs, alongside a young pressure memcg,
>   min_ttl_ms=3D10000): kswapd triggered OOM as expected.
>
> Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard"=
)
> Reported-by: Barry Song <baohua@kernel.org>
> Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.or=
g
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d44=
1a0
> Suggested-by: Barry Song <baohua@kernel.org>
> Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.=
277@bytedance.com/
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

Feel free to squash patch 2/3 into this one and address the nit
below. Once that's done, feel free to add:

Acked-by: Barry Song <baohua@kernel.org>

>  static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control=
 *sc,
> -               int max_zone)
> +                             int max_zone, int priority)

Nit: no need for an extra tab here.

Thanks,
Barry
