Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426965;
	b=MXpAba2pYCb1BQUWRrKZnD9zW4UqGdoA29ZisZu71IQUBDFuRKXB/C2RUxhgIvga9S7V
	 89YSlaSJpmAw5NZh6yE1Mwp9No3wWJBlP2WQcC+F1plFJq83mFWmTaSCTBwPHmWY/Wsre
	 Ft9+Wq5HVhx+Q8H9XGec9nHQCBN/ej09ZYPRMGmkrqlamXdjaDLqSuTLbR4HY2I7HTUK7
	 g/r1uqfSWDpGC0AtVte/Kk+b6c+ISmPYTJfRgkR64fM77GseR7332tTEScx/wvq8sFeoa
	 xT8Py/wmT2eFOoXeUlzoOqrA4er//197rDGaieE81jx+JL1v11aUHyxHE6yChH+dtxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
	b=VEtzV4Jp8+T5XtJkYQ0FaPMyS5xbefKOY2RSRIYH6+K/Pk9jplJRY0yGRJKRG0hE4ghf
	 1IlZ39W2P55hOxZspBRnnmMcvanEIuzEWNoG+IrJV2K/V7f1hmpKzAS0yNNk/Z05n5rYI
	 JQxdIOykB7QeXgMtNx4Ye1WNppExArlblb0dKSBuKY+rCijkm0hQYv5GrGnSFGZxJXa28
	 yR+Xf+tAi/TYUsiiXNYDet9nFXro4s9/sq++Yf6DJYxTs8oSneTO84wKKBRFqUKDSvjZ/
	 CFUcrQ7MIsMGt3XH9143yDyoeEyFPk+GNWzwBiV0Oym0fuj/wig7glWCqUC5PUghy8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HImLwR7/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfwZ3QZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FF7606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FF7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HImLwR7/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VfwZ3QZZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgmT900169
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=; b=HImLwR7/uFBOX+2Z
	DWMBxWfl1TKsF4RiCw54IseYLx81EC5LGFZBmQTkwq15dQk+AXbReiWK9CrNcyQU
	5WACROJF90ezDnfZPQGeQTY2xRMQ3LYORBM4li9yV6KMXrNxZMQRVid8hr4aPUiO
	wgcjsgmwj4/t4FX57Up0Le8NuQ3w/cPCyMldxVlKa/K9L8rSJLCgOUuzOM9dXiFW
	eCvTGOWopbbc/bXLLWTKiUZbFYzTJGsQR3CIvZ+YerVemQzUlEwUWmpr+N+JgP1n
	+FViOUigEHQKH6hRSLJju1vdLRSTF1AR6Ty2Wkkgk+A82DIBAZ02zELymhzvzjJO
	o6LKEw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sypc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:16:03 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b7c5c67171so5779387b3.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426963; cv=none;
        d=google.com; s=arc-20260327;
        b=nJ/b62wB/MYpLWA+w6g4dcm5ZaD9vC9t2tbj9KW2FXr96psWnmbeGMlUA0IS6KvoNi
         KDJFVu9LK3hLMWQItsrAzRyZFW+w4m+la2Ap8b7ysbDkeveB2Nvi8ZcEavYD3yiG9Qe9
         kMOcOXs3QoeT08JZ8dxuzXMXi0z2OUEUDXs3bV6QQlXtDyfzNYPL3OyWAdPVNAFmW+jg
         IMcuddxAmoaPGlUHOmLvvAiL43Y89J4yrFrMZVMyzLTveEecDxHzT05F4o9G9Bgdwd59
         lp6/yv3p3gqjvWpzxBmorFC2SU32e/xo/fJ60V6xrzT045GC076cvBHGWO0g52gPicJw
         rb8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
        fh=F+PskcCfwoALlCRhYvaU+kmRc6zMOFEHZqXpqppGw28=;
        b=XkTMRjRAAzLc89xMW24KdnYTXfwi9o8EuN1/v3U+4iTfEBpBHAaFwFyLcrgLUUn1GM
         FyiWPQC4WBXPEN79ETIgxrE4i2sHuund++chM8KwYBB7Mzy4iA8kVh0hUY33/U3bMKdH
         fsDeavmy/XNCGDtzjJFFVp2D2Kmjn1qOLjjM6x9PQ0pDKi6JrwXf0neYXMrGYuT+ENXb
         zNqtBm4aWiLVc7fl0yPTAb/TRHemLpoeuClzRgVMn2YuPidkvDfX28pD7ALo3sQZFFqT
         /JUTptRRSToihvLEqkn97lMa8JBJG98eABor+dGuXlaAn9JtRDPlDHifHp4mDAV+8TD0
         Qseg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426963; x=1798031763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
        b=VfwZ3QZZZlLMTroVZq1sSEnFYogIdh0akdwXGSfC21AQwt8RTejGBrOqqOwZFawZMI
         ai3r0OM+igrdc8DfVD9N9LDdEhyZenauEDbKe7c5CCtSBfcAKHOi5p+fOOaTPGoOVBCl
         se5pUVQYfRmJsUPc1kWgTf7jznDySIe3GZ0LpC0ABZNARAclZgbQcQFj2xZSdfIx3poi
         7JsoULjvxRNlR2GQXFoAubFULeM0huIrOXuYYQ8NliUwZ2ZPYhJ2CPCcQfvjdkgQ0uOP
         GiXRoeyIFmC3X03TzI12QGH+BDuCYumXm4scQTrphksUMYpc9L3Khja4BLRxqzgXgbGk
         qfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426963; x=1798031763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EYiByd4UYR7dQAZN1uKLkcyzXSWpuNCfB1Tvfvj/DVg=;
        b=Xlrg0i142KaHjgdZaIHOnCrGjZlk3gBT9z4F2wIXCwqZbuc0y9FLKtR6XtOEcO2rFs
         MlyYVObKMTg1as+7Zl71MmKy70REOcQKu3u8AryzIIeiiIkmFPrZWt2McLk7DsP0m9nC
         5qBmymR0DAQaogx84ZiiFUmqgEv9yBmqsHYygjo6zVRbAe4X+6ttQKneRVIFyI8VOw3J
         Coxjg+spTUSYd45qzDmI+EGobtydC4dyoaGAFtQJFnXnYjDYDTmyF8FoVXXMdTulgyYi
         Jxy7rIVfJk43hVqEfYnroM2VpAEa4jOqGwi/mtwkFtZyuE2LcnAsTyyfypNSSdFuqaFy
         U/Zg==
X-Forwarded-Encrypted: i=1; AL+hErHK730EFxekWZdUrgW3YsDOjE+m3v7brnXXBilwieMt2f6WVc0FOd2uSSvoZxRnT1GXpu7rrkdfCK/SquE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD3sQGK+kdhUmunlEE0Pua/E34B3g2sWyFvBJ1kSq8f6y/R3xk
	kjivgkZRTiqP/+ImazwZ4SEjau6qSmZ2AJIPMazshlUkA7vBxJH1vCZ6Bdz/uExUxGk5saiqkzf
	tvs/zzO7U+sMVunAv6Tf2rIqnvQoOHxtImeCCSfqYMb7Q/7aQuw8js0V6i4Wc3Sw6/91Njgb69y
	4NaZiVTzthrKG1cHSA/REJ+X22GjtiJmic/8mPPynibw==
X-Gm-Gg: AZFdTZcIjGSwxOO5tuZgU0tegfzk+s8ENS4T3dvMY3cQHrbkz5L4jl0jwAdlpLdLNcg
	UHYcO24lGXvgYSfWlQWMWwdPjveuJ+1VkgrZSNW3G8++Jz9bb/OkOQ6ERWDzh/YYtVPxa8XF5Xp
	L20Q9tysIbszNAdSHJ8q/AlA5y5qqnA3BnfGVl2awE8iEC8lYHQzx36yqIRAkmNmkAGk6npg==
X-Received: by 2002:a05:690c:c390:b0:8b5:658b:3b4b with SMTP id 00721157ae682-8b7bf277b16mr6972137b3.43.1797426963144;
        Wed, 16 Dec 2026 05:16:03 -0800 (PST)
X-Received: by 2002:a05:690c:c390:b0:8b5:658b:3b4b with SMTP id
 00721157ae682-8b7bf277b16mr6971877b3.43.1797426962659; Wed, 16 Dec 2026
 05:16:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-4-e99cdbf3121d@oss.qualcomm.com> <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
In-Reply-To: <bbd36df7-ea7b-4c1d-a6bf-1c5ee2c5f205@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:45:49 +0530
X-Gm-Features: Aa3M54pOOvsI84PX4-L4olFExDySEiiMzbw_ZRJB_be5oJ09P_tBXOqwsw-P8hA
Message-ID: <CAGptzHMSrh=wumzrxW+RszWw=6RPXPEd0BMfKSqrSBVrEP7tvg@mail.gmail.com>
Subject: Re: [PATCH 4/6] drm/msm/adreno: Program the SMMU aperture when the
 secure world can't
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX8S1/BG1z6Pfl
 G7WGJwmth5u8shyQkPzzpqPPe5ECVeCDbr5zaY0dQ3dKzTJNO8fu5LkjqMCFEVIJthWFXONdW89
 aoZpgLhazqmOGyaBGLWo4s4oM6fIHbli3Nt/PTSVYuDAc11+6T2MVQXzJdhP5RdwagJ3jVZPdGh
 Fm5y17Ut1XDqcB1+qV8QOBMvtVNIRhNM2nK3BKALNo14M49B91VQQ5qPPvDAbO5A/ZEtOUfD72V
 WzWGEiILV5LGdmY4bS+VrBbTzqGwqNUREJ5fq9V3Dm+OVqhaMZhiU6P38vvYhm7AEllrULzWwlA
 QRXqJP0tBscaUMYqCDkGMv2Byfq80qHuXevBUaRtlaH80+B5X3GWWnfeO+Vjve9R1PaAOi07mQl
 +/itwZ+i7UZfxSUfWn3QXLrchXD2ujEhb9M4a2OicflVoObjAcLV24E/zG+AaqX3FQIh1l3KATk
 7erdL6AQ/848AYAXJJQ==
X-Proofpoint-ORIG-GUID: 2Eo26e4rX8lHbXp2yW5n8Vyr9uG4sIfr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX4eIlegNv5ZEl
 y5Vg1AkENobIbBLs+nbRnD3ebAY1Ud3POnjeOwHxMpV4jiFzkoXAd9jr5YFf/I7TAv7M4T3waYf
 hFBYA3h43ZKw95LOur9Pl927ABxIOVg=
X-Proofpoint-GUID: 2Eo26e4rX8lHbXp2yW5n8Vyr9uG4sIfr
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228f13 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8 a=nxMDrzxvL3XqwPi0o8cA:9
 a=QEXdDO2ut3YA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

Hey Konrad,

On Wed, Dec 16, 2026 at 6:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/18/26 2:08 PM, Puranam V G Tejaswi wrote:
> > The CP switches pagetables by writing the GPU SMMU context bank
> > registers itself. It reaches them through the CX SMMU aperture, a
> > register block in the GPU, which has to point at context bank 0. The
> > secure world normally owns this block and programs it when
> > adreno_hw_init() calls qcom_scm_set_gpu_smmu_aperture().
> >
> > Some platforms have a secure world that does not implement this. Nothin=
g
> > programs the aperture on these platforms, so the CP cannot switch
> > pagetables.
> >
> > If the SCM call is not supported, program the aperture from
> > adreno_hw_init() instead. Point the GC aperture at context bank 0 and,
> > on GPUs with LPAC, the LPAC aperture at context bank 1, the same way
> > the secure world does. Disable the other apertures. The SCM call is
> > still used whenever it is supported.
> >
> > The values depend on where context bank 0 sits in the GPU register
> > space, which differs between GPUs, so they come from a register list in
> > the GPU catalog. The aperture region comes from DT. If DT describes the
> > region but it cannot be mapped, fail probe. Add the lists for A702,
> > whose entry Shikra's GPU also uses, and for A753.
> >
> > Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
> > ---
>
> Rob, Sumit - how does this fit in with the secure mode work?
>

I have already talked to the GPU team about this, with the open boot
stack on Shikra it's rather the TF-A which should configure this
special GPU aperture with appropriate xPU protections.

Doing it in kernel will rather not allow GPU to be involved in
security use-cases, so let's not merge this stuff in kernel which will
then become an ABI difficult to revert.

-Sumit

>
> >  drivers/gpu/drm/msm/adreno/a6xx_catalog.c |  9 ++++++++
> >  drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 10 +++++++++
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.c   | 37 +++++++++++++++++++++++=
++++++++
> >  drivers/gpu/drm/msm/adreno/adreno_gpu.h   | 21 ++++++++++++++++++
> >  4 files changed, 77 insertions(+)
> >
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c b/drivers/gpu/dr=
m/msm/adreno/a6xx_catalog.c
> > index 4ef2bd6e7ad2..fe1902b8de16 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_catalog.c
> > @@ -736,6 +736,14 @@ static const struct adreno_reglist a702_hwcg[] =3D=
 {
> >       {}
> >  };
> >
> > +/* GPU aperture: GC to CB0, other apertures disabled */
> > +static const struct adreno_reglist a702_aperture_reglist_regs[] =3D {
> > +     { 0x00, 0x000a8000 }, /* GC: CB0 */
> > +     { 0x08, 0x00000000 }, /* CTRL: GC only */
> > +};
> > +
> > +DECLARE_ADRENO_REGPAIR_LIST(a702_aperture_reglist);
> > +
> >  static const struct adreno_info a6xx_gpus[] =3D {
> >       {
> >               .chip_ids =3D ADRENO_CHIP_IDS(0x06010000),
> > @@ -1198,6 +1206,7 @@ static const struct adreno_info a6xx_gpus[] =3D {
> >               .quirks =3D ADRENO_QUIRK_HAS_HW_APRIV,
> >               .funcs =3D &a6xx_gmuwrapper_funcs,
> >               .zapfw =3D "a702_zap.mbn",
> > +             .aperture_reglist =3D &a702_aperture_reglist,
> >               .a6xx =3D &(const struct a6xx_info) {
> >                       .hwcg =3D a702_hwcg,
> >                       .protect =3D &a650_protect,
> > diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/dr=
m/msm/adreno/a7xx_catalog.c
> > index 9465ffa3dd12..43d681aa3c2e 100644
> > --- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> > +++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
> > @@ -279,6 +279,15 @@ static const struct adreno_reglist_pipe a7xx_dyn_p=
wrup_reglist_regs[] =3D {
> >
> >  DECLARE_ADRENO_REGLIST_PIPE_LIST(a7xx_dyn_pwrup_reglist);
> >
> > +/* GPU aperture: GC to CB0, LPAC to CB1, other apertures disabled */
> > +static const struct adreno_reglist a753_aperture_reglist_regs[] =3D {
> > +     { 0x00, 0x000c0000 }, /* GC: CB0 */
> > +     { 0x04, 0x000c1000 }, /* LPAC: CB1 */
> > +     { 0x08, 0x00000002 }, /* CTRL: GC and LPAC */
> > +};
> > +
> > +DECLARE_ADRENO_REGPAIR_LIST(a753_aperture_reglist);
> > +
> >  static const struct adreno_info a7xx_gpus[] =3D {
> >       {
> >               .chip_ids =3D ADRENO_CHIP_IDS(0x07030001),
> > @@ -465,6 +474,7 @@ static const struct adreno_info a7xx_gpus[] =3D {
> >                         ADRENO_QUIRK_PREEMPTION |
> >                         ADRENO_QUIRK_IFPC,
> >               .funcs =3D &a7xx_gpu_funcs,
> > +             .aperture_reglist =3D &a753_aperture_reglist,
> >               .a6xx =3D &(const struct a6xx_info) {
> >                       .protect =3D &a730_protect,
> >                       .pwrup_reglist =3D &a7xx_pwrup_reglist,
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.c
> > index 54f337475231..c3c84629c5f4 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> > @@ -675,6 +675,13 @@ int adreno_hw_init(struct msm_gpu *gpu)
> >               ret =3D qcom_scm_set_gpu_smmu_aperture(0);
> >               if (ret)
> >                       DRM_DEV_ERROR(gpu->dev->dev, "unable to set SMMU =
aperture: %d\n", ret);
> > +     } else if (adreno_gpu->aperture) {
> > +             const struct adreno_regpair_list *list =3D
> > +                     adreno_gpu->info->aperture_reglist;
> > +
> > +             for (int i =3D 0; i < list->count; i++)
> > +                     writel(list->regs[i].value,
> > +                            adreno_gpu->aperture + list->regs[i].offse=
t);
> >       }
> >
> >       for (int i =3D 0; i < gpu->nr_rings; i++) {
> > @@ -1193,6 +1200,32 @@ int adreno_read_speedbin(struct device *dev, u32=
 *speedbin)
> >       return nvmem_cell_read_variable_le_u32(dev, "speed_bin", speedbin=
);
> >  }
> >
> > +/*
> > + * Map the GPU aperture, so that adreno_hw_init() can program it when
> > + * the secure world does not.
> > + */
> > +static int adreno_gpu_aperture_init(struct platform_device *pdev,
> > +                                 struct adreno_gpu *adreno_gpu)
> > +{
> > +     struct resource *res;
> > +     void __iomem *base;
> > +
> > +     if (!adreno_gpu->info->aperture_reglist)
> > +             return 0;
> > +
> > +     res =3D platform_get_resource_byname(pdev, IORESOURCE_MEM, "apert=
ure");
> > +     if (!res)
> > +             return 0;
> > +
> > +     base =3D devm_ioremap_resource(&pdev->dev, res);
> > +     if (IS_ERR(base))
> > +             return PTR_ERR(base);
> > +
> > +     adreno_gpu->aperture =3D base;
> > +
> > +     return 0;
> > +}
> > +
> >  int adreno_gpu_init(struct drm_device *drm, struct platform_device *pd=
ev,
> >               struct adreno_gpu *adreno_gpu,
> >               const struct adreno_gpu_funcs *funcs, int nr_rings)
> > @@ -1238,6 +1271,10 @@ int adreno_gpu_init(struct drm_device *drm, stru=
ct platform_device *pdev,
> >
> >       adreno_gpu_config.ioname =3D "kgsl_3d0_reg_memory";
> >
> > +     ret =3D adreno_gpu_aperture_init(pdev, adreno_gpu);
> > +     if (ret)
> > +             return ret;
> > +
> >       adreno_gpu_config.nr_rings =3D nr_rings;
> >
> >       ret =3D adreno_get_pwrlevels(dev, gpu);
> > diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/=
msm/adreno/adreno_gpu.h
> > index 2911d440ab17..021802c6830c 100644
> > --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> > +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
> > @@ -88,6 +88,19 @@ struct adreno_reglist {
> >       u32 value;
> >  };
> >
> > +struct adreno_regpair_list {
> > +     /** @regs: List of register offset and value pairs **/
> > +     const struct adreno_reglist *regs;
> > +     /** @count: Number of registers in the list **/
> > +     u32 count;
> > +};
> > +
> > +#define DECLARE_ADRENO_REGPAIR_LIST(name)    \
> > +static const struct adreno_regpair_list name =3D {             \
> > +     .regs =3D name ## _regs,                          \
> > +     .count =3D ARRAY_SIZE(name ## _regs),             \
> > +}
> > +
> >  /* Reglist with pipe information */
> >  struct adreno_reglist_pipe {
> >       u32 offset;
> > @@ -129,6 +142,11 @@ struct adreno_info {
> >        */
> >       struct adreno_speedbin *speedbins;
> >       u64 preempt_record_size;
> > +     /**
> > +      * @aperture_reglist: Optional GPU aperture register values. Used=
 if
> > +      * the secure world does not program the aperture.
> > +      */
> > +     const struct adreno_regpair_list *aperture_reglist;
> >  };
> >
> >  #define ADRENO_CHIP_IDS(tbl...) (uint32_t[]) { tbl, 0 }
> > @@ -250,6 +268,9 @@ struct adreno_gpu {
> >
> >       bool has_ray_tracing;
> >
> > +     /* GPU aperture, if the driver may need to program it */
> > +     void __iomem *aperture;
> > +
> >       u64 uche_trap_base;
> >  };
> >  #define to_adreno_gpu(x) container_of(x, struct adreno_gpu, base)
> >
