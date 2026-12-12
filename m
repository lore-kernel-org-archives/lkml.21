Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113782;
	b=rt0LWYD7Kj6mf6fOr3iIj0p2LUfGkVGwfZ9bHi0wXq9uWvbcul9EnXuYv8zfKhA1PGOy
	 rc8Af8jCtOthzJPIM3+hC0UggdaghetJICgbORMqmVIJFXtUcVyh33tb2ZSI5ILAwJue8
	 I90k9Hroy+bgN7xRzR/lBqPFof39G03ZeyHfa1m3Qu2LAc/godQr4RKyd2BZyQuzI7+sn
	 YsjJUdN/6kc8Pg1TdKx1Rv3fUij/17xkjVsQ+BlvuD4TnhLbBmVxkdFXZ2Klsa+W+mpQ1
	 ECWkb5iRLzpQIBjmah6VQoG8bxPUgwXjYlUbAjiCwxf22Lhc3ZEYsUFfl4jYypHeh8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113782;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3ARgrBx8lu7Ivj7DGuZeK9Gr0PAa3muc/32RiN2kd70=;
	b=yMWQKtb+hZ7cyWnUDWELgEKef+7O8a9MWwGxcHzstByy5nYaM5IWuGs68/mNW/LwIF4v
	 bs5g97Xxd8kH2ONH3TRZaFJY8sIReupRC7ItAZmpJArRrt5Rw4zDAzABDxc9eqVecnmJZ
	 urOfiqJQ4y9tNW21anF7pevrZC6Ib/C9hTIHgqyGebxS32mkGo1e12YjbcgdKLX8mpzlS
	 h0hTYn4IzfsjWBHjVHUcgfMehOTxOL1Nj20+bboym5p9Y3zAkxvOYfP+Jhh9NNQm9lZJD
	 tuqvED9S2auLaKUYARZITgNBpl/XUna8ny36j5ezkzIiB3Oou7v+XgchBpUeZT+CMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETPZd3fo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F87606A336;
	Sat, 12 Dec 2026 22:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ETPZd3fo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D30F1F01564;
	Sat, 12 Dec 2026 22:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797113782;
	bh=3ARgrBx8lu7Ivj7DGuZeK9Gr0PAa3muc/32RiN2kd70=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ETPZd3foATQtr5fG/R7nmMNJ1gU/EfXgbT8lQM5AUGIUjeNmHmtRWG83NGu8dhrVm
	 E6bajcMWqhvDWMRvAWZWu3/EibhUHWbTkq4krN36+81eV/2evVyPQdT3UxOisJ6sda
	 CLlYtgnjjDozyPXqgIkYnteK3NAoCUvbvRTYn0hTEYW5rdt+xqbiy3/T3IV45Cwdnu
	 8Lc0Kw4kaTdOKxIgoKVUri+2Auj8ZzWr02vCfgZ1bXLy6wWvGBjAWC/Y8mEI1ddT11
	 FAjumrQ3qsRZ6t3ztu536gFA8yeohISDpQIdYhbq5uJi8aQxGOOujTgIbhShGQshNc
	 Uj2qH4YX3tLjA==
Subject: Re: [PATCH net 2/2] xen-netfront: keep the TX slot until its grant
 has been ended
From: netdev-bot+sashiko@kernel.org
To: oss.patchbox@gmail.com
Cc: jgross@suse.com, sstabellini@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 oleksandr_tyshchenko@epam.com, jbeulich@suse.com,
 xen-devel@lists.xenproject.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 22:16:20 +0000
Message-ID: <179711378087.3136.8202390871054407602@kernel.org>
In-Reply-To: <20261211213852.642577-6-oss.patchbox@gmail.com>
References: <20261211213852.642577-6-oss.patchbox@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/xen-netfront.c, the patch now leaves a TX slot
  populated in xennet_tx_buf_gc() when gnttab_end_foreign_access_ref()…

--

xen-netfront: keep the TX slot until its grant has been ended

This patch reorders xennet_tx_buf_gc() so that a TX slot's tx_link and
tx_skbs entries are cleared only after gnttab_end_foreign_access_ref()
succeeds. If the grant is still in use, the slot stays populated, and
xennet_release_tx_bufs() can deal with it later at disconnect.

> diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
> index 18e71ffc41936..14fd228b442f7 100644
> --- a/drivers/net/xen-netfront.c
> +++ b/drivers/net/xen-netfront.c
> @@ -429,15 +429,15 @@ static bool xennet_tx_buf_gc(struct netfront_queue *queue)
>  				goto err;
>  			}
>  
> -			queue->tx_link[id] = TX_LINK_NONE;
> -			skb = queue->tx_skbs[id];
> -			queue->tx_skbs[id] = NULL;
>  			if (unlikely(!gnttab_end_foreign_access_ref(
>  				queue->grant_tx_ref[id]))) {
>  				dev_alert(dev,
>  					  "Grant still in use by backend domain\n");
>  				goto err;
>  			}
> +			queue->tx_link[id] = TX_LINK_NONE;
> +			skb = queue->tx_skbs[id];
> +			queue->tx_skbs[id] = NULL;

[Severity: Low]
Should the commit message say that this change depends on the previous
patch, 7ef677bf6671 ("xen-netfront: don't free a TX skb whose grant is
still in use")?

With this reorder, a slot whose grant the backend still holds keeps
tx_skbs[id] set and tx_link[id] == TX_PENDING. That slot then reaches
xennet_release_tx_bufs() on disconnect.

The commit message says the skb can be freed later "or leak it if the
grant is still in use". Only the previous patch adds that behaviour,
through gnttab_try_end_foreign_access().

The two patches have different Fixes: tags (a884daa61a7d here, and
cefe0078eea5 on the previous one). Their hunks don't overlap, so this
patch applies cleanly on its own.

If a stable tree picks up only this patch, the baseline
xennet_release_tx_bufs() would run on that slot:

drivers/net/xen-netfront.c:xennet_release_tx_bufs() {
    ...
		skb = queue->tx_skbs[i];
		queue->tx_skbs[i] = NULL;
		get_page(queue->grant_tx_page[i]);
		gnttab_end_foreign_access(queue->grant_tx_ref[i],
					  queue->grant_tx_page[i]);
		...
		dev_kfree_skb_irq(skb);
    ...
}

Without this patch, such a slot was skipped and leaked. With only this
patch, could the skb head (usually slab memory) be freed and reused
while the backend still has the read-only grant mapped?

Would a stable prerequisite note, or a mention of the previous patch in
the commit message, help prevent a partial backport?

>  			gnttab_release_grant_reference(
>  				&queue->gref_tx_head, queue->grant_tx_ref[id]);
>  			queue->grant_tx_ref[id] = INVALID_GRANT_REF;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211213852.642577-4-oss.patchbox%40gmail.com
