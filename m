Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796813969;
	b=fTuEUJc6VCNG+yxk298y66z8vFcpEZ/8/Cvk53dNjZ2A2xBWqpYgJYEnQ/SCpoDif5g2
	 jzVgYLUD1KIrSX9zhG1TmwwaiTusw/7yV9pE173MDcxsuXJpw7+LpYaOyUgu4nYQWrY1W
	 LUqwC/bQwmzwXU+tQHN3fwT21m+uH6vOvozbhE/0hP4zA6VcqB9+zI83EaGA2+XdfobVY
	 7LsC/F7NmKDS16pi+7G52PTByiAbmhjSMD2MEOGXYugNV+yPliJ2IUHT1MklHag/nvoY5
	 P99snHdqxRjEkXDTThyP5jofofY8WWzqJHKi8nNvrP7WUrjDSSORr7LLDUn8SF3B3IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
	b=APfFQgU0Q3oe4lzjF4t5NSkRahGwIZtld0kRHc0AsdWhoXA2+M1oBzxSbvy/4gDQ9Q0q
	 zB/tbCJk6wYYkSsuvJbgDraJNTEz4tLA8uMfHdrHFx+OeKw+uikf90LiA6kwCgu8kSML5
	 YmPhW8AjlLsp881c6KJDhMoa58N3mu5KNa2WKm2UiXFdKO7LZeiBfXycaDIEmGb+B0GSI
	 lkWvPW8mCM8baqW5OV8P3djvTtDsVDz1uDfkaASjtf0QjE04I5CKIjF2Jvn22jRrLj0LQ
	 J9wqVLOg6FscZqsBRdD6IMjFZm2lU1w5XqLqcQVXqvDh/SuEB6QnTEouixNttj/vc7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPmYoxG+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2hxMlqs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCF2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPmYoxG+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2hxMlqs
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASW8K3721494
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=; b=OPmYoxG+Nq/8n6E5
	wE3LNiDoEid15M7pzgbT60PezyGQRsRFAqD+buztoqg1QYEg0Qw7K3ytr9YzaI2J
	0y1cRnMt3Z4lkgl6fcjwjDuf1wRNAIgmzvGm7pFuq+kli8SG34TI46p6qoXAKWAP
	MwgVRTGUUxTwkIHLOPwwnpvVTOLeFDqpzbDRvQJVf0s0TfsiHMwg/M/J3iere3c5
	pz9exPBb6YUOMEnNdi/QmhvCfxsrgrycFojY6hCKa/rnA0ER5LNLSh3ikbqgATXR
	103r2O91a9s70rseFZexG5gbvk1OxjKgfL5se/kAHRjfdmU33V/jdr4FFcUg/ZQW
	50SHnQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf2314x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:59:27 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67dc4e966b5so949728d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796813965; cv=none;
        d=google.com; s=arc-20260327;
        b=GbDN91fyXfM3xKmT8Hb8vX6x74EOV1dXSIRoZ8zCR4Xzk1+V649aoDFsJjQViKH9ZR
         NqM7MJWr8lnqgpLu6IGSDIPHIiHftIKNNTkm0jGVyTFzUmhGT4HidFpbTTdqXqKRKk88
         cEJtatjmg3nBDHbjXsSFuwy2oeh45R1FidPlSI0FRJLKLZHuOCnPXOtDE4oE4iBBNial
         puP8z1zWBh/bc7YsI1cuKgVF2HaISvDWg5uvRTRkFwENZbNEx6imEjyZQST8Y4BygQvO
         iCMnA5/IMwvJ9vSIZs3IMQ9xd+p8SYHMWoujyaUNoVSSB6cxLxeQc5rn3ELTHIFvj4uS
         WbXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        fh=LS7S+Z26JF+ONhOgKyVFKamuEY5z/eqJvQ1khH0z8Ng=;
        b=B0Q1QZV24Qm5EUiRtordanclPIHj+2YDzTOqgFVm17IIf7nuuH/4uRMOhkOryhwQ/G
         xhF7+0lodD+viVSpnVO3dwNHri2FhyRQK/Qt72EfI+wtAL+gHOhaxnYY+9CTmX7Rq8Xf
         9ZXMQ3pMUTmFAfrCtEuL30o2zstX7xQcbfA4wgfgbP2bnViVNZLmC/htPtc0CEh/2ABt
         /cxUPZ1UUwIj/c3GaYgI0eG83WOT8eUnq75LZwaiDLLYsx5FDAzSX8ipoYgeLvYI7QGQ
         bDhC5pobPNIkjq+3twXOZLB/chWSAGVqUChUmUvO9/98ZApCoWT7xBXXlzaa6FFaPEUX
         nY9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813965; x=1797418765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        b=M2hxMlqsM9l12VAkMwaFdJycQwCo6em6VO9FLxUJGIbHfRHfRs8UB0NCV51Kv/Ga7W
         Cu7wgNbZzmOE9tbjkXF46cRK+w+y0xj3Y1owFiqH9k+++3xTTkwIUruxbuCcwYfoIvEa
         /42XNIymRyrFgZL0a3HZagd0M1CW+xD4sgl6VZ+hZucGcfaO7SSrgwR6/qLbHMq6A4TW
         uoF1ArvDxkIxUQysW9kuD5DifdnoNixG3he3HjiK8lqBfpG2UKct4Qf2iNrsaHk6jk6s
         VF2w7AeGJR7HA/6wS0l6I58z33G88QrqDoT64/2EuQhNWqhUaVmrR31zdR9bNKSV3Lcv
         e8SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813965; x=1797418765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yrt5TJGaL6lQ0aKHbNyoeSvoZo3tV4X6157FABM7t+g=;
        b=GjdngsegHwX06YSgFXU9/Wwo7dzIRXJL7MTRPn+xYAxKkmp8C2+aJCaSPvglCt7sl+
         zL/rjj4cre2sFsEe9T9XLIx1YGgYqZJR23WPdcKoUJh1L3FgGWLHJ7wi/LWzpX+7eQi/
         VhQhZUwThkl50vQMMLAj0oKJustxc48GFxFVqRV/JlcDVDg4TtQxY9L2kxptnSVhlTtP
         m6NDIgvb1MuQLvNTMRK7REW5F07TMsh4bnzRsEyy1TgCVoOTR3sBhpefs0GtnRQw5y4V
         QZzt2gcIZ8VnXR21YHub9T6CkenHdg48WDpB82INZUFZRZ02b6/174g0L1f4rkjOjCDR
         uAgw==
X-Forwarded-Encrypted: i=1; AL+hErGEKQQMYEIVitv0X5A4SmMVsWETMc09H+fIGcPU9tq2yMxrOZY5gPOwwZZ6R8MUVT5WWDmF/VRVnAblqX4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kDpdmplUtUmviftzNR8cf66BzjOeSYW4p10ZfOKTtzgX8PCyw
	5KExGVS4rCdzf+r4/CLuA4f97GyMNHxaqLkfpmUq04F5WjZg5NvHLZ9X/xO98b5wxdsAOkAbpsa
	7yca6Bv8mYqz/ghF/xAA3w5Im68tfrt0g9WIFLcICidO1ir0HXE3K/LwYKN1o3gHLNv7Icj3Ors
	cXjmC9yC019gaNY+Ig3eEJnXf82RaIr6rwYszPCzL9Cw==
X-Gm-Gg: AZFdTZdDZrmMZTIO9SrkrRKUF035EqD1TiQJralHRajIqkDtlVbSbNo1HRmQTiVMs0C
	Yj1TB4oHqAvfnAvpsKZCnNwS52Rb6MKy1aiBqdIhFa9zloJvvVYNguvvVT1NparWQfZ5b+JaRtu
	CqS/BYHR+J1urbspXOwO0mMQopzu6ymhxNNWjIQVZJGWVpHviHMIyJHIdUNA==
X-Received: by 2002:a05:690e:1348:b0:67c:1ebe:3850 with SMTP id 956f58d0204a3-6802d92730amr1105310d50.12.1796813964610;
        Wed, 09 Dec 2026 02:59:24 -0800 (PST)
X-Received: by 2002:a05:690e:1348:b0:67c:1ebe:3850 with SMTP id
 956f58d0204a3-6802d92730amr1105300d50.12.1796813964007; Wed, 09 Dec 2026
 02:59:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
 <20261207-safety_fix-v1-2-ff8edc23f44c@oss.qualcomm.com> <sashiko-outbox-256424@kernel.org>
In-Reply-To: <sashiko-outbox-256424@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 18:59:12 +0800
X-Gm-Features: Aa3M54rhjTU4b_EACo8ptYvGCIO6QZnuX0nVngjsPxTEfOETcm8Ghye2LAeUrZQ
Message-ID: <CAPTcHHR0XUYgfMZbRy8UhPwS1zy9s3xYerH-v34UgMsjjbAhLA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
To: sashiko-reviews@lists.linux.dev
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1frAuEgJwl65CGCW8BWcEZUivpOGzo6_
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b19348f cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=HzlU-vHkgEsbT0y-KmYA:9 a=QEXdDO2ut3YA:10 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: 1frAuEgJwl65CGCW8BWcEZUivpOGzo6_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX3Fb+dP4NQKYM
 x9+hDZ+x1sqnrIcxBwGiX+25OPLT/shOUjmTtYtjT+Q4Fuyow4XGcyrt+jGPZVuo4UjSxm9LPMZ
 uIp4bPsyshq+p2LiebTuFjRmgkURK7WhI8Thb5uFALpse5JR5tL25sOaPTNUQhqo1eP3QBYVQnS
 v3+vozk22e407dS1eS6FT6+RrlsamE77lRtKfavPgTYgvExk6kquVaif8Yi88Kpl3eAomNZEonI
 adf4QFLhTWNLGksqav7qexA7AJHidBns/2YcR91Yalon/SMOL0tF6jzvQ+0BRs1f+C9gcVPFgtF
 dqK60Dxz6lHB9Qccdm3SD+jLWRrOs3KEdyscOSOk90nyA1zdPshvEyet2B1rW8ZP8NjJOP9fc2g
 JorGXQa0e2xP3U0GIFs7af8RBhsYKk2rY4MDZqzwD8bWxi/7I77/HqBnPHk39cH6QFmI8nL/wRz
 kPjsAnW+UXNxFY4wR4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX6w39KB5FEe9r
 +xp0vOso6TaJ84fXAjoN8hQQVILEQIQYkLaREvZaAZHUygeR3tiAclAYCExoLlNEyQz+0IDgHFL
 LdQlTONS5RQi3khwOP0S+DSddE9Ncxk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090040

On Tue, Dec 8, 2026 at 8:14=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] net: stmmac: phylink_start() races ahead of
>   stmmac_request_irq() on sfty_irq
> - [High] net: stmmac: stmmac_xdp_open() leaves sfty_irq disabled and
>   unbalanced
> - [High] net: stmmac: disable_irq() on IRQF_SHARED sfty_irq breaks
>   co-sharers
> - [High] net: stmmac: dwmac5_safety_feat_config() enables IRQs on
>   disable path
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() omits W1C clear on
>   MAC status
> - [Medium] net: stmmac: dwxgmac3_safety_feat_config() touches FSM/DPP
>   when asp =3D=3D 4
> - [Medium] net: stmmac: XGMAC_RXFCEIE enabled unconditionally without
>   error entry
> - [Medium] net: stmmac: request_irq() auto-enables safety MSI before
>   disable_irq()
> - [Medium] net: stmmac: inverted safety IRQ enable/disable order and ISR
>   race
> - [Medium] net: stmmac: incomplete FuSa drain on NULL safety_cfg and
>   hw_setup()
> - [Medium] net: stmmac: unbalanced disable_irq() on stmmac_mac_link_up()
>   early return
> - [Low] net: stmmac: link-event netdev_info() spam and commit message
>   mismatch
> --
>
> commit 534ec35a2461c456f3fe679dc97d786d53fd2c50
> Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
>
> net: stmmac: fix MAC safety IRQ storm before handler registration
>
> This commit updates dwxgmac3_safety_feat_config() to mask safety interrup=
ts
> and drain stale status registers when given a zeroed safety_cfg, disables
> safety features during stmmac_hw_setup() and disables priv->sfty_irq afte=
r
> request_irq(), and toggles safety features and priv->sfty_irq on link up
> and link down.
>
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > index 09194b9d8322e..38de6ff944397 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
> > @@ -839,26 +839,80 @@ static int
> >  dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
> >                           struct stmmac_safety_feature_cfg *safety_cfg)
> >  {
>
> [ ... ]
>
> > +     if (safety_cfg) {
> > +             /* 1. Mask all safety interrupt sources */
> > +             writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > +             writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +             value &=3D ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
> > +             writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
> > +
> > +             value =3D readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
> > +             value |=3D XGMAC_DPP_DISABLE;
> > +             writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
>
> [Severity: Medium]
> Should the FSM and DPP register accesses here (and the
> XGMAC_MAC_DPP_FSM_INT_STATUS and XGMAC_DMA_DPP_INT_STATUS reads/writes
> below) be skipped when asp =3D=3D 0x4?
>
> The enable path later in dwxgmac3_safety_feat_config() returns early when
> asp =3D=3D 0x4 because those cores only implement ECC protection for exte=
rnal
> memory without on-chip FSM or data-path parity blocks.  Running this path
> unconditionally reads and writes unimplemented registers on asp =3D=3D 0x=
4
> hardware during stmmac_hw_setup() and stmmac_mac_link_down().
>
This need to be fixed, need to add asp check in disable path as well.

> > +             /* 2. Drain stale status registers */
> > +             readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
>
> [Severity: Medium]
> Does this need to write the read value back to
> XGMAC_MAC_DPP_FSM_INT_STATUS?
>
> dwxgmac3_handle_mac_err() clears this register with a read followed by a
> writel() of the same value.  A bare readl() leaves write-1-to-clear MAC
> DPP/FSM fault bits latched, which can keep the safety interrupt line
> asserted across request_irq().
>
In fact, the XGMAC_MAC_DPP_FSM_INT_STATUS clear way is determined by
RCWE, ROC for RCWE=3D0 and W1C for RCWE=3D1. So instead blindly ROC or
W1C, we should check the RCWE and do the clear accordingly.

> [ ... ]
>
> > +             /* All-zero cfg: disable-only path, return without re-ena=
bling */
> > +             if (!safety_cfg->tsoee && !safety_cfg->mrxpee &&
> > +                 !safety_cfg->mestee && !safety_cfg->mrxee &&
> > +                 !safety_cfg->mtxee && !safety_cfg->prtyen &&
> > +                 !safety_cfg->tmouten && !safety_cfg->edpp &&
> > +                 !safety_cfg->epsi)
> > +                     return 0;
> > +     } else {
> > +             safety_cfg =3D &all_safety_feats;
> > +     }
>
> [Severity: Medium]
> When safety_cfg is NULL, which is the default on Device Tree platforms,
> this else branch skips draining stale safety status registers before
> re-enabling safety features on link up.
>
Clear is only needed before disable, because the error can only be
accumulate if the previous status is enable. If the previous status is
disable, you don't need to do drain before enable.

> In addition, stmmac_hw_setup() calls stmmac_safety_feat_configuration(pri=
v,
> false) before stmmac_mac_set() and stmmac_start_all_dma(), and the disabl=
e
> path only clears correctable ECC interrupt enables without touching
> XGMAC_MTL_ECC_CONTROL.  Any uncorrectable or newly latched fault after MA=
C
> and DMA start therefore stays pending until link up and can immediately
> trigger a safety interrupt and interface reset.
>
Yes, MTL_ECC_CONTROL also need to be disabled.

> > +     /* 4. Enable MTL Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
> > -     value |=3D XGMAC_ECEIE; /* EST Memory Correctable Error */
> > -     value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error */
> > -     value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error */
> > +     value |=3D XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
> > +     if (safety_cfg->mrxpee)
> > +             value |=3D XGMAC_RPCEIE; /* RX Parser Memory Correctable =
Error */
> > +     if (safety_cfg->mestee)
> > +             value |=3D XGMAC_ECEIE;  /* EST Memory Correctable Error =
*/
> > +     if (safety_cfg->mrxee)
> > +             value |=3D XGMAC_RXCEIE; /* RX Memory Correctable Error *=
/
> > +     if (safety_cfg->mtxee)
> > +             value |=3D XGMAC_TXCEIE; /* TX Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
> >
> > -     /* 3. Enable DMA Safety Interrupts */
> > +     /* 5. Enable DMA Safety Interrupts */
> >       value =3D readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
> > -     value |=3D XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Er=
ror */
> > -     value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error */
> > +     value |=3D XGMAC_DCEIE;  /* Descriptor Cache Memory Correctable E=
rror */
> > +     if (safety_cfg->tsoee)
> > +             value |=3D XGMAC_TCEIE; /* TSO Memory Correctable Error *=
/
> >       writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
>
> [Severity: Medium]
> Why is XGMAC_RXFCEIE (BIT(16)) added and unconditionally enabled here
> without being mentioned in the commit message or wired into
> dwxgmac3_mtl_errors[]?
>
> dwxgmac3_mtl_errors[16] is still { false, "UNKNOWN", "Unknown Error" }, s=
o
> an RXF correctable error logs as UNKNOWN and dwxgmac3_safety_feat_dump()
> skips index 16.  Neither XGMAC_RXFCEIE nor XGMAC_DCEIE is gated by
> safety_cfg either, so a caller enabling only a subset of features still
> enables both interrupts.
>
RXFCEIE is new, need to define a new type in stmmac_safety_feature_cfg
strruct, and update dwxgmac3_mtl_errors accordingly.
XGMAC_DCEIE is not a valid error type, need to delete it.

> > diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/driver=
s/net/ethernet/stmicro/stmmac/stmmac_main.c
> > index ca4c7fb11b73f..86e022cdf6ecc 100644
> > --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> > @@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_con=
fig *config, unsigned int mode,
> >       return 0;
> >  }
> >
> > +static void stmmac_safety_irq_configuration(struct stmmac_priv *priv, =
bool en)
> > +{
> > +     if (priv->sfty_irq > 0 && priv->sfty_irq !=3D priv->dev->irq) {
> > +             if (en)
> > +                     enable_irq(priv->sfty_irq);
> > +             else
> > +                     disable_irq(priv->sfty_irq);
> > +     }
> > +}
> > +
> > +static void stmmac_safety_feat_configuration(struct stmmac_priv *priv,=
 bool en)
> > +{
> > +     if (priv->dma_cap.asp) {
> > +             if (en) {
> > +                     netdev_info(priv->dev, "Enabling Safety Features\=
n");
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr, pri=
v->dma_cap.asp,
> > +                                               priv->plat->safety_feat=
_cfg);
> > +             } else {
> > +                     netdev_info(priv->dev, "Disabling Safety Features=
\n");
> > +                     struct stmmac_safety_feature_cfg disable_cfg =3D =
{};
> > +
> > +                     stmmac_safety_feat_config(priv, priv->ioaddr,
> > +                                               priv->dma_cap.asp, &dis=
able_cfg);
> > +             }
> > +     } else {
> > +             netdev_info(priv->dev, "No Safety Features support found\=
n");
> > +     }
> > +}
>
> [Severity: High]
> Does passing an all-zero disable_cfg break DWMAC5/GMAC4 platforms that us=
e
> dwmac5_safety_feat_config()?
>
> Only dwxgmac3_safety_feat_config() was updated to treat an all-zero
> safety_cfg as a disable-and-drain request.  When dwmac5_safety_feat_confi=
g()
> receives disable_cfg =3D {}, it never clears previously enabled bits or d=
rains
> status registers and still unconditionally sets RPCEIE, ECEIE, RXCEIE,
> TXCEIE, and TCEIE, so stmmac_hw_setup() actively enables MTL and DMA ECC
> interrupts before request_irq() and stmmac_mac_link_down() leaves them
> enabled.
>
This concern makes sense. dwmac5_safety_feat_config also need to be
re-arched to the same as dwxgmac3_safety_feat_config because such
interrupt storm issue also exist in GWMAC4 platforms theoretically.

> [Severity: Low]
> Because stmmac_safety_feat_configuration() is now called on every link up
> and link down, these netdev_info() calls will log on every link transitio=
n,
> including "No Safety Features support found" on all hardware without ASP
> support.
>
link down/up doesn't happen frequently in real world, keep it should be fin=
e.

> Separately, the commit message does not match the diff: it states the
> disable call is at the end of stmmac_hw_setup() and refers to an existing
> re-enable call after request_irq(), while omitting both
> stmmac_safety_irq_configuration() and the new XGMAC_RXFCEIE bit.
>
> >  static void stmmac_mac_link_down(struct phylink_config *config,
> >                                unsigned int mode, phy_interface_t inter=
face)
> >  {
> >       struct stmmac_priv *priv =3D netdev_priv(to_net_dev(config->dev))=
;
> >
> > +     stmmac_safety_feat_configuration(priv, false);
> > +     stmmac_safety_irq_configuration(priv, false);
> > +
>
stmmac_safety_irq_configuration will be removed, new XGMAC_RXFCEIE
will be guarded by safety_cfg setting.

> [Severity: Medium]
> Is the ordering of safety feature configuration and IRQ enable/disable
> inverted in stmmac_mac_link_down() and stmmac_mac_link_up()?
>
enable irq in link up and disable irq in link down will be removed. So
there are no such concerns after the fix.

> CPU0 (phylink_resolve)               CPU1 (<hardirq>)
> stmmac_mac_link_down()
>   stmmac_safety_feat_configuration(priv, false)
>     dwxgmac3_safety_feat_config()
>       readl/writel(STATUS)           stmmac_safety_interrupt()
>                                        dwxgmac3_safety_feat_irq_status()
>                                          readl/writel(STATUS)  <-- data r=
ace
>   stmmac_safety_irq_configuration(priv, false)
>     disable_irq(priv->sfty_irq)
>
> On link down, hardware registers are modified and drained before
> disable_irq() synchronizes in-flight ISRs; on link up, enable_irq() unmas=
ks
> the line before stmmac_safety_feat_configuration(priv, true) runs, lettin=
g
> stale faults fire immediately.  Even with the order swapped, there is no
> lock serializing stmmac_safety_feat_configuration() against hardirq handl=
ers
> on shared dev->irq, multi-MSI sfty_ce_irq/sfty_ue_irq, or WoL
> stmmac_resume() where priv->sfty_irq remains enabled until phylink_resume=
().
>
As for the fty_ce_irq/sfty_ue_irq, or WoL, these are out of this patch
scope, need to review further and raise in separate patch if needed.

> [ ... ]
>
> > @@ -1200,6 +1232,9 @@ static void stmmac_mac_link_up(struct phylink_con=
fig *config,
> >
> >       if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
> >               stmmac_hwtstamp_correct_latency(priv, priv);
> > +
> > +     stmmac_safety_irq_configuration(priv, true);
> > +     stmmac_safety_feat_configuration(priv, true);
> >  }
>
> [Severity: High]
> Can phylink_start() in __stmmac_open() race ahead of stmmac_request_irq()
> and call stmmac_mac_link_up() before priv->sfty_irq is requested and
> disabled?
>
> __stmmac_open() calls phylink_start(priv->phylink) before
> stmmac_request_irq(dev), and phylink_resolve() runs asynchronously withou=
t
> rtnl_lock():
>
> CPU0 (__stmmac_open)                 CPU1 (phylink_resolve)
> phylink_start(priv->phylink)
>                                      stmmac_mac_link_up()
>                                        enable_irq(priv->sfty_irq) <-- WAR=
N
>                                        stmmac_safety_feat_configuration(t=
rue)
> stmmac_request_irq(dev)
>   request_irq(priv->sfty_irq, ...)
>   disable_irq(priv->sfty_irq)        <-- depth =3D 1 while link is UP
>
> On fixed-link, in-band PCS, or already-linked PHY setups, this triggers
> unbalanced enable_irq() warnings, re-enables FuSa interrupts before
> request_irq(), and leaves desc->depth at 1 while the link is up so the ne=
xt
> link down pushes depth to 2 and permanently disables priv->sfty_irq.  In
> addition, if stmmac_request_irq() fails and jumps to irq_error,
> phylink_stop() can invoke stmmac_mac_link_down() and call
> disable_irq(priv->sfty_irq) on an unrequested or already-freed IRQ.
>
> [Severity: Medium]
> What happens if stmmac_mac_link_up() hits the unsupported-speed early
> return before reaching stmmac_safety_irq_configuration(priv, true)?
>
> For example, genphy_read_status() can leave phydev->speed as SPEED_UNKNOW=
N
> while phydev->link is set, causing stmmac_mac_link_up() to return early
> without calling enable_irq(priv->sfty_irq) while phylink_link_up() still
> marks the link up.  On the next link down, stmmac_mac_link_down() calls
> disable_irq(priv->sfty_irq) a second time, bumping irq_desc->depth from 1
> to 2 so later valid link-up events only decrement depth to 1 and leave
> safety interrupts silently masked.
>
stmmac_safety_irq_configuration will be removed, so all of those
concerns will not exist anymore.

> [ ... ]
>
> > @@ -3993,6 +4019,8 @@ static int stmmac_request_irq_multi_msi(struct ne=
t_device *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: Medium]
> Does calling request_irq() with flags 0 here auto-enable priv->sfty_irq
> before stmmac_safety_irq_configuration(priv, false) disables it?
>
Yes.

> Without IRQF_NO_AUTOEN, __setup_irq() immediately starts and unmasks the
> exclusive MSI line before request_irq() returns, leaving a window where a=
n
> already-asserted safety fault can fire and storm before disable_irq() run=
s.
>
This is exactly what this patch intend to fix, mask and drain the HW
safety interrupts before request irq so that no stale errors
accumulated inthe safety status registers when request irq.

> > @@ -4130,6 +4158,8 @@ static int stmmac_request_irq_single(struct net_d=
evice *dev)
> >                       irq_err =3D REQ_IRQ_ERR_SFTY;
> >                       goto irq_error;
> >               }
> > +             /* disable the irq at bootup and only enable at link up *=
/
> > +             stmmac_safety_irq_configuration(priv, false);
> >       }
>
> [Severity: High]
> Can disable_irq(priv->sfty_irq) break other devices sharing this
> IRQF_SHARED interrupt line?
>
> Calling disable_irq() masks the entire line at the interrupt controller,
> starving co-sharing devices whenever the Ethernet link is down.  Worse,
> when __stmmac_release() closes the device while desc->depth is 1,
> stmmac_free_irq() calls free_irq(priv->sfty_irq, dev) without balancing t=
he
> disable; because another action remains on the shared IRQ, __free_irq()
> does not reset desc->depth and the shared line stays disabled permanently=
.
> Masking should be done in the MAC hardware registers before request_irq()
> rather than toggling the Linux IRQ line.
>
> [Severity: High]
> Does stmmac_xdp_open() leave priv->sfty_irq disabled and unbalanced when =
an
> XDP program is attached or detached on a running interface?
>
> stmmac_xdp_set_prog() calls stmmac_xdp_release() and stmmac_xdp_open()
> without stopping or restarting phylink.  stmmac_xdp_open() calls
> stmmac_request_irq(), which disables priv->sfty_irq (desc->depth =3D 1), =
and
> because phylink already considers the link up, stmmac_mac_link_up() never
> runs to re-enable it; the next link down or close then calls disable_irq(=
)
> again and pushes desc->depth to 2, permanently disabling safety interrupt=
s
> on subsequent link-up events.
>
stmmac_safety_irq_configuration will be removed (mask HW safety makes
sure no stale errors accumulated before request irq), so no such
potential issues anymore.

pw-bot: cr

Best Regards,
Hongmei Xu
