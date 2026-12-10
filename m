Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933455;
	b=cbJOa8JgCFFcM6VX+48xXNPkFXT6Spsuqt7bWzsqtfjrBD0ej+OrdixKEHqkht9DuEVl
	 Jffj4E5zZNYlaiY69HxrMXr4sDdBBGFwkDbJFO4HDLEbsyoJkjObCu1sapBK0k0NcPDse
	 F5fJVupl7ThUwPxMaEd5ScqnYWo4eYujO8ygx7Dl5fTC0y4wuI+yM3jboj/pyKaoz0aPI
	 c/R6p3gOB6a2zxN6dNWJK2YgBUFGDL+iUiuds3XZDqwtQu7DW+czUISwqnUFieccfoHa2
	 LGzAN5PLm9RIbtXunLmQ6HF+hdGD+g3ZUjplHrJ4sQ2Nwd4fv0nX1JvIzsahOk9QESw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
	b=ZpkoHK59dWdUsRlF4VwqrWIhzS/8BdNiFDGgYgmbuuNjBFMCwBMWK8/naimHWfGUtugC
	 MCFUF+Clwp0vWmVra0iGfp9I7Du9gdmfbkE7+3CJNXdjqlCzSnLPo5agHUueeySZILP+J
	 wXRPeaEBnJiWMAohwalUexMlvFm+L0s33xOHSrV7CLC1EjJp/FVmaN8KF9x3e0t6l9x90
	 leRInHFHvbNbWk3M3kzSq06jL6R0uBbI8GKgEXF3b4n8nic7BKc4gRrN5lmL1bYdNYa1x
	 xRDvFgrK2NWd+VGSM6VYYLeHzDoDaJfYRHh3f/QN/8XXPsOxAILjkoxXY0RP0XYnw3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+dslCaR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DB7606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+dslCaR
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so188a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:10:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796933453; cv=none;
        d=google.com; s=arc-20260327;
        b=NOuKhapE+Fpaiiu7RasDy1tSbY9K4pClELm8wid3riLelOnGx+TMwrTwmJbwVNlJ1N
         4at0PMyYfi8pflZGAarR2hE2gvF3q8n2g1+Kj2SvmUZGICm8TRrRcrXLlp8u7wkMPEVb
         rULUBIk13XPEaevA7aEnCkXraa5K8oFiODYlv8Ke9+zLu3WOtmxYlLGzRO8xqq99ol3J
         HJaFcAYXPPvK5anuEFxoanwvNciOYuCWCunw07kKf2qVFrtUm1dbzAw+mJBDlFnQbTDa
         5abHjIUlb9y9WGth5rIGwi2ChvDPCW43f39cnknvgwUMRTTiAN0p9DNAN2yN8IPnivhl
         syPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        fh=0hElKK0k12O+B4wu1KfizYzPbB/7Yc9lMyLen25jOxM=;
        b=B3pmD7R7bVL8MVtInAduSnbysdleTNMJzOATRX9L17gdVIyK6PGnpYF6yy61valrfz
         vlB1g1Lz4APhEExaFGXrbZuE1/kvl9yaMsXHlo3l9zyn6Pk+yIg1oVK0BpRN/0jtRC6l
         l8uCxb70W9+AtW5qufKZklXx6WXhH5h6RQ4+gD7jjzsFJbbuHyDL3wnK6OxxSh8F9Lje
         TF0rbALE1Et8/bZ3EsqRSOnqLdVGRMCYUk+LnlIvc4uVFmfayzoE9dSsSH2up7/myzuM
         V+v3gRjNKr4MywDqqGiShZg+MyzCzaS/85HkB7+SjTBeR9ycyU8ZXMwjFCBUv3W4lXrC
         bq8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796933453; x=1797538253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        b=Z+dslCaRO+SnC4hBJPnWio8otwv5kdlHGyZ/PkIzKqBncGZIYHEM2obJqYMrMvzsz9
         qsEh2ZqI/9kmd6juwcWD3JsCtb1DbcTjYlCrchJtUM94afd3/CHTPabhIU3jc/Bvb3uy
         XMQbjdvDLdvM9TyM/3ih+FWQ0QHGOVIOADpB2Pw8E+e84vBvfEzheHjAKRWJh8vrt0yG
         RWNv5VrNPjHPV4UTzFqq4eJWsdi+IOwaKbd28BhJYvGqe+Dtzy2bBrkmqDpz+x8ABhHv
         hyS4LswH1eHYqYMHIyZc5HNbgSa+3GMPTPy6ACzZf74XtdjAvkfYcelp+twBjx4UP8b8
         CRIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933453; x=1797538253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gfcq/jDJhHo9aS7ujWQwfz83Abh/Of7JYnDfQGu5kMw=;
        b=ULHv4Vf6nqm93djj4kTBb6tHkUY7QduvDtqLeAWrdQNGPZmL3PTT02N+PZ2nck40Bl
         oNwk3+TizWkiyRGi6ihhdHkpWEgmGxXeGsuWUBtC66mPHvfFg77WQhCxMVyfzN4vpU3m
         biidz60wX+e8wkwS9pxiybm6L1ms2W3MfG8k8Hxpf9cySkxhHxBhEQxi2+rSHmpwtD5E
         2tPEsNqYkvrnsRD7CXwFjzwmiX1OfY8ePMjPf8BPwdDz0hGsZnUqIFLh6spG72i0y8tT
         24Xf/kMg9L4LYXNYOa5PfktX+Ce/BmD0WdsvxJyIlsqRuUaVzhEkQJLEM7z7bB0p1igU
         38Hg==
X-Forwarded-Encrypted: i=1; AL+hErEK2w+R5X0O5jPzpOxNmLCFJ3qL0BpW2M7O7Df7cEzzcxOn4zUglWogYIBNerE1WcRS7jkZ2KiPdg2vDo4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjk23hyq0qxekoFwAY+UPvmVO3k2tdR3AGIVrzML0I3ja2ZMko
	Z1HyJOMVhq6r7AOV/ZcUTDtjhsDg9buxpklxg8sqoNd84T4iLTC7SQKuNJjmPJ02t+uVgd2NhjY
	UiqszsjPgVQdQLzxRQ5KP1p/9L2i1ScRAKY9w5JE2
X-Gm-Gg: AZFdTZfF4Q2fsIKHLha1Wdq5mlbvf6lfCRxT1zUW0z8k0mwvOU2YPGBOAJ6y6xJeV/T
	9Wq0OQAOLyaZhu6c6ESEBc57L0Lj4vsKIMQlDRA025XxqOOdHvEbJTGH9a7ZXywRL7TDFkp5sFi
	kwkZaUdixIJKzp3QOBZ2GdmuFd6xtPE4gKjrDqRxXf3fPIVoMpkpLCl4EEryrVxxjO0ZTclktNf
	K5+TOowzzWXG3e7bvFAIuvDrQS05y2oIOBc5hlC+uoQ4/1SYtqD5zWC/ZVFOZNxJWf7tM9mePJU
	LdQyH/euAA3k+dPCq0AaAeLK/egJVkKPPbLh+iww3/qvSN+XJCnlzGXqMrdX6gBYO13zJivhiEo
	74jBexmjCwhBtHKd4WLfhqMR3Z3wNWtzz//rQcgOBZFJUq05bS3wJ/W5e/GQYOJRtVE2a9U9FNq
	+mBFbnn88XZY6TzQwpm77kXcsNLhiFc5SazeF3HSG1c260HssFVaj3XCXGk+l5EOIXxAQd+D8KM
	nrZo9dd8ZRvhSTxXpM=
X-Received: by 2002:a05:6402:2387:b0:6a6:7385:3eac with SMTP id
 4fb4d7f45d1cf-6c17baaf704mr6691a12.11.1796933452366; Thu, 10 Dec 2026
 12:10:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-3-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-3-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:10:40 -0800
X-Gm-Features: Aa3M54qGn2FioqVew3S8HiwIFg6P946DxYptaOZDKeRwEBPwsmXih3j2Qd1KvYw
Message-ID: <CAHS8izPM+tEHrky642cavk6bFVfTks65-rES=1+SBcBjoERZcA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 02/15] net: Add memory providers that only
 feed XDP
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>, 
	Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed <saeedm@nvidia.com>, 
	Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, netdev@vger.kernel.org, 
	bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Wei <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com, "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, 
	linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:28=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> So far, the core requires header split for memory providers and
> refuses native XDP next to them, as they serve payload to the stack.
> The AF_XDP provider later in this series feeds only XDP.
>
> Let a provider declare itself XDP-only with MP_XDP_ONLY, which lifts
> both rules. Drivers opt in with PP_FLAG_ALLOW_XDP_ONLY_NETMEM, and the
> install fails on others.
>
> The provider takes no lock. With the flag, the driver lets one context
> at a time use the queue's buffers, its NAPI or an operation that runs
> only while that NAPI cannot use the rings. It runs that NAPI once
> after the queue starts, so that a queue that starts with FILL empty
> asks for a wakeup, and passes the buffers only to the queue's AF_XDP
> socket.
>
> Add netif_rxq_has_xdp_only_mp() for drivers that size a queue before
> its page pools exist.
>
> Until now, classic zero copy could not bind next to any provider of
> the device. Refuse it only next to providers that block native XDP.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Fold in v1 patch 11, netif_rxq_has_xdp_only_mp(), which drivers
>       call before the page pools of a queue exist.
>     - Refuse classic zero copy, also through netkit, only next to
>       providers that block native XDP, so that it binds next to an
>       XDP-only provider on another queue of the device, in either order
>       (Sashiko).
>     - Say that the private data of such a provider starts with its
>       net_iov area, and that a driver that sets the flag lets one context
>       at a time use the buffers of the queue and runs its NAPI once after
>       a start, as the provider takes no lock.
>     - Say in a comment that the core counts an XDP-only provider as
>       unreadable.
>
>  drivers/net/netkit.c                    |  2 +-
>  include/linux/netdevice.h               |  1 +
>  include/net/netdev_queues.h             |  1 +
>  include/net/page_pool/helpers.h         |  4 +-
>  include/net/page_pool/memory_provider.h | 19 +++++++++
>  include/net/page_pool/types.h           | 23 ++++++++++-
>  net/core/dev.c                          | 21 +++++++++-
>  net/core/netdev_rx_queue.c              | 51 +++++++++++++++++++++----
>  net/core/page_pool.c                    | 16 ++++++--
>  net/ethtool/rings.c                     |  5 ++-
>  net/xdp/xsk_buff_pool.c                 |  2 +-
>  11 files changed, 126 insertions(+), 19 deletions(-)
>
> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
> index 82e608e733d9..b1f8e3b9292a 100644
> --- a/drivers/net/netkit.c
> +++ b/drivers/net/netkit.c
> @@ -289,7 +289,7 @@ static int netkit_xsk(struct net_device *dev, struct =
netdev_bpf *xdp)
>                 ret =3D -EOPNOTSUPP;
>                 goto out;
>         }
> -       if (!create || !dev_get_min_mp_channel_count(phys))
> +       if (!create || !dev_mp_blocks_xdp(phys))
>                 ret =3D phys->netdev_ops->ndo_bpf(phys, &xdp_lower);
>  out:
>         netdev_unlock(phys);
> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index 694b6d29f680..9e542d793df7 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -4459,6 +4459,7 @@ u8 dev_xdp_sb_prog_count(struct net_device *dev);
>  u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode);
>
>  u32 dev_get_min_mp_channel_count(const struct net_device *dev);
> +bool dev_mp_blocks_xdp(const struct net_device *dev);
>
>  int __dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
>  int dev_forward_skb(struct net_device *dev, struct sk_buff *skb);
> diff --git a/include/net/netdev_queues.h b/include/net/netdev_queues.h
> index c5335e935b7d..813388778797 100644
> --- a/include/net/netdev_queues.h
> +++ b/include/net/netdev_queues.h
> @@ -235,6 +235,7 @@ void netdev_queue_config(struct net_device *dev, int =
rxq,
>                          struct netdev_queue_config *qcfg);
>
>  bool netif_rxq_has_unreadable_mp(struct net_device *dev, unsigned int rx=
q_idx);
> +bool netif_rxq_has_xdp_only_mp(struct net_device *dev, unsigned int rxq_=
idx);
>
>  /**
>   * DOC: Lockless queue stopping / waking helpers.
> diff --git a/include/net/page_pool/helpers.h b/include/net/page_pool/help=
ers.h
> index 28635ce9454e..e3cca0a8efa1 100644
> --- a/include/net/page_pool/helpers.h
> +++ b/include/net/page_pool/helpers.h
> @@ -513,7 +513,9 @@ static inline void page_pool_nid_changed(struct page_=
pool *pool, int new_nid)
>   * kernel. This will only be the case if user space bound a memory provi=
der (mp)
>   * which returns unreadable memory to the queue served by the page pool.
>   * If %PP_FLAG_ALLOW_UNREADABLE_NETMEM was set but there is no mp bound
> - * this helper will return false. See also netif_rxq_has_unreadable_mp()=
.
> + * this helper will return false. An XDP-only mp is unreadable here too,
> + * though netif_rxq_has_unreadable_mp() leaves it out, as its queue need=
s
> + * no header split.
>   *
>   * Return: true if memory allocated by the page pool may be unreadable
>   */
> diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_p=
ool/memory_provider.h
> index bceb5f7740e2..ae300f9504d0 100644
> --- a/include/net/page_pool/memory_provider.h
> +++ b/include/net/page_pool/memory_provider.h
> @@ -19,6 +19,24 @@ struct sk_buff;
>   * Per-provider custom logic must be delegated to memory_provider_ops ra=
ther
>   * than handled directly in page_pool core code.
>   */
> +
> +/**
> + * enum mp_flags - how a memory provider differs from the default
> + * @MP_XDP_ONLY: Only XDP consumes the buffers: they never reach the sta=
ck.
> + *     They back the RX page pools of the queue that set
> + *     %PP_FLAG_ALLOW_XDP_ONLY_NETMEM, so header split is not needed, an=
d
> + *     native XDP may run next to them.
> + *     XDP may read them, but userspace may write them at any time,
> + *     so the kernel must keep its own data out of them.
> + *     The core finds the &net_iov_area of such a provider at the start
> + *     of &page_pool.mp_priv, which must point to a struct that begins
> + *     with one. The driver uses the buffers of the queue from one
> + *     context at a time, see %PP_FLAG_ALLOW_XDP_ONLY_NETMEM.
> + */
> +enum mp_flags {
> +       MP_XDP_ONLY             =3D BIT(0),
> +};
> +

My gut feeling is that this is a bad violation of layering and
separation of concerns. mp's are meant to be (and should be) dumb
memory providers. Even the pp - a higher level allocator - never puts
restrictions on where the mem allocated from it goes :(

And what does 'they never reach the stack' concretely mean? Will these
net-iovs never be part of an sk_buff? How are we going to make sure
that never happens in posterity? Add checks to every callsite that
adds a frag to an skb that it's one that can be added? Or is there an
easily-maintainable way to do this I'm not aware of?



--=20
Thanks,
Mina
