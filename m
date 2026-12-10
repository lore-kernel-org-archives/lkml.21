Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796932351;
	b=UEy3KXe5toczx3dhCZB4PzWJJT86CkB+gsuPXn/ELotHijYt2/yieOtx6tVw3mDDT+rj
	 1pA4k91vRtYJl3nLS8wTK11ngvkVSYEXd9WxOptfoBId3CVPu8rhNza3uNocqAYmvb5Jj
	 NdejIXANVl2Hi5OWhT3/RLzssdijaZsxUGmIvIO2XFpK6HxpAB9lDQ1eRCwmeXagHcODW
	 PMEeptECfQIc2scwC6TenlPBEB3lpCMDzvwqus84G527YLsuZHNWzFObeWbfGKH3Mw5kU
	 +RX1Q62pwUsPnOeLzfN/zI+2ld313A5/sTDL1ouNuJEJ/5LI4IGA89H9eEs992O1xqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
	b=dLuiCVNioBwDQWnM0QRmXMZac4wcItESuGM/TsSs5OW7dnMZpqcfXrxE6Wdh1ruwN7fP
	 LHy+4l1YYXrYOg90AkNfcWXpufZUCxB2kNuUgMUEGZKZtF78hMyrNK4Ho7YagU3vcEvBH
	 L/83WysjhQJkhTA/KVAi7j0RziPjOzasruuPxG7DIoOxPUhD9zVTueJLQd4lrbH2Iv/TG
	 ZP4Zr1mtobR+Wzi3u0qmebG1RrRsumrn6rzHPhB0/KNl6yczA3zhBqQVtt+H1GNOefMxJ
	 00+4M52Lu7JGKd2AlYeN4mv6dkzm8kKu2GglPwwRrbR8YOSJbm3d7K2mGp4i5S1AHtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CAF606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dEYQUn6K
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2235a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796932350; cv=none;
        d=google.com; s=arc-20260327;
        b=n5uoyMFvpou4HBxQSDe3hBbTMoCsJjYCPZ5QrRw/btZnud7IYy+9oe+zo5qbOPX211
         cQWW/o6CssHK/IifR+JiwdllY1PM8ZBrEMWmRE3+dUsger/qmjEGDvqQaqxroZOFdQ7g
         EUCH3J0+EjHOM7fyLK74QaCtLPfUWWMh8p1q/HrCPLeUKl+el/AAB2vjK/PwrzaW7Okk
         F78RMGJzo8K/CwLQ56cBXSVkx9AkNtJD6scJHRbE63r49U3smciuygo+/qIOoqTKKG+w
         deyj2CJJH7Hk/iPcLNNCthFZzjYO7eqh5WQAaodvyThnijAdMzakUh/1mCg0TojGQuIs
         Flmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        fh=CJApUjV7v7oVXJxR+FfiBX+up9RK1FM0k4Ko9ETv9F8=;
        b=YIO5/EGSU/5zZ3faFIyJYxfIm4fUuB7vl1wcvfE2TbncCF1M4dqj5ZkZ8kuhdPodC2
         Fq8pfCqN13xZiQJAItQ747H4aimgd+t3p1v4YPCSmPq9AZJAzASEY8aFPDgbuPdYAeZf
         MXcz22cWbs49gmm6UjyKkti/zs7ZYeR7Jelvy4QMAtI+SNNyNc3dwtru/GPyot8cvsrF
         iKS0IM3VGc7HN7UwGap1F93nF16cBNTQPxohSgwIs8gmaJRTmRkhPysW6L21BeIRaxwV
         YOCmnD3HEJv/O9ky6890j3mOqINu9h5NCBHfBHD4tslYulPNCr/9ii/6qaAoLQyInjdE
         2+sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796932350; x=1797537150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=dEYQUn6K/p9qTw543/2dUj58bXRrLUsqt+aNHfMAX5lvwev+9oHz4rdnFsObA/H3hk
         r/is+j/+IHWi3+7//uCpvnEuOAAadnKxN9yc6fbmTDM7WQ2nsJsFiBzcqbyNZ6+kKg2a
         SOe7tTReqSOnZwwQCsZrwECjTwTcPms2i2cgcEhYxocDykM/a8zdftMF6I7EYu5epYBd
         fm7Zpe4+eqvNNti7MEgYrlSeTBeq7YjxMHZMzLJaX05qH9agX6SigSxcQV2rD7ZGJJdP
         8gNVHG6IbVCpTxiU2yF3ejJElcIRmUfBl3MdloXt6FSzaeQLk0McPeSjZDcXDMQ5oJ5v
         /Q5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796932350; x=1797537150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9SbAOo8tngFancI4ZDoGvGVxNQsUkfDU+YVyMug8cI=;
        b=XAmIIJVD/OX4zg7uFtaJ4uQwr+V2pvwTa0tg3QJKEePjppDF16bMUUlYS1xZ7N2JUN
         yx4zAWm+pKfKwZLsdOhCl8VHSKiDhN0zG5dYryRFem/U0YG6svAqiNcT4HxOZ2m9ywMa
         b0wKnLJYZTP2rD1whmHLzHblNoWw8ZYG57x1fjYyBUUvABLj7bhHWmJoSM8+ZBusAO+s
         abIL2+A4W4vKx37tzoLVw78/eA5+ADLSZ7PNArVagYEDbS4lwT4Tf2MHDKR297W0FZao
         GkeEv6VmRThCkgte+i2yTWBnp28aSVJ6CCf2TuNsC0d5J05i1jsZQ9Gda9uYC0hbrRtt
         vrsg==
X-Forwarded-Encrypted: i=1; AL+hErHZkJ4WLAH0cFV5wH7GvKduvdY2S9uuOode9EnqbRm9AAv0XgT/IcyHIgQ4BPK30cL3JfDFfJIPnmRYmBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk/0SL8aDXDi/IXjQDaLv17IdNWP9B9Q14/pfxPoKtyL/7me1r
	O9JkU5oMn+rHLLFle9Dgh28Y/vqeEbJcNmZBz16+A1AiRNp7O7cSdJ3VDQvgFyh6kew3vMp8CmJ
	mVwhQNVB5blrvNTr5XBoPhbwA3ET+WRvq1LEfIJEm
X-Gm-Gg: AZFdTZcY5649PVX2DetqM5Cz7qVYbbiumJEqzReobMQpNBsLRdr1XonPaDSAf9GX8tw
	7hl8thRYouDlFPj651xza6lIBfdTcO/YYg0Kfmlui67WXaAhyg0FLUxMHCU80Tw+LG7aDD2Mc/m
	8TL4vuITCM1K2cH07p/PQq8awGzZvCt3stCRtA5ebY6rNFjtEHoAN2H0w4BtRCoQi150M7JdS+u
	zgj18XTNQVgso+/OBD6/W96d4KAuNXTWygkjqpwaiwNqlU6tJP4SDmkpPHVkWSzEj9Dr22nRelq
	t+si5ZRVGzfPHci7+5fwfyz1BSuZQ/Pu32GFwQIXD4p0aYfysyPxe7OIAiS8NaC8H6CYAa4+Shr
	FF2LvyevX1EQsMPbFM1KPf+haDS7AoJA6T71h0t5kUVi8Aum92Rajp3ZTFIanKTPd50h/AOehw9
	kMufdtZgk/KOEuZJCNrNIL7z8LefdYf3Lo07beiDGnI4BHmIimF1y8vHfNvZdHALi+p3/ChQ==
X-Received: by 2002:a05:6402:c1c8:b0:6bc:c257:9e6c with SMTP id
 4fb4d7f45d1cf-6c013ad409amr69422a12.28.1796932349319; Thu, 10 Dec 2026
 11:52:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-2-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-2-bjorn@kernel.org>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:52:17 -0800
X-Gm-Features: Aa3M54rea_C6i3cHYuKKnd_4C2CXc82YjJCrss9HPopC5MqWrvqutBCQyuRF_Lo
Message-ID: <CAHS8izMHSyiaxtvqz++x4QixJOuxz-nzmK34nq90=wXKQi59rA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 01/15] xdp: Let memory providers expose
 net_iovs to XDP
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

On Fri, Dec 4, 2026 at 8:27=E2=80=AFAM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Currently, the address helpers give NULL for net_iovs, so XDP cannot
> read them. The AF_XDP provider later in this series backs net_iovs
> with UMEM chunks that XDP must read. As for io_uring zcrx, these are
> user pages pinned with GUP, whose struct page fields mm owns, so they
> cannot be page_pool pages.
>
> Let a net_iov area offer an XDP view, an address per net_iov that XDP
> may read and write. Add xdp_netmem_address() and xdp_frag_address()
> for drivers and the BPF helpers. They give NULL for a net_iov without
> a view.
>
> The stack still treats every net_iov as unreadable, so other readers
> get NULL and fail closed. Such buffers must never become skb frags or
> xdp_frames.
>
> Providers still block native XDP and need header split until the next
> patch adds MP_XDP_ONLY.
>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> ---
>
> Notes (v2changes):
>     Changes in v2:
>     - Rename from "xdp: Let memory providers offer XDP a view of their
>       net_iovs".
>     - Name the provider by what it does, AF_XDP with explicit chunk
>       return, and say that MP_XDP_ONLY comes with the next patch.
>     - Bring the comment on unreadable XDP frags up to date, as XDP reads
>       such frags through the view of their provider (Sashiko).
>
>  include/net/netmem.h |  8 ++++++++
>  include/net/xdp.h    | 47 +++++++++++++++++++++++++++++++++++++++++---
>  net/core/filter.c    |  8 ++++----
>  3 files changed, 56 insertions(+), 7 deletions(-)
>
> diff --git a/include/net/netmem.h b/include/net/netmem.h
> index fb693bc1702a..4cf4ee1cd55d 100644
> --- a/include/net/netmem.h
> +++ b/include/net/netmem.h
> @@ -104,6 +104,14 @@ struct net_iov_area {
>         /* Array of net_iovs for this area. */
>         struct net_iov *niovs;
>         size_t num_niovs;
> +       /* XDP view, see xdp_netmem_address(): XDP may read and write net=
_iov i
> +        * at xdp_vaddr + (i << xdp_shift), xdp_vsize bytes in all. NULL =
if the
> +        * provider offers none. The core and the stack take every net_io=
v as
> +        * unreadable either way.
> +        */
> +       void *xdp_vaddr;
> +       size_t xdp_vsize;
> +       unsigned int xdp_shift;
>  };
>

I have to say I don't entirely like this, and I don't understand how
this came to be in v2. In v1 jakub commented that readable net_iovs
shouldn't exist. I responded that maybe they should, and he didn't
respond. I'm not sure I convinced him.

But then this patchset comes with the really weird concept of a
net_iov that is only readable from xdp point of view. The rest of the
stack thinks its unreadable. The cover letter alludes to the design
being discussed offline. Was this discussed with Jakub and he's fine
with __this__? If so, why? net_iov_address() returns NULL but
xdp_net_iov_address() returns a readable address on the exact same
net-iov? Seems like a mess to me. Either it's not readable and
everywhere is not reading it, or it's readable and all the call sites
read it except for the ones that chose not to read it.

And net_iov_area s meant to be exactly a common struct between all mp
agnostic net-iov data. Putting xdp specific data there is not great.

If this was discussed off-list, it would be nice to do so on-list and
include me. I'm curious why this direction. net-iovs maintainence is
complicated enough, and I don't like the idea of these
sometimes-readable netiovs.

Also my naive understanding of XDP is that on XDP_PASS the frags will
be passed to the stack. Are you doing a copy or net-iov to mem
conversion? Or these become unreadable net-iovs on the stack and
things like csum and loopbacking will not work on them?


--=20
Thanks,
Mina
