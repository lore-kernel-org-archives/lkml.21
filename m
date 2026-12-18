Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575768;
	b=KUcMXQlp89kwCg4/Nv3nN374Y4fimF5uvQjfJIPuSdGdCJXB2mUeIXbOLGLZxS2w+ron
	 H3bL52fnA9JS0UtdkgRBn/FWrAG5yPpUCAjn1/FEIjP+pIJ+R8H+TmbWjYtAuCK7fs9L0
	 3kyDUyWPRWVG08jHsLgj7xDhQr3J41ka51hJOzEkqFuAryCuOkjMExbV+ZQmFt8IIGoYU
	 HxVtv8U/AQaIVD2kxPkyvkktUvG/GH/FoKw/jwAFDYIdq22zjJPsdgyGy/HGZH+au4xf3
	 6vDrO9aHXQ2jvErTrom/h4OyO2UGSJWCToHz0UAiVnnYur/y0FGF1IzxLHLjKLpUm3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
	b=euudSD8N1lTlkn/dbN9zZ+Zc9xa8uJRdExynK7vwVC75F5E55fKLyre+o61rqh9k/6Fa
	 DGu5rjzFHqUf5KEBkiRGZFljpRtvD8VhaIuWDNzJIZopEv+omuEvegjRSYyr+2hjMxNyi
	 vb/EmiHE4reKmuNVLxg5SBvTkGZA6JbQOK3N6+ynZvG8sRr5xpB6M9TXWNuR2oLMSgfXn
	 zjL27XZa05nJyxoHNb6w8rtRqTXZIl50gkZSkgOqM7W4ryjIe/E1OYgmLPYrOqyTlFnq/
	 J4Y2ggil7ubEei6cxeCcXDgaGRYCqZax9xObBGF4yOar42zpHXFrqaIw13AZd80bduw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g07xEodb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQa8kVds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1669A606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1669A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g07xEodb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQa8kVds
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3boi04144873
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:36:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=; b=g07xEodb6912Iyfc
	lVUaQPNpE6yJZD7LCrTlTBpNtX9Pi77yQIigp82Wlhz0YsFi8LZ2tkarPxJMGsWD
	GYGE379jJvUIa84ZFXv551++Zn089IEMcDreNmK9JfvAhqTysq50Cz3xZbx+Jctj
	ntU/ShaKPu8eh/l271d5Q1DXi3yYF+V8MBuD1/9dhQrqpSVD2EvcjIyqrzews8jV
	JIKubgHizfB3bC8hIV3uUxYU5C5LxxjiGn14w0UV+sGutFMMTj2XmkVVMcnEk3dz
	82TzZxarjTQiHMRBUuuXNW2hUjzUBuemwXxb467BLEtzahM/0qm11RTljXyyqS0d
	ZvFF2Q==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ha8fu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:36:05 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b5e1fb4ed8so4028767b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:36:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797575765; cv=none;
        d=google.com; s=arc-20260327;
        b=XBHj6SBXh8/GhYgCGiva3zBJL4HlL9ifq+IEMRGnBtktj2kh3xxLsiGaK3MaKCVfQo
         acOV5Qc/wFM+qtZ//a/VFLwtDb/0MPGtMqmaF8f8Q0u5DvJVHVtw70/Kjd1B6gxnTELE
         5Dd0fLSNroe7DkNnb6v5Hc5s7nS0AUZDUppBJqFak1DBkqs+wLmbJZtDK9wJfv4hBxU+
         5QOKxT39YrntqhNooNLHp6CrtqbCpYcrxoOhUSwZOrd0+RTGN/ynebz4fvnG/KYihkZw
         Qe5h6eFfZvHdewJXjBLSpYFJ4pecVHVa/knKm4pXgede173hYSKFpPeWuI1cpis3cli7
         T7sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        fh=KwvcfS2EIIuSkHuIwAylZdrO2JIlo9BeKwON0waDXSQ=;
        b=o5WpuM5uJXykibWiKrItdv7qYT0xfMOWRWJRtx2GynfuSXkIORjpWQWk74Epo8zG7U
         QGu2ee4DLu4wPbF77FbfDyKRvEZnp/w5Cd5QawzbLYojAJ9TJ+I7O0sEMvhAB2Z0IcRl
         upLl8Q5CWWm99bI/VAxNM2Itc+7k2vvySe2sPC8buNPQXuPR/+A9Sc/bzVNoBgyRGLj6
         Dc9pD/JeC1Hsm8TWE8EEadkmFK7saGc/gUyXi4C/8o6Bm9k+13SMvQKeglLzPnjgBJag
         9vQ/BNTSI+QO4NmiJBaj+rztMM19NhrSVJVxMGilB/zHIcT0vJ8xK2Otj4a/7pmw5LvQ
         YxfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797575765; x=1798180565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        b=ZQa8kVdsvybX5rn3b+kcdkcdYi5jAGlWti50G366wskdTaQR1BUDJtzzB6jqbI2KN1
         M2hMLjZ+3yEH/OUX6FcRviWt3sbCRYM7cfWrQo8tyKV+Ml3wEV0g7ZO1mnqxJXWxm5m9
         quL0TXOLENF9j3Fa+hlZeRz0xDIJ8TyuMC4TN9zIRnDge+FHUehSLj/8pAU2kkB8fRvX
         D6BzglLjqI/MFMuLqYUzoycIjPcoJlCMCxsX2PUF/JjnBrzTiiU0mMdwfBlNL0T51bwV
         jVCOOv/qCwOmrPB3ydfYEc7tg+pa3B0Llo9yJ02TfmekELayEctavVcgPRfiSOOcYGMu
         RJ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575765; x=1798180565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbTjB0QVV8FTF26kzc/goOpNkoFvLPRLlEaAvB5uUCY=;
        b=VRg+RgR/PZ1tqpUqwzH0IZNgysJAesfT5fh7vKzBPK2HMenrGJXyAcraO84Oik54DR
         GXDYfsZ5FMrwtJ8Sc2ySg9NuEDQJdNpGop406Bc2Mhu6cryASQFYr9lHIKbZb3Gppg32
         xAwTn+4VY+Ia3UhE3rzVEyBgqF1yNdaeU/B4PD4y1h6dhox3pkelalakGocP/c0hu+LT
         wTLqWeZ1lzWJ6ICGUP4mZL4Q+tRULqYLTuBh/dneVHO+EuiHM0U/YXSwC+wpyGey0H15
         gi2T272nhK4ms/8wclfKHI+Em49XDNF7BS2czftzOJeQCqGmmjPJGNOuVtS7EdMyQ7G4
         ToEQ==
X-Forwarded-Encrypted: i=1; AL+hErHAXHk+PhcP9EqKUyguEuSKZSJ3FqWVi4S5QbP32yhP/IoagLFEKBUxB3fo8wfZjYbVRmOeZ4c3ufEJzqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtccZov31y6BTxPCOU8PJB5ztFCqzrOF1F2CC/txv0gJK8ZxZw
	pktcIiqMvSkBzPX5RPahWbpzsNE14LbrNnSOhsCg6zHMwv69RUI1JFwRmZox0wNr+lURZIXl8Io
	ebbgF0HZh8Ddq5BJe2hoLLbtxb3W2ferHJg0JUnpfOX/smSkAIJDwalW8/p6vDlNEEIRdYC/cRU
	tVSRzmTZ1zkAVELrhIyyxf8O+S+Sagh5DF5ZA2bkD4xg==
X-Gm-Gg: AZFdTZfVhZ38SWbnWd4UKfqblzfMEO3TngZq1uKhYgrEel3BsG8AQCcDhl8qx3FdeJO
	SJKkQzrx8ici5IpMarSDs5jAI8hy3AY6uCA5dHr3jPAKnsbVjEk2IgYkWcQCpfRMYzy7G7kIPEk
	IaB9N7PvqpFMTz4fzo59a3NiZSuvD8nvrx/EiQ0QP+LbDgAeje2MszYAVh8hf4JEIvx7OK
X-Received: by 2002:a05:690c:4804:b0:8b5:5f32:d40c with SMTP id 00721157ae682-8b7d89a7d88mr20160157b3.14.1797575765237;
        Thu, 17 Dec 2026 22:36:05 -0800 (PST)
X-Received: by 2002:a05:690c:4804:b0:8b5:5f32:d40c with SMTP id
 00721157ae682-8b7d89a7d88mr20160027b3.14.1797575764611; Thu, 17 Dec 2026
 22:36:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-stmmac-safety-fixes-v7-0-389c805d33e1@oss.qualcomm.com>
 <20261218-stmmac-safety-fixes-v7-2-389c805d33e1@oss.qualcomm.com> <sashiko-outbox-276754@kernel.org>
In-Reply-To: <sashiko-outbox-276754@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:35:52 +0800
X-Gm-Features: Aa3M54rh6qUJl_nSY2X952SY6n4H4gnU2Tb8m7OWUhxI-2J2pVnr21qsP56Uls0
Message-ID: <CAPTcHHTj01--r7Co=QTXFVuJ6KzynT-6_3+3CcHMxTZ2p0U6wg@mail.gmail.com>
Subject: Re: [PATCH v7 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, bpf@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX7DVsAuRd57Uv
 6cCNI1Txw8bYabjN8Zo95z2IhQJKAaKvMbSzRk/uuMlHfalkXsn5ZxK8BJp/QOaV4KxeN9C0mu/
 4edQtutIhSEBbYvUI4VkxT4rrg6yWY/IW4K5OHfas518rDZzEk4pqcV39WT3n5ewqNwyjuUYTBQ
 hM9rVCNWjAJjW/IVex8mnJ0QuR7jNeWceRPYGXjWGXxK32BON4KhcigyPHiK2AGoWJoJh4uhYNV
 RDi8LjjwFTkQkHVuyOZOk2v9pQCM2xVMADz5ech+TVsDQq56JdXI7MC7RV7myWCsS3rUt5ZGXvx
 QBEaHi30b7vHvZoYtgwaUxGn1hHtIHBOvkdIickZoMbRhHQGr4dEhJ7u9p04/d+nc7Il/ETyt22
 DMBaeoA7hQP/5HA8HUOQ3w10ZGCXjR9sf2KOV0tRAzUSVpqU4UlLD/eJFvEwJ4SEkjCvS6+iBoj
 uE8D6Y/7LTThAV9b1pw==
X-Proofpoint-ORIG-GUID: FsLrc4-Ks2hhTQGuEN50-yBThR2qTyp1
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24d455 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=OgMt65m4-KvkWVzNRrAA:9 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX0KWlM2P8Wk4c
 cecvMQxJPekThiil3LuYrmunIea3jcm2QxUoA3j2Pge70FNbiOQSiD16Ma/EMg2fgq/u4cL0Pvb
 noLoxZTQBQikhU4B5c+VPjoYxCHHzLs=
X-Proofpoint-GUID: FsLrc4-Ks2hhTQGuEN50-yBThR2qTyp1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180026

On Fri, Dec 18, 2026 at 1:13=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 9 potential
> issues to consider:
> - [Medium] net: stmmac: NULL safety_cfg skips draining status registers
>   on link up
> - [Medium] net: stmmac: XDP guard breaks safety feature lifecycle across
>   transitions
> - [Medium] net: stmmac: data race and TOCTOU on xdp_prog with
>   phylink_resolve()
> - [Medium] net: stmmac: unsynchronized safety register drain races with
>   safety ISR
> - [Medium] net: stmmac: XGMAC_RXFCEIE uses BIT(16) instead of BIT(20)
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits BIT(5) in
>   ECC disable mask
> - [Low] net: stmmac: stmmac_hw_setup() drains safety IRQs before MAC/DMA
>   start
> - [Low] net: stmmac: fragile zero sentinel and NULL drain in
>   safety_feat_config()
> - [Low] net: stmmac: Fixes-tagged patch bundles new features and ethtool
>   -S counters
> --
>
> commit 63dd30df4b3c378f433f0511435b736b1da88313
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit masks and drains MAC safety interrupts during stmmac_hw_setup=
()
> and stmmac_mac_link_down(), re-enables safety features in
> stmmac_mac_link_up(), and reorders phylink_start() after
> stmmac_request_irq() in __stmmac_open().  It also adds per-feature gating
> and new MTL ECC error entries for DWXGMAC3, and checks XGMAC_RCWE before
> writing back XGMAC_MAC_DPP_FSM_INT_STATUS.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net=
/ethernet/stmicro/stmmac/dwmac5.c
> > index f1bb981cab7cd..36e1de772a1ac 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
> > @@ -202,8 +202,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr=
, unsigned int asp,
> >       if (!asp)
> >               return -EINVAL;
> >
> > -     if (!safety_feat_cfg)
> > +     if (safety_feat_cfg) {
> [ ... ]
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
> > +     } else {
> >               safety_feat_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Low]
> Can safety_feat_config() take an explicit enable flag or use a separate
> disable callback instead of overloading an all-zero struct as a sentinel?
>
> stmmac_safety_feat_configuration() already has a bool en parameter, yet i=
t
> passes an all-zero disable_cfg struct and forces both
> dwmac5_safety_feat_config() and dwxgmac3_safety_feat_config() to check 9 =
or
> 10 fields manually.  That check is fragile when new fields are added to
> struct stmmac_safety_feature_cfg, and branching on NULL versus non-NULL
> also creates asymmetric status-draining behavior across platforms.
>
This is answered before. Current design meets all current platforms'
usage and minimizes impact on existing platforms=E3=80=82
And safety_config API itself should contains the emanning of
enable/disable, it's the dedicate API for configuration. Would need
maintainers' comments if separate disable callback is really needed.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/n=
et/ethernet/stmicro/stmmac/dwxgmac2.h
> > index f8ab347f7b5b9..c7bb4d3d215cb 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
> > @@ -274,10 +274,20 @@
> >  #define XGMAC_ADDR                   GENMASK(9, 0)
> >  #define XGMAC_MTL_RXP_IACC_DATA              0x000010b4
> >  #define XGMAC_MTL_ECC_CONTROL                0x000010c0
> > +#define XGMAC_MTL_ECC_CONTROL_MTXED  BIT(0)   /* MTL Tx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXED  BIT(1)   /* MTL Rx FIFO ECC Check=
er Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_MGCLED BIT(2)   /* MTL GCL ECC Checker D=
isable */
> > +#define XGMAC_MTL_ECC_CONTROL_MRXPED BIT(3)   /* MTL Rx Parser ECC Che=
cker Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_TSOED  BIT(4)   /* TSO Memory ECC Checke=
r Disable */
> > +#define XGMAC_MTL_ECC_CONTROL_HDMAED BIT(6)   /* HDMA ECC Checker Disa=
ble */
> > +#define XGMAC_MTL_ECC_CONTROL_RXFED  BIT(16)  /* MAC RXF Memory ECC Ch=
ecker Disable */
>
> [Severity: Medium]
> Does the disable mask in XGMAC_MTL_ECC_CONTROL omit BIT(5) for the DMA
> descriptor cache ECC checker?
>
> XGMAC_DMA_ECC_INT_ENABLE defines XGMAC_DCEIE right after XGMAC_TCEIE, and
> dwxgmac3_dma_errors[] defines DCES/DAMS/DUES right after TCES/TAMS/TUES.
> In dwxgmac3_safety_feat_config(), the disable path leaves BIT(5) at its
> reset value of 0 while writing 0 to XGMAC_DMA_ECC_INT_ENABLE only masks
> correctable errors, so an uncorrectable or address-mismatch descriptor
> cache error could still assert the safety IRQ before stmmac_request_irq()
> or while the link is down.
>
bit5 is not defined in databook. This patch doesn't change the
behavior of undefined bits.

> [ ... ]
>
> >  #define XGMAC_MTL_ECC_INT_ENABLE     0x000010c8
> > +#define XGMAC_RXFCEIE                        BIT(16)
> >  #define XGMAC_RPCEIE                 BIT(12)
> >  #define XGMAC_ECEIE                  BIT(8)
> >  #define XGMAC_RXCEIE                 BIT(4)
> >  #define XGMAC_TXCEIE                 BIT(0)
>
> [Severity: Medium]
> Should XGMAC_RXFCEIE be BIT(20) instead of BIT(16)?
>
> Every other enable bit in XGMAC_MTL_ECC_INT_ENABLE matches the 4-bit
> stride of XGMAC_MTL_ECC_INT_STATUS (TXCES at 0, RXCES at 4, ECES at 8,
> RPCES at 12), and dwxgmac3_mtl_errors[] maps bit 16 to SCES (MTL SGF GCL)
> and bit 20 to RXFCES (MAC RXF).  Writing BIT(16) when mrxfee is set
> enables SGF GCL correctable-error interrupts while leaving MAC RXF
> correctable-error interrupts masked.
>
This is explained in previously version, XGMAC_RXFCEIE is bit 16 in
MTL_ECC_INT_ENABLE per the databook. RXFCES at bit 20 is in
MTL_ECC_INT_STATUS, which uses a different bit layout for this field.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index c43e8c597a09c..cd19210258fb3 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> [ ... ]
> > @@ -837,26 +839,113 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
> [ ... ]
> > +     if (safety_cfg) {
> > +             /* 1. Disable and drain ECC interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> [ ... ]
> > +             value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
> > +
> > +             value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> > +             writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
> [ ... ]
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> Does skipping the status drain when safety_cfg is NULL leave stale faults
> latched on link up for XGMAC and DT DWMAC5 platforms?
>
> All in-tree XGMAC and DT DWMAC5 platforms leave priv->plat->safety_feat_c=
fg
> as NULL, so stmmac_safety_feat_configuration(priv, true) enters the else
> branch in both dwxgmac3_safety_feat_config() and
> dwmac5_safety_feat_config() without draining the ECC, FSM, or DPP status
> registers.  Any fault latched after stmmac_hw_setup() starts MAC and DMA
> (or during an XDP-enabled link-down cycle where disable and drain were
> skipped) will immediately fire a safety interrupt on link up and can
> trigger a full adapter reset via stmmac_global_err().
>
This is also replied in previous version. No need to drain for enable
path. The drain happened in disable path already, no safety interrupt
can be accumulated in status register before enable.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index 39a65e9753ab9..472858e3588e8 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> [ ... ]
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, false);
> > +
> >       stmmac_mac_set(priv, priv->ioaddr, false);
>
> [Severity: Medium]
> Does gating stmmac_safety_feat_configuration() on !stmmac_xdp_is_enabled(=
)
> break safety lifecycle symmetry across XDP attach, detach, and close?
>
This is also  replied in previous version.
This patch actually doesn't changes any behavior for xdp path, if
these issues are valid for xdp, then it is pre-existing issues which
is out of this patch's scope.
I would keep as it is, if any users suffers the same safety irq storm
issue in xdp path, they can raise a separate patch for it.

> stmmac_xdp_set_prog() cycles stmmac_xdp_release() and stmmac_xdp_open()
> without calling phylink_stop()/phylink_start() or touching safety
> registers.  If XDP is attached while the link is up, stmmac_xdp_release()
> frees IRQs and stmmac_xdp_open() re-registers them while safety interrupt=
s
> remain armed and undrained, re-exposing the IRQ storm window; a subsequen=
t
> close (__stmmac_release() -> phylink_stop() -> stmmac_mac_link_down())
> then skips disabling safety hardware before stmmac_free_irq().
>
> Conversely, if stmmac_hw_setup() runs while XDP is attached (such as on
> open, MTU change, resume, or reset), safety features are disabled and
> skipped on link up, and remain permanently disabled even after XDP is
> detached because stmmac_xdp_open() never re-enables them.
>
This is also  replied in previous version. This race requires XDP prog
load/unload to coincide exactly with a
link-up event, which is an uncommon operational scenario. This patch
series is fixing occurs during normal driver initialization without
any XDP involvement. Addressing this XDP+phylink interaction is a
separate concern and can be handled in a follow-up patch if needed.

> [ ... ]
>
> > @@ -1199,6 +1221,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     if (!stmmac_xdp_is_enabled(priv))
> > +             stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: Medium]
> Can stmmac_xdp_is_enabled() in stmmac_mac_link_up() and
> stmmac_mac_link_down() race with stmmac_xdp_set_prog()?
>
> phylink_resolve() invokes the link callbacks from a workqueue without
> rtnl_lock(), while stmmac_xdp_set_prog() updates priv->xdp_prog via xchg(=
)
> under rtnl_lock() without stopping phylink.  Beyond the unmarked data rac=
e
> on priv->xdp_prog in stmmac_xdp_is_enabled(), there is a TOCTOU window
> where safety features are armed while IRQs are unregistered:
>
> CPU0                              CPU1
> stmmac_mac_link_up()              stmmac_xdp_set_prog(prog)
>   !stmmac_xdp_is_enabled() (true)   stmmac_xdp_release()
>                                       stmmac_free_irq()
>                                     xchg(&priv->xdp_prog, prog)
>   stmmac_safety_feat_configuration(priv, true)
>                                     stmmac_xdp_open()
>                                       stmmac_request_irq()  <-- armed IRQ
>
> The same window occurs on XDP detach between xchg(&priv->xdp_prog, NULL)
> and stmmac_xdp_open() calling stmmac_request_irq().
>
Same concern as above, runtime unload/load of xdp devices scenarios
are out of this patch scope.

> [ ... ]
>
> > @@ -3099,6 +3124,9 @@ static bool stmmac_safety_feat_interrupt(struct s=
tmmac_priv *priv)
> >  {
> >       int ret;
> >
> > +     if (!priv->dma_cap.asp)
> > +             return false;
> > +
> >       ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
> >                       priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
>
> [Severity: Medium]
> Can draining safety status registers from stmmac_mac_link_down(),
> stmmac_mac_link_up(), or stmmac_resume() race with
> stmmac_safety_feat_interrupt() running in IRQ context?
>
> Those paths call stmmac_safety_feat_configuration() while safety IRQs are
> registered and active, with no IRQ-safe lock or synchronize_irq()
> serializing them against the safety ISR:
>
> CPU0 (phylink_resolve)            CPU1 (<hardirq>)
>                                   stmmac_safety_feat_interrupt()
>                                     readl(MTL_SAFETY_INT_STATUS) -> error
> stmmac_mac_link_down()
>   stmmac_safety_feat_configuration(..., false)
>     readl/writel(MTL_ECC_INT_STATUS)  <-- clears detail status
>                                     handle_mtl_err()
>                                       readl(MTL_ECC_INT_STATUS) -> 0
>                                     stmmac_global_err()  <-- reset, no lo=
g
>
> Conversely, CPU0 can drain a W1C status register before CPU1 reads the
> summary status, silently suppressing stmmac_global_err() recovery.  Witho=
ut
> synchronize_irq(), an in-flight safety ISR can also still run
> stmmac_global_err() after stmmac_mac_link_down() returns.
>
This is explained previously. It is a tradeoff thing. In previous
versions spinlock is used to fix such race but that brings mutex
acquire overhead especially for paltforms who doesn't have dedicate
safety_irq in high RX/TX loading scenarios which can produce overhead
DMA irqs, and in each DMA irq, the stmmac_safety_feat_interrupt willb
e checked.
Would need the maintainers' comments for such small possibility race.

> [ ... ]
>
> > @@ -3734,8 +3751,10 @@ static int stmmac_hw_setup(struct net_device *de=
v)
> >                       return ret;
> >       }
> >
> > -     /* Initialize Safety Features */
> > -     stmmac_safety_feat_configuration(priv);
> > +     /* Disable and drain FuSa HW before IRQ registration to prevent
> > +      * a default-enabled safety IRQ storm during request_irq().
> > +      */
> > +     stmmac_safety_feat_configuration(priv, false);
>
> [Severity: Low]
> The commit message states this call is added at the end of
> stmmac_hw_setup(), but it remains mid-function before stmmac_mac_set(...,
> true) and stmmac_start_all_dma().  Should it be moved to the end of
> stmmac_hw_setup() so any fault latched during MAC and DMA startup is also
> drained before stmmac_request_irq(), or should the commit message be
> updated to match?
>
no need to move end of the stmmac_hw_setup(), after hw safety is
disabled, no errors will be latched in status registers.
commit message can be updated if further version is needed after
maintainers's review.

> > diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
> > index 528da651ed7f0..dda37b711eb21 100644
> > --- a/include/linux/stmmac.h
> > +++ b/include/linux/stmmac.h
> > @@ -159,15 +159,17 @@ struct stmmac_txq_cfg {
> >  };
> >
> >  struct stmmac_safety_feature_cfg {
> > -     u32 tsoee;
> > -     u32 mrxpee;
> > -     u32 mestee;
> > -     u32 mrxee;
> > -     u32 mtxee;
> > -     u32 epsi;
> > -     u32 edpp;
> > -     u32 prtyen;
> > -     u32 tmouten;
> > +     u32 mrxfee;   /* XGMAC3: enable MAC RXF memory ECC */
> > +     u32 hdmaee;   /* XGMAC3: enable HDMA memory ECC */
> > +     u32 tsoee;    /* enable TSO memory ECC */
>
> [Severity: Low]
> Because this commit carries Fixes: 5c2215167d12 ("net: stmmac: Add driver
> support for common safety IRQ") for stable backporting, should the
> unrelated changes be split out into separate patches?
>
> Adding mrxfee and hdmaee to struct stmmac_safety_feature_cfg (with no
> in-tree XGMAC callers), exposing six new ethtool -S counters in
> dwxgmac3_mtl_errors[], and fixing XGMAC_RCWE handling in
> dwxgmac3_handle_mac_err() are independent of the safety IRQ storm fix;
> the new fields and ethtool -S counters belong in net-next rather than a
> Fixes-tagged patch.
>
Would need maintainers' comment if those really need to split to
separate patch for net-next.
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-stmmac-s=
afety-fixes-v7-0-389c805d33e1@oss.qualcomm.com?part=3D2

Best Regards,
Hongmei Xu
