Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795931267;
	b=HHG9papNYBg5wcArbfMBxabal4yDZ9pDxLaZWGlor0/+exoEFIzkyfuwibYorfGOG4TC
	 JwrBvX7c1K/AXwz3QhhfOJ5ixCRvCi2JHz67l0V55lrfmIX0izVmCqCb/08Uffyesq6tW
	 hf8SZn8WdyG2SnWt1Ix0ZSuEy+Ws8yZSDYozgdLkwnRKY5AIoDh01sW/LQ2Pu8NgodEFW
	 dOdDf/YevUxADmstn8vhAyMNwdGHADjY5yus9BtSpIFgT9jzed/nUDsuKM/uwMv3puF2X
	 JFjU91S2PdACmNbm7Xn3KuJXvdelaWb5zP0N2Eo3qJ5uGMTX8UZeSvCoOumK8x9goqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
	b=tDKYU/diuyyrklgIGm5yGPqHq7uE4H4EKeuxyyfBBChvh2ZvFV0HJ3r65qgL/1/ZPpib
	 C0YluRC59FdSI0Strs6LhQ6K7mChyOlVFCP6bJL4BLpZVyJXO+EGtPc6HQFyzwHYJepiw
	 hrYrOSFnLRWd3ZtT0GtJAMnEKpYWhJJfil5xTIbcQG9nPeBelY/B8GvamlT3wL+VfMO0s
	 UYr0/OI7IUQBERluS4t5xrkC6D1Dkalel2rCojfGAH8z31UuN5Ok/TzwPwWz3IfLLO+Bm
	 qhOMW8BjqD0Odr5JzuNbteiHblvSrZck29fETfDsdZn9PYs9gJpsk7wAq4bKCsN7sQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75F1606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75F1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q50JlRyQ
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so7767219e87.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:47:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795931265; cv=none;
        d=google.com; s=arc-20260327;
        b=mvYZ38BrkL94XMXijyL8XjXNE41o33yy5Po33MUi3bQ6yM5g4S9ASz1qvZyaTP0aFg
         7cs9cYklsulcqsJV286+6Zh83dZJX9GQQywv2qW0eWwsn4D2QmiF05R1iI25HjvqHnHv
         325nZ6hsSX4xdsRh1L/dENrw9Lk9vlQtPMSQUzmsPICd7XmybpjuKFrOpOjkLerVHTDL
         MJuSEVl6pF8Jl17xSyTHSzeDJ5Hlf8V/5gU25r3/x7xN9dAKr18wbVb14ojsZX+SQs9S
         xccqIOoCakdnpz9iOLy0WGYGRi9JhJQhMo7R9cT81CqKolJPnoU4xPrKSfUeLGFigl68
         Um9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        fh=1Diea/dkiTzpuXnx9/LnOaISjmd6s3I2tpYD3aRO5ac=;
        b=WSn8fpEq1+OAmqE2pqqZYcCUP2DV0jm2nYv0DGdrJFYPq90bC/PVGV8wmUxFicyxoA
         PVK2MVKm1bF+Du4MJmPc1m0zKF457zO+Y6TYls5cxaXFhn80u3seG7GjPjKjDrsUJykn
         XzcpCZHNb17bPxkTP0Q7XqiEJpg6qej+uZnAKawGHyRako/42y7XEOwcR2IZHisOZGRG
         a/aKuft5XpbEL76vs2BAMJg9mvOcqjomhV1PgtTTiQNaTYKtHcXZCIVXHy/wnDicd75s
         xDvqv5R+wRX/YmgGzHvsguj2iu3aBy2zaX22tjv54t/Jfo1BxX336GqMmed4zUH9yWHB
         a2Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795931265; x=1796536065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=Q50JlRyQNlPjkoBfY3g+tcaPqOsYEoIu11ZcoJnVruJQ8PLyypI89bD2/0VmIGjSZ+
         d+vPuuyF+FCz1gLfZuvo6RnCFa/dtBRVhV3M9+00xlDS9Rx3KrJk6L9DZj3mJeEkqYNI
         41CNcGjA9QDJccJnd+LXOe2qlRk17obZ4+IeHBZpIS/EmVNa7RrMcULAQ0SUvYQMt1a1
         MdnjEmqKgWS0kRX8mWHJzEQaFarziMZT1TZmkj0iuuFli3Q1g3kKF4GCcQfQqSgXH6Pp
         6rTTqR6MF8m2XE2AIypVCrbDf5JMdOWSiEw8Pf2lxMHFtfHiDG8ycyYx6V2wLhYf4S3h
         6/iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931265; x=1796536065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BLh9Y4pBttrJC5LdxlUAfr2HWJ0Gfv7afIQw5FHUXnc=;
        b=WBtqiy+rpeB0oy673qJr4KnFJwepumV1RRJFF/KIKD6qKJ/gdhW6AVQqKIeEhkm/Jj
         5JTwewVAVEOy+HXQjTxPulzQBZcR/JoIP/QthjhfIzfxpgs/rtrzCgMgBvb4wzkUbp2u
         PzLY+qGslkD3/GVI3+OE18dpnUs7D3CzQN7AK3KKaooMtPjikOC9SeUVYxQ7D2LResDt
         +6ABygyJ1SDZUMToVm/zHN2qJVZNyTaAbZAIMSiI8uaWEjO2AY8o5BxBdZUCJQnVFSfw
         pGGBJkZ/eSOLggkDTZofg6ASJN2Ro+eRviJcnW4+N5RrxCuafukk85NsXPD9z8ynZE3z
         0XJQ==
X-Forwarded-Encrypted: i=1; AL+hErFl/SmKWt1mKLzM9xlhPqk90fWZWYi5GPwfMJNmle4+mwfdBeOTHtlHRKozOxuoJkkOL4/kQwmmWCo5zs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pYoJ+TNPf0l67icDh7BYnXV3vgtSJqORq10K78wm8g+AQfnk0
	/YNjZqKe5cZ6yyxhlX+EaujhTEzb2FHWB+r+fyjV1LRUP7yTEYjeMW93IzL2gafqxe0fBM0p4gf
	wbvrrNNXqgOPYmHL7ga6pM8HVlPP3fxk=
X-Gm-Gg: AZFdTZeVS4Odtdhicg4PF6VvRG55AZ5IAUIa/APXN/zbx2aMP9Se10cI8AfJYWBHgtx
	r9KXdunLomh6LCGH0b+3XyMkqzsX64wXt4/kfHbgt9jYJlGSPLuVvv2X6m6ZlGsxGduOzWPTwpL
	9vqg1Pc0BPwYA8oKycZDEE+BB8u6GNGKYI6lswb2J5WDczokMOl4eiJqzj+KJHxyJ1r0wE9cilt
	0Tg28dkTQDKwb/XBAm6O2wtdJFXCiKyC97rxw/hhV4DLdGW+IqkDfwxvtbR852kCnCohHKR++pS
	TLpIUv5YtG5p3hXZDYlws+EkjZT9bf95HNJos9EKDEVnz5NK8+YAq9qaoGZwvKS4kWw3k8BqDxD
	dvQenADdPU4yqgUO778OWMNFDcMsLoLNQ6zhYhbyo0ideRdJlJmHyJQvyRQe8CU+QpQtmItIgUa
	a8d/qM7gxULbSmRPslbv9515BOMCK78nzqX6LGL1BZq7WSKvtUmLc=
X-Received: by 2002:a05:6512:a819:20b0:5bf:d551:8c71 with SMTP id
 2adb3069b0e04-5c1bc7d15a5mr5227757e87.18.1795931264662; Sat, 28 Nov 2026
 21:47:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126145711.70868-1-tianx@yunsilicon.com> <20261126145715.70868-3-tianx@yunsilicon.com>
In-Reply-To: <20261126145715.70868-3-tianx@yunsilicon.com>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Sun, 29 Nov 2026 13:47:06 +0800
X-Gm-Features: Aa3M54pIokJMPWqJQfmbzfsXlBS-_V-Y_QEHwD9LEyjTxC6osLomoLScWJ79mec
Message-ID: <CAL+tcoC+ggpjnOfSDrDVGhWwvMU4uGum8S2cM1YTgSC=uNYzig@mail.gmail.com>
Subject: Re: [PATCH v2 02/11] net/xsc: add doorbell and cmdq MMIO accessors
To: Xin Tian <tianx@yunsilicon.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
	Junxian Huang <huangjunxian6@hisilicon.com>, weihg@yunsilicon.com, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:57=E2=80=AFPM Xin Tian <tianx@yunsilicon.com> wr=
ote:
>
> Provide doorbell writers and cmdq register accessors operating at
> fixed offsets in the compressed-BAR register window.
>
> Signed-off-by: Xin Tian <tianx@yunsilicon.com>
> ---
>  .../ethernet/yunsilicon/xsc/common/xsc_core.h |  15 ++
>  .../net/ethernet/yunsilicon/xsc/pci/Makefile  |   2 +-
>  .../ethernet/yunsilicon/xsc/pci/doorbell.c    | 148 ++++++++++++++++++
>  3 files changed, 164 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
>
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h b/driv=
ers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> index 2d0eda8a2..9580d89a1 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> +++ b/drivers/net/ethernet/yunsilicon/xsc/common/xsc_core.h
> @@ -32,4 +32,19 @@ struct xsc_core_device {
>         int                     bar_num;
>  };
>
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d);
> +void xsc_update_rx_db(struct xsc_core_device *xdev, u32 rqn, u32 next_pi=
d);
> +void xsc_arm_cq(struct xsc_core_device *xdev, u32 cqn, u32 next_cid, u8 =
solicited);
> +void xsc_update_cq_ci(struct xsc_core_device *xdev, u32 cqn, u32 next_ci=
d);
> +void xsc_update_eq_ci(struct xsc_core_device *xdev, u32 eqn, u32 next_ci=
d, u8 arm);
> +void xsc_update_cmdq_req_pid(struct xsc_core_device *xdev, u32 req_pid);
> +void xsc_update_cmdq_rsp_cid(struct xsc_core_device *xdev, u32 rsp_cid);
> +u32 xsc_get_cmdq_req_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_pid(struct xsc_core_device *xdev);
> +u32 xsc_get_cmdq_rsp_cid(struct xsc_core_device *xdev);
> +void xsc_set_cmdq_req_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +void xsc_set_cmdq_rsp_buf_addr(struct xsc_core_device *xdev, u32 haddr, =
u32 laddr);
> +u32 xsc_read_cmdq_err_status(struct xsc_core_device *xdev);
> +void xsc_clear_cmdq_err_status(struct xsc_core_device *xdev, u32 status)=
;
> +
>  #endif
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile b/drivers/n=
et/ethernet/yunsilicon/xsc/pci/Makefile
> index c163aa950..4a08b92cd 100644
> --- a/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/Makefile
> @@ -6,4 +6,4 @@ ccflags-y +=3D -I$(srctree)/drivers/net/ethernet/yunsilic=
on/xsc
>
>  obj-$(CONFIG_YUNSILICON_XSC_PCI) +=3D xsc_pci.o
>
> -xsc_pci-y :=3D main.o
> +xsc_pci-y :=3D main.o doorbell.o
> diff --git a/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c b/drivers=
/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> new file mode 100644
> index 000000000..5bd64be67
> --- /dev/null
> +++ b/drivers/net/ethernet/yunsilicon/xsc/pci/doorbell.c
> @@ -0,0 +1,148 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (C) 2024 - 2026, Shanghai Yunsilicon Technology Co., Ltd.
> + * All rights reserved.
> + */
> +
> +#include <linux/kernel.h>
> +#include <linux/pci.h>
> +
> +#include "common/xsc_core.h"
> +#include "common/xsc_reg.h"
> +
> +/* doorbell words */
> +#define XSC_TX_DB_DATA0_NEXT_PID_MASK  GENMASK(15, 0)
> +#define XSC_TX_DB_DATA0_QP_ID_MASK     GENMASK(30, 16)
> +#define XSC_RX_DB_DATA0_NEXT_PID_MASK  GENMASK(12, 0)
> +#define XSC_RX_DB_DATA0_QP_ID_MASK     GENMASK(27, 13)
> +#define XSC_CQ_DB_DATA0_NEXT_CID_MASK  GENMASK(15, 0)
> +#define XSC_CQ_DB_DATA0_CQ_ID_MASK     GENMASK(30, 16)
> +#define XSC_CQ_DB_DATA0_ARM            BIT(31)
> +#define XSC_EQ_DB_DATA0_NEXT_CID_MASK  GENMASK(10, 0)
> +#define XSC_EQ_DB_DATA0_EQ_ID_MASK     GENMASK(21, 11)
> +#define XSC_EQ_DB_DATA0_ARM            BIT(22)
> +
> +static u32 xsc_read32(void __iomem *bar, u32 off)
> +{
> +       return readl(bar + off);
> +}
> +
> +static void xsc_write32(void __iomem *bar, u32 off, u32 val)
> +{
> +       writel(val, bar + off);
> +}
> +
> +void xsc_update_tx_db(struct xsc_core_device *xdev, u32 sqn, u32 next_pi=
d)
> +{
> +       u32 db =3D FIELD_PREP(XSC_TX_DB_DATA0_NEXT_PID_MASK, next_pid) |
> +                FIELD_PREP(XSC_TX_DB_DATA0_QP_ID_MASK, sqn);
> +
> +       /* Make sure that descriptors are written before
> +        * updating doorbell record and ringing the doorbell
> +        */
> +       wmb();
> +
> +       writel(db, xdev->bar + TX_DB_FUNC_MEM_ADDR);

writel() already guarantees that prior memory writes are complete
before the MMIO store. Please see Documentation/memory-barriers.txt,
"readX(), writeX()" rule 3:

        3. A writeX() by a CPU thread to the peripheral will first wait for=
 the
           completion of all prior writes to memory either issued by, or
           propagated to, the same thread. This ensures that writes by the =
CPU
           to an outbound DMA buffer allocated by dma_alloc_coherent() will=
 be
           visible to a DMA engine when the CPU writes to its MMIO control
           register to trigger the transfer.

So I don't see the reason for keeping wmb() when using writel()?
idpf_rx_buf_hw_update() is a good example.

Thanks,
Jason
