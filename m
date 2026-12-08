Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752085;
	b=fFcbg9NT/WzV9d85qCkCxD7zI96eHANQTeQ9HreppUYakJGz9voOTSlWpgo9TFMQVjeC
	 wAgFxdRG1eUO3Gexf/NXse67dEiximyZ5Ot/l6lZoQc7X6LnPXcWF6qyesFhy59amknd/
	 ggZ0Nm6RALb8F5S0VrULYkALiJUg9LDSkWbmOcflOvJcugrhKCbGn2OBdmazj30hEyn5W
	 fwOMJRdoQy1Ag2auuAAPz5PaiLL5zNMeEDjCN0erI3RdIXxM3HMZx3lgWFBK+MX4+Uv12
	 c0mVbrIOJQQP5nUOMmwk/DVUJyuc+Y833YNdwy/JYYqtpMjQATr9Ma+HJMogaluToNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
	b=BywzkY4V5lPm+iPO/I3p5/cxr/yOsnVXxM5p2dbOZR4qL4RjtYfxp6wViwDrGbVHhTwA
	 n5ic8SqUWaIuL8oX6UaaA6qHeShKih0jEmd7cn2hosuozHXEVDeTXI7o0awt4nFhlHHtz
	 WyQB8iPZiJbzjNcLX+M+UIrF+ATMTu7Rn7CaiNTWKq1O3yIGe1iWP4/FsrB0B6Sc3StUH
	 luTc8I72AGTHmpI9hRGp3rQif1gd5WHUXG86A9MgpE4mEbZ8EdzuztxKoxcQUJDn2m9T9
	 MEO5Uay7vIRFEI46YWsDjDTMONko0Lmp0yoMmhvk9Eu9vdeIolYlr1xDgX1V4FdhMXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1Xadt4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25562606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25562606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1Xadt4+
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-451a49abd8aso57662fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752083; cv=none;
        d=google.com; s=arc-20260327;
        b=Nw3CWL0XQwSM6ViEFCK4/iJTi5HNUmi236a969g7bfz9LEOLPa7KLlDSEwrkgQOyRh
         8rZCg8FGViJE2tx6sdJZttLKE1OJbVZ0rtXtUbcm49RHQgH1vnEciOUlCOLaP056GuR0
         +OOt3YsbmK6ODVI9mmv7VPKhPZywDtSzvidKtxLXgllLE9cAafQk8fFypHlcUr6BSSrx
         4iRQAAZQsqbuNhFKdvWWdifW9i3dR/q2Gr8Mc1LmjikApeqWD72+u6Tm9Qea/ahgb1qq
         InxBtoUmZhZ4GDQ1CiBxEPo3jqBXoZNuPKsEB8cWEgCv+ks9ylEL4xSb+UJ1QkPiiXJs
         UUtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        fh=fsS3wojBPLe+L+lkSlpu3598biqstida4Ww3x9W+Whg=;
        b=l8CFxVZ8/5bPrdgpZuqUSVGcCuVSp/EPQP4yHGmhCbNSuELBQOx/UuYG60Gxm/XvI6
         VVpMEGaERWLatHeF79oK9HwB4hQZuKZVj27tLCFIwNccYas/WOn8DUEiDVEmnjqvMxn3
         MAzR7Nv/JrVkFNOuoMnYWVxSIY+AZd0F93v8VBJ1QlqXBkVQYBCnTJ0l7IdElMhGi69N
         gWE4lN5uq+IWGO2fB5AcSeJSnD+fkMQm3Yw1VgAebC78HYh99AGQjD792l5/JB8oShHJ
         BSja7+7m6T/k1BcNEctrCf7U8/ab4TNjILUfPqZ+F0l0KgLQMz2O+5B0hwpiZUnOyaAF
         mGHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752083; x=1797356883; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=X1Xadt4+j+e9WX0uMDJL+CQup3Cidnj3w94V4prI5Rk5ZSMliSQdOSbkrxMfAIZrXs
         +i5NLHUGyeA9uUbd+lCNTuPm0IpNVUrVD4Mu24jZ310EoC95eT2WhibFYjsoFCqX1XC5
         c4OATjUegNy00BN9CD4mnQbbJ0tu6uwaAS4Ar9lNgMIpHZCJvm8Xtnk7zAXn2q6DT2VC
         B//fT1qb5+7Vkzy8voErEZeJ6lYVRY98bpZRA8LIvGgy1ie3nwwJVf5Pyv2XxhXz7O9q
         WWUPlagn9eQwJcUPhnJcIUZpSsL++c5q8mqEcg44UuyHxSHA4NCqHQb4XOdYRyODmRki
         0HHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752083; x=1797356883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=SQS3mWlXJv4drODWMW1vvfjl6OF8sMRpO766U7iIlSffZOWEKAfo9BHI9e3wkIeIT/
         oqB0IPcx11osQuA0XkeL71nZ22alYJX1mALtv2s7t9i3vLn/bZ2bmvQvvH5k4EUMpd73
         lahbfB6/wZJUS9Dwj0VudE9UrmYra7YEaTOZxVKbokMD04hKQT8psZ1oL22cjX5lPGJc
         GCD8QAjlra/3ILYgCnHHyMoQMN68anU8m7bPQKc7YESHjEawCQMBR3rYyv46SvhWEe3q
         ck4cBnuWBLRUBsrZd5oDpjZTZ6TNa3L19ZfMGqS93GQ/G15/UFqMXWRBp+PMRxK7tR/S
         CqBA==
X-Forwarded-Encrypted: i=1; AL+hErFdqWmwan2q6k0ziJPB4T+6oSQXccB7mew5jDQZVnYvb5ZMtnEkrTJAtZblaw/z0/+2uAVIzOt3YZLQGVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx1/e0LcyVzvTGTf0LWXSpIivKasbXfxyEGlxxWLWNx5dRR9K2
	FZDCLI2MSyiUqFMSBL47ae1MsioX0fOHcEn7Ccv4HgwMdIEXMAZPsn2ywnXQeCocYmoAiemsdJG
	cfSYBz1FWb3OHP+Q5koFe8A3++4QmnnQGz8tw
X-Gm-Gg: AZFdTZcRA2ohAbcF06TYedmfi5bXXgIMXKCLM2xLD9vBZxFsXY6nQWDjeybRJfivegi
	sTJevZGPQAKfN7naPhZGQi0sywZce0z1TD6y0w/7s00r0oZOHVHeBKd3pnGXJ+DIJB6kVw/RijK
	wvyTrPvq+RznsDyQJMgm1smx6BqR1NJs0Vi1Vptg6b7VA4Y+JwikgaJyNzEz8f1MEbYL+Ei15at
	PAFnRC5f+dDDgljW7d72aCUFKXFEp/YgygFvKTL+kcmuuuWL8EciFsnZr9XXZT1agfwf9odR484
	qpyqE8JPMH3mFzrrOgaNArrN1fRziXKBUa+vpcOk98hmBGaqpXxIV6IpkuKQwECUmMS3200FQpK
	TCVPAgodSasM7DabbS5RO/V0AXmuVYs9FT7baOgG6EYJVZfq966DnfP9uVrbiHi0w1irBgSmwAp
	cfVkx52/CCSa4jtXGMDGxA/vgR2yYc+B104VrIrQPxapGiArVsr+4LFBwsSj99XJI=
X-Received: by 2002:a05:6870:9d0b:b0:475:e066:7714 with SMTP id
 586e51a60fabf-4e3d680b49bmr12367818fac.27.1796752082852; Tue, 08 Dec 2026
 09:48:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:25 -0800
X-Gm-Features: Aa3M54rR7XHlzgcRzekkVoepJYEjIH42XY-_rqeRugcGNjNiE84KrzRBEUH_3AI
Message-ID: <CABOQOSWABs1RykARmxByBGkdZHnq-YwS+N8YEyCKLZ7VNxBaXA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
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
> PDMA packs two DMA buffers into each descriptor and completes
> descriptors one at a time. mtk_tx_map() stores the skb in the tx_buf of
> the first descriptor, so mtk_poll_tx_pdma() frees a multi-descriptor skb
> as soon as its first descriptor completes, while later descriptors still
> point at its fragments.
>
> Keep the skb on the last descriptor of the frame instead. QDMA keeps
> its current placement.
>
> The same function has three related problems on the PDMA path:
>
> - The descriptor slot is chosen from the fragment index, so a fragment
>   that is split because it exceeds the maximum buffer length reuses a
>   slot that is already populated. Alternate on the number of mapped
>   segments instead.
>
> - The error unwind stops at the descriptor that was about to be used.
>   When that descriptor is the ring tail it has not been mapped, and
>   when the failing segment shares the previous descriptor, that
>   descriptor is skipped. Track the last descriptor that was actually
>   mapped and unwind through it.
>
> - The linear head is mapped with dma_map_single() but unmapped with
>   dma_unmap_page(). Use the matching call; fragments keep the page API.
>
> These were found by code inspection while preparing MT7620 support,
> which uses the same PDMA path with scatter-gather. They have not been
> reproduced on MT7628/MT7688 hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 30 ++++++++++++++++++++++-------
>  1 file changed, 23 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 6c8b039fad41..afc92e39c5fa 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1422,10 +1422,16 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                 }
>         } else {
>                 if (dma_unmap_len(tx_buf, dma_len0)) {
> -                       dma_unmap_page(eth->dma_dev,
> -                                      dma_unmap_addr(tx_buf, dma_addr0),
> -                                      dma_unmap_len(tx_buf, dma_len0),
> -                                      DMA_TO_DEVICE);
> +                       if (tx_buf->flags & MTK_TX_FLAGS_SINGLE0)
> +                               dma_unmap_single(eth->dma_dev,
> +                                                dma_unmap_addr(tx_buf, dma_addr0),
> +                                                dma_unmap_len(tx_buf, dma_len0),
> +                                                DMA_TO_DEVICE);
> +                       else
> +                               dma_unmap_page(eth->dma_dev,
> +                                              dma_unmap_addr(tx_buf, dma_addr0),
> +                                              dma_unmap_len(tx_buf, dma_len0),
> +                                              DMA_TO_DEVICE);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1597,7 +1603,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>         struct mtk_mac *mac = netdev_priv(dev);
>         struct mtk_eth *eth = mac->hw;
>         const struct mtk_soc_data *soc = eth->soc;
> -       struct mtk_tx_dma *itxd, *txd;
> +       struct mtk_tx_dma *itxd, *txd, *last_mapped;
>         struct mtk_tx_dma *itxd_pdma, *txd_pdma;
>         struct mtk_tx_buf *itx_buf, *tx_buf;
>         int i, n_desc = 1;
> @@ -1626,6 +1632,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                      k++);
>
>         /* TX SG offload */
> +       last_mapped = itxd;
>         txd = itxd;
>         txd_pdma = qdma_to_pdma(ring, txd);
>
> @@ -1638,7 +1645,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                         bool new_desc = true;
>
>                         if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) ||
> -                           (i & 0x1)) {
> +                           !(k & 0x1)) {
>                                 txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
>                                 txd_pdma = qdma_to_pdma(ring, txd);
>                                 if (txd == ring->last_free)
> @@ -1673,12 +1680,19 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>
>                         setup_tx_buf(eth, tx_buf, txd_pdma, txd_info.addr,
>                                      txd_info.size, k++);
> +                       last_mapped = txd;
>
>                         frag_size -= txd_info.size;
>                         offset += txd_info.size;
>                 }
>         }
>
> +       /* PDMA completes descriptors individually. Keep the skb until all
> +        * of its mapped fragments have been consumed.
> +        */
> +       if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
> +               itx_buf = mtk_desc_to_tx_buf(ring, txd, soc->tx.desc_size);
> +
>         /* store skb to cleanup */
>         itx_buf->type = MTK_TYPE_SKB;
>         itx_buf->data = skb;
> @@ -1725,9 +1739,11 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                 if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
>                         itxd_pdma->txd2 = TX_DMA_DESP2_DEF;
>
> +               if (itxd == last_mapped)
> +                       break;
>                 itxd = mtk_qdma_phys_to_virt(ring, itxd->txd2);
>                 itxd_pdma = qdma_to_pdma(ring, itxd);
> -       } while (itxd != txd);
> +       } while (true);
>
>         return -ENOMEM;
>  }
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>
