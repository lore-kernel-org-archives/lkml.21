Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055352;
	b=ihBtObOlncYs9vkPUJPlgwsBNSmR8PVP3U/TNpq9WfjHA7QFdycEBpNQfBculzZ12dap
	 d13TahvHMQjuiy9F3ydf92GvN2HQ7vmdG0M01glsN0orFcdHZ/qul77ePXQdKvZnm1hXW
	 o26vDuFOPQ3YJ79hbB8rf2PCEO7OsZwIHu4w52aao3ggsZDo+8jAGjj1miXyVKbrGbvTY
	 CcIqh10iGOWOwaH2iMYbWJtrps07vFjfelLTFV9d9ZI+tFYp5XpKCHCkkS5lY1/5av3XY
	 x+tB/tKSgk6Ev5vc732da/BzRUG+gaDbTe0hPz1Nj68KBWmi5p86q4ub4ZCYsuButrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055352;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	b=GBTuIJZ6UMwh+yqb7xlmgeystx1IrN0rTbrPc8mnxcCdksyu4Fwfi42AcB74Y5tVJpio
	 c6F8HkhAxcge6wBG2twl/jgKqBhfbZ+lFWxc3ISF5l8V6zQCw+3vyfwBS6UbHizKiPewG
	 Jl2M4nqxi+gGK7gKIOia3WC2zUu8bOV/lDZLJ55AX0Pga3Hy0IjhHNUdmRFfcVWZfCtID
	 fbc59DpjkkZgj77v0MR7AAlQMdgw4eCoEEuIBXf1nNWdPsuJNQRwiZtb+NM53/GR42/bo
	 Jo1EEJEaYwrgJBpx+NpAVabpIuqHxIKcykR7qx4cNMxOOoUoOJIEl61Dcotsryf20+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvpP699p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F697606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvpP699p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6D601F00939
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055351;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KvpP699pb478bmhHLMD+LeCzztt+5nPGUOgGgZtH1uPXjF1LnA2PkY/+0uhTXsl4x
	 +Z9t+ZuKhKXWgbMo2gknIGsjvlpA+3DQvZewQkV9B0I9G0II9sMPSDGjCFQkRNUicb
	 aBr+UtfXQmGRH4OOpuNg3xPIM80fh7lhu70vSkQX3HFFXFg4B+gTl4JeZIBuTMUwC4
	 D9xOQxEKmj+wEyN12VJrYYPmrrMAx4ula2XMow4PNelMlSYkh3kyO3+qxQ8NrcH6pQ
	 h2yrezFSXOKgdha+GiqcEuT+gThLNNU6x1ddWd6/y7Bst/JdcT1CaSIrFOCltrdoqC
	 VGohmp/VFSAWQ==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5133831027so1484178866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHU3H1NP4joq3m/50yuB+QZCXClgmAKCvHS5rFqKWwLNdP1uVwHF02inlezWx6Ahl39cp/sseyu1PrLM90=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RJUJriXtqhBHYp72v1+H1dH4mquhmrfTeKoK2a0DmrUXAs5pm
	CiUpzj3TSwNhUwD2XVawms1xdt4dmGHJK+9Xkj72GbS0zKDhJnal/STOpR06/I641ZO1X5peXjG
	Csvea64iDNA5FSsAMIaYX7xVGIEnrN8xWzf3sbLX45g==
X-Received: by 2002:a17:906:cb83:b0:c46:645f:cedc with SMTP id
 a640c23a62f3a-c513aada3bcmr2146930266b.46.1796055350646; Mon, 30 Nov 2026
 08:15:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:15:38 -0800
X-Gmail-Original-Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
X-Gm-Features: Aa3M54olEE8-c7mW1si96jVBgzN32bXsF8TAE6WhxAOUbmfkK5535YfoIg8loxc
Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
Subject: Re: [PATCH v5 16/19] mm/swap: reuse per-CPU queue readers across
 priority changes
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:20=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Inserting a new priority allocates a replacement per-CPU reader array
> even when earlier ring removal left enough storage. An unnecessary
> allocation can add swapon work or fail despite sufficient capacity.

Yes I noticed that problem as well. I am not a big fan of the always
allocate when change topology.

>
> Track the installed reader capacity and retain its high-water mark
> until the queue becomes empty. Reuse existing storage when the new ring
> fits, initializing every valid ring index for the new topology. Prepare
> larger storage outside the writer only when growth is required and
> recheck capacity under the writer before publishing.
>
> Preserve the existing prepare/install ownership and failure rollback
> protocol. Device removal continues to avoid per-CPU shrinking allocation
> under the writer.

I did not review this patch very deeply mostly due to considering an
alternative approach to simplify the current swap queue that does not
involve dynamic allocation of swap queue structures.

I will discuss that idea later. If that works, this patch will most
likely change a lot.

Chris

>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 28 ++++++++++++++++++----------
>  1 file changed, 18 insertions(+), 10 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 7d932035c961..0c4452fa53ae 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -201,6 +201,8 @@ struct swap_queue_cursor {
>  };
>
>  static __percpu struct swap_queue_reader *swap_queue_readers;
> +/* Keep the high-water capacity until the last priority ring is removed.=
 */
> +static unsigned int swap_queue_readers_capacity;
>
>  static inline bool swap_device_masked(struct swap_info_struct *si)
>  {
> @@ -240,7 +242,7 @@ static bool swap_queue_needs_readers(int prio)
>                         return false;
>         }
>
> -       return true;
> +       return swap_queue_len >=3D swap_queue_readers_capacity;
>  }
>
>  /*
> @@ -288,13 +290,15 @@ static void swap_queue_reset_readers(void)
>         }
>  }
>
> -static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers)
> +static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers,
> +                                      unsigned int capacity)
>  {
>         int cpu;
>
>         lockdep_assert_held_write(&swapon_rwsem);
>         free_percpu(swap_queue_readers);
>         swap_queue_readers =3D readers;
> +       swap_queue_readers_capacity =3D capacity;
>         if (!readers)
>                 return;
>
> @@ -430,7 +434,8 @@ static int swap_queue_add(struct swap_info_struct *si=
,
>         }
>
>         /* No ring at this priority: insert a new one at pos. */
> -       if (!*readers || nr_readers <=3D swap_queue_len)
> +       if (swap_queue_len >=3D swap_queue_readers_capacity &&
> +           (!*readers || nr_readers <=3D swap_queue_len))
>                 goto failed;
>         new_queue =3D kmalloc_array(swap_queue_len + 1, sizeof(*swap_queu=
e), gfp);
>         if (!new_queue)
> @@ -458,8 +463,12 @@ static int swap_queue_add(struct swap_info_struct *s=
i,
>         memalloc_noreclaim_restore(noreclaim_flag);
>         kfree(old_queue);
>
> -       swap_queue_install_readers(*readers);
> -       *readers =3D NULL;
> +       if (swap_queue_len > swap_queue_readers_capacity) {
> +               swap_queue_install_readers(*readers, nr_readers);
> +               *readers =3D NULL;
> +       } else {
> +               swap_queue_reset_readers();
> +       }
>         return 0;
>
>  add_to_ring:
> @@ -502,10 +511,9 @@ static void swap_queue_del(struct swap_info_struct *=
si)
>         }
>
>         /*
> -        * Shrinking the small topology arrays is optional. Keep reader s=
torage
> -        * until a new priority is inserted or the queue is empty: per-CP=
U
> -        * allocation must not run under this writer's noreclaim scope, w=
hich
> -        * can grant backing pages reserve access.
> +        * Shrinking the small topology arrays is optional. Keep reader c=
apacity
> +        * until the queue is empty: per-CPU allocation must not run unde=
r this
> +        * writer's noreclaim scope, which can grant backing pages reserv=
e access.
>          */
>         gfp =3D GFP_NOIO | __GFP_HIGH | __GFP_NOMEMALLOC;
>         noreclaim_flag =3D memalloc_noreclaim_save();
> @@ -548,7 +556,7 @@ static void swap_queue_del(struct swap_info_struct *s=
i)
>                         swap_queue =3D NULL;
>                 }
>                 if (!swap_queue_len)
> -                       swap_queue_install_readers(NULL);
> +                       swap_queue_install_readers(NULL, 0);
>         }
>         spin_unlock(&swap_queue_update_lock);
>
