Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225515;
	b=Jn/w8PxKvjnvP0a6nHKANqm359PNH8ZlpIz/LL/LS9nyADoHYcv7t3FZyXPpdxcVY9Xh
	 qDCiohER5XWs7eT++bSstlLRYaJooNrJQjTzjBkN5DEIwjc6sFrHSLY0R2NR1RhO4wHqh
	 lnp+4zQgNg3aZVUmNhf9ir9OAYdtFyy3FfWJKIiW7QW4gzTlV0XcMPGK9YmW/qbjVccTI
	 GHtI7cGC6Hd/o/mzUJSgDmxCClqiT/HuPJ1EW4fevUEK86/Gnz4ZPyy0CsrJ1eLbRCa68
	 bHvH1YOHw65q3GCrwlDe/8lkKDlZePvWzS1W7E6LU/1X1XJ6AbdWnCBoyvBKCzCYfiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
	b=DGvhUmgaQ+U0eFy59BJz0OGsH7zXNuPvTSoC7d7OAQgzGbJKk922mYycKfmrB3HkXUnD
	 0Vo4sKCjMCoQO843zc/RSrBiFg3lyRlqW3CapzKC8FCVPbt5QdD4t26pv63HIIY5aUr4r
	 0QCpgmpTMmbMxW6EgZakYwxGg/bDp+oUsxuHDtoqeJ28FRGFXtAI/pWNUspLG/JvLCmxn
	 NI3u8WNwFvDxtIBLHUnCLoWlpen7ctLjgFpoafj+HPlJYPVMatJhyHOpuvulBI6/v4Lsc
	 4YENHVe906InkqrlGPJMCHBgGcZJTSHRUd4mip6aODucozcGESh+p1AJGCzbnTCoM/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HRD4/p4f";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYVzNM7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D23A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D23A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRD4/p4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FYVzNM7I
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fSIl2326990
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=; b=HRD4/p4f9kU46PGm
	TK+lGsH+tohJoQgvwWcnk4CzQk3bXLOrug06lV01wB4f7UIVZ5TBtdac+ErtwE/q
	ZxI7RKvy+3sPcoeex91qVIxKBbP9B+qKKZFJP2qRUA29UTBe85VGG3wUIuxPcQue
	HDO2Z6LyqYCInp1hvZDGkis7stcYHaPtnB3yV3aKxB7BCPXBd2saDXQSS21hH9Gu
	QVpYVUD8H/vQqyxJCvwXglWYj0Ij7a+V3gw3CYeU6eWFLW0g0qgukO+5nF0vxKhj
	JlHATDT5xkj2+hH//Q9jfKnb87eC4ijCOxq7UbFvZdPUZMN/JSYSVVganvY5xrG8
	Qxtdpw==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrmfg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:18:34 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b37869f851so42589257b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:18:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225514; cv=none;
        d=google.com; s=arc-20260327;
        b=DnGyblPxlLygO2gNEFa5wipLub7PA3i45co3QwtM99aBt2uLLJEs7zFVURRTE+IQwC
         1RyRbUXySruESsmWN3+VgVuDDR6XcFSH5MzNaSJEAtcqGKTYsVDN/usCU3oN59YCy8Db
         brLJeSJ1FZSWDNxcHfsIBupbKsbZUOvyxSxYBfbD/uPhG9K7NL/tPJy/KSlFuWyrZ8QI
         uDkSStCypDg0EHYsv6++DttG4dlqXizOeU2D2e+GtJvZ/P4eIO2qqGLNlhTWUmPyMmTC
         S3GuJoLT1SxUPNrdEW3TpmVCsb+KHBJU805AWMYOOywwLUzlXUg5LlxhQLdAv4RjpA+f
         xt0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        fh=ibGxEsUpMOSPSPw8+ySKLvYv06/7CWcxuS70eVAOiWU=;
        b=Rz3WSB/DXFiIVKLXc8aeTj0jieRJygWo1Eh3vE9VMLLvlaihoi1BO931lOXwckW76O
         NLe1czEItkgaaZL2w3F9rPul/ssTIgrnuRFLVEomUu6QmxUrjmKVvUezt6u9B5Ws5oAv
         NeGSFtMZtaHwNwm2N1lgMXlQE82R79W6h++1Zmyf6yrJqM9ElNFJsLdYQDdEy1QUpC/A
         TyF4fQAu19z1II/oo/fHYV2SmEnX8yYzAyW9GcZmuj7oFG9v7eDx542bR3dsztSf3Ifx
         +fvwlN7xIL4sTWVMveiCKtfNiHpC5fvsCYVLi4UIBgKuTgVUJUx1Tiq4QyO8s/A0eZSM
         W0oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797225514; x=1797830314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=FYVzNM7I68e6uqAigZJf2f9PDaR4j6Yhccpj0vfxaD9J3jwLti0M9EbRXqWGG/v9F0
         qRHBlxL9RstRRcMR9h7zC+lZFPxnKbr8vvyekUdUpaXkpvf62+1zaukerK7BLiD1JJgP
         DOlaVfKb/r1KxdicWC/3HF9CKsztQBqINzjiX4dDIyeA6Rdckc/VtyNcQTy/IXcilJEz
         PkbTxM2SVAsCQhmeZzTmoe11Z3z5kNPBJjYTa2BJrkk85QyQe3fYnEFvQYIIb92CCkAu
         094596FRqHhlSu5970O1jsGExj3LB4sjfNnKLp3Rr2wxYbn9p2hX5lhzkYc4+OPZESl9
         v7pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225514; x=1797830314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2lBZ9hYaNCsVPFsyzbQx3QCgI4iXj0lzClofX8DiUWU=;
        b=NtH+o4Y60LwLcRSGRuQxjRy51VjdZFLYmvxwLDHTW0lJIlS30t5HY/qAQtvVAmHTCg
         GetULAOQzE7UPuzqdwmV6nkHCDCs/eMbFNfkKq1C/GcJtVJmqbBQWqxGFSrnhEvsydPM
         jZT5a0Nyt/o/oBktgZ8TFuKpe7/WhewRIpQWanq4RU/Kck2qRwyVs8mL/HEcyFBB3JZr
         9llUVC4ukvxCBMe0R1Xo9lVvxvsTxUTipqPplBqCqsFXyJwbzCvuirYX0TR0FiESzOJl
         wZCHsvzyzuVIFwrV9qlugGcCnrlIDxMYYb2BGaEYsijhYNKlRx42f3+gXfqaCpeVheb2
         5FYA==
X-Forwarded-Encrypted: i=1; AL+hErEN+vkCC8f1MxDiXCJhcZTkU5ViDalsq8gcjKHzJX5lKGVkzZrnTWOMLC7fzHBcUPUkPqNSDrJy82oYpJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6vQO3/NZ9BWOURaRmakmkKRUZJt6gLvo6KE+jCd3yk+MLlTjp
	1YUaaS+tLN3LPFsP/AWi4IstF8EP+s16MP6v9Z73gvinRDyPFKh3IevynRJzsLlHzFP3Nw2MKAK
	oCuz4HI+MUwcCtMPd7Pa7PcOUsP3Z+tpaDwVgj9xHSNidSqAQ7rW2T8A18aXq2TS4fzDEHK0Lj9
	z/ZBfprebJkq9o6RaxLRcRKOEcurp4m6ssRrEtUNw8+Q==
X-Gm-Gg: AZFdTZche36Q2B/YpDGC46ZKHj3aEhUqa9eva76mYc8+CxiKKMwBQixA8QfMqmE4g++
	TfkrLqLdlSwubwzvSVlCQeCaW4GGungLhqdgP9LtI1+3zfPX5zt/0Um0audtZALsxjB1T/9W7Gt
	ALDWI7GsDFCNihfFM2imo+ujMb9zay2gyVZOT2DXfDf7VeoCG9U6/aVtv0zQ==
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id 956f58d0204a3-68067bded69mr1983748d50.161.1797225513476;
        Sun, 13 Dec 2026 21:18:33 -0800 (PST)
X-Received: by 2002:a05:690e:14c8:b0:680:67bd:e0ae with SMTP id
 956f58d0204a3-68067bded69mr1983743d50.161.1797225512824; Sun, 13 Dec 2026
 21:18:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-safety_fix-v3-0-b083bfdba935@oss.qualcomm.com>
 <20261211-safety_fix-v3-2-b083bfdba935@oss.qualcomm.com> <sashiko-outbox-265208@kernel.org>
In-Reply-To: <sashiko-outbox-265208@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:18:21 +0800
X-Gm-Features: Aa3M54oMwdeR9z6IyvmZ7NVLAppcKmnOUfgBFDUQYf5dh1VLwJsa_QKf2PNCQ-o
Message-ID: <CAPTcHHQNuQPBm+2cXmkRFgcXHVw1eoyqYDn29-w_363FyUJaYg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX0/X++pnYPmI8
 z4zVLfBhF7299eYAINMHHlSHB7jf2ghhtyk30hqlq972zOqGTNylc/1DzqTEbzKelgIrewTsETf
 R9qDuUg4qsjniUO1Fuu7Nc202bUQYQ2rVQlWIhsKSBrnvGWK9QR3wTyf36rsjLOy3FWe1iyr4d6
 UZMwxZ+MyY29CwDj5jrfU+JQNIOO2992iu+iH8u/5qDlIxmJan/Pol7S8mli44d3s1EhvafPOBy
 0pe9kcxCRySsLqrPqp4HcLIYpk095jo3glLJuVI62BSiaA3JHHEE2lOfHq0ElVTMtTDOpjV4tZo
 bE0iZLE/GANRPFizO6KAV7TRzynYNhfpQAxCGNyQFwWCZBTn4W0GQBzY3Jrz8RP+8sJndbNOrvw
 caN7MNV7ebfikWbUzxvOuafoSKaw68Pyz1jOnzDLhADZk77wYuBYbPxUqVPnJ89N/AsrtET8rQ2
 4lPvIpY/yuYsO29IEGA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1f7c2a cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=gD_wtAUZ5gtBTBxIBoQA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: TGFo5PtVaH6uR0JlicXSILZIOKKrekXZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMCBTYWx0ZWRfX4mgBLWtRIoTc
 JaXuFAZ2j2nK49ppsoFddJebJIv2C/kdPLctZ8jYwDGiUi++BaYWW10R6+Pha3iOirpNzPyyA3S
 9lXBWqnVbnWVyAiEa1YC3bQ7BnjB0sY=
X-Proofpoint-ORIG-GUID: TGFo5PtVaH6uR0JlicXSILZIOKKrekXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140020

On Sat, Dec 12, 2026 at 4:21=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] net: stmmac: unbalanced phylink_stop() on irq_error in
>   __stmmac_open()
> - [Medium] net: stmmac: dwmac5_safety_feat_config() fails to drain
>   MAC_DPP_FSM_INT_STATUS
> - [Medium] net: stmmac: safety_lock shares cacheline with hot priv->plat
>   pointer
> - [Medium] net: stmmac: unconditional safety_lock in
>   stmmac_safety_feat_interrupt()
> --
>
> commit 7f00a2fd5d71b8fd778769a100157864974e443f
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit reworks DWMAC5 and DWXGMAC3 safety feature configuration to
> disable and drain safety interrupt sources before IRQ registration,
> re-enabling them on link up and suppressing them on link down.  It also
> adds a spinlock to serialize safety register accesses with the interrupt
> handler.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index 37e70b82c8b56..3804ce4a624da 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -204,8 +204,42 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
>
> [ ... ]
>
> > +             /* 2. Disable FSM parity/timeout and DPP */
> > +             if (asp > 0x1) {
> > +                     value =3D readl(ioaddr + MAC_FSM_CONTROL);
> > +                     value &=3D ~(PRTYEN | TMOUTEN);
> > +                     writel(value, ioaddr + MAC_FSM_CONTROL);
> > +
> > +                     value =3D readl(ioaddr + MTL_DPP_CONTROL);
> > +                     value &=3D ~(EPSI | EDPP);
> > +                     writel(value, ioaddr + MTL_DPP_CONTROL);
> > +             }
> > +
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &=
&
> > +                 !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
> > +                 !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen =
&&
> > +                 !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &=
&
> > +                 !safety_feat_cfg->epsi)
> > +                     return 0;
>
> [Severity: Medium]
> Should this also drain MAC_DPP_FSM_INT_STATUS when asp > 0x1, as
> dwxgmac3_safety_feat_config() does for XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> Without reading and writing back MAC_DPP_FSM_INT_STATUS (as
> dwmac5_handle_mac_err() does), any MAC DPP or FSM fault latched at boot
> or during link down keeps MCSIS asserted in MTL_SAFETY_INT_STATUS and
> DMA_SAFETY_INT_STATUS when stmmac_request_irq() runs, causing an
> immediate uncorrectable safety IRQ and stmmac_global_err() reset.
>
Yes, this is needed.

> [ ... ]
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net=
/ethernet/stmicro/stmmac/stmmac.h
> > index fcc395321816f..ab593d251a23c 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> > @@ -300,6 +300,8 @@ struct stmmac_priv {
> >
> >       struct stmmac_extra_stats xstats ____cacheline_aligned_in_smp;
> >       struct stmmac_safety_stats sstats;
> > +     /* protect safety register reads/writes */
> > +     spinlock_t safety_lock;
> >       struct plat_stmmacenet_data *plat;
>
> [Severity: Medium]
> Does placing safety_lock directly before plat introduce cacheline false
> sharing with the hot read-mostly priv->plat pointer?
>
> xstats is ____cacheline_aligned_in_smp and sstats is an exact cacheline
> multiple (four unsigned long[32] arrays), so safety_lock and plat land on
> the same cacheline.  In single-IRQ mode (priv->sfty_irq <=3D 0),
> stmmac_interrupt() takes priv->safety_lock on every RX/TX interrupt,
> dirtying that line against CPUs dereferencing priv->plat in stmmac_xmit()
> and NAPI paths.  Moving safety_lock to a cold area of struct stmmac_priv
> (for example next to sfty_irq) would avoid this.
>
Ok, will move next to sfty_irq.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 15a3fa41879c2..ea09994084ace 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
>
> [ ... ]
>
> > @@ -3152,8 +3186,10 @@ static bool stmmac_safety_feat_interrupt(struct =
stmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     spin_lock(&priv->safety_lock);
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> > +     spin_unlock(&priv->safety_lock);
> >       if (ret && (ret !=3D -EINVAL)) {
> >               stmmac_global_err(priv);
> >               return true;
>
> [Severity: Medium]
> Can stmmac_safety_feat_interrupt() return false early when
> !priv->dma_cap.asp instead of taking safety_lock unconditionally?
>
> In single-IRQ mode (priv->sfty_irq <=3D 0), stmmac_interrupt() calls this
> helper on every RX/TX/MAC interrupt.  Because
> stmmac_safety_feat_configuration() skips safety_lock when
> !priv->dma_cap.asp, devices without FuSa support now pay an unnecessary
> atomic spinlock (or rt_mutex on PREEMPT_RT) on every packet interrupt.
>
Make sense, should return early when !priv->dma_cap.asp.

> [ ... ]
>
> > @@ -4288,14 +4309,14 @@ static int __stmmac_open(struct net_device *dev=
,
> >
> >       stmmac_init_coalesce(priv);
> >
> > -     phylink_start(priv->phylink);
> > -
> > -     stmmac_vlan_restore(priv);
> > -
> >       ret =3D stmmac_request_irq(dev);
> >       if (ret)
> >               goto irq_error;
> >
> > +     phylink_start(priv->phylink);
> > +
> > +     stmmac_vlan_restore(priv);
> > +
> >       stmmac_enable_all_queues(priv);
> >       netif_tx_start_all_queues(priv->dev);
> >       stmmac_enable_all_dma_irq(priv);
>
> [Severity: Medium]
> Will the irq_error path now call phylink_stop() without a matching
> phylink_start()?
>
> If stmmac_request_irq() fails during stmmac_open(), the irq_error label
> still calls phylink_stop(priv->phylink) -> phy_stop() while the PHY is in
> PHY_READY, triggering WARN(1) in phy_stop() and unbalanced
> sfp_upstream_stop() / phylink_pcs_disable() calls.  Since nothing after
> stmmac_request_irq() jumps to irq_error, phylink_stop() can be removed
> from that cleanup path.
>
This is a regression of moving stmmac_request_irq() ahead of
phylink_start(), need to fix.

> Also, the commit message does not mention reordering phylink_start() and
> stmmac_vlan_restore() after stmmac_request_irq().
>
Will add this information to commit message as well.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-safety_f=
ix-v3-0-b083bfdba935@oss.qualcomm.com?part=3D2

pw-bot: cr

Best Regards,
Hongmei Xu
