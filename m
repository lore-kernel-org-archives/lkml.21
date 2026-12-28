Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798466731;
	b=NKUjoDMGlrtnMwjHU2bJytjIUTxXZ2VyGndd5mSXTv//oyV/3i5ncKPhZhFHTKi4wkuV
	 X/EyijN930AtGnKK0N18Z9crjV9zDT1Jw9oHnDDXL3MVIoZlSRYZ20upSsbo1UceHuTWH
	 7/gwyuMe+IZixIgYey2wYTT5sVFma8kc5i4dcLalgukITXMEsUS6QR9TYBnWEwFD+WYGk
	 0tCkIRA4v0c3sce/1odH4iQn3+2aAyfzhBFYHFaXqU9gRFY7+UqC+jmD5E5Uvtm5R9oLv
	 0hifnaAlyVBWZgFUkiQj5/S6Zgg13VTTBP7uI0lydnLLvZi7VrdfDdAM1yFUVY17h4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
	b=rziqNKlM4DVMXKjof4elUp6yHB76UtENbdLg7Il/kByj1vxx/csuFBA0G2UwIFNMiyPZ
	 ZBKTweV7R5eWe8gDs2PpMOBzJkuna8mPxTmXihmpl5qEbM1McV3hJ1fmCLmoZBsI7cVes
	 z8DVtiyNRLe6Z8ZP1ZT9hQuWAvvazQeBJIfdRjnWXYJuhwypk5iClugSHyS0+nc/W9HZL
	 vGn6HCificN1BocMwe0bW9d5SeCxPchJDytQKp6h8CGkwcdVzpLA1ifb5shPKYQV1yJFI
	 xfvWA3QBJpqUrwbCivH8j48jA1kU6WzxFaZSwe3+jsaKhs2Wq4YDMnpcJvODIg7IVtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=H2YD0bq2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBA6606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBA6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=H2YD0bq2
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68253fd60b0so932572d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798466728; cv=none;
        d=google.com; s=arc-20260327;
        b=lWxb1FMVDkWlrTn/Ja6Tni/AlutoCzCyDv19PyiWj7KBslQ3GYgFNRt6aueARlbhQn
         YbktXtBC69EXdtXVhGczh8WTwLTTh6duJ5ELU4W1BTSY5tgNA1dScVOMVqX0WVkIhVrk
         ksUPzRKkVG9A5h+uehNC7NS73r6fhsCPainLvkfNjEtzlei/ZZfEY2rVlzLlG3XyYZ7/
         w/ZpSd8eT4HiesiM77qlC7VmpUzVlWuJeVUyjH94tHNg7S564LJqEGB3hbvzj/4O46cf
         2A73ATV4QomQ7YO7pKyEfJnUlBG5EP7asQwxuG0Lq+gD3wQv+AonGVUyui9j2iPgvMue
         rGBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        fh=9RV2jD0sGsSHJrwdwVjpUcjWKyrsdv2rpT2b678/ly8=;
        b=ACADBZvFrq0IyWtqjFDthI6xxvRhsiidZNxW/oTA4vWrxXVJIcyVtKvEWZJ6RKIB89
         AEd02dJIrP3zlpa76OLjYIwvT2N5nZXkE4i2MfMBt5C/UFZ0E+BDqYCDmcAsE0ZJ5/tX
         Cws7i2vu+sDnAz43QKTMNCxosI+jbIgJDM+Q39CTbhYA3SY0QDr54Wb9ZplHZzlUQen5
         8G5ZjAXXLVw+6q5ENl7oFUM3yYyRWuAMtKRwLBHbgg1HZNZaw0Ud/zUA/DnFh0TvmQD2
         6hiMZzFgtWIbZ6ZCBHGSgPiWqhccCgMrYmMUtoWEeiWcTxjW0E3UQELwnoV106XsXffG
         yQZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1798466728; x=1799071528; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        b=H2YD0bq2wQiQFePn65MmntW1Wzl8lkw3XVa3BT1wiAoh/R5l7kHagc8c/5jqZ5zbz6
         TBeYcLmRO+CmzB0sY67PZu/UfYRA+h4hGA072pks33RgQQzhp9NtMihqB6NmgLsSzuIy
         6pjF4i4rZcvbfj/3T795PDIgL4Uyxekf34738=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466728; x=1799071528;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=81KPMkb4Xl9TKzf/39GGIGDcQYpB5nvdlIi/atawJZ0=;
        b=hRfKlZZgX3OrV/DyBnfVqgLw6xR5myEuPUmA8CXDd4l1fMaAfHUg9SJJemDWm1RYt1
         T1E9YfLSP598qzxsSGNGOY6DJINhcayeyVg/A46HPnzjSneLKAfJbuZOfVmYCAk0xlf3
         qlASUvKHzJzFRWq4FrJxOHBXI9o/9o52OJBYX+4IUdXmPSbeAd32V1VpHhXsQls4Z3PE
         pCP3TSZS57SzrRt+fEalPtbrdOK8ceyYWZva3UsJf0kehLd9uu5MxULPM82LGeppAPqv
         gQTM4gT3YSOxpYaaagrjglhpaqURRcsoELhhvwgHS8dsuGViZrUNqt/6sd2csslkgTGn
         4BPg==
X-Forwarded-Encrypted: i=1; AL+hErHSou/U31rVAH4Aedzdn82cZ9D/JtiDFyk8Xk+dGNE9Hd7sUcHjcten23dkasgDR7RCaDG5aViOHaN1cas=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdh/XxiM2Cf/SkobtbsTIrMpXm44E8xIHOzdUhjRdUePoH864s
	BwGvlpVZTfdendwpMc/DwqKMfcm+Xs54FKAfa5qpyc4eENZ95/zsiy7EhEdQWAEZiNo28wZnDRE
	+j2ayh+LzmswcrQZmLrU8+RjZszHjiIlrChmuBYvBQw==
X-Gm-Gg: AZFdTZeHqh3Aj8Rxr3f/F1k0esI7G1cjkgH87tD6qJT/V8S5Fg/Z0Q6Dhivmwj1/qBx
	2dgkU6hC/my6UDb98naueZxXue2HyR4qilNiNwHr+Dq8Pr8ioXt66dvtxZEtOgQAp6D/DvHELH6
	ms3LagTIyIj7nqlFXmNhRMfJ4pGvkHMiTtwWjbO3DV9+BiKxxhOxvBUizop9pkU7CdcFDTlM48a
	wpOiylbnFm5Q4SdU74lQqOOhvq0HP46kygsbSAWbJTsy8OLh9iDW9BmrL2Euf5wAjr3L0TmUZXe
	nH2cya4GuMw4TsaFAGIT2VWGKj3JAIC7aj24KTVQ83u+aEgd9jEBWquUE/PTVOG6kzZAKTCEE5D
	VODT9etnBl9iCFM0eaWypWqvOKMpLkCp5y7+AqRA+cJyQwjk+kLI/yinU7w==
X-Received: by 2002:a05:690e:b89:b0:682:5676:52c2 with SMTP id
 956f58d0204a3-6825676623amr1737151d50.102.1798466728357; Mon, 28 Dec 2026
 06:05:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
In-Reply-To: <20261228083532.666909-1-kanishk25249@iiitd.ac.in>
From: Kanishk IIITD <kanishk25249@iiitd.ac.in>
Date: Mon, 28 Dec 2026 19:35:17 +0530
X-Gm-Features: Aa3M54odWdfOMLpJdhBZIoEIjwBgstBPwCceLPK5L-e9MjyGQsWFFfnye4aGnUs
Message-ID: <CAA1i00Cj_XEhiz7veaBuMVzwGT+P0b5sXmScmavR1cBcv6djbQ@mail.gmail.com>
Subject: Re: [PATCH net] page_pool: fix wrong KMSAN warning for new pages
To: Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Mina Almasry <almasrymina@google.com>, Alexander Potapenko <glider@google.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, 
	syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com, dtatulea@nvidia.com, 
	sdf@fomichev.me
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

adding Dragos and Stanislav, whom I missed on the original posting.

Patch: https://lore.kernel.org/netdev/20261228083532.666909-1-kanishk25249@=
iiitd.ac.in/

Thanks,
Kanishk


On Mon, Dec 28, 2026 at 2:06=E2=80=AFPM Kanishk Rathoria
<kanishk25249@iiitd.ac.in> wrote:
>
> page_pool maps new pages while they are still blank. For
> DMA_BIDIRECTIONAL mappings, KMSAN checks them and warns, although
> their contents are not being sent to the device.
>
> Mark the pages initialized before mapping them. KMSAN already does
> this after its check, so only the warning goes away.
>
> Tested with netdevsim pp_hold on a KMSAN kernel.
>
> This change was developed with help from an AI assistant (Claude).
>
> Reported-by: syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0be490756ab5ac6cbbb2
> Fixes: c153da399354 ("netdevsim: support devmem RX and TX bindings")
> Signed-off-by: Kanishk Rathoria <kanishk25249@iiitd.ac.in>
> ---
>  net/core/page_pool.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/net/core/page_pool.c b/net/core/page_pool.c
> index 1d97e1028..8827a4ca6 100644
> --- a/net/core/page_pool.c
> +++ b/net/core/page_pool.c
> @@ -19,6 +19,7 @@
>
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/kmsan-checks.h>
>  #include <linux/page-flags.h>
>  #include <linux/mm.h> /* for put_page() */
>  #include <linux/poison.h>
> @@ -553,6 +554,11 @@ static bool page_pool_dma_map(struct page_pool *pool=
, netmem_ref netmem, gfp_t g
>          * into page private data (i.e 32bit cpu with 64bit DMA caps)
>          * This mapping is kept for lifetime of page, until leaving pool.
>          */
> +
> +       /* New pages are blank on purpose: the device fills them later. *=
/
> +       kmsan_unpoison_memory(page_address(netmem_to_page(netmem)),
> +                             PAGE_SIZE << pool->p.order);
> +
>         dma =3D dma_map_page_attrs(pool->p.dev, netmem_to_page(netmem), 0=
,
>                                  (PAGE_SIZE << pool->p.order), pool->p.dm=
a_dir,
>                                  DMA_ATTR_SKIP_CPU_SYNC |
> --
> 2.56.1
>
