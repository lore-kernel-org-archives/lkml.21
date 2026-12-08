Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752092;
	b=zROepx2Tk7j6ZnfgWXZypxOoh/p624Tapt+keNdRDLwvjOoYpxDdN2lhlYsGVK+rcXwm
	 aWRxn2hp+7kDcdHjkcalsTyti8OsUWBKelMWasHPMFjyg1JAcqFv4iNhTOfbY26hwidJY
	 CW/s+BYZWbpGpKRdRX6jYGOTo6TKgHy3zSIaIBWK0a/uvzjlS2LP5D+7AYPG5Hkkkj0nJ
	 aCmjK94xH57/axEp9i15v0m52ew59sWhc+NCq2YjsWSefKBCrYv+lucPM47t02bOV78Wn
	 uDuSS92zIZk+ejye+9UV3BQbtE2Vc9wkdjb1DmIlkkC+kx4wScSYNMyy3ruygluCVLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
	b=kvXujpx2EkZdhewM+Iaj3qxSPxOSpx+DnU5IeS4Kwr6/HNqcr9fP2NMd+M5kNU0XOVZ4
	 MO7pdpIy6AGJf3Y0f4/HTz7hmkMKymlE2qleFJk8h0jlORFXdswSDinYc5Xe7pAAXpI6J
	 45IgaYvnYCZUpz2Q3JmIXn4Cbg/CSbmEZOA30CY9aVgbHQxqQSWnl0ToGc2EkheaNpxtm
	 axTjCkFRNQljOkKNyIPeCxBVEcNZNqhsfkN6u+7mwycJp0A5UBDfGnFARn8rH0PrE4oNf
	 cn2C9smPcuBDQZ3EMu+pebW9EUzwEft0ntWzHpNmfEzy1KgmOZz0JnRzHorS7zGUKFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Irun/9K7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932DE606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932DE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Irun/9K7
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-717080a2d50so8694eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752091; cv=none;
        d=google.com; s=arc-20260327;
        b=S4l5/HWNq7U49i9GGPkXghNrBScuuofjl8hEj5lomnwndgVg1EVx+9DYg2irmwghCy
         UTSm/OgXTDmwYg17fS0XJ0r4F6QKCWGmhSEaKrFDbeJAxTTs6KUMbGU3XnOlNXfXWWSS
         /qtH8q2Yd5bfuXA6dTrt5dIp6xAnnyw3N/2sUQSJR9fpcN4fvaKG+xIub02fCSBEWEQF
         /p2sYIRBAz/07kR6UiIh2VF+mGmL/L938AZj2HzPf08X0/b0cYGXEIVQHkds+5k5X127
         FjWTy/sBjF9fVAB5QFxwCOEca97r+vOIObe8wFq1VxAUjhfGpoBiiKNY7uTZ5rSBaZqP
         k47w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        fh=qhaiywVnh/TpV4B9RPO5eywY7l4ya3PBfNrGv4rL0I0=;
        b=Ce7qxigh3HSWjmQCoH2KngpvmLeHpU+x1VyElDmgyQyjjmKwDErqwMHbkNGMDLgbzf
         tKWsYMYwj8epY+asj3kZE+XN6oGW6EJegzcyZqjNvgJf2GJ+hfkz1wpPsUX3uG9FgWZn
         CF2mNXvTD/dJw/LyuykXvBhQkfO+moyj84rxvNavg4Q7F5VtQ+wnB4RD8qhz1a7Ha7V3
         yJCPQzQxkLHH4AmCm/aQ/0c4EXAZmBgS8e2rK9Ggz2AHQeV3y0o/843EC/slXGz/lF+i
         E92ZZZktdbkkb2YRc9liz9KTYbUnIYh5To5/zxT4jILhRCKnrYapqF8K8QBUYFwM3qd4
         DuQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752091; x=1797356891; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=Irun/9K7EYBe+fDAXcm2qiu1S+Dw5YPqrEneC6J6ngB/B1AKbY6F899aM+SiZup9eR
         Lx38raYtjc6sCwSDwvzknjdx0UN4p6cSfZeEg28pC6POg8kx3Oj52d+bINSS/9NJD5u1
         RGFKIUtHahjTklXp8zXSCNhTff61a3EkiqyE/a6PkAJpHodnvmNd2fSwc3lvjqhNicpN
         yx+2JACUGIxGIYsl486X1zjKxr4J6i9H2PUdCiAL2ky1lNDAXvNikL9/p4GcQRbwM1KS
         htkBzOAdfH7m1io9KHUlz9LPqz4fklXULB5ao73R7+7EV5uq3+XIXH2qug9+L4X3Tpxo
         wMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752091; x=1797356891;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=tO09sHZ2od8GfGUZ8YlVek8oGGlGesuXOFG0SwqDoCzpndvCNOlL0NJrdULt+auRS8
         Ii/5GYxBkLpok7DJ8wDapF23g9pVOQv1cGwq/WxT7j2GaPzqbguIGqgmt7luWxcrIPmz
         +Iig7+zql3hJJtOMEAqMhlAwzpafUm64fD/7sJdVsjzuhkB3PneQkISRvk1sWki2Lgal
         XkAjYwyAxU4/YDsJxpm9GB6BZX9lxwHrBxaY3p511hd8USH4mJ+lWOsQmMxzcfbYVua1
         cI/FYpVYe8YAP8BVdjw01deKcLKRl6l9GoHyJnyGPXYa0XcKH1x7S7Pr7g0rqrsMLUvh
         ym4w==
X-Forwarded-Encrypted: i=1; AL+hErE6yizXDDjBEvj6NFVVjQDm9iIBxvSH3lRj9JZxn1UdYajC6lS8u+ax9hEDIbAdHe4tiX2igbjujhAJJIk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9W8sPaqDUGlgik4wCeRyoChexJtI+nZxz7g+lpLvw6NqPt4kBP
	w/9Lq93doDQCNEL675ijmhY6Mx0ZqVS1vBZxBeDf2hQde1Hl1Y1xTmWpBhySBQgXZCchXTUDstr
	ch3YBiGm/yqWwbpQpoBGGCsx0kc96CT4=
X-Gm-Gg: AZFdTZd4fRyvlhWi2Nr/BvjE1h78xYiIq/SsVFA2M+yQrKBtd+TXcdK85+2DPn49QIm
	X0Sh9ke9rj/+GIpN9nH6aoxzyZN31qUMB7CniSilLITfnuEaUReYSiz3cokPOWFnsGh1q/Oogu9
	YyLg8vyl5HMGgn85R1blQ9XsSDdArMvLa0Lh5/qvOOlN5M/icjf2Fy2lUAjzjjmHbRhoxPVbNE8
	Eg1iRct0fWYNktWVr1PyNH5tfGcUEP061IMs/x+eq+/CWDFDDfPfpVdO+CuTa3eIIPLc0HO8o2R
	VxxaneTkGZobqdWeYt1YJ6MvNTfJTGp/nUc0caX87g8JUYPwerQrrEkXLDHawZFkzL3dI3CLzw0
	5R4CiyoRI3S5+NhefBSVqI0fxXG+hWX16oTcOqxqvigwXcKZXnCNgUQ8aAyjcLEIOlfyjw9osaw
	0JprEXmI1xtQdB6ag9zb88meFgcmS7QhSsKnzOQEkj1ebhnGeJxeJMZVo7WMed2zE=
X-Received: by 2002:a05:6820:c2c9:10b0:71a:fcbf:248f with SMTP id
 006d021491bc7-71c29c19d9amr170613eaf.65.1796752091382; Tue, 08 Dec 2026
 09:48:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:34 -0800
X-Gm-Features: Aa3M54oU1QYwHMvNjqOSDi4ECmiPAMHK0IofnIleGGTLHJMC6asZIk4xFUixMIM
Message-ID: <CABOQOSW78WRzWsqFuwVrr51tuoozhN-iFRJz2JSi+2_f=MuibA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
> in the tx_buf, but only clears the flags and the data pointer when it
> is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
> its stale address and length until the slot is reused.
>
> mtk_tx_clean() walks the whole ring when the interface is closed or
> the hardware is reset, and unmaps every such buffer a second time.
>
> Clear the lengths once the buffers have been unmapped.
>
> The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
> limited to configurations that keep DMA unmap state. Found by code
> inspection; not reproduced on hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index afc92e39c5fa..1d60af957d1e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                                dma_unmap_addr(tx_buf, dma_addr0),
>                                                dma_unmap_len(tx_buf, dma_len0),
>                                                DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len0, 0);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                        dma_unmap_addr(tx_buf, dma_addr1),
>                                        dma_unmap_len(tx_buf, dma_len1),
>                                        DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len1, 0);
>                 }
>         }
>
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>
