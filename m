Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053840;
	b=Vre6CKJobcCOIiFmQLvM/22nxnodQnRZ1Hjz4loyMiRvvQyyklLM41M4ErnKuak89mtp
	 YVEHdPuzt8PfSYHZtroAVii5rLhRPDzrnrIL/1osYggGGo5EOcJFD4gj6stReSfvOcMDk
	 Nzzug/5CkrYfMVDz5g/GgBulrsBtHY7/S3sL/Cd4ZppeB7Mn1mHJ6bpJH5q3yAbH4wSCS
	 uTg06gOFZyxjxShi6Jrt8FEpfNZiLic1cSRPh87zqVQdJh4xsZbDaM+TpPE2YeFm/+mKT
	 p1Fkt/2ATTjbobULw39nuoxKwcP786ZxZX2gICzh1WL5gy287hC40GqlFq1zYeP0HpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
	b=eMe59ke4Zo9FA6VGxKGJanN2SjzeMXR2hKvAD//oiD9TUE1PZG6yEO3KQGtxmktOKmMr
	 oE50OWawb7dgAjPMqq5BCToNudXz5lHZL5/FGjGetg1jZTqAENfx7RznGR7pArUoZgHqB
	 QxIOQo8MzbQ1vf1OI3QV96Txq/1TASQptI8loOjQerHuKbMWCHwoA/aKm+9ce9/zSKy7I
	 nSatrpUlPwqE6SuSHJjgPSUbs7uIdQLC47jfUu7awD7WpQmb8JHRiKfKr/ZQhE/TsXI9J
	 y/SdqgbHVM0R5zhz9qzCQHewHR9r6r6gPQXhC203tDe8rjdfRDJMLqgXUa8ulrMy1Zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C15606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C15606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkaCJ568210
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:50:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=; b=YGYgImXaYE9OQ6X0
	wmaTXnsP2Jl1twBxgHZJiLD5B0J8BwRE6rkjhHpwfk7397JWl4FJlHlC0vPFB4dA
	kqZCpCNxTTqqCYSIo/ywlZNUbhML0VtBB9/F0dfGGokeZ1S8K0fiBdUxmNXlDXye
	YdFnksskrX9511KggnvJfmmju3q4ecmTyvUYxxJzb8Y+KcEHdi8cmya7PhfW8r//
	VeyJpvQItvU931AQb7pFTqynscgboMXLmAKighEYcb0Ac3PvoR4oA0KGzJtOnWTU
	pZ1HGFJpYRs9VLnaq2XSXaIP1TjImNjYirKqEuQjcFUXbqE8PXLfXg2Fv+Br+zRh
	0eNbZw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skykkkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:50:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so8213875a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053838; cv=none;
        d=google.com; s=arc-20260327;
        b=VKKB7pxjllYAkqEnaMhwzMmUGW0j2UmWTI0I68NsDQsXS4RPPEn9uE4//falNyk4sh
         nhx2MFP0GEa7JtcCuTK2ShfTEpfxRz0A9ZiZrvlMRYLj/2+sh0wa6+XyN6AkCzW+NsMY
         DP9HngPmBkvxIE16u5o7qyg62cpewEijWrWe8HZzKhrhelWpZcEyeEVjX+1Mbb2p1G7E
         RU3Euta5Z1lLuHwmJpW23ZKXcPTocd/pitPfdr0LbY+dyb+x7INaJ5L2RuwcBkHhJIxO
         vbj2VVwu5Ww9yxP5ET6nnLOgTnzGH6VdOnhSRKxsR3ISDECLc+dZZVeH9+jBBgeNyM/w
         T+9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        fh=pOa6bvcSqDZ03uK5pHMjb300OPcNahsp8bLMnaqs/Bg=;
        b=rCtiLrQfMoMWCHdjUkuk7+sN5GlqT7H2YYd4l9N9qb+obvry9xnv5t5AFcxe88v+ic
         AtErdlT76/ZztTGn03tBH14AZtdalQWiLCFF6JXB359AWsP0LjRA+t75Zsu5SF8+H+IT
         Wr/FgbBb8jZ75uQ4TD/SeJPkd+SE+ZXw3kE+61zHL6gH5C6wvcWy4biqs3Q/sZjgQCEs
         m8TCLdGyGY4ZfKknsTAZQlIJb+zrf2gh5dlfihE0vOth9W/ZLJjPoOFqx3t9CFzPgDXc
         Mcn2fV/ho7EKU/evQm4EfwBqfFCzHQ9erhYfPFGAL208sCVkVw6+eC8BNsVphkTFOlCO
         2WHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796053838; x=1796658638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=OT5oC0+bAsyFjAk3KPkCXChO9dQtbn9/VJj+qL/Lq/IsLMfRuqLIj40DwvTU6jmHOZ
         wqHTfRy6aSLR8CMK6aRHfcQZyXB2mLTHUWem7QGsEZL1PQ8ljhDdrOttKwTjiFnEtr3g
         AYmvb6E0bQvQvczYcxGiJiLeih+rqE44kS4KN3694gOAuGpFDbjMVndqlpRRpkXj96Oc
         WKt7D3rLJoLBM1gAnImST4ooHgI8HO777QpWQuRvuj2eM0xZIuHFTZIpLPtUR7/8XF1l
         qy0EqLZhvw41+A0ivRSwa63JtRERmJu65QU9WL9PP4Mu48gLqkquZbFW4rjSic1LIcpc
         iQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053838; x=1796658638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=23nKy10SnNjhPUH5eIeqzC8nXyNaS3SA8Eg2j/n4hmbZci/6JvShs1GCcj2RNv+LFn
         0AI2Xy8mPggfG640F1k71aScdzvlLGHWjcBxWth8JHassPo86u3l/8aRQs2NE3y6gg5Y
         XESNfcOeK6h+y6U/6RyRq/SXnLhNlJVRXRtoVY0aGiYrrU3ndg0fFBxGPdyff4nf4ITQ
         j2fkENWBC67u7WAhEqN4kTWFv5t1euqO9PQGJNS36E4dSwFbYtRLI0MAMke+BTRfc4L1
         gwu17nGyEW5Qe0cVdVwL5ngATZSu6XUWxSd+oH2/s2BekYF4s0sSRuLgCuBJP3M4GROX
         m1eg==
X-Forwarded-Encrypted: i=1; AL+hErHH7Dz96AZ9DGPcSj1HeHf20Vq4tb8SVop8Pep56taWCKZNtAiyCQ7h9NFsxMYH+CNC3iwq4TFyzQoJ5mY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j0HWpp/op2QvkdOaBjG/aLB9XLzLmMjEInGp/eQR/g48EYOXf
	Lqf1/2U/d4ELicwQeKJKRBDw8uFnW6PmTmo8/11QVsNRbSQ0cEyj9AlzPAfRcQ8eCe4O/t0EwfV
	YMnqgT5t/Y6LR4s5kgsIgb5dP9KW3FziUGkK9EnARj/luCuxfqD7o3JyqiYJsoHeq6QDF3eQK9d
	jgjvNH4wEaDNINugrQ89uyHBbZDaCVdphXxfsqzGt4lA==
X-Gm-Gg: AZFdTZeLZlZR4KB2KfeW4Pd6v7ei8dIWcZAuDdGf+HgRXzPout2VTjlq+EEWseyIUvl
	H97mSnnA1r2uUh4goiSp81ohE5Infq3t/8FhbFr/dIYMK0lVduUHsNYZKMl4IlTZWDtiWcwxOnM
	4oMpl1/ouLir+MGcK6Nc0PQCUvYEo+zCWi+Gu65rxSHJlgwfU6wZ3aelWm/A==
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b41cb33a0dmr30929224a91.57.1796053837544;
        Mon, 30 Nov 2026 07:50:37 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id
 98e67ed59e1d1-3b41cb33a0dmr30929184a91.57.1796053836940; Mon, 30 Nov 2026
 07:50:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz> <20261119175002.458988-10-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:50:25 +0100
X-Gm-Features: Aa3M54qWNSZYmejbC4qosuWxYpfnZPHcyDoECcnczN4llW_5i7IJLVAU-5Umd24
Message-ID: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX1UIIb1ccgWQc
 aJ8Jz0vOAOxtacCJautTZWqSvfFQZd8bRLURnGJrFlmjKbedyMb/lue2uHRnuhk9PI0ZYDWdfba
 eLmr62Te25ltOrH0lRHD7yEiuM2W6+ACf3bKmA3zKfZUKV8NlOSMOoROZeO0Z/4+yUWe6lIGPd0
 zZA0Y4JwcewJmW+ykaXDnDovunmO5stViznb5+2mF2+6r4iY9X4uc6xcg41Qvv1hYlHPXQQyypH
 Yubjo0xQn2YcZpD4q9PqnuRsfyzSDzZt0tyZDP9LArulZFpncSoNJ27H9twe8Fa68PnOkQa30/P
 SMwMMgR4+jZVRd/uXocCCPDVlzJL52PnIQmZkLxMBgG9apVbzQCqb7y10sec0y8nQkAmpVinC1X
 bcCMrhJc3TuPuIEDszBPqcyR62cYA5JE4cbYjh8u3uDudRGzFZu244h9Pm5SWligIXEsnvOmJuK
 lPh2d4b7occ0vGxzozw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX77euh9OwPytf
 aW7mZQmpA4Wxk36SOaOZtie5JbAYstQ+sM1V96Xjk0HSVfilB0WMLVr8tGsWbHZUG4EdHLA0Sgs
 emfvQb0yeSNAyTEvIkrsFtDfwuwT8Og=
X-Proofpoint-ORIG-GUID: CoI_gva2XFbkO0RN4Z7KoZrZE1d8j3x0
X-Proofpoint-GUID: CoI_gva2XFbkO0RN4Z7KoZrZE1d8j3x0
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d9b4e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=uilk29dTAAAA:8 a=6h8Mv9ZG8mqaBXYGpqsA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062

On Thu, Nov 19, 2026 at 6:50=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
> card on probe: disabling the function leaves the host interface in
> queue mode, and a second firmware download fails without the reset.
>
> Use the board MAC address and GPIO interrupt when provided. Otherwise
> use the SDIO interrupt.
>
> Prepared with OpenAI Codex.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

[...]

>  /* Probe Function to be called by SDIO stack when device is discovered *=
/
>  static int cw1200_sdio_probe(struct sdio_func *func,
>                              const struct sdio_device_id *id)
>  {
>         struct hwbus_priv *self;
> +       int irq;
>         int status;
>
>         pr_info("cw1200_wlan_sdio: Probe called\n");
> @@ -324,30 +359,75 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
> +       self->is_xr819 =3D id->device =3D=3D SDIO_DEVICE_ID_STE_XR819;

Please fix the global_plat_data first, in a separate patch preceding
$subject patch.

> +       if (self->is_xr819) {
> +               func->card->quirks |=3D MMC_QUIRK_BROKEN_BYTE_MODE_512;
> +               self->pdata_storage.ref_clk =3D 24000;
> +               self->pdata_storage.have_5ghz =3D false;
> +               self->pdata_storage.sdd_file =3D "xr819/sdd_xr819.bin";
> +
> +               if (of_property_present(func->dev.of_node, "interrupts") =
||
> +                   of_property_present(func->dev.of_node, "interrupts-ex=
tended")) {
> +                       irq =3D of_irq_get(func->dev.of_node, 0);
> +                       if (irq <=3D 0) {
> +                               status =3D dev_err_probe(&func->dev, irq =
?: -EINVAL,
> +                                                      "cannot map GPIO i=
nterrupt\n");
> +                               goto free_self;
> +                       }
> +                       self->pdata_storage.irq =3D irq;
> +               }
> +
> +               status =3D of_get_mac_address(func->dev.of_node, self->ma=
caddr);
> +               if (status =3D=3D -EPROBE_DEFER)
> +                       goto free_self;
> +               if (!status)
> +                       self->pdata_storage.macaddr =3D self->macaddr;
> +       }
>         self->func =3D func;
> +       if (self->is_xr819) {
> +               /* Disabling the function leaves the HIF in queue mode. R=
eset
> +                * the single-function XR819 before starting another down=
load.
> +                */
> +               sdio_claim_host(func);
> +               status =3D mmc_hw_reset(func->card);
> +               sdio_release_host(func);
> +               if (status)
> +                       goto free_self;
> +       }
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);

This deserves a separate patch preceding $subject patch.

>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
> -       status =3D cw1200_sdio_irq_subscribe(self);
> -
> -       status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
> -                                  self, &func->dev, &self->core,
> -                                  self->pdata->ref_clk,
> -                                  self->pdata->macaddr,
> -                                  self->pdata->sdd_file,
> -                                  self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> +       if (self->is_xr819) {
>                 sdio_claim_host(func);
> -               sdio_disable_func(func);
> +               status =3D sdio_set_block_size(func, SDIO_BLOCK_SIZE);
>                 sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> +               if (status)
> +                       goto disable_func;
>         }
>
> +       status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
> +
> +       status =3D cw1200_sdio_core_probe(self, func);
> +       if (!status)
> +               return 0;
> +
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +free_self:
> +       kfree(self);
>         return status;
>  }
>
> @@ -408,11 +488,12 @@ static struct sdio_driver sdio_driver =3D {
>         .id_table       =3D cw1200_sdio_ids,
>         .probe          =3D cw1200_sdio_probe,
>         .remove         =3D cw1200_sdio_disconnect,
> -#ifdef CONFIG_PM
>         .drv =3D {
> +#ifdef CONFIG_PM
>                 .pm =3D &cw1200_pm_ops,
> -       }
>  #endif
> +               .of_match_table =3D cw1200_sdio_of_match,
> +       },
>  };
>
>  /* Init Module function -> Called by insmod */
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..35789be747a5 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -27,6 +27,7 @@
>
>  #define SDIO_VENDOR_ID_STE                     0x0020
>  #define SDIO_DEVICE_ID_STE_CW1200              0x2280
> +#define SDIO_DEVICE_ID_STE_XR819               0x2281
>
>  #define SDIO_VENDOR_ID_INTEL                   0x0089
>  #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX     0x1402
> --
> 2.56.0
>

Other than the minor things above this looks good to me!

Kind regards
Uffe
