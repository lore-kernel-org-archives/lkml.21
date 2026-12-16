Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797445238;
	b=oDMe+3nAWy/itF6LEn4a3nhiganWuZPtO0rIEmFpaTxo4aUknQ1QExtkh0ZHMsiBHh6W
	 KWNWo8bjh/WTuBW1CRNdlxTYwFxHOyRLCTXtfpExAFFUPgRAfD5mHu8fq+q3l/D3RomwJ
	 qL4TjTIvKk++bZClElwqIOA5j/XDCJz9H+I0Rn3sC+g1tm3SeLDO/uT/tGhoMoGthsyip
	 xhKionAK9N3YmhCJEuqI+T1XicSzs4vbMrw2yEcxHSfkCKvkpXZlT8UQqg93OJRiktYe+
	 WNRKh7Btfxkg0Pkq+HQ2UvV4C97fH3n7bethrxINRt4Nq8fxQo5sWrtw1e0J10wTMfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
	b=wX2secJbrsLYUXUzJ9BYNz0l6KHVKuvaG2AOjuBGwqSh+P5997A1MkH0pHIw/Etj9qRl
	 SE7A02CwtUicn/3D5FGPmpUxd2V+z02VJOczfj9x0TiWecyDi3+hAdcRUuNfQ0P6ippwk
	 GCO7vXzzQW10js7Itks/4MJY4HrBLyZbl/Hqz3P4lSkvZBfnz2Y48t4JZbp8gC3A764yV
	 /K7djKJDfqCNHeMAbrmlJ4pBxyW7hwiNrQRwqYkoQbjvCsFdvAt1OpTHOp53LlkhtSvP1
	 od5t1u6X2dGIOuUAes08oYSqp1ossrAZas1pgLg6aE2qgZoKwO8SuWQhq//llszT2DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Pnlr/uWi";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6nDdzZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D163F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D163F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnlr/uWi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6nDdzZH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpG0c2594234
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:20:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=; b=Pn
	lr/uWilkGcYTg92LWD32NE6ie7JLZ93euX0Sysr8r1UCs5wQ8iv4VR6lgbojtt3z
	79ccII0Pkm6WIuhurU5fa/lHMVigcKg+g+Z7Iqqt/qWUJZMc8RsZ0SkIkrkADYRA
	TYU54gnMIICyRHLbOJxRvKdRAb40fx14gX/ktdz6aWgKcfIDja1jcoOPCaV9lKR+
	etp+j1JRzP1CiCSzC2bvUy45pO6yYsLTH5Q0HOmNb14+BONP3W3Y8zFDRcLyMKx6
	yXlPvnriNO2jcpAY4uLLb2kmqCueQVEVd7yEQ1ZE0B+mbZT4zth9Qda5W47wsYc3
	Lb6C4ZdDHHXPmZBjwvNg==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjkwhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:20:36 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8634b4bb1f7so1725072a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:20:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797445236; cv=none;
        d=google.com; s=arc-20260327;
        b=KNWfqM5f1aRM5MmsmBGZ8ObocUWEtqSV9qqfksmaqhxjTNDNXNyWdpKhKdCzHK7Fhp
         upUflg3zJZoL5sFk6O/XDsVtCTd8TN/AL83zyU60KbjucDM54OEjbBo6ehlZ6L9gSb2x
         MakOt86W6WJt/Hn1KsUER3bbL7HYylIN8XKc1bavbHvHsFl2DC5c+/InLnj8gm879o4/
         R5i4pMeEiNOMRqTccNnGvLGVQtf6LYM9jQUDi7eA6e3VIe83MP1+VHjezRCBmlOeXgrW
         L7fyGMpyiMrMiynfPhvEl0Ka5NLpNvO77Tyzc409QtjPzsVHYnH7Zsz+fxn7K5BLAzdx
         qsgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
        fh=wKHkmfG2ur6dEPHBC6Y9NhE83Ol1K8opl+ufuIvtLG8=;
        b=YaNu4m8a4qa0IVi80bjRWEaxSwmZVh3lAC8iV9W3zB2Eq12vdSeI1UU6esqnwsNC8g
         i4SbaNEG50YVHLoAuUgyZQr+1sgnDq3qokD/t4+aag9os1lbWCepuySCe5xCVZXsMJJf
         pv3EpQoESXpIwWPPKkvpimHVrNfqO6EVd6BtNW5UoH5lsw6AZx6qyyCHbbZ3E4/wt3fY
         fQWeFYuU4b4DwQdSJWd/ibPilVIgFfoFp89mNSkQzRYkHbABqKmJaD+L5YzkKW2e09rU
         0l8uYWMmhqjl1f8cEqYkQ+/LHnAYk+9KQ48wGmoxrs1DAtM/FWeJxURYXfoIDjBitOvj
         2ZDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797445236; x=1798050036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
        b=g6nDdzZHMkanmbYlgnd3Sv2MegTrTzrY3G+4BNT40JyhhBm/ZIr4SF40AiG+wcB/zl
         P/8mNp9yWwg8mTL30gc91C71PrRxWWGaOcjuSOTBdP3ONeoZxs5CZaex37YoocofSphu
         hpubJiM1mE8wgJ3jQ4BUhJt/BsfnyNGmCEKBqVJ71YCrYN36YZN32QoQuvD27APL3cZb
         aw0Kf+JY/UjkWxSBOjLD9DsEvUzg3Qpg5v8OR2o8YnLTU0M0Q8455JyYdL+wXPvKiIgU
         UGM0bRXpPlnqcNZ8k18HOTT6U+Ln0myz4ER1JrCS9tl4znxf6drj9M/lT9bbAypm4F5j
         koWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445236; x=1798050036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ss6zkRpPaj41BQ2kXAuE4cCDkIdNG3OYhmgReAzYlNI=;
        b=KCdziG2vVqyXv6NVIy0N3agWwDcAU3ASJuVsqgiBgbmInSjtQvTlioxd3rzI8sYKhR
         k+gGa8sgkuqIDTHhj3eJc6IMkHdlU39KDXHUrW8NJYCzf4T5vhJggp2KGdj6ydJOMDFQ
         2mCdwcPBLjsrRYsKenI/rMF8uzOD+59LxryBVINLtQ/juigP9IjXhtuiJsWDNPVFHV7v
         wtxIruCcdHmpMEMSg8BszQONJBYE9KtyJt9Q7lOVuE5XARss9GReNE7HTVFiXxoAjNZD
         j76yWefcOftv2sR6SI4bZYKO74aOKoXBC4drwgodpOSPf/lvv78t+HDqhX+e1nfT2JUU
         2rCg==
X-Forwarded-Encrypted: i=1; AL+hErG05auI/zFMgl2SPmNvIaYtUU4RtfuMDPybjKKrBRbEhdFDAMrDvhq1db3NSav/VGCYtsAJ1qFbyL/SJIU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7pK/cnVn1FQrMekxbH3sw/xi4Iep386KbmS44lnBOyU1CsuMk
	fH+Z84/1tRxTGQ8lRJXBCB0HgoyfV//mcQbVWVbuY5oyrINPEAL3cWJUo7Cpz/E4dkqs1pv28lK
	lMmVu1O46/04yoweCXRzjCs25LxhfwR5YyRSGWC07ZAYZSqLTKKfISkUv2DaKH1P/q8e9KLnPDb
	4I6Y8C/MpxlLOqQ9o3jBX3sySMX/2eqIJ70O2RausPcg==
X-Gm-Gg: AZFdTZfXlgvqrrP9IHfBSODKEeqV2Ckbt5bN/N7XG2TLuX1X0WJnFyr7NM+whjLmp5A
	2KTEMA40hq5zGcZr5CljjpNO1qUgKWCg6wjaWgAO6E9uVqBk4pHMDTELCJ6vCZbWJ427RS3iKSD
	IcKELvyv18RE2mLsflb7FBuhYUJp0QmH7YnhuBs+52RJDfVAQjQiMbcFVEKZbGTe729od237H2N
	DVJEFU/WzgE5VxUlBGlXxjl3IvPQ6sv
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71f690b4987mr2514244eaf.48.1797445235987;
        Wed, 16 Dec 2026 10:20:35 -0800 (PST)
X-Received: by 2002:a05:6820:1898:b0:71b:cfa4:c1c4 with SMTP id
 006d021491bc7-71f690b4987mr2514204eaf.48.1797445235515; Wed, 16 Dec 2026
 10:20:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-msm-gmem-base-a7xx-v2-0-2e079d2b7264@gmail.com> <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v2-2-2e079d2b7264@gmail.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:20:23 -0800
X-Gm-Features: Aa3M54osQtvm2Mqq-uOWys9GlvO7-1plcE4xmv95-3j0ioeqzX2f5ydmmn9OFmc
Message-ID: <CACSVV03WotXsHoFieX2+D1r1D0G78ZZDL0o2kPgqDA7_QbAwsA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
To: Connor Abbott <cwabbott0@gmail.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Y9RpSs-gklQODR-Xfhu9CAnBwe9G94TP
X-Proofpoint-ORIG-GUID: Y9RpSs-gklQODR-Xfhu9CAnBwe9G94TP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfXzN+Y1Fx0C1qo
 XjyCiFxBkUR56TqGgZYvvTsGt2+TNJKiFEeBQ22DFq4MivCWzC2Ag8JBCRx/D8+h0nbSdrb/FA/
 R+dguLI7WgpTYiRECULRPeaI6OJt/EY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX+7+n9sxlc42W
 kHVecZEkraLqnDIg/hiOXFXA/PLdlitUQcF/rnB9KxE3PFwdQLzdAmLbXTllVR5VDecrpIZeU6G
 GyQ/fZPUf3Gigj6VFw+5mgLAH7FDFUHFqr9ey6u2OKkcW2C6KSRLKm1Ak4ptP0m5gHKQ4aHg7DI
 wkoPAwjWY1r1/dWsj7JsAoSIqOgaF3yfv94NMGDy5DBdiwvEu/1vwIh8WTI4MAt9bXnAygytRk1
 CjiYgH6YrO3hxbhL2AifPBJuuqJuyMx9niZie3/cTGqn5KCtBX3OHQvetbCQtLp3rCxxUYzF55Y
 Dmf2YwAbbKcICL55W2Q+JwENKxUDf6EjYG/tpdplTiHq9+hQauWQbDJergDxpMBKRbKJ41mp9+1
 5LKp1O7JzFqQrkD19vsKUrETi3EPNLF3UXLSWdLAho3I0mjS3xZx2925ko7+5skSd6I9tBgEMuV
 C2uKMTLUFIzUmsBbFFw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22d674 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8 a=uYXktbFbm_wOVjkEdWQA:9
 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073

On Wed, Dec 16, 2026 at 9:57=E2=80=AFAM Connor Abbott <cwabbott0@gmail.com>=
 wrote:
>
> We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
> accidentally relies on us returning the wrong value on some a7xx GPUs.
> Instead we have to create a new parameter and migrate everything over to
> it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
> truth for GPUs where Mesa doesn't rely on it being broken.
>
> Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
> ---
>  drivers/gpu/drm/msm/adreno/adreno_gpu.c | 15 +++++++++++++--
>  include/uapi/drm/msm_drm.h              |  1 +
>  2 files changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/ms=
m/adreno/adreno_gpu.c
> index 2c0f4d4dad91..9e31cb88f2b9 100644
> --- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> +++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
> @@ -383,12 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct ms=
m_context *ctx,
>                 *value =3D adreno_gpu->gmem;
>                 return 0;
>         case MSM_PARAM_GMEM_BASE:
> +               /*
> +                * This is wrong! However it is kept for backwards
> +                * compatibility with (broken) old userspace. Older Mesa =
relies
> +                * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but th=
e
> +                * actual value is non-zero for some A7xx. It still relie=
s on
> +                * it being correct up on A6XX_GEN1 through A6XX_GEN2, so=
 still
> +                * return the correct value there.
> +                */
>                 if (adreno_gpu->info->family >=3D ADRENO_8XX_GEN1)
> -                       *value =3D SZ_64M;
> +                       *value =3D adreno_gpu->gmem_base;
>                 else if (adreno_gpu->info->family >=3D ADRENO_6XX_GEN3)
>                         *value =3D 0;
>                 else
> -                       *value =3D 0x100000;
> +                       *value =3D adreno_gpu->gmem_base;
> +               return 0;
> +       case MSM_PARAM_GMEM_BASE_V2:
> +               *value =3D adreno_gpu->gmem_base;
>                 return 0;
>         case MSM_PARAM_CHIP_ID:
>                 *value =3D adreno_gpu->chip_id;
> diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
> index 3d363f12f66a..d48db0f5085b 100644
> --- a/include/uapi/drm/msm_drm.h
> +++ b/include/uapi/drm/msm_drm.h
> @@ -118,6 +118,7 @@ struct drm_msm_timespec {
>   */
>  #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
>  #define MSM_PARAM_AQE       0x17  /* RO */
> +#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */

So, the primary important thing for uabi is the abi part.. meaning it
isn't unpossible to rename things (with or without backwards compat
#define) if that makes things clearer.  Like SAMPLER_BASE vs UCHE_BASE
or something along those lines.

BR,
-R

>
>  /* For backwards compat.  The original support for preemption was based =
on
>   * a single ring per priority level so # of priority levels equals the #
>
> --
> 2.55.0
>
