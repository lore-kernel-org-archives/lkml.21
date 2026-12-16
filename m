Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399816;
	b=Ge/2xaIb4CKLOzgGW0VGVpVwwUTwe7zzIzTj2u2fyaOVrxVR8IsQ0UnI1nunl9kF7eR2
	 AZchpPHdQzDwRdJ0Pr+pncAAHidxS5t32QkUxwvXli2BZ399BgWT9es0vTwu2eZIGau27
	 c1wlXk+UohzDOMovSSgiFHHGNbqPcSlMvoY4u/p7jv9QIK0N1OLfeEwZS+kMpcjc47GWg
	 CSBJ6v9PIvZWUTpsUmaeTm4G5QGSf3IKDEw8k+BFjlUD/AhQ34jxzDivKwJBfxomn7geL
	 2dtGSEIiMeWBK+bgsduj0K71PaIvjVlebto7b7ujpDMgjViXCcMrfBY4Hxz68HPcFsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399816;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=WgVjak+1q7sM25QC842h+tY89y3BcxxmLBntDO5bmiY=;
	b=JlycxAGjYd8k1BxHCcUoByAjS7FW+hAvB41bakFIUzuYs+FtyYb3zpvEnornQ2yDMcMf
	 c+yLnXYTHJ5y35BJPTMv8V/RYH/i2OlFEtYtho4LyTUN4QjiABA4b2CueE+COXZZFgo/c
	 gJojKEKIUdkc90MlqhqI4oboM9/L5RhS5vL8tqsUMBQJ3a2NgwIEHSyMU68lbUc2sas/l
	 q6WF3qJmnzakxdMmALpHwea8P17bLp5GgmPnjjQEtUHga7vtZsgAeJEmB0sCr7xE+Orcb
	 5BnjTcLGCFrPntsQhMBWeShILwv1D86HUVlqfLIClFrh4HTsIhZKM6q2cjTOIk9JKAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sXDqJB7J;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBCF606A31D;
	Wed, 16 Dec 2026 05:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEBCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=sXDqJB7J
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BG5hD1N1524320, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797399793; bh=WgVjak+1q7sM25QC842h+tY89y3BcxxmLBntDO5bmiY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=sXDqJB7JqoDMvpHFSF1r4NmHTZ3Ash787yIU2O9EIg/EXPwmrGTRvgmYF/jG3FHHk
	 JnJigqOMgLnZefiayMRPFYJ9C+9+GfJCRZPjdGC+E3GLPLewz9D3os8ijOh3nFFUtE
	 WxIXgjPoLWG4IUYfvzgs38o0YNiN42s5lMcnTg0LcNJXz4Lhj8JCjfntM7wDZhKhyw
	 3QTNNTD15wND5W/IyK4TsYX4sbPKcKVrJwTlMUmflCjHa3fOL+UiKbjkAUtjxzlHxu
	 ZQFDsfq1W8GTgcpI65eD4mYOa4cGMqbA0dY879PuOAa6k9ioPf3+qM7MjlxR74ChfH
	 ZqVSmyRCXpnOg==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BG5hD1N1524320
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 16 Dec 2026 13:43:13 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:43:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 13:43:13 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 13:43:13 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Yi Lu <cod2643377464@163.com>
CC: Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>, Cong Wu
	<cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] wifi: rtlwifi: pci: free TRX ring resources in
 err_free_rings
Thread-Topic: [PATCH v2] wifi: rtlwifi: pci: free TRX ring resources in
 err_free_rings
Thread-Index: AQHdi5+Bbi+r9NZ66UGfGOMDlMTFTrdfJzMQ
Date: Wed, 16 Dec 2026 05:43:13 +0000
Message-ID: <545d6b4b06134877b146053299d50dce@realtek.com>
References: <20261214074813.398-1-cod2643377464@163.com>
In-Reply-To: <20261214074813.398-1-cod2643377464@163.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Yi Lu <cod2643377464@163.com> wrote:
> Sent: Monday, December 14, 2026 3:48 PM
> From: Yi Lu <amatri@whu.edu.cn>
>=20
> Currently, TRX ring initialization can leak coherent DMA buffers and RX
> SKBs on failure, or pass uninitialized ring state to cleanup:

Just describe why you need this patch like this sentence.=20

Below sentences (code flow) doesn't help to review.=20
Please reconsider whole commit message before sending next version.

>=20
> 1. In _rtl_pci_init_tx_ring(), buffer_desc and desc are checked against
>    a 0xFF alignment mask before being stored in rtlpci->tx_ring[prio].
>    If dma_alloc_coherent() returns a misaligned address, the buffer is
>    not recorded in tx_ring[prio] and cannot be released by the caller.
>    Moreover, entries and queue are initialized only after both
>    allocations succeed; if buffer_desc succeeds and desc fails,
>    err_free_rings invokes _rtl_pci_free_tx_ring() while ring->entries is
>    still 0 and ring->desc is NULL.
>=20
> 2. In _rtl_pci_init_trx_ring(), _rtl_pci_init_rx_ring() failures return
>    directly instead of jumping to err_free_rings, leaking any misaligned
>    RX descriptor ring, partially allocated rx_buf SKBs, and previously
>    initialized RX rings. In addition, err_free_rings returns positive 1
>    instead of a negative errno, causing rtl_pci_probe() to return 1 to
>    local_pci_probe() after freeing hw.
>=20
> Consolidate cleanup in err_free_rings as suggested by Ping-Ke Shih:

If you really want to point out this is suggested by me, just add
a Suggested-by tag. But I think this is not necessary for commit=20
message.=20

> initialize tx_ring[prio] metadata upfront and record TX ring pointers
> before the alignment checks, route RX ring init failures to
> err_free_rings, guard NULL descriptor rings in _rtl_pci_free_tx_ring()
> and _rtl_pci_free_rx_ring(), and propagate the negative error code from
> err_free_rings.
>=20
> Fixes: 0c8173385e54 ("rtl8192ce: Add new driver")
> Fixes: 38506ecefab9 ("rtlwifi: rtl_pci: Start modification for new driver=
s")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>
> ---
> v1: https://lore.kernel.org/r/20261213074634.379-1-cod2643377464@163.com
> Changes in v2:
> - Consolidate all TX and RX ring error cleanup through caller's
>   err_free_rings in _rtl_pci_init_trx_ring() instead of freeing inline,
>   and fix the partial TX ring cleanup (entries =3D=3D 0 / NULL desc) when
>   buffer_desc succeeds and desc fails (Ping-Ke Shih).
> - Propagate negative ret from err_free_rings instead of returning 1.
>  drivers/net/wireless/realtek/rtlwifi/pci.c | 66 ++++++++++++----------
>  1 file changed, 36 insertions(+), 30 deletions(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtlwifi/pci.c
> b/drivers/net/wireless/realtek/rtlwifi/pci.c
> index d3b79d0..3e04bd4 100644
> --- a/drivers/net/wireless/realtek/rtlwifi/pci.c
> +++ b/drivers/net/wireless/realtek/rtlwifi/pci.c
> @@ -1164,12 +1164,19 @@ static int _rtl_pci_init_tx_ring(struct ieee80211=
_hw *hw,
>         u32 nextdescaddress;
>         int i;
>=20
> +       rtlpci->tx_ring[prio].idx =3D 0;
> +       rtlpci->tx_ring[prio].entries =3D entries;
> +       skb_queue_head_init(&rtlpci->tx_ring[prio].queue);
> +
>         /* alloc tx buffer desc for new trx flow*/
>         if (rtlpriv->use_new_trx_flow) {
>                 buffer_desc =3D
>                    dma_alloc_coherent(&rtlpci->pdev->dev,
>                                       sizeof(*buffer_desc) * entries,
>                                       &buffer_desc_dma, GFP_KERNEL);
> +               rtlpci->tx_ring[prio].buffer_desc =3D buffer_desc;
> +               if (buffer_desc)
> +                       rtlpci->tx_ring[prio].buffer_desc_dma =3D buffer_=
desc_dma;
>=20
>                 if (!buffer_desc || (unsigned long)buffer_desc & 0xFF) {
>                         pr_err("Cannot allocate TX ring (prio =3D %d)\n",
> @@ -1177,9 +1184,6 @@ static int _rtl_pci_init_tx_ring(struct ieee80211_h=
w *hw,
>                         return -ENOMEM;
>                 }
>=20
> -               rtlpci->tx_ring[prio].buffer_desc =3D buffer_desc;
> -               rtlpci->tx_ring[prio].buffer_desc_dma =3D buffer_desc_dma=
;
> -
>                 rtlpci->tx_ring[prio].cur_tx_rp =3D 0;
>                 rtlpci->tx_ring[prio].cur_tx_wp =3D 0;
>         }
> @@ -1187,19 +1191,15 @@ static int _rtl_pci_init_tx_ring(struct ieee80211=
_hw *hw,
>         /* alloc dma for this ring */
>         desc =3D dma_alloc_coherent(&rtlpci->pdev->dev, sizeof(*desc) * e=
ntries,
>                                   &desc_dma, GFP_KERNEL);
> +       rtlpci->tx_ring[prio].desc =3D desc;
> +       if (desc)
> +               rtlpci->tx_ring[prio].dma =3D desc_dma;
>=20
>         if (!desc || (unsigned long)desc & 0xFF) {
>                 pr_err("Cannot allocate TX ring (prio =3D %d)\n", prio);
>                 return -ENOMEM;
>         }
>=20
> -       rtlpci->tx_ring[prio].desc =3D desc;
> -       rtlpci->tx_ring[prio].dma =3D desc_dma;
> -
> -       rtlpci->tx_ring[prio].idx =3D 0;
> -       rtlpci->tx_ring[prio].entries =3D entries;
> -       skb_queue_head_init(&rtlpci->tx_ring[prio].queue);
> -
>         rtl_dbg(rtlpriv, COMP_INIT, DBG_LOUD, "queue:%d, ring_addr:%p\n",
>                 prio, desc);
>=20
> @@ -1304,11 +1304,13 @@ static void _rtl_pci_free_tx_ring(struct ieee8021=
1_hw *hw,
>         }
>=20
>         /* free dma of this ring */
> -       dma_free_coherent(&rtlpci->pdev->dev,
> -                         sizeof(*ring->desc) * ring->entries, ring->desc=
,
> -                         ring->dma);
> -       ring->desc =3D NULL;
> -       if (rtlpriv->use_new_trx_flow) {
> +       if (ring->desc) {
> +               dma_free_coherent(&rtlpci->pdev->dev,
> +                                 sizeof(*ring->desc) * ring->entries,
> +                                 ring->desc, ring->dma);
> +               ring->desc =3D NULL;
> +       }
> +       if (rtlpriv->use_new_trx_flow && ring->buffer_desc) {
>                 dma_free_coherent(&rtlpci->pdev->dev,
>                                   sizeof(*ring->buffer_desc) * ring->entr=
ies,
>                                   ring->buffer_desc, ring->buffer_desc_dm=
a);
> @@ -1320,34 +1322,38 @@ static void _rtl_pci_free_rx_ring(struct ieee8021=
1_hw *hw, int rxring_idx)
>  {
>         struct rtl_priv *rtlpriv =3D rtl_priv(hw);
>         struct rtl_pci *rtlpci =3D rtl_pcidev(rtl_pcipriv(hw));
> +       struct rtl8192_rx_ring *ring =3D &rtlpci->rx_ring[rxring_idx];
>         int i;
>=20
>         /* free every desc in this ring */
>         for (i =3D 0; i < rtlpci->rxringcount; i++) {
> -               struct sk_buff *skb =3D rtlpci->rx_ring[rxring_idx].rx_bu=
f[i];
> +               struct sk_buff *skb =3D ring->rx_buf[i];
>=20
>                 if (!skb)
>                         continue;
>                 dma_unmap_single(&rtlpci->pdev->dev, *((dma_addr_t *)skb-=
>cb),
>                                  rtlpci->rxbuffersize, DMA_FROM_DEVICE);
>                 kfree_skb(skb);
> +               ring->rx_buf[i] =3D NULL;
>         }
>=20
>         /* free dma of this ring */
>         if (rtlpriv->use_new_trx_flow) {
> -               dma_free_coherent(&rtlpci->pdev->dev,
> -                                 sizeof(*rtlpci->rx_ring[rxring_idx].buf=
fer_desc) *
> -                                 rtlpci->rxringcount,
> -                                 rtlpci->rx_ring[rxring_idx].buffer_desc=
,
> -                                 rtlpci->rx_ring[rxring_idx].dma);
> -               rtlpci->rx_ring[rxring_idx].buffer_desc =3D NULL;
> +               if (ring->buffer_desc) {
> +                       dma_free_coherent(&rtlpci->pdev->dev,
> +                                         sizeof(*ring->buffer_desc) *
> +                                         rtlpci->rxringcount,
> +                                         ring->buffer_desc, ring->dma);
> +                       ring->buffer_desc =3D NULL;
> +               }
>         } else {
> -               dma_free_coherent(&rtlpci->pdev->dev,
> -                                 sizeof(*rtlpci->rx_ring[rxring_idx].des=
c) *
> -                                 rtlpci->rxringcount,
> -                                 rtlpci->rx_ring[rxring_idx].desc,
> -                                 rtlpci->rx_ring[rxring_idx].dma);
> -               rtlpci->rx_ring[rxring_idx].desc =3D NULL;
> +               if (ring->desc) {
> +                       dma_free_coherent(&rtlpci->pdev->dev,
> +                                         sizeof(*ring->desc) *
> +                                         rtlpci->rxringcount,
> +                                         ring->desc, ring->dma);
> +                       ring->desc =3D NULL;
> +               }
>         }
>  }
>=20
> @@ -1363,7 +1369,7 @@ static int _rtl_pci_init_trx_ring(struct ieee80211_=
hw *hw)
>         for (rxring_idx =3D 0; rxring_idx < RTL_PCI_MAX_RX_QUEUE; rxring_=
idx++) {
>                 ret =3D _rtl_pci_init_rx_ring(hw, rxring_idx);
>                 if (ret)
> -                       return ret;
> +                       goto err_free_rings;
>         }
>=20
>         for (i =3D 0; i < RTL_PCI_MAX_TX_QUEUE_COUNT; i++) {
> @@ -1383,7 +1389,7 @@ err_free_rings:

I think the err_free_rings can just call _rtl_pci_deinit_trx_ring() with
a little modification to avoid null access of desc/ buffer_desc.

Please think how to minimize the changes of this patch with sensible flow.

>                     rtlpci->tx_ring[i].buffer_desc)
>                         _rtl_pci_free_tx_ring(hw, i);
>=20
> -       return 1;
> +       return ret;
>  }
>=20
>  static int _rtl_pci_deinit_trx_ring(struct ieee80211_hw *hw)
> --
> 2.43.0

---
pw-bot: cr


