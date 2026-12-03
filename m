Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796274644;
	b=5cTMIvy+pv49JK5dtnJcWXUsZfcIwcsIyGe3JhY9tmAzqijbWjQDYnBrYjaE3eG+gYw+
	 jTlUNW2NcZw+BP10tWlyCNluojZvVhznXY/fa4uOnVTCxWxAZlsvAmFrA2u/C4XfGc4MG
	 8LCWY3E4Bhzq6jgoidNEDPV988y7IA/J4FyO5GeOq+hsFBgzJeo9zU6rd/Bub+Sunsfsy
	 zqiCMI/RIpg4BeOeOU1MuN5zM/nRME9J6j1UsdzFRsbtsnJO2ZWpvj4ZdVstSyjGDkiF6
	 ZxQQDg+ELhR43TvMALQ3fCtgxPyWX+IH+CfzBXQ71LdaggLcVqh/qX8IkrGyC5SDwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274644;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mzkwPtkM3ZFQOtrMZoXg9QLuo1gXmgSAhVECe9+JRc4=;
	b=0aXtPzzggAIi2ZPu1nrkGEqIpMSyx9hMyqBcav8VpGclQZjG7v5Rk0uFEgxjQSDkdc3U
	 Y4vNNTUGnp16Yev3MBfwrD4M2QlZfFJ6o45O7WiVT8xO6fJsV6aSGvfR2y5MfBsa0EGm5
	 Du9J+eCeS6YyZmIc2kbcnN50FEpu3wWnNRPDq1oTtp6aB46Ij8IZyDj9gqUJq0ViKu6MW
	 eHpRVWWYBQy86TyPyx8Vjz+fE6GohYPAtPA88aCX/UadasO5scMH3yxDq2En3sEHw0iN0
	 PLgmj5SdmOH9IU3JrZ1Kh2m08vDlo0azpReaq8/KuZdHH0luwCNuNv7qxZlLvW98+Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV7CFmGg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD43B606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mV7CFmGg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA411F00924
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796274644;
	bh=mzkwPtkM3ZFQOtrMZoXg9QLuo1gXmgSAhVECe9+JRc4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mV7CFmGgQJXyx7Inkhsk7Ik2HyIyvkgLR6IBqjH5/3eFJzY0kNn/bz7T2d9rYueCg
	 BVemsji47T77eKXUfpyaLiIS/qqLegFavEmltsAzNBT4meqqpdZpxxWez+o6YRjJzV
	 allr8ITQEQJ1OIKltgPTCp3i9Lrfp9R2EyTZ2c4Xj6UKZ7LzTzuMVNhwYDJHPoJH0c
	 7vPbzKARcd6e1qGDmDgImZOcZJWJnVBH5/UB80Uj2ZixRIJ6MyFwig1BM2EWgc6ic+
	 qhm1CN6Cvx3PCtvmECYpCtPMV3ddjkEgFDzf3DE+xJdXGrrHryeUZK2+AGe9DOFNxo
	 j36iQhTDnNWPQ==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921d556c05dso3400596d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:10:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWAG4ctEYI3xzksi5ZQdVK1d3vjtiJ07uI7a60iZqMVB5G128EoUbzwuXlrNOCUJbG68ngqKQ+B57TF1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n/vBro3Sic5mUZKM6XAUYCr5PEfJa0/JjUH7DUSbqLbtY+fyI
	T0XkmmNW6sjlurHUn2AYWn03ElNKQqBDN/iPsJB925ZUKoyRdZ/8SR3C7jR5natwgnY/TcGUIQ+
	YpvYd8rCxgfXXmSmckDLQRD/TqpnwWVg=
X-Received: by 2002:a05:6214:29e6:b0:921:a5d8:a793 with SMTP id
 6a1803df08f44-921d4e71a9cmr15767596d6.28.1796274643584; Wed, 02 Dec 2026
 21:10:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com> <axDxrAla_MHEVROJ@google.com>
In-Reply-To: <axDxrAla_MHEVROJ@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 13:10:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
X-Gm-Features: Aa3M54qQNR176DDnOxrXd-fUwom12ibDSqkVTzztA6cEp0XlXrHKbHcgDttEfLQ
Message-ID: <CAGsJ_4xFZQ1howBA-_GRwTP7n9MYmxObzAEMaTEzEGrK8FuPGg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Yosry Ahmed <yosry@kernel.org>, 
	Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:52=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/03 13:24), Sergey Senozhatsky wrote:
> [..]

>
>  static void __init zs_stat_init(void)
> @@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle=
 *handle)
>         struct size_class *class;
>         int fullness;
>         struct zspage *zspage_to_free =3D NULL;
> +       bool kick_compact =3D false;
>
>         if (!zs_handle_is_allocated(handle))
>                 return;
> @@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handl=
e *handle)
>                 } else {
>                         kick_deferred_free(pool);
>                 }
> +       } else if (READ_ONCE(pool->compact_threshold) &&
> +                  !delayed_work_pending(&pool->compact_work) &&
> +                  zs_class_can_compact(class)) {
> +               kick_compact =3D true;
>         }
>
>         spin_unlock(&class->lock);
> @@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle=
 *handle)
>         if (zspage_to_free) {
>                 __free_zspage_lockless(zspage_to_free);
>                 atomic_long_sub(class->pages_per_zspage, &pool->pages_all=
ocated);
> +       } else if (kick_compact) {
> +               kick_deferred_compact(pool);
>         }
>  }

Hi Sergey,

Thanks very much for the quick patch! I'm always amazed by how
quickly you come up with patches :-)

For both zram and zsmalloc deferred compaction, the kick is currently
in the free path (zs_free() or slot_free()). I wonder whether we
also need to kick compaction from the allocation path.

For example, if userspace triggers proactive swap-out but no swap-in
has occurred yet, would we miss the opportunity to kick compaction?

I think compaction after proactive swap-out (e.g., when an app moves
to the background) could be quite beneficial. It could also help
reduce future memory pressure by freeing physical pages earlier,
rather than deferring all automatic compaction until memory pressure
arises, as we currently do in mainline.

Thanks,
Barry
